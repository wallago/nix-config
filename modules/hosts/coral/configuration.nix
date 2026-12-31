{ inputs, self, ... }:
{
  flake.nixosConfigurations.coral = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      hostName = "coral";
      inherit self;
    };
    modules = [
      self.nixosModules.configCoral
      self.nixosModules.hardwareCoral
      self.nixosModules.preferencesBackupCoral
    ];
  };

  flake.nixosModules.configCoral =
    { config, ... }:
    let
      userName = config.preferences.user.name;
    in
    {
      imports = [
        self.nixosModules.general
        self.nixosModules.personal

        self.nixosModules.userWallago
        self.nixosModules.secretsCoral

        self.nixosModules.intel
        self.nixosModules.wireguardServer
        self.nixosModules.headscaleServer
        self.nixosModules.miniflux
        self.nixosModules.syncthing
        self.nixosModules.nginxReverseProxy
        self.nixosModules.attic
        self.nixosModules.atuinServer
        self.nixosModules.atuinClient
        self.nixosModules.skimmer
        self.nixosModules.monitor
        self.nixosModules.secretsNtfySkimmer

        self.nixosModules.preferencesMinifluxCoral
        self.nixosModules.preferencesSkimmerCoral
        self.nixosModules.preferencesMonitorCoral

        self.nixosModules.disko
        self.diskoConfigurations.hostCoral
      ];

      preferences.user.name = "wallago";
      home-manager.users.${userName} = {
        imports = [
          self.homeModules.general
          self.homeModules.personal
        ];

        preferences.user = {
          name = userName;
        };
      };
    };
}
