{ self, ... }:
{
  flake.nixosModules.preferencesBackupCoral = {
    imports = [
      self.nixosModules.backupOptions
      self.nixosModules.resticClient
      self.nixosModules.resticServer
    ];
    preferences.backup = {
      target = "krill";
      clients = [
        "krill"
        "sponge"
        "squid"
      ];
      paths = [
        "/var/lib/headscale"
        "/var/lib/acme"
      ];
      # Existing tailnet connections keep working while it is stopped.
      stopUnits = [ "headscale.service" ];
    };
  };
}
