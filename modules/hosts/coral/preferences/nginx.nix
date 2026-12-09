{
  flake.nixosModules.preferencesNginxCoral =
    { config, pkgs, ... }:
    let
      cfg = config.preferences;
      manifest = pkgs.writeText "manifest.webmanifest" (
        builtins.toJSON {
          name = "Monitor";
          short_name = "Monitor";
          start_url = "/";
          scope = "/";
          display = "standalone";
          background_color = "#111217";
          theme_color = "#111217";
          icons = [
            {
              src = "/public/img/grafana_icon.svg";
              sizes = "any";
              type = "image/svg+xml";
            }
          ];
        }
      );
    in
    {
      preferences.nginx.reverseProxy.hosts = {
        "rss.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://127.0.0.1:${toString cfg.miniflux.port}";
        };
        "cache.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://127.0.0.1:${toString cfg.attic.port}";
          clientMaxBodySize = "0";
        };
        "sync.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://127.0.0.1:8384";
        };
        "atuin.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://127.0.0.1:51488";
        };
        "todo.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://10.100.0.5:5505"; # Krill
        };
        "mind.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://10.100.0.5:5506"; # Krill
        };
        "vpn.wallago.xyz" = {
          # DNS only, so it needs a public cert, not the Cloudflare Origin one.
          useACMEHost = "vpn.wallago.xyz";
          upstream = "http://127.0.0.1:${toString cfg.headscale.server.port}";
          proxyWebsockets = true; # tailscale clients upgrade the connection
        };
        "monitor.wallago.xyz" = {
          # Points at coral's tailnet address, so it needs a public cert.
          useACMEHost = "monitor.wallago.xyz";
          upstream = "http://127.0.0.1:${toString cfg.monitoring.server.grafanaPort}";
          proxyWebsockets = true; # Grafana Live
          # Tailnet only: 443 is open to the internet on coral.
          allowedNetworks = [
            "100.64.0.0/10"
            "fd7a:115c:a1e0::/48"
          ];
        };
        "skimmer.wallago.xyz" = {
          sslCertificateKey = config.sops.secrets."wallago.xyz-ssl-key".path;
          sslCertificate = config.sops.secrets."wallago.xyz-ssl-crt".path;
          upstream = "http://127.0.0.1:5505";
        };
      };

      # Grafana ships no web manifest, so serve one and link it from every
      # page: that makes the dashboard installable as an app on a phone.
      services.nginx.virtualHosts."monitor.wallago.xyz".locations = {
        "= /manifest.webmanifest" = {
          alias = manifest;
          extraConfig = "default_type application/manifest+json;";
        };
        "/".extraConfig = ''
          sub_filter '</head>' '<link rel="manifest" href="/manifest.webmanifest"></head>';
          sub_filter_once on;
        '';
      };
    };
}
