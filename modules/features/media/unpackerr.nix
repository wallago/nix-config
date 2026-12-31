{
  flake.nixosModules.unpackerr =
    { config, ... }:
    let
      inherit (config.preferences.media) root group;
      placeholder = config.sops.placeholder;
    in
    {
      # Extracts downloads that arrive as .rar archives, so Radarr and Sonarr
      # can import them. The extracted copy is removed after import.
      services.unpackerr = {
        enable = true;
        inherit group;
        settings = {
          radarr = [
            {
              url = "http://127.0.0.1:${toString config.services.radarr.settings.server.port}";
              paths = [ "${root}/downloads" ];
            }
          ];
          sonarr = [
            {
              url = "http://127.0.0.1:${toString config.services.sonarr.settings.server.port}";
              paths = [ "${root}/downloads" ];
            }
          ];
          file_mode = "0664";
          dir_mode = "2775";
        };
      };

      # The API keys go in through the environment, so they stay out of the
      # store. UN_* variables overlay the TOML entries with the same index.
      sops.templates."unpackerr.env" = {
        content = ''
          UN_RADARR_0_API_KEY=${placeholder.radarrApiKey}
          UN_SONARR_0_API_KEY=${placeholder.sonarrApiKey}
        '';
        restartUnits = [ "unpackerr.service" ];
      };

      systemd.services.unpackerr = {
        requires = [ "media-storage.service" ];
        after = [ "media-storage.service" ];
        serviceConfig = {
          EnvironmentFile = config.sops.templates."unpackerr.env".path;
          UMask = "0002";
        };
      };
    };
}
