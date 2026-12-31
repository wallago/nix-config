{
  flake.nixosModules.mediaSonarr =
    { config, lib, ... }:
    let
      cfg = config.services.sonarr;
    in
    {
      services.sonarr = {
        enable = true;
        inherit (config.preferences.media) group;
        # wg0 peers count as local: no login from them, like the other UIs.
        settings.auth = {
          method = "Forms";
          required = "DisabledForLocalAddresses";
        };
      };

      systemd.services.sonarr = {
        # Stop with the media drive instead of importing to the NVMe.
        requires = [ "media-storage.service" ];
        after = [ "media-storage.service" ];
        # Group-writable imports, so the other media apps can manage them.
        # The upstream module sets 0022.
        serviceConfig.UMask = lib.mkForce "0002";
      };

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ cfg.settings.server.port ];
    };
}
