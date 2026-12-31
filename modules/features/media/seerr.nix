{
  flake.nixosModules.mediaSeerr =
    { config, ... }:
    {
      services.seerr.enable = true;

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ config.services.seerr.port ];
    };
}
