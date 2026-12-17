{
  flake.nixosModules.ntfy =
    { config, ... }:
    let
      prefs = config.preferences.skimmer;
    in
    {
      services.ntfy-sh = {
        enable = true;
        settings = {
          base-url = prefs.url;
          listen-http = "0.0.0.0:${prefs.port}";
          behind-proxy = true;
          auth-default-access = "deny-all";
        };
      };
    };
}
