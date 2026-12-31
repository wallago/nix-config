{
  flake.nixosModules.recyclarr =
    { config, ... }:
    let
      secrets = config.sops.secrets;
      sopsFile = ../../secrets/krill.yaml;
    in
    {
      sops.secrets = {
        radarrApiKey = { inherit sopsFile; };
        sonarrApiKey = { inherit sopsFile; };
      };

      # Syncs the TRaSH Guides quality sizes, profile and custom formats into
      # Radarr and Sonarr every day: 1080p, original language.
      # Templates: https://github.com/recyclarr/config-templates
      services.recyclarr = {
        enable = true;
        configuration = {
          radarr.hd-bluray-web = {
            base_url = "http://127.0.0.1:${toString config.services.radarr.settings.server.port}";
            api_key._secret = secrets.radarrApiKey.path;
            quality_definition.type = "movie";
            quality_profiles = [
              {
                trash_id = "d1d67249d3890e49bc12e275d989a7e9"; # HD Bluray + WEB
                reset_unmatched_scores.enabled = true;
              }
            ];
            custom_format_groups.add = [
              { trash_id = "f8bf8eab4617f12dfdbd16303d8da245"; } # [Optional] Golden Rule HD
              { trash_id = "a3ac6af01d78e4f21fcb75f601ac96df"; } # [Unwanted] Unwanted Formats
            ];
          };

          sonarr.web-1080p = {
            base_url = "http://127.0.0.1:${toString config.services.sonarr.settings.server.port}";
            api_key._secret = secrets.sonarrApiKey.path;
            quality_definition.type = "series";
            quality_profiles = [
              {
                trash_id = "72dae194fc92bf828f32cde7744e51a1"; # WEB-1080p
                reset_unmatched_scores.enabled = true;
              }
            ];
            custom_format_groups.add = [
              { trash_id = "158188097a58d7687dee647e04af0da3"; } # [Optional] Golden Rule HD
              { trash_id = "74aff4168620ed49dcc67e92b2c2a5b4"; } # [Optional] Language Profiles
              { trash_id = "85fae4a2294965b75710ef2989c850eb"; } # [Streaming Services] HD/UHD boost
              { trash_id = "59c3af66780d08332fdc64e68297098f"; } # [Unwanted] Unwanted Formats
            ];
          };
        };
      };

      systemd.services.recyclarr = {
        wants = [
          "radarr.service"
          "sonarr.service"
        ];
        after = [
          "radarr.service"
          "sonarr.service"
        ];
      };
    };
}
