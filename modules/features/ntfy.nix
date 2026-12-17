{ self, ... }: {

  flake.nixosModules.ntfy =
    { config, ... }:
    let
      prefs = config.preferences.ntfy;
    in
    {
      imports = [
        self.nixosModules.ntfyOptions
      ];

      services.ntfy-sh = {
        enable = true;
        settings = {
          base-url = prefs.url;
          listen-http = "0.0.0.0:${toString prefs.port}";
          behind-proxy = true;
          auth-default-access = "deny-all";
        };
      };

      networking.firewall.interfaces.wg0.allowedTCPPorts = [ prefs.port ];
    };
}
