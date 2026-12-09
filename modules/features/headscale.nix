{ self, ... }:
let
  inherit (self.lib) headscale;

  # The host's Headscale prefs, keyed so a host that is both server and
  # client (coral) loads them once instead of declaring everything twice.
  hostPrefsFor = hostName: {
    key = "preferencesHeadscale-${hostName}";
    imports = [ self.nixosModules."preferencesHeadscale${self.lib.capitalize hostName}" ];
  };
in
{
  flake.nixosModules.headscaleServer =
    {
      config,
      lib,
      pkgs,
      hostName,
      ...
    }:
    let
      cfg = config.preferences.headscale.server;
      hostPrefs = hostPrefsFor hostName;
      admin = "${headscale.user}@";
      ports = lib.concatMapStringsSep "," toString;

      policy = {
        tagOwners = {
          "tag:external" = [ admin ];
          "tag:provision" = [ admin ];
          "tag:monitor" = [ admin ];
        };
        # Only admins initiate. Nothing allows tag:external or tag:provision
        # as a source, so clients can't reach admins or each other.
        acls = [
          {
            action = "accept";
            src = [ admin ];
            dst = [ "tag:external:${ports headscale.clientPorts}" ];
          }
          {
            action = "accept";
            src = [ admin ];
            dst = [ "tag:provision:${ports headscale.provisionPorts}" ];
          }
          {
            # The monitoring dashboard on coral (monitor.wallago.xyz).
            action = "accept";
            src = [ admin ];
            dst = [ "tag:monitor:443" ];
          }
        ];
      };

      # Mint pre-auth keys without remembering headscale's flags.
      keyTool = pkgs.writeShellApplication {
        name = "ext-key";
        runtimeInputs = [
          config.services.headscale.package
          pkgs.jq
        ];
        text = ''
          # Usage: ext-key provision | ext-key client
          user_id="$(headscale users list -o json | jq -r '.[] | select(.name == "${headscale.user}") | .id')"
          if [ -z "$user_id" ]; then
            echo "no headscale user '${headscale.user}': run 'headscale users create ${headscale.user}'" >&2
            exit 1
          fi

          case "''${1:-}" in
            provision)
              # Shared by every boot key: reusable, and nodes vanish when the ISO powers off.
              headscale preauthkeys create --user "$user_id" --tags tag:provision \
                --reusable --ephemeral --expiration 90d
              ;;
            client)
              # One machine, used once at install.
              headscale preauthkeys create --user "$user_id" --tags tag:external \
                --expiration 2h
              ;;
            *)
              echo "usage: ext-key provision | ext-key client" >&2
              exit 1
              ;;
          esac
        '';
      };
    in
    {
      imports = [
        self.nixosModules.headscaleServerOptions
        hostPrefs
      ];

      services.headscale = {
        enable = true;
        address = "127.0.0.1";
        inherit (cfg) port;
        settings = {
          server_url = "https://${headscale.url}";
          dns = {
            magic_dns = true;
            base_domain = headscale.baseDomain;
            # Leave the client machines' own DNS alone; only *.ext.internal goes to MagicDNS.
            override_local_dns = false;
          };
          policy = {
            mode = "file";
            path = pkgs.writeText "headscale-policy.json" (builtins.toJSON policy);
          };
        };
      };

      environment.systemPackages = [ keyTool ];

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/headscale";
          user = "headscale";
          group = "headscale";
          mode = "0750";
        }
      ];
    };

  flake.nixosModules.headscaleClient =
    {
      config,
      lib,
      options,
      hostName,
      ...
    }:
    let
      cfg = config.preferences.headscale.client;
      hostPrefs = hostPrefsFor hostName;
    in
    {
      imports = [
        self.nixosModules.headscaleClientOptions
        hostPrefs
      ];

      config = lib.mkMerge [
        {
          services.tailscale = {
            enable = true;
            openFirewall = true;
            inherit (cfg) authKeyFile;
            extraUpFlags = [
              "--login-server=https://${headscale.url}"
            ]
            ++ lib.optional (cfg.hostName != null) "--hostname=${cfg.hostName}";
          };
        }

        # Keep the node identity across reboots on impermanent hosts.
        (lib.optionalAttrs (options.environment ? persistence) {
          environment.persistence."/persist".directories = [ "/var/lib/tailscale" ];
        })
      ];
    };
}
