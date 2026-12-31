{ self, ... }: {
  flake.nixosModules.media = {
    imports = [
      self.nixosModules.storage
      self.nixosModules.jellyfin
      self.nixosModules.seerr
      self.nixosModules.qbittorrent
      self.nixosModules.prowlarr
      self.nixosModules.radarr
      self.nixosModules.sonarr
      self.nixosModules.bazarr
      self.nixosModules.recyclarr
      self.nixosModules.unpackerr
      self.nixosModules.cleanuparr
      self.nixosModules.mediaBackup
    ];
  };
}
