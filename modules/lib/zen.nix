{
  flake.lib.zen.sites = {
    work = [
      {
        name = "Teams";
        url = "https://teams.cloud.microsoft/";
      }
      {
        name = "GH";
        url = "http://192.168.5.16/ghci/index.php/Authentification";
      }
      {
        name = "Google Doc";
        url = "https://docs.google.com/document/d/1b8iTKnk9vJ2XjeNQwDScE9vk9-LYLUUlc8tWWTYrvDA/edit?pli=1&tab=t.0";
      }
    ];
    shopping = [
      {
        name = "Amazon";
        url = "https://www.amazon.fr/-/en/ref=nav_logo";
      }
      {
        name = "Aliexpress";
        url = "https://fr.aliexpress.com/?spm=a2g0o.cart.logo.1.3093378dWtSaQe";
      }
      {
        name = "Leboncoin";
        url = "https://www.leboncoin.fr/";
      }
    ];
    entertainment = {
      media = [
        {
          name = "Twitch";
          url = "https://twitch.com";
        }
        {
          name = "Youtube";
          url = "https://youtube.com";
        }
        {
          name = "Canal";
          url = "https://www.canalplus.com/";
        }
        {
          name = "Deezer";
          url = "https://www.deezer.com/";
        }
      ];
      dofus = [
        {
          name = "DofusDB";
          url = "https://dofusdb.fr/fr/";
        }
        {
          name = "Ganymede";
          url = "https://ganymede-app.com/tree";
        }
        {
          name = "Dofocus";
          url = "https://dofocus.fr/forgemagie/";
        }
        {
          name = "Huzounet";
          url = "https://huzounet.fr/equipments";
        }
        {
          name = "Tougli";
          url = "https://tougli.barbofus.com/";
        }
      ];
    };
    social = [
      {
        name = "Reddit";
        url = "https://reddit.com";
      }
      {
        name = "Whatsapp";
        url = "https://web.whatsapp.com/";
      }
      {
        name = "Jinka";
        url = "https://www.jinka.fr/";
      }
    ];
    dev = {
      nix = [
        {
          name = "My NixOS";
          url = "https://mynixos.com/";
        }
        {
          name = "NixOS Packages";
          url = "https://search.nixos.org/packages";
        }
        {
          name = "NixOS Options";
          url = "https://search.nixos.org/options";
        }
      ];
      rust = [
        {
          name = "Crates";
          url = "https://crates.io/";
        }
        {
          name = "Cheats";
          url = "https://cheats.rs/";
        }
      ];
      ai = [
        {
          name = "Claude";
          url = "https://claude.ai/new";
        }
        {
          name = "Claude Console";
          url = "https://platform.claude.com/dashboard";
        }
        {
          name = "Chatgpt";
          url = "https://chatgpt.com/";
        }
      ];
      tools = [
        {
          name = "GitHub";
          url = "https://github.com";
        }
        {
          name = "Cloudflare";
          url = "https://dash.cloudflare.com/bfdb3ee6d1ba5f748e3d64cee32abf50/wallago.xyz/ssl-tls/origin/origin-certificates";
        }
        {
          name = "Codecov";
          url = "https://app.codecov.io/gh/wallago";
        }
        {
          name = "Feed Burnner";
          url = "https://feedburner.google.com/";
        }
        {
          name = "Supabase";
          url = "https://supabase.com/dashboard";
        }
      ];
      self = [
        {
          name = "RSS (miniflux)";
          url = "https://rss.wallago.xyz";
        }
        {
          name = "Sync (syncthing)";
          url = "https://sync.wallago.xyz";
        }
        {
          name = "Jellyfin";
          url = "http://10.100.0.5:8096"; # krill, over wg0
        }
        {
          name = "Seerr";
          url = "http://10.100.0.5:5055"; # krill, over wg0
        }
        {
          name = "Radarr";
          url = "http://10.100.0.5:7878"; # krill, over wg0
        }
        {
          name = "Sonarr";
          url = "http://10.100.0.5:8989"; # krill, over wg0
        }
        {
          name = "Prowlarr";
          url = "http://10.100.0.5:9696"; # krill, over wg0
        }
        {
          name = "Bazarr";
          url = "http://10.100.0.5:6767"; # krill, over wg0
        }
        {
          name = "qBittorrent";
          url = "http://10.100.0.5:8080"; # krill, over wg0
        }
        {
          name = "Cleanuparr";
          url = "http://10.100.0.5:11011"; # krill, over wg0
        }
      ];
      lib = [
        {
          name = "Emoji";
          url = "https://emojipedia.org/";
        }
      ];
    };
  };
}
