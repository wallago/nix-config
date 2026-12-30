{
  flake.nixosModules.mediaProwlarr =
    { config, ... }:
    {
      services.prowlarr = {
        enable = true;
        # wg0 peers count as local: no login from them, like the other UIs.
        settings.auth = {
          method = "Forms";
          required = "DisabledForLocalAddresses";
        };
      };

      networking.firewall.interfaces.wg0.allowedTCPPorts = [
        config.services.prowlarr.settings.server.port
      ];
    };
}
