{ self, ... }: {
  flake.nixosModules.secretsSponge = {
    imports = [
      self.nixosModules.secretsWireguardClient
      self.nixosModules.secretsUser
      self.nixosModules.secretsSyncthing
      self.nixosModules.secretsTodoTui
      self.nixosModules.secretsHdv
    ];
  };
}
