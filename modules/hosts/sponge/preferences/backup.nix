{ self, ... }:
{
  flake.nixosModules.preferencesBackupSponge = {
    imports = [
      self.nixosModules.backupOptions
      self.nixosModules.resticClient
      self.nixosModules.homeBackup
    ];
    preferences.backup.target = "krill";
  };
}
