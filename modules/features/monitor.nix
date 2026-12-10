{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.monitor =
    { lib, config, ... }:
    {
      imports = [ inputs.monitor.nixosModules.default ];
      services.monitor = {
        enable = true;
        settings = {
          server = {
            address = "0.0.0.0";
            port = 5506;
          };
          wireguard = {
            interface = "wg0";
            peers = lib.mapAttrs (_: host: host.publicKey) (
              removeAttrs self.lib.wireguard.wg0.hosts [ "coral" ]
            );
          };
          supabase = {
            url = "https://kphqqjsdrjmjnpkhjoih.supabase.co";
            key_file = config.sops.secrets.supabaseMonitorSecretKey.path;
          };
        };
        firewallInterfaces = [ "wg0" ];
      };
    };
}
