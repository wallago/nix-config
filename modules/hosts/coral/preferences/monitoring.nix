{ self, ... }:
{
  flake.nixosModules.preferencesMonitoringCoral =
    { config, lib, ... }:
    let
      inherit (self.lib.wireguard.wg0) hosts;
      domain = "monitor.wallago.xyz";
      grafanaSecret = {
        sopsFile = ../../../secrets/coral.yaml;
        owner = "grafana";
      };
      # Hosts scraped over wg0; desktops show on the dashboards but don't alert.
      servers = [
        "krill"
        "cuttlefish"
        "anemone"
      ];
      desktops = [
        "squid"
        "sponge"
      ];
      # Headscale answers 404 on /, so check its health endpoint instead.
      paths."vpn.wallago.xyz" = "/health";
      node = alert: name: {
        address = hosts.${name}.ip;
        inherit alert;
      };
    in
    {
      preferences.monitoring.server = {
        inherit domain;
        grafanaPort = 5508;
        adminPasswordFile = config.sops.secrets."grafana-admin-password".path;
        secretKeyFile = config.sops.secrets."grafana-secret-key".path;
        ntfyTopicFile = config.sops.secrets."ntfy-topic".path;

        nodes = {
          coral.address = "127.0.0.1";
        }
        // lib.genAttrs servers (node true)
        // lib.genAttrs desktops (node false);

        wireguardPeers = lib.mapAttrs (_: host: host.publicKey) (removeAttrs hosts [ "coral" ]);

        # Every public address nginx serves here, checked like a real visit.
        probes = map (name: "https://${name}${paths.${name} or "/"}") (
          lib.attrNames (removeAttrs config.preferences.nginx.reverseProxy.hosts [ domain ])
        );
      };

      sops.secrets = {
        "grafana-admin-password" = grafanaSecret;
        "grafana-secret-key" = grafanaSecret;
        "ntfy-topic" = grafanaSecret;
      };

      # The name points at coral's tailnet address (DNS only), so the cert
      # comes from the Cloudflare DNS challenge like vpn.wallago.xyz.
      security.acme.certs.${domain} = {
        dnsProvider = "cloudflare";
        environmentFile = config.sops.secrets."cloudflare-dns-token".path;
        group = "nginx";
      };
    };
}
