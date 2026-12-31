{
  flake.nixosModules = {
    secretsNtfy.sops.secrets = {
      ntfyWallagoHash = { };
      ntfyMonitorHash = { };
      ntfyMonitorToken = { };
      ntfyTodoHash = { };
      ntfyTodoToken = { };
      ntfySkimmerHash = { };
      ntfySkimmerToken = { };
      ntfyMediaHash = { };
      ntfyMediaToken = { };
    };

    secretsNtfyMonitor.sops.secrets.ntfyMonitorToken = { };

    secretsNtfySkimmer.sops.secrets.ntfySkimmerToken = { };
  };
}
