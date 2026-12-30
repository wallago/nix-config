{ self, ... }:
{
  flake.nixosModules.desktop = {
    imports = [
      self.nixosModules.displayManager
      self.nixosModules.fonts
      self.nixosModules.compositor
      self.nixosModules.desktopShell
      self.nixosModules.printer
      self.nixosModules.fileExplorer
    ];
  };

  flake.homeModules.desktop =
    { pkgs, ... }:
    {
      imports = [
        self.homeModules.desktopOptions
        self.homeModules.compositor
        self.homeModules.browser
        self.homeModules.wallpaper
        self.homeModules.terminalEmulator
        self.homeModules.cheatsheet
        self.homeModules.idle
        self.homeModules.desktopShell
      ];

      home.packages = with pkgs; [
        imv
        mpv
        pavucontrol
        stremio-linux-shell
        wl-clipboard
      ];
    };
}
