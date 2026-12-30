{
  flake.nixosModules.preferencesMonitorKrill =
    { config, ... }:
    let
      prefs = config.preferences;
    in
    {
      preferences.monitor = {
        url = "https://monitor.wallago.xyz";
        services.checks = {
          ntfy = {
            unit = "ntfy-sh.service";
            url = "http://127.0.0.1:${toString prefs.ntfy.port}/v1/health";
          };
          github-runner-1.unit = "github-runner-nix-config-1.service";
          github-runner-2.unit = "github-runner-nix-config-2.service";
          syncthing = {
            unit = "syncthing.service";
            url = "http://127.0.0.1:8384/rest/noauth/health";
          };
          todo.unit = "todo-server.service";
          mind.unit = "mind.service";
          jellyfin = {
            unit = "jellyfin.service";
            url = "http://127.0.0.1:8096/health";
          };
          seerr = {
            unit = "seerr.service";
            url = "http://127.0.0.1:${toString config.services.seerr.port}/api/v1/status";
          };
          qbittorrent = {
            unit = "qbittorrent.service";
            url = "http://${config.vpnNamespaces.proton.namespaceAddress}:8080/api/v2/app/version";
          };
          proton-tunnel.unit = "proton-tunnel.service";
          proton-natpmp.unit = "proton-natpmp.service";
        };
      };
    };
}
