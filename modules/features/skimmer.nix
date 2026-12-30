{ inputs, self, ... }:
{
  flake.nixosModules.skimmer =
    { config, ... }:
    let
      prefs = config.preferences.skimmer;
      sops = config.sops.secrets;
      reader = ''
        Software architect and Rust developer. Builds CLIs and TUIs, edits in Neovim,
        runs NixOS with flakes everywhere, self-hosts own infrastructure.
        Already knows the basics — no explainers, no "what is X" framing. Lead with
        what actually changed and whether it's worth acting on.
        Prefers primary sources and technical depth over commentary. Wants the
        tradeoff, not the pitch.
        Skip: funding rounds, crypto, beginner tutorials, language wars, release
        notes with nothing behind them, AI model launch PR.
      '';

      # `feeds` match part of a Miniflux feed title, case-sensitive.
      # No Reddit: its feeds stopped updating through the proxy.
      # `interval` is only how far the very first run looks back: after that,
      # every topic runs daily and reads what came in since its last briefing.
      # Web search costs $0.01 a search, up to `max_searches` (3) per run.
      topic = {
        rust = {
          question = "What's going on interesting in the Rust world the past day?";
          feeds = [
            "This Week in Rust"
            "Lobsters Rust"
            "Rust Blog"
            "Inside Rust Blog"
          ];
          interval = "24h";
          context = ''
            Async internals, TUI/CLI crates, build tooling, compiler work, lib, framework (anything interesting as developer).
            Flag crates stable enough to actually depend on, and say plainly when something is a weekend project.
            Breaking changes and MSRV bumps matter.
            New documentations or interesting discussions.
          '';
        };

        nix = {
          question = "What's new or noteworthy in the Nix/NixOS ecosystem the past day?";
          feeds = [
            "NixOS Discourse"
            "Lobsters Nix"
            "NixOS Weekly"
            "Determinate Systems blog"
          ];
          interval = "24h";
          web_search = true;
          max_searches = 2;
          allowed_sites = [
            "discourse.nixos.org"
            "nixos.org"
            "github.com"
            "determinate.systems"
            "lobste.rs"
          ];
          context = ''
            Flakes, module system and packaging changes that affect a personal NixOS config.
            Flag anything breaking on unstable.
            New tools to improve project environments or configs.
            Determinate Systems posts: keep what changes Nix itself or upstream behaviour; one line for FlakeHub/product announcements.
            Skip 'I rebuilt my config' posts unless the technique is new.
          '';
        };

        neovim = {
          question = "Any new Neovim releases, plugins or config tricks worth knowing from the past day?";
          feeds = [
            "Neovim News"
            "Lobsters Vim"
            "Release notes from neovim"
            "This Week in Neovim"
          ];
          interval = "24h";
          web_search = true;
          max_searches = 2;
          allowed_sites = [
            "neovim.io"
            "github.com"
            "dotfyle.com"
            "lobste.rs"
          ];
          context = ''
            Core releases and LSP/treesitter changes first, then plugins that replace something already in a config.
            New tools / plugins worth to look at.
            Skip dotfile showcases and colorscheme posts.
          '';
        };

        terminal = {
          question = "What new CLI/TUI tools or terminal workflows came up the past day?";
          feeds = [
            "Lobsters Show"
            "Show HN"
          ];
          interval = "24h";
          # Few feeds cover new terminal tools: search where they get announced.
          web_search = true;
          max_searches = 3;
          allowed_sites = [
            "github.com"
            "terminaltrove.com"
            "lobste.rs"
            "news.ycombinator.com"
            "ratatui.rs"
          ];
          context = ''
            Keep a tool only if it beats an established one at something concrete; name what it replaces
            (fzf, ripgrep, lazygit, btop, yazi, zellij…) and what it does better.
            For each: language, maturity (daily-driver or weekend project), and whether it's packaged in nixpkgs.
            Rust and ratatui projects are welcome, but note when a TUI is just a skin over an existing CLI.
            Workflow posts count only if they show a technique worth stealing, not a dotfiles tour.
            Skip screenshot-only posts, theme/prompt showcases, "which terminal should I use" threads, and AI chat wrappers.
            If nothing clears the bar, say so in one line.
          '';
        };

        github = {
          question = "Which trending GitHub repositories from the past week are worth a closer look?";
          feeds = [ "Github Trend" ];
          interval = "7d";
          context = ''
            For each pick: what it does in one line, the language, and whether it's production-grade,
            a promising early project, or a demo riding a hype wave.
            Say what existing tool it competes with or replaces.
            Favour Rust, CLI/TUI, Nix, self-hosting, dev tooling and infrastructure.
            Skip awesome-lists, course/interview-prep repos, prompt collections and thin AI wrappers.
          '';
        };

        linux = {
          question = "What happened in the Linux kernel, distros and desktop stack the past day?";
          feeds = [
            "LWN"
            "Phoronix"
          ];
          interval = "24h";
          context = ''
            Kernel and filesystem work first, then distro changes that reach NixOS.
            Anything to be worth to be aware.
            Phoronix benchmark churn and desktop drama are low priority unless something real landed.
          '';
        };

        selfhosted = {
          question = "What's interesting in self-hosting the past week?";
          feeds = [ "selfh.st" ];
          interval = "7d";
          # selfh.st is a weekly digest: search for what lands in between.
          web_search = true;
          max_searches = 2;
          context = ''
            Self-hosting and homelab new tools or update worth to be aware.
          '';
        };

        devops = {
          question = "What's new in DevOps tooling, deployment, observability and CI the past week?";
          feeds = [ "Lobsters DevOps" ];
          interval = "7d";
          web_search = true;
          max_searches = 2;
          context = ''
            DevOps new tools or update worth to be aware.
            Interesting about deployment, observability, CI.
          '';
        };

        infra = {
          question = "What's interesting in infrastructure the past week?";
          feeds = [ "Cloudflare Blog" ];
          interval = "7d";
          # One feed only: let a search fill the gaps.
          web_search = true;
          max_searches = 2;
        };

        security = {
          question = "What notable vulnerabilities, breaches or security research came out the past week?";
          feeds = [
            "Schneier on Security"
            "Krebs on Security"
            "Port Swigger"
            "Project Zero"
          ];
          interval = "7d";
          # Catches advisories for the stack you run before the blogs do.
          web_search = true;
          max_searches = 2;
          context = ''
            Lead with anything touching the stack actually run: Linux, Rust crates, self-hosted services behind a reverse proxy, Cloudflare.
            For each, say whether action is needed. Research is interesting for the technique, not the CVE count.
            Skip enterprise and compliance news.
          '';
        };

        blogs = {
          question = "Which in-depth programming or hardware articles from the past week are worth reading?";
          feeds = [
            "Drew DeVault"
            "Julia Evans"
            "Bunnie's blog"
            "Tweag - Engineering blog"
            "Faster than lime"
          ];
          interval = "7d";
          context = ''
            Long-form only — pick the few worth 20 minutes and say why for each.
            Depth over topicality; an older idea explained well beats a news post.
            Hardware and low-level work welcome.
            Tweag posts: favour Nix, build systems and Rust; one line for Haskell or client-case-study posts.
          '';
        };

        programming = {
          question = "What were the most discussed programming and tech stories the past day?";
          feeds = [
            "Hacker News"
            "Lobsters Front Page"
          ];
          interval = "24h";
          context = ''
            Rank by technical substance, not vote count.
            Prefer engineering writeups, postmortems, language/compiler design and infrastructure stories.
            Skip anything already covered by a more specific topic (Rust, Nix, Neovim, Linux, AI, security).
            Skip career advice, hiring threads, "is X dead" debates and language wars.
            If nothing clears the bar, say so in one line.
          '';
        };

        ai = {
          question = "What happened in AI tooling since the last briefing?";
          feeds = [
            "Hugging Face - Blog"
            "Import AI"
            "Simon Willison's Weblog"
            "Interconnects AI"
            "Ahead of AI"
          ];
          interval = "24h";
          context = ''
            Only what changes how software actually gets built: coding agents, local model tooling,
            inference on own hardware, API and pricing changes with real impact.
            For release feeds, list only user-facing changes and anything breaking.
            Benchmark claims and model launches get one line unless something is genuinely usable now.
            Skip funding, org drama, and AGI commentary.
          '';
        };

        hardware = {
          question = "What hardware hacks and electronics projects from the past week are worth a look?";
          feeds = [ "Hackaday" ];
          interval = "7d";
          context = ''
            Pick the handful with real engineering detail: reverse engineering, firmware, RF, PCB design,
            repair/right-to-repair, clever builds with documented schematics or code.
            Skip retro-nostalgia fluff, 3D-print showcases, and posts that just link a video with no writeup.
            If nothing clears the bar, say so in one line.
          '';
        };

        videos = {
          question = "Which new tech videos from the past day are worth watching, and what does each one cover?";
          feeds = [
            "Youtube Vimjoyer"
            "Youtube DevOps Toolbox"
          ];
          interval = "24h";
          context = ''
            Say concretely what each video covers so it's clear whether it's worth the runtime.
            Both channels re-tread ground — flag when a video does.
          '';
        };

        sport = {
          question = "What happened in cycling, trail running and climbing the past week?";
          feeds = [
            "Velo News"
            "iRunFar"
            "Climbing"
          ];
          interval = "7d";
          context = ''
            One section per sport: cycling, trail/ultra, climbing. Leave a section out if nothing clears the bar.
            Cycling: major races and results only, no transfer gossip.
            Trail/ultra: race results only for major events; prefer training, gear that lasts, and European ultras.
            Climbing: hard ascents, training and technique.
            Skip listicles, sponsored gear roundups, gym-industry news and gear marketing.
          '';
        };

        bike = {
          question = "What's new in gravel and mountain biking the past week: gear, tech, races and routes?";
          feeds = [
            "Gravel Cyclist"
            "Bikerumor"
            "Singletracks"
          ];
          interval = "7d";
          # Few independent feeds cover both: search the main MTB and gravel sites too.
          web_search = true;
          max_searches = 2;
          allowed_sites = [
            "pinkbike.com"
            "bikeradar.com"
            "gravelcyclist.com"
            "bikerumor.com"
            "singletracks.com"
          ];
          context = ''
            Two sections: gravel, then mountain bike. Leave a section out if nothing clears the bar.
            Gear and tech that lasts: drivetrains, wheels and tyres, suspension, bikepacking kit; say what it replaces and whether it's worth the price.
            Races: major gravel events (Unbound, Traka, Gravel Worlds) and the MTB World Cup, results in one line each.
            Routes and bikepacking trips in Europe are welcome.
            Skip sponsored roundups, deal posts, e-bike marketing and transfer gossip.
          '';
        };

        zomboid = {
          question = "What's new in Project Zomboid the past week: dev updates, patches, and mods worth installing?";
          feeds = [ "Project Zomboid" ];
          interval = "7d";
          web_search = true;
          allowed_sites = [
            "projectzomboid.com"
            "theindiestone.com"
            "store.steampowered.com"
            "steamcommunity.com"
            "pzwiki.net"
          ];
          context = ''
            Lead with Indie Stone dev updates (Thursdoids) and build announcements: what's actually coming and roughly when.
            Patch notes: gameplay and balance changes, save-breaking changes, and anything that breaks mods; one line for pure bugfix hotfixes.
            Note which branch a change lands on (stable, unstable, legacy).
            Mods: keep only standout mods (say what they change and whether they work on the current build) and gameplay techniques worth stealing.
            Skip death stories, base screenshots, memes, "is it worth buying" threads and server ads.
            If nothing clears the bar, say so in one line.
          '';
        };

        dofus = {
          question = "What's new in Dofus the past week: updates, patch notes, events and meta changes?";
          # Ankama has no clean feed: web search is the main source here.
          feeds = [ ];
          interval = "7d";
          web_search = true;
          max_searches = 4;
          allowed_sites = [
            "dofus.com"
            "jeuxonline.info"
            "dofuspourlesnoobs.com"
          ];
          context = ''
            Lead with official Ankama news: upcoming updates, betas, and their dates.
            Patch notes: class and balance changes, new content, economy-impacting changes; one line for bugfixes.
            Note which version a change is for (Dofus 3).
            Skip memes, recruitment and server-transfer threads.
            If nothing clears the bar, say so in one line.
          '';
        };
      };
    in
    {
      imports = [
        inputs.skimmer.nixosModules.default
        self.nixosModules.skimmerOptions
      ];

      sops.secrets."anthropic-api-key" = { }; # add it to your sops file

      # verbose = 1, the 07:00 Europe/Paris schedule and the built web app are
      # the module's defaults, so they are not repeated here.
      services.skimmer = {
        enable = true;
        serve = true;
        inherit (prefs) firewallInterfaces;
        settings = {
          inherit reader topic;
          server = { inherit (prefs.server) address port; };
          miniflux = {
            url = "http://127.0.0.1:${toString config.preferences.miniflux.port}";
            username = "admin";
            password_file = config.sops.secrets."miniflux-admin-password".path;
          };
          ntfy = {
            url = "http://10.100.0.5:5507";
            topic = "skimmer";
            token_file = sops.ntfySkimmerToken.path;
          };
          claude = {
            model = "claude-haiku-5-5";
            api_key_file = config.sops.secrets."anthropic-api-key".path;
          };
        };
      };
    };
}
