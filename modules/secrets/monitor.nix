{
  flake.nixosModules.secretsMonitor = {
    sops.secrets.supabaseMonitorSecretKey = { };
  };
}
