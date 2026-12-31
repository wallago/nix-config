{
  flake.nixosModules.secretsMedia = {
    sops.secrets = {
      radarrApiKey = { };
      sonarrApiKey = { };
    };
  };
}
