{ self, ... }:
{
  # Prometheus collects numbers from every host; Grafana draws them at
  # preferences.monitoring.server.domain and pushes alerts to ntfy. Data
  # source, dashboards and alert rules are all declared here, so nothing
  # is set up by clicking in Grafana.
  flake.nixosModules.monitoringServer =
    {
      config,
      lib,
      pkgs,
      hostName,
      ...
    }:
    let
      cfg = config.preferences.monitoring.server;
      hostModule = self.nixosModules."preferencesMonitoring${self.lib.capitalize hostName}";
      inherit (config.preferences.monitoring.node) port;
      exporters = config.services.prometheus.exporters;

      prometheusUid = "prometheus";

      # Hosts as Prometheus targets, labelled with their name and whether
      # they should alert.
      nodeTargets = lib.mapAttrsToList (name: node: {
        targets = [ "${node.address}:${toString port}" ];
        labels = {
          host = name;
          alert = lib.boolToString node.alert;
        };
      }) cfg.nodes;

      # The WireGuard exporter labels peers by public key; turn that into the
      # host name, and carry over whether the host alerts.
      peerRelabels = lib.concatLists (
        lib.mapAttrsToList (name: key: [
          {
            source_labels = [ "public_key" ];
            regex = lib.escapeRegex key;
            target_label = "host";
            replacement = name;
          }
          {
            source_labels = [ "public_key" ];
            regex = lib.escapeRegex key;
            target_label = "alert";
            replacement = lib.boolToString (cfg.nodes.${name}.alert or false);
          }
        ]) cfg.wireguardPeers
      );

      blackboxConfig = pkgs.writeText "blackbox.yml" (
        builtins.toJSON {
          modules.https = {
            prober = "http";
            timeout = "10s";
            http = {
              fail_if_not_ssl = true;
              # A login page or an auth prompt still means the service is up.
              # Cloudflare answers 5xx when the origin is down.
              valid_status_codes = [
                200
                204
                301
                302
                401
                403
              ];
            };
          };
        }
      );

      dashboards = pkgs.linkFarm "grafana-dashboards" [
        {
          name = "overview.json";
          path = ./overview.json;
        }
        {
          # Community "Node Exporter Full" dashboard, to dig into one host.
          name = "node-exporter-full.json";
          path = pkgs.fetchurl {
            url = "https://raw.githubusercontent.com/rfmoz/grafana-dashboards/b07d8a90d8fadd112e9ac841b777ee863cda850b/prometheus/node-exporter-full.json";
            hash = "sha256-wueaXq0VU34OvidqKHjJXWKGyhq42yzX9p1LqMB53n4=";
          };
        }
      ];

      # One Grafana alert rule: fires when `expr` (an instant query) is
      # `op` (gt/lt) `threshold` for `for`.
      rule =
        {
          uid,
          title,
          expr,
          op,
          threshold,
          for,
          summary,
        }:
        {
          inherit uid title for;
          condition = "C";
          data = [
            {
              refId = "A";
              relativeTimeRange = {
                from = 600;
                to = 0;
              };
              datasourceUid = prometheusUid;
              model = {
                inherit expr;
                instant = true;
                refId = "A";
              };
            }
            {
              refId = "C";
              datasourceUid = "__expr__";
              model = {
                type = "threshold";
                expression = "A";
                refId = "C";
                conditions = [
                  {
                    evaluator = {
                      type = op;
                      params = [ threshold ];
                    };
                  }
                ];
              };
            }
          ];
          noDataState = "OK";
          execErrState = "Error";
          annotations.summary = summary;
        };

      disks = ''fstype=~"ext4|btrfs|xfs|vfat"'';
    in
    {
      imports = [
        self.nixosModules.monitoringServerOptions
        # The server watches itself too.
        self.nixosModules.monitoringNode
        hostModule
      ];

      services.prometheus = {
        enable = true;
        listenAddress = "127.0.0.1";
        retentionTime = "30d";
        globalConfig = {
          scrape_interval = "30s";
          evaluation_interval = "30s";
        };

        exporters = {
          blackbox = {
            enable = true;
            listenAddress = "127.0.0.1";
            configFile = blackboxConfig;
          };
          wireguard = {
            enable = true;
            listenAddress = "127.0.0.1";
          };
        };

        scrapeConfigs = [
          {
            job_name = "node";
            static_configs = nodeTargets;
          }
          {
            job_name = "wireguard";
            static_configs = [
              { targets = [ "127.0.0.1:${toString exporters.wireguard.port}" ]; }
            ];
            metric_relabel_configs = peerRelabels;
          }
          {
            job_name = "https";
            metrics_path = "/probe";
            params.module = [ "https" ];
            static_configs = [ { targets = cfg.probes; } ];
            relabel_configs = [
              {
                source_labels = [ "__address__" ];
                target_label = "__param_target";
              }
              {
                source_labels = [ "__param_target" ];
                target_label = "instance";
              }
              {
                target_label = "__address__";
                replacement = "127.0.0.1:${toString exporters.blackbox.port}";
              }
            ];
          }
        ];
      };

      services.grafana = {
        enable = true;
        settings = {
          server = {
            http_addr = "127.0.0.1";
            http_port = cfg.grafanaPort;
            inherit (cfg) domain;
            root_url = "https://${cfg.domain}/";
          };
          security = {
            admin_password = "$__file{${cfg.adminPasswordFile}}";
            secret_key = "$__file{${cfg.secretKeyFile}}";
            cookie_secure = true;
          };
          users.allow_sign_up = false;
          # Open straight on the overview, which is laid out for a phone.
          dashboards.default_home_dashboard_path = "${dashboards}/overview.json";
          analytics.reporting_enabled = false;
        };

        provision = {
          enable = true;

          datasources.settings.datasources = [
            {
              name = "Prometheus";
              type = "prometheus";
              uid = prometheusUid;
              url = "http://127.0.0.1:${toString config.services.prometheus.port}";
              isDefault = true;
            }
          ];

          dashboards.settings.providers = [
            {
              name = "nix";
              # Edits made in the UI can't be saved; change the JSON instead.
              allowUiUpdates = false;
              options.path = dashboards;
            }
          ];

          alerting = {
            contactPoints.settings.contactPoints = [
              {
                orgId = 1;
                name = "ntfy";
                receivers = [
                  {
                    uid = "ntfy";
                    type = "webhook";
                    settings = {
                      # ntfy fills the title and message from Grafana's JSON
                      # (tpl=1), instead of showing the raw payload.
                      url = "https://ntfy.sh/$__file{${cfg.ntfyTopicFile}}?tpl=1&t=%7B%7B.title%7D%7D&m=%7B%7B.message%7D%7D";
                      httpMethod = "POST";
                    };
                  }
                ];
              }
            ];

            policies.settings.policies = [
              {
                orgId = 1;
                receiver = "ntfy";
                group_by = [
                  "alertname"
                  "host"
                ];
                repeat_interval = "4h";
              }
            ];

            rules.settings.groups = [
              {
                orgId = 1;
                name = "setup";
                folder = "Alerts";
                interval = "1m";
                rules = [
                  (rule {
                    uid = "host-down";
                    title = "Host down";
                    expr = ''up{job="node", alert="true"}'';
                    op = "lt";
                    threshold = 1;
                    for = "3m";
                    summary = "{{ $labels.host }} is unreachable";
                  })
                  (rule {
                    uid = "service-down";
                    title = "Service down";
                    expr = ''probe_success{job="https"}'';
                    op = "lt";
                    threshold = 1;
                    for = "3m";
                    summary = "{{ $labels.instance }} is not answering";
                  })
                  (rule {
                    uid = "unit-failed";
                    title = "Systemd unit failed";
                    expr = ''node_systemd_unit_state{state="failed", alert="true"}'';
                    op = "gt";
                    threshold = 0;
                    for = "5m";
                    summary = "{{ $labels.name }} failed on {{ $labels.host }}";
                  })
                  (rule {
                    uid = "disk-full";
                    title = "Disk almost full";
                    expr = ''100 * (1 - node_filesystem_avail_bytes{${disks}, alert="true"} / node_filesystem_size_bytes{${disks}, alert="true"})'';
                    op = "gt";
                    threshold = 90;
                    for = "10m";
                    summary = "{{ $labels.mountpoint }} on {{ $labels.host }} is over 90% full";
                  })
                  (rule {
                    uid = "wg-peer-silent";
                    title = "WireGuard peer silent";
                    expr = ''time() - wireguard_latest_handshake_seconds{alert="true"}'';
                    op = "gt";
                    threshold = 600;
                    for = "1m";
                    summary = "No WireGuard handshake from {{ $labels.host }} for 10 minutes";
                  })
                ];
              }
            ];
          };
        };
      };

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/prometheus2";
          user = "prometheus";
          group = "prometheus";
          mode = "0700";
        }
        {
          directory = config.services.grafana.dataDir;
          user = "grafana";
          group = "grafana";
          mode = "0700";
        }
      ];
    };
}
