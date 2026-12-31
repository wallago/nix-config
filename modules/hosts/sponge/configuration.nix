{ inputs, self, ... }:
{
  flake.nixosConfigurations.sponge = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      hostName = "sponge";
      inherit self;
    };
    modules = [
      self.nixosModules.configSponge
      self.nixosModules.hardwareSponge
      self.nixosModules.preferencesBackupSponge
    ];
  };

  flake.nixosModules.configSponge =
    { config, ... }:
    let
      userName = config.preferences.user.name;
    in
    {
      imports = [
        self.nixosModules.general
        self.nixosModules.personal

        self.nixosModules.userWallago
        self.nixosModules.secretsSponge

        self.nixosModules.nvidia
        self.nixosModules.vmNix
        self.nixosModules.gaming
        self.nixosModules.desktop
        self.nixosModules.audio
        self.nixosModules.bluetooth
        self.nixosModules.developer
        self.nixosModules.productivity
        self.nixosModules.wireguardClient
        self.nixosModules.headscaleClient
        self.nixosModules.syncthing
        self.nixosModules.bootEmulatedSystems
        self.nixosModules.docker

        self.nixosModules.disko
        self.diskoConfigurations.hostSponge
      ];

      # default keyboard at login level
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      preferences.user = {
        name = "wallago";
        groups = {
          serial.enable = true;
          disk.enable = true;
        };
      };

      home-manager.users.${userName} = {
        imports = [
          self.homeModules.general
          self.homeModules.personal

          self.homeModules.ai
          self.homeModules.desktop
          self.homeModules.developer
          self.homeModules.productivity
          self.homeModules.gaming

          self.homeModules.sshWg0
          self.homeModules.sshWg1

          self.homeModules.preferencesSessionSponge
          self.homeModules.preferencesWorkspacesSponge
          self.homeModules.preferencesMonitorsSponge
        ];

        preferences.user = {
          name = userName;
          keyboard.startLayout = 0;
          keyboard.kagu.enable = true;
        };
      };
    };
}
