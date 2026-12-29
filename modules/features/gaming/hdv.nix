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

      xdg.configFile."hdv-scan/config.toml".text = ''
        # Times in milliseconds, 1 to 5000
        item_settle_ms  = 80
        chart_settle_ms = 40
        hold_ms         = 80
        refresh_ms      = 80
        scroll_wait_ms  = 80

        # Wheel notches, 1 to 24
        scroll_steps   = 8
        rewind_steps   = 12
        category_steps = 12
      '';

      # Batches waiting for Supabase (pending.jsonl) survive a reboot.
      home.persistence."/persist/".directories = [ ".local/share/sniffer" ];
    };
}
