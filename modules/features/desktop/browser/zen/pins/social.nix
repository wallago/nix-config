{ self, ... }: {
  flake.homeModules.zenPinsSocial =
    {
      mkPins,
      ...
    }:
    let
      pins = mkPins {
        container = 5;
      } self.lib.zen.sites.social;
    in
    {
      programs.zen-browser.profiles = {
        default = {
          pinsForce = true; # Delete pins not declared here
          spaces."Social".pins = pins;
        };
      };
    };
}
