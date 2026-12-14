{ self, ... }: {
  flake.homeModules.zenPinsShopping =
    { mkPins, ... }:
    let
      pins = mkPins {
        container = 4;
      } self.lib.zen.sites.shopping;
    in
    {
      programs.zen-browser.profiles = {
        default = {
          pinsForce = true; # Delete pins not declared here
          spaces."Shopping".pins = pins;
        };
      };
    };
}
