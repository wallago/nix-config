{
  flake.nixosModules.monitoringServerOptions =
    { lib, ... }:
    {
      options.preferences.monitoring.server = {
        domain = lib.mkOption {
          type = lib.types.str;
          description = "Name Grafana is served at (e.g. monitor.example.org)";
        };
        grafanaPort = lib.mkOption {
          type = lib.types.port;
          description = "Local port Grafana listens on, behind nginx";
        };
        adminPasswordFile = lib.mkOption {
          type = lib.types.str;
          description = "File holding the Grafana admin password";
        };
        secretKeyFile = lib.mkOption {
          type = lib.types.str;
          description = "File holding Grafana's secret key (signs cookies, encrypts stored secrets)";
        };
        ntfyTopicFile = lib.mkOption {
          type = lib.types.str;
          description = "File holding the ntfy.sh topic alerts are pushed to";
        };
        nodes = lib.mkOption {
          default = { };
          description = "Hosts running the node exporter, by name";
          type = lib.types.attrsOf (
            lib.types.submodule {
              options = {
                address = lib.mkOption {
                  type = lib.types.str;
                  description = "Address Prometheus scrapes the node exporter at";
                };
                alert = lib.mkOption {
                  type = lib.types.bool;
                  default = true;
                  description = "Send alerts for this host (off for machines that are often powered down)";
                };
              };
            }
          );
        };
        wireguardPeers = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = { };
          description = "WireGuard public key of each peer, by name, so dashboards show names instead of keys";
        };
        probes = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "URLs checked over https from this host";
        };
      };
    };

  flake.nixosModules.monitoringNodeOptions =
    { lib, ... }:
    {
      options.preferences.monitoring.node = {
        port = lib.mkOption {
          type = lib.types.port;
          default = 9100;
          description = "Port the node exporter listens on";
        };
        interface = lib.mkOption {
          type = lib.types.str;
          default = "wg0";
          description = "Only interface the node exporter port is open on";
        };
      };
    };
}
