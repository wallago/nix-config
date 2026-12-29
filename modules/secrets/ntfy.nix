{
  flake.nixosModules.secretsNtfy = {
    sops.secrets.ntfyWallagoHash = { };
    sops.secrets.ntfyMonitorHash = { };
    sops.secrets.ntfyMonitorToken = { };
    sops.secrets.ntfyTodoHash = { };
    sops.secrets.ntfyTodoToken = { };
    sops.secrets.ntfySkimmerHash = { };
    sops.secrets.ntfySkimmerToken = { };
  };

  flake.nixosModules.secretsNtfyMonitor = {
    sops.secrets.ntfyMonitorToken = { };
  };

  flake.nixosModules.secretsNtfyTodo = {
    sops.secrets.ntfyTodoToken = { };
  };

  flake.nixosModules.secretsNtfySkimmer = {
    sops.secrets.ntfySkimmerToken = { };
  };
}
