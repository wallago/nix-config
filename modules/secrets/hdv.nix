{
  flake.nixosModules.secretsHdv = { config, ... }: {
    sops.secrets = {
      supabaseSecretKey = {
        owner = config.preferences.user.name;
      };
    };
  };
}
