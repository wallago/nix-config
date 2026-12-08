{
  flake.nixosModules.secretsTodoServer = { config, ... }: {
    sops.secrets = {
      todoToken = {
        owner = config.preferences.user.name;
      };
      todoReadToken = { };
    };
  };
  flake.nixosModules.secretsTodoTui = {
    sops.secrets = {
      todoToken = { };
    };
  };
}
