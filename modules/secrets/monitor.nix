{
  flake.nixosModules.secretsMonitor = {
    sops.secrets.supabaseMonitorSecretKey = { };
  };
  flake.nixosModules.secretsMonitorAgent = {
    sops.secrets.monitorAgentSecretKey = { };
  };
}
