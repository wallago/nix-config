{ inputs, self, ... }:
{
  flake.nixosModules.todo =
    { config, hostName, ... }:
    let
      cfg = config.preferences.todo;
      sops = config.sops.secrets;
      hostModule = self.nixosModules."preferencesTodo${self.lib.capitalize hostName}";
    in
    {
      imports = [
        inputs.todo.nixosModules.server
        self.nixosModules.todoOptions
        hostModule
      ];

      services.todo = {
        server = {
          enable = true;
          inherit (cfg) user group;
          inherit (cfg.server) tokenFile readTokenFile;
          settings = {
            server = { inherit (cfg.server) address port publicUrl; };
            mcp.allowedHosts = cfg.server.mcp.allowedHosts;
            ntfy = {
              url = "http://127.0.0.1:5507";
              topic = "todo";
              token_file = sops.ntfyTodoToken.path;
            };
          };
        };
        inherit (cfg) firewallInterfaces;
      };
    };

  flake.homeModules.todo =
    { config, hostName, ... }:
    let
      cfg = config.preferences.todo;
      hostModule = self.homeModules."preferencesTodo${self.lib.capitalize hostName}";
    in
    {
      imports = [
        inputs.todo.homeModules.tui
        self.homeModules.todoOptions
        hostModule
      ];

      programs.todo = {
        enable = true;
        settings = {
          inherit (cfg) server keys;
        };
      };
    };
}
