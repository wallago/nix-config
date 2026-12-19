{ inputs, ... }:
{
  flake.nixosModules.hdv = {
    imports = [ inputs.hdv.nixosModules.default ];

    programs.hdv = {
      sniffer = true;
      scan = true;
      session = true;
      deals.enable = true;
    };
  };

  flake.homeModules.hdv =
    { osConfig, ... }:
    {
      imports = [ inputs.hdv.homeModules.default ];

      programs.hdv.sniffer.settings.supabase = {
        url = "https://kphqqjsdrjmjnpkhjoih.supabase.co";
        key_file = osConfig.sops.secrets.supabaseHdvSecretKey.path;
      };

      # Batches waiting for Supabase (pending.jsonl) survive a reboot.
      home.persistence."/persist/".directories = [ ".local/share/sniffer" ];
    };
}
