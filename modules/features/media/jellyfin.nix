{
  flake.nixosModules.mediaJellyfin =
    { config, ... }:
    {
      services.jellyfin = {
        enable = true;
        hardwareAcceleration = {
          enable = true;
          type = "qsv";
          device = "/dev/dri/renderD128";
        };
        # Nix owns encoding.xml: dashboard changes to transcoding reset on restart.
        forceEncodingConfig = true;
        transcoding = {
          enableHardwareEncoding = true;
          # Safe on every Quick Sync chip from 7th gen on; AV1 needs 11th gen+.
          hardwareDecodingCodecs = {
            h264 = true;
            hevc = true;
            hevc10bit = true;
            vp9 = true;
          };
        };
      };

      users.users.${config.services.jellyfin.user}.extraGroups = [
        config.preferences.media.group
        "render"
      ];

      # Stop with the media drive instead of serving an empty library.
      systemd.services.jellyfin = {
        requires = [ "media-storage.service" ];
        after = [ "media-storage.service" ];
      };

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ 8096 ];
    };
}
