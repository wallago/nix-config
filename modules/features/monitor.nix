{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.monitor =
    {
      lib,
      config,
      hostName,
      ...
    }:
    let
      prefs = config.preferences.monitor;
      hostModule = self.nixosModules."preferencesMonitor${self.lib.capitalize hostName}";
    in
    {
      imports = [
        inputs.monitor.nixosModules.default
        self.nixosModules.monitorOptions
        hostModule
      ];
      services.monitor = {
        enable = true;
        readPower = true;
        settings = lib.filterAttrsRecursive (_: v: v != null) {
          inherit (prefs)
            server
            resources
            supabase
            ntfy
            ;
          services.checks = prefs.services.checks;
          wireguard = {
            interface = "wg0";
            peers = lib.mapAttrs (_: host: host.publicKey) (
              removeAttrs self.lib.wireguard.wg0.hosts [ hostName ]
            );
          };
        };
        inherit (prefs) firewallInterfaces;
      };
    };

  flake.nixosModules.monitorAgent =
    { config, lib, ... }:
    let
      prefs = config.preferences.monitor;
    in
    {
      imports = [
        inputs.monitor.nixosModules.default
        self.nixosModules.monitorOptions
      ];
      services.monitor.agent = {
        enable = true;
        inherit (prefs) url;
        tokenFile = config.sops.secrets.monitorAgentSecretKey.path;
        settings.services.checks = lib.mapAttrs (
          _: lib.filterAttrs (_: v: v != null)
        ) prefs.services.checks;
      };
    };
}
