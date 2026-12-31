{
  flake.nixosModules.mediaOptions =
    { lib, ... }:
    {
      options.preferences.media = {
        root = lib.mkOption {
          type = lib.types.str;
          default = "/data";
          description = "Mount point holding downloads and the media library.";
        };
        group = lib.mkOption {
          type = lib.types.str;
          default = "media";
          description = "Group shared by every media service.";
        };
      };
    };
}
