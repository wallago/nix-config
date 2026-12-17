{
  flake.nixosModules.secretsMonitor = {
    sops.secrets.supabaseMonitorSecretKey = { };
    sops.secrets.ntfyMonitorToken = { };
  };
  flake.nixosModules.secretsMonitorAgent = {
    sops.secrets.monitorAgentSecretKey = { };
  };
}
