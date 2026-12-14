{
  flake.nixosModules.monitorOptions =
    { lib, ... }:
    {
      options.preferences.monitor = {
        url = lib.mkOption {
          type = lib.types.str;
          default = "http://127.0.0.1";
          description = "Monitor server the agent sends this host's resources to.";
        };
      };
    };

}
