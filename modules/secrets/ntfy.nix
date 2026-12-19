{
  flake.nixosModules.secretsNtfy = {
    sops.secrets.ntfyWallagoHash = { };
    sops.secrets.ntfyMonitorHash = { };
    sops.secrets.ntfyMonitorToken = { };
  };

  flake.nixosModules.secretsNtfyMonitor = {
    sops.secrets.ntfyMonitorToken = { };
  };
}
