{ inputs, self, ... }:
{
  flake.nixosConfigurations.krill = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      hostName = "krill";
      inherit self;
    };
    modules = [
      self.nixosModules.configKrill
      self.nixosModules.hardwareKrill
      self.nixosModules.monitorAgent

      self.nixosModules.preferencesMonitorKrill
      self.nixosModules.preferencesNtfyKrill
    ];
  };

  flake.nixosModules.configKrill =
    { config, pkgs, ... }:
    let
      userName = config.preferences.user.name;
    in
    {
      imports = [
        self.nixosModules.general
        self.nixosModules.personal

        self.nixosModules.userWallago
        self.nixosModules.secretsKrill

        self.nixosModules.intel
        self.nixosModules.wireguardClient
        self.nixosModules.githubRunners
        self.nixosModules.syncthing
        self.nixosModules.todo
        self.nixosModules.mind
        self.nixosModules.ntfy
        self.nixosModules.secretsNtfyTodo
        self.nixosModules.dofus

        self.nixosModules.disko
        self.diskoConfigurations.hostKrill
        self.diskoConfigurations.hostKrillData

        self.nixosModules.mediaStorage
        self.nixosModules.mediaJellyfin
        self.nixosModules.mediaSeerr
        self.nixosModules.mediaQbittorrent
        self.nixosModules.mediaProwlarr
        self.nixosModules.mediaRadarr
        self.nixosModules.mediaSonarr
        self.nixosModules.mediaBazarr
      ];
      # Headless Dofus test: virtual X screen, window manager, screenshots, clicks
      environment.systemPackages = with pkgs; [
        xvfb
        openbox
        xrandr
        mesa-demos # glxinfo
        imagemagick # import -window root
        xdotool
      ];
      preferences.user.name = "wallago";
      home-manager.users.${userName} = {
        imports = [
          self.homeModules.general
          self.homeModules.personal
        ];
        preferences.user.name = userName;
      };
    };
}
