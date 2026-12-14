{ self, ... }: {
  flake.homeModules.zenPinsEntertainment =
    {
      mkGroup,
      ...
    }:
    let
      pins =
        mkGroup {
          name = "Media";
          container = 1;
          position = 100;
        } self.lib.zen.sites.entertainment.media
        // mkGroup {
          name = "Dofus";
          container = 1;
          position = 200;
        } self.lib.zen.sites.entertainment.dofus;
    in
    {
      programs.zen-browser.profiles = {
        default = {
          pinsForce = true; # Delete pins not declared here
          spaces."Entertainment".pins = pins;
        };
      };
    };
}
