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
      self.nixosModules.preferencesBackupKrill
      self.nixosModules.monitorAgent

      self.nixosModules.preferencesMonitorKrill
      self.nixosModules.preferencesNtfyKrill
    ];
  };

  flake.nixosModules.configKrill =
    { config, ... }:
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
        self.nixosModules.remoteBuilder
        self.nixosModules.syncthing
        self.nixosModules.todo
        self.nixosModules.mind
        self.nixosModules.ntfy
        self.nixosModules.media

        self.nixosModules.disko
        self.diskoConfigurations.hostKrill
        self.diskoConfigurations.hostKrillData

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
