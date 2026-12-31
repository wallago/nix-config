{ self, ... }:
{
  flake.nixosModules.preferencesBackupSquid = {
    imports = [
      self.nixosModules.backupOptions
      self.nixosModules.resticClient
      self.nixosModules.homeBackup
    ];
    preferences.backup.target = "coral";
  };
}
