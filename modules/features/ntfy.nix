{ self, ... }:
let
  port = 2586;
in
{
  flake.nixosModules = {
    # Server, on krill. coral's nginx proxies ntfy.wallago.xyz to it over wg0.
    ntfyServer =
      { config, ... }:
      {
        services.ntfy-sh = {
          enable = true;
          # NTFY_AUTH_USERS and NTFY_AUTH_TOKENS: users and tokens are declared
          # here instead of added by hand with `ntfy user add`.
          environmentFile = config.sops.secrets.ntfyServerEnv.path;
          settings = {
            base-url = "https://ntfy.wallago.xyz";
            listen-http = "0.0.0.0:${toString port}";
            behind-proxy = true;
            auth-default-access = "deny-all";
          };
        };
        networking.firewall.interfaces.wg0.allowedTCPPorts = [ port ];
      };

    # Desktop: popups through the subscriber service, plus the Dux bar inbox.
    ntfyDesktop =
      { config, pkgs, ... }:
      {
        programs.dux-shell.plugins.ntfy.src = pkgs.fetchFromGitHub {
          owner = "arqueon";
          repo = "dms-ntfy";
          rev = "29589237162f725a1c63a4f2014e99ff9d88e446"; # 0.3.3
          hash = "sha256-/JsZyHFX3GXCzuUdx89wsZ1UdBIcNCTOwF8s8AxHJIo=";
        };
        # The plugin keeps its token in the keyring through secret-tool.
        services.gnome.gnome-keyring.enable = true;
        security.pam.services.greetd.enableGnomeKeyring = true;
        environment.systemPackages = [
          pkgs.libsecret
          pkgs.curl
        ];

        home-manager.users.${config.preferences.user.name}.imports = [
          self.homeModules.ntfyClient
        ];
      };
  };

  flake.homeModules.ntfyClient =
    {
      config,
      lib,
      osConfig,
      pkgs,
      ...
    }:
    let
      cfg = config.preferences.ntfy;
      notify = lib.getExe' pkgs.libnotify "notify-send";
      # Token-free part of client.yml; the token is appended at start (after the
      # %YAML header the generator writes).
      clientConfig = (pkgs.formats.yaml { }).generate "ntfy-client.yml" {
        default-host = cfg.url;
        subscribe = map (topic: {
          inherit topic;
          # ntfy sets $t (title) and $m (message) for the command.
          command = "${notify} --app-name=ntfy \"\${t:-${topic}}\" \"$m\"";
        }) cfg.topics;
      };
      start = pkgs.writeShellApplication {
        name = "ntfy-client";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.ntfy-sh
        ];
        text = ''
          umask 077
          conf="$RUNTIME_DIRECTORY/client.yml"
          { cat ${clientConfig}; printf 'default-token: %s\n' "$(cat ${cfg.tokenFile})"; } > "$conf"
          exec ntfy subscribe --from-config --config "$conf"
        '';
      };
    in
    {
      imports = [ self.homeModules.ntfyOptions ];

      preferences.ntfy.tokenFile = lib.mkDefault osConfig.sops.secrets.ntfyToken.path;

      systemd.user.services.ntfy-client = {
        Unit = {
          Description = "ntfy subscriber, shows messages as desktop notifications";
          After = [ "graphical-session.target" ];
          PartOf = [ "graphical-session.target" ];
        };
        Service = {
          ExecStart = lib.getExe start;
          RuntimeDirectory = "ntfy-client";
          RuntimeDirectoryMode = "0700";
          Restart = "on-failure";
          RestartSec = 10;
        };
        Install.WantedBy = [ "graphical-session.target" ];
      };
    };
}
