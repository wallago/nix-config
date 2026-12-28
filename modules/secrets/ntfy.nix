{
  flake.nixosModules.secretsNtfy = {
    sops.secrets.ntfyWallagoHash = { };
    sops.secrets.ntfyMonitorHash = { };
    sops.secrets.ntfyMonitorToken = { };
    sops.secrets.ntfyTodoHash = { };
    sops.secrets.ntfyTodoToken = { };
  };

  flake.nixosModules.secretsNtfyMonitor = {
    sops.secrets.ntfyMonitorToken = { };
  };

  flake.nixosModules.secretsNtfyTodo = {
    sops.secrets.ntfyTodoToken = { };
  };
}
