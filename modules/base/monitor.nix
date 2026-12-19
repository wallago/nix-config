{
  flake.nixosModules.monitorOptions =
    { lib, ... }:
    let
      inherit (lib) mkOption types;
      check = types.submodule {
        options = {
          unit = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = "systemd unit to read, like `atticd.service`.";
          };
          url = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = "URL to probe; any 2xx or 3xx answer counts as up.";
          };
        };
      };
    in
    {
      options.preferences.monitor = {
        url = mkOption {
          type = types.str;
          default = "http://127.0.0.1";
          description = "Monitor server the agent sends this host's resources to.";
        };
        server = {
          address = mkOption {
            type = types.str;
            default = "127.0.0.1";
            description = "Address the server listens on.";
          };
          port = mkOption {
            type = types.port;
            default = 5506;
            description = "Port the server listens on.";
          };
        };
        firewallInterfaces = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "Interfaces the server's port is opened on.";
        };
        supabase = mkOption {
          type = types.nullOr (
            types.submodule {
              options = {
                url = mkOption {
                  type = types.str;
                  description = "Supabase project URL.";
                };
                key_file = mkOption {
                  type = types.str;
                  description = "File holding the Supabase secret key.";
                };
              };
            }
          );
          default = null;
          description = "Where history is saved; null keeps it in memory only.";
        };
        resources = {
          mounts = mkOption {
            type = types.listOf types.str;
            default = [ "/" ];
            description = "Mounts whose disk use is sampled.";
          };
          agents = mkOption {
            type = types.attrsOf types.str;
            default = { };
            description = "SHA-256 of each agent host's token, by host name.";
          };
        };
        services.checks = mkOption {
          type = types.attrsOf check;
          default = { };
          description = "Services to check, by name.";
        };
        ntfy = mkOption {
          type = types.nullOr (
            types.submodule {
              options = {
                url = mkOption {
                  type = types.str;
                  description = "ntfy server URL.";
                };
                topic = mkOption {
                  type = types.str;
                  description = "Topic alerts are published to.";
                };
                token_file = mkOption {
                  type = types.nullOr types.str;
                  default = null;
                  description = "File holding the ntfy access token.";
                };
                click = mkOption {
                  type = types.nullOr types.str;
                  default = null;
                  description = "URL opened when an alert is tapped.";
                };
              };
            }
          );
          default = null;
          description = "Where alerts are sent; null sends none.";
        };
      };
    };
}
