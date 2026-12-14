{
  flake.nixosModules.preferencesMonitorCuttlefish = {
    preferences.monitor = {
      url = "https://monitor.wallago.xyz";
    };
  };
}
