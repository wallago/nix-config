{
  flake.homeModules.zenSpaces =
    { config, ... }:
    let
      # Space ids are derived from the attribute name: look them up, don't copy.
      spaceId = profile: space: config.programs.zen-browser.profiles.${profile}.spaces.${space}.id;
      mkTheme = r: g: b: {
        type = "gradient";
        colors = [
          {
            red = r;
            green = g;
            blue = b;
            algorithm = "floating";
            type = "explicit-lightness";
            lightness = 50;
          }
        ];
        opacity = 0.8;
        texture = 0.5;
      };
    in
    {
      programs.zen-browser.profiles = {
        default = {
          spacesForce = true; # Delete spaces not declared here
          spaceRouting = {
            defaultExternalRoute = spaceId "default" "Work"; # external opens with no match
            routes."teams" = {
              reference = "teams.cloud.microsoft";
              openIn = spaceId "default" "Work";
            };
            routes."twitch" = {
              reference = "twitch.tv";
              openIn = spaceId "default" "Entertainment";
            };
          };
          spaces = {
            "Entertainment" = {
              position = 1000;
              icon = "📹";
              container = 1;
              theme = mkTheme 120 200 150;
            };
            "Work" = {
              position = 3000;
              icon = "💼";
              container = 3;
              theme = mkTheme 100 150 200;
            };
            "Shopping" = {
              position = 4000;
              icon = "💸";
              container = 4;
              theme = mkTheme 220 180 90;
            };
            "Social" = {
              position = 5000;
              icon = "👥";
              container = 5;
              theme = mkTheme 220 180 200;
            };
          };
        };
        secondary = {
          spacesForce = true; # Delete spaces not declared here
          spaceRouting.defaultExternalRoute = spaceId "secondary" "Dev"; # external opens with no match
          spaces = {
            "Dev" = {
              position = 2000;
              icon = "💻";
              container = 2;
              theme = mkTheme 160 120 210;
            };
          };
        };
      };
    };
}
