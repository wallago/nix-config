{ inputs, ... }:
{
  flake.nixosModules.mediaQbittorrent =
    { config, pkgs, ... }:
    let
      inherit (config.preferences.media) root group;
      netns = "proton";
      ns = config.vpnNamespaces.${netns};
      tunnel = "${netns}0";
      webuiPort = 8080;
      # Proton's NAT-PMP gateway, reachable inside the tunnel.
      gateway = "10.2.0.1";
    in
    {
      imports = [ inputs.vpn-confinement.nixosModules.default ];

      sops.secrets.protonWireguard.sopsFile = ../../secrets/krill.yaml;

      # The only way out of this namespace is the Proton tunnel: if it drops,
      # qBittorrent has no network at all.
      vpnNamespaces.${netns} = {
        enable = true;
        wireguardConfigFile = config.sops.secrets.protonWireguard.path;
        # Route replies to wg0 peers over the bridge, not the tunnel. Other
        # networks get no reply, so only wg0 and krill reach the web UI.
        allowedIngress = [ "10.100.0.0/24" ];
        portMappings = [ webuiPort ];
      };

      services.qbittorrent = {
        enable = true;
        inherit group webuiPort;
        serverConfig = {
          LegalNotice.Accepted = true;
          BitTorrent.Session = {
            Interface = tunnel;
            InterfaceName = tunnel;
            # Categories land in downloads/<category>: movies, series.
            DefaultSavePath = "${root}/downloads";
            TempPathEnabled = true;
            TempPath = "${root}/downloads/incomplete";
            # Fail early when the drive is full instead of mid-download.
            Preallocation = true;
          };
          Preferences.WebUI = {
            # Only wg0 peers and krill itself reach the web UI; no password.
            AuthSubnetWhitelistEnabled = true;
            AuthSubnetWhitelist = "10.100.0.0/24, ${ns.bridgeAddress}/32";
            # Lets proton-natpmp set the port from inside the namespace.
            LocalHostAuth = false;
          };
        };
      };

      systemd.services.qbittorrent = {
        vpnConfinement = {
          enable = true;
          vpnNamespace = netns;
        };
        # Stop with the media drive instead of downloading to the NVMe.
        requires = [ "media-storage.service" ];
        after = [ "media-storage.service" ];
        # Group-writable files, so the *arr apps can move and delete them.
        serviceConfig.UMask = "0002";
      };

      # Proton forwards a port that changes and must be renewed every 60 s:
      # renew it, open it on the tunnel, and hand it to qBittorrent.
      systemd.services.proton-natpmp = {
        description = "Renew Proton's forwarded port for qBittorrent";
        wantedBy = [ "multi-user.target" ];
        after = [ "qbittorrent.service" ];
        bindsTo = [ "qbittorrent.service" ];
        vpnConfinement = {
          enable = true;
          vpnNamespace = netns;
        };
        path = with pkgs; [
          libnatpmp
          iptables
          curl
          jq
        ];
        serviceConfig.Restart = "always";
        script = ''
          api=http://127.0.0.1:${toString webuiPort}/api/v2/app
          open=""
          while true; do
            natpmpc -a 1 0 tcp 60 -g ${gateway} >/dev/null || true
            port=$(natpmpc -a 1 0 udp 60 -g ${gateway} \
              | sed -n 's/^Mapped public port \([0-9]*\).*/\1/p' || true)
            if [ -z "$port" ]; then
              echo "no port from ${gateway}, retrying" >&2
              sleep 10
              continue
            fi
            if [ "$port" != "$open" ]; then
              for proto in tcp udp; do
                if [ -n "$open" ]; then
                  iptables -D INPUT -i ${tunnel} -p "$proto" --dport "$open" -j ACCEPT || true
                fi
                iptables -I INPUT -i ${tunnel} -p "$proto" --dport "$port" -j ACCEPT
              done
              open=$port
            fi
            # Reloading the namespace resets its firewall: re-add if missing.
            for proto in tcp udp; do
              iptables -C INPUT -i ${tunnel} -p "$proto" --dport "$port" -j ACCEPT 2>/dev/null \
                || iptables -I INPUT -i ${tunnel} -p "$proto" --dport "$port" -j ACCEPT
            done
            current=$(curl -fsS "$api/preferences" | jq -r .listen_port) || current=""
            if [ "$current" != "$port" ]; then
              curl -fsS --data "json={\"listen_port\":$port}" "$api/setPreferences" \
                && echo "qBittorrent now listens on $port"
            fi
            sleep 45
          done
        '';
      };
    };
}
