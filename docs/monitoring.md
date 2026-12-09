# Monitoring

Coral runs **Prometheus** and **Grafana**. Prometheus asks every host for its
numbers every 30 seconds and keeps 30 days of history. Grafana draws them as
dashboards at `https://monitor.wallago.xyz` and sends alerts to ntfy.

The dashboard is only reachable over the tailnet. Alerts reach the phone even
with Tailscale off, because they go through ntfy.sh.

Everything is declared in Nix:

| What                     | Where                                         |
| ------------------------ | --------------------------------------------- |
| Prometheus, Grafana      | `modules/features/monitoring/server.nix`      |
| Exporter on each host    | `modules/features/monitoring/node.nix`        |
| Overview dashboard       | `modules/features/monitoring/overview.json`   |
| Hosts, checks, secrets   | `modules/hosts/coral/preferences/monitoring.nix` |

## First setup

1. Add the secrets to `modules/secrets/coral.yaml` with `sops`:
   - `grafana-admin-password`: the password for the `admin` login.
   - `grafana-secret-key`: any long random string (`openssl rand -hex 32`).
   - `ntfy-topic`: a hard-to-guess topic name, e.g. `wallago-<random>`.
     Anyone who knows it can read the alerts.
2. Deploy coral, then join it to its own tailnet with the monitor tag:

   ```sh
   sudo tailscale up --login-server=https://vpn.wallago.xyz --advertise-tags=tag:monitor
   sudo headscale nodes register --user wallago --key <key printed above>
   sudo headscale nodes list   # note coral's 100.64.x.y address
   ```

   If the node shows no tag, add it with
   `sudo headscale nodes tag -i <id> -t tag:monitor`.
3. In Cloudflare, add an **A** record `monitor` pointing to coral's
   `100.64.x.y` address, set to **DNS only** (grey cloud).
4. Deploy krill, cuttlefish, anemone, squid and sponge so they run the exporter.
5. On the phone:
   - Tailscale app: log in with the custom server `https://vpn.wallago.xyz`,
     then on coral run the `headscale nodes register --user wallago ...` command
     it shows. Don't tag it: untagged `wallago` nodes are the admins.
   - ntfy app: subscribe to the topic from step 1.
   - Open `https://monitor.wallago.xyz`, log in, then "Install app" (Android)
     or "Add to Home Screen" (iOS).

## Reading the dashboards

Grafana opens on **Overview**, made for a phone screen:

- **Hosts**: green UP when Prometheus can reach the host over wg0.
- **Services**: each public `*.wallago.xyz` address, checked over https.
- **Failed systemd units**: run `systemctl --failed` on that host to see them.
- **WireGuard: last handshake**: under 3 minutes is normal.
- **CPU, Memory, Fullest disk**: current use per host.
- **CPU power**: CPU package power from Intel RAPL, in watts. It isn't the
  whole machine, and hosts without RAPL (the Raspberry Pi) don't show up.

Pick a time range at the top right (for example "Last 7 days") to look back.

**Node Exporter Full** (Dashboards, or the link on Overview) shows everything
about one host: choose it in the `nodename` list at the top.

Dashboards are read-only in the UI: to change one, edit its JSON and deploy.
A quick way is to change a panel in Grafana, then "Save dashboard" → "Copy
JSON to clipboard", and paste it into `overview.json`.

## Alerts

Alerts go to ntfy after these conditions hold for a while:

| Alert                 | When                                     |
| --------------------- | ---------------------------------------- |
| Host down             | the host is unreachable for 3 minutes    |
| Service down          | an https check fails for 3 minutes       |
| Systemd unit failed   | a unit stays failed for 5 minutes        |
| Disk almost full      | a disk is over 90% for 10 minutes        |
| WireGuard peer silent | no handshake for 10 minutes              |

squid and sponge appear on the dashboards but never alert, since they're often
off. To silence an alert for a while (maintenance), open **Alerting →
Silences → New silence** in Grafana and match on `host`.

## Adding things

- **A new host**: import `self.nixosModules.monitoringNode` in its
  `configuration.nix`, then add it to `nodes` in
  `modules/hosts/coral/preferences/monitoring.nix`.
- **A new public service**: nothing to do. Every vhost in coral's nginx is
  checked automatically.
- **A new alert**: add a `rule { ... }` in `server.nix`. Try the query first
  in Grafana's **Explore** page.
