{ self, ... }:
{
  # Exposes this host's CPU, RAM, disk, power and systemd state to the
  # Prometheus on the monitoring server.
  flake.nixosModules.monitoringNode =
    { config, ... }:
    let
      cfg = config.preferences.monitoring.node;
    in
    {
      imports = [ self.nixosModules.monitoringNodeOptions ];

      services.prometheus.exporters.node = {
        enable = true;
        inherit (cfg) port;
        # rapl (CPU package power) is on by default; systemd is not.
        enabledCollectors = [ "systemd" ];
      };

      # The energy counters under /sys/class/powercap are root-only. This
      # lets the exporter read them without running it as root.
      systemd.services.prometheus-node-exporter.serviceConfig = {
        AmbientCapabilities = [ "CAP_DAC_READ_SEARCH" ];
        CapabilityBoundingSet = [ "CAP_DAC_READ_SEARCH" ];
      };

      # Only reachable over the private network, never from the LAN or internet.
      networking.firewall.interfaces.${cfg.interface}.allowedTCPPorts = [ cfg.port ];
    };
}
