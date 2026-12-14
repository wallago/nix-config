{ self, ... }: {
  flake.homeModules.zenPinsDev =
    {
      mkGroup,
      ...
    }:
    let
      pins =
        mkGroup {
          name = "Nix Tools";
          container = 2;
          position = 200;
        } self.lib.zen.sites.dev.nix
        // mkGroup {
          name = "Rust Tools";
          container = 2;
          position = 300;
        } self.lib.zen.sites.dev.rust
        // mkGroup {
          name = "Tools";
          container = 2;
          position = 500;
        } self.lib.zen.sites.dev.tools
        // mkGroup {
          name = "Self";
          container = 2;
          position = 600;
        } self.lib.zen.sites.dev.self
        // mkGroup {
          name = "Lib";
          container = 2;
          position = 700;
        } self.lib.zen.sites.dev.lib
        // mkGroup {
          name = "AI Tools";
          container = 2;
          position = 400;
        } self.lib.zen.sites.dev.ai;
    in
    {
      programs.zen-browser.profiles = {
        secondary = {
          pinsForce = true; # Delete pins not declared here
          spaces."Dev".pins = pins;
        };
      };
    };
}
