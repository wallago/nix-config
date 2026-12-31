{
  flake.nixosModules.mediaBackup =
    { config, ... }:
    let
      inherit (config.services) radarr sonarr bazarr;
    in
    {
      # App state only: the media itself can be downloaded again.
      preferences.backup = {
        paths = [
          config.services.jellyfin.dataDir
          config.services.seerr.configDir
          radarr.dataDir
          sonarr.dataDir
          "/var/lib/private/prowlarr"
          bazarr.dataDir
          config.services.qbittorrent.profileDir
          "/var/lib/recyclarr"
          "/var/lib/cleanuparr"
        ];
        exclude = [
          "${config.services.jellyfin.dataDir}/transcodes"
          "${config.services.jellyfin.dataDir}/log"
          "${radarr.dataDir}/MediaCover"
          "${sonarr.dataDir}/MediaCover"
        ];
        # Stopped for the snapshot so their SQLite databases are consistent.
        stopUnits = [
          "jellyfin.service"
          "seerr.service"
          "radarr.service"
          "sonarr.service"
          "prowlarr.service"
          "bazarr.service"
          "qbittorrent.service"
          "cleanuparr.service"
        ];
      };
    };
}
