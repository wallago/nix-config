{ self, ... }:
{
  flake.nixosModules.preferencesBackupKrill = {
    imports = [
      self.nixosModules.backupOptions
      self.nixosModules.resticClient
      self.nixosModules.resticServer
    ];
    # Media app state comes from nixosModules.media.
    preferences.backup = {
      target = "coral";
      clients = [
        "coral"
        "sponge"
      ];
    };
  };
}
