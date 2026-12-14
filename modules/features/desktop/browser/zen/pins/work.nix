{ self, ... }: {
  flake.homeModules.zenPinsWork =
    { mkPins, ... }:
    let
      pins = mkPins {
        container = 3;
      } self.lib.zen.sites.work;
    in
    {
      programs.zen-browser.profiles = {
        default = {
          pinsForce = true; # Delete pins not declared here
          spaces."Work".pins = pins;
        };
      };
    };
}
