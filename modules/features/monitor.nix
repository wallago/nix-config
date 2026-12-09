{
  inputs,
  ...
}:
{
  flake.nixosModules.monitor = {
    imports = [ inputs.monitor.nixosModules.default ];
    services.monitor = {
      enable = true;
      settings = {
        server = {
          address = "0.0.0.0";
          port = 5506;
        };
        wireguard.interface = "wg0";
      };
      firewallInterfaces = [ "wg0" ];
    };
  };
}
