{
  flake.nixosModules.mediaBazarr =
    { config, ... }:
    {
      services.bazarr = {
        enable = true;
        inherit (config.preferences.media) group;
      };

      systemd.services.bazarr = {
        # Subtitles live next to the media: stop with the drive.
        requires = [ "media-storage.service" ];
        after = [ "media-storage.service" ];
        serviceConfig.UMask = "0002";
      };

      networking.firewall.interfaces.wg0.allowedTCPPorts = [
        config.services.bazarr.settings.general.port
      ];
    };
}
