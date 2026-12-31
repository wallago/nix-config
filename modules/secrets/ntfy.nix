{
  flake.nixosModules.secretsNtfy = {
    sops.secrets.ntfyWallagoHash = { };
    sops.secrets.ntfyMonitorHash = { };
    sops.secrets.ntfyMonitorToken = { };
    sops.secrets.ntfyTodoHash = { };
    sops.secrets.ntfyTodoToken = { };
    sops.secrets.ntfySkimmerHash = { };
    sops.secrets.ntfySkimmerToken = { };
    sops.secrets.ntfyMediaHash = { };
    sops.secrets.ntfyMediaToken = { };
  };

  flake.nixosModules.secretsNtfyMonitor = {
    sops.secrets.ntfyMonitorToken = { };
  };

  flake.nixosModules.secretsNtfySkimmer = {
    sops.secrets.ntfySkimmerToken = { };
  };
}
