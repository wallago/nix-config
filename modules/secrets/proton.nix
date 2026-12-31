{
  flake.nixosModules.secretsProton = {
    sops.secrets = {
      protonWireguard = { };
    };
  };
}
