{ self, ... }: {
  flake.nixosModules.secretsKrill = {
    imports = [
      self.nixosModules.secretsWireguardClient
      self.nixosModules.secretsUser
      self.nixosModules.secretsSyncthing
      self.nixosModules.secretsTodoServer
      self.nixosModules.secretsMindServer
      self.nixosModules.secretsMonitorAgent
      self.nixosModules.secretsNtfy
      self.nixosModules.secretsNtfyTodo
      self.nixosModules.secretsProton
    ];

    sops = {
      secrets = {
        gh-runner-nix-config-1 = { };
        gh-runner-nix-config-2 = { };
        gh-runner-bp-to-bagels-csv = { };
      };
    };
  };
}
