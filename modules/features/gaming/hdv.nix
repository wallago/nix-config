# HDV price tracker: `sniffer -v` while playing (no sudo), "HDV deals" in the
# app launcher to read the results.
# Setup: add `supabase-secret-key` (Supabase > Project settings > API keys,
# the secret one) to the host's sops file.
{ inputs, ... }:
{
  flake.nixosModules.hdv =
    { config, ... }:
    {
      imports = [ inputs.hdv.nixosModules.default ];

      programs.hdv = {
        sniffer.enable = true;
        deals.enable = true;
      };

      # The sniffer runs as you, so the key has to be yours to read.
      sops.secrets."supabase-secret-key".owner = config.preferences.user.name;
    };

  flake.homeModules.hdv =
    { osConfig, ... }:
    {
      imports = [ inputs.hdv.homeModules.default ];

      programs.hdv.sniffer.settings.supabase = {
        url = "https://kphqqjsdrjmjnpkhjoih.supabase.co";
        key_file = osConfig.sops.secrets."supabase-secret-key".path;
      };

      # Batches waiting for Supabase (pending.jsonl) survive a reboot.
      home.persistence."/persist/".directories = [ ".local/share/sniffer" ];
    };
}
