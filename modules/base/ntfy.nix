{
  flake.nixosModules.ntfyOptions =
    { lib, ... }:
    {
      options.preferences.ntfy = {
        url = lib.mkOption {
          type = lib.types.str;
          description = "ntfy server the desktop subscribes to.";
        };
        port = lib.mkOption {
          type = lib.types.port;
          description = "Server port";
        };
      };
    };
}
