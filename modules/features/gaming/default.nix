{ self, ... }:
{
  flake.nixosModules.gaming = {
    imports = [
      self.nixosModules.gamemode
      self.nixosModules.steam
      self.nixosModules.dofus
      self.nixosModules.hdv
    ];
  };

  flake.homeModules.gaming =
    { pkgs, ... }:
    {
      imports = [
        self.homeModules.mangohud
        self.homeModules.dofus
        self.homeModules.hdv
      ];

      home.packages = [
        pkgs.protontricks
      ];
    };
}
