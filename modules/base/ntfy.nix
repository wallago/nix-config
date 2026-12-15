{
  flake.homeModules.ntfyOptions =
    { lib, ... }:
    {
      options.preferences.ntfy = {
        url = lib.mkOption {
          type = lib.types.str;
          default = "https://ntfy.wallago.xyz";
          description = "ntfy server the desktop subscribes to.";
        };
        topics = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ "alerts" ];
          description = "Topics shown as desktop notifications.";
        };
        tokenFile = lib.mkOption {
          type = lib.types.str;
          description = "Path to the file holding the ntfy access token (a sops secret).";
        };
      };
    };
}
