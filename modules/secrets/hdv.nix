{
  flake.nixosModules.secretsHdv = { config, ... }: {
    sops.secrets = {
      supabaseHdvSecretKey = {
        owner = config.preferences.user.name;
      };
    };
  };
}
