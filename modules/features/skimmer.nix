{ inputs, self, ... }:
{
  flake.nixosModules.skimmer =
    { config, ... }:
    let
      prefs = config.preferences.skimmer;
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
      # `interval` is only how far the very first run looks back: after that,
      # every topic runs daily and reads what came in since its last briefing.
      # Web search costs $0.01 a search, up to `max_searches` (3) per run.
      topic = {
        rust = {
          question = "What's going on interesting in the Rust world the past day?";
          feeds = [
            "Lobsters Rust"
            "This Week in Rust"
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
        zomboid = {
          question = "What's new in Project Zomboid the past week: dev updates, patches, and mods worth installing?";
          feeds = [
            "Project Zomboid"
          ];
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
            Reddit: keep only standout mods (say what they change and whether they work on the current build) and gameplay techniques worth stealing.
            Skip death stories, base screenshots, memes, "is it worth buying" threads and server ads.
            If nothing clears the bar, say so in one line.
          '';
        };
        dofus = {
          question = "What's new in Dofus the past week: updates, patch notes, events and meta changes?";
          # Ankama has no clean feed: web search is the main source here.
          # Add the exact Miniflux title of r/Dofus if you subscribe to it.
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
          claude = {
            model = "claude-haiku-5-5";
            api_key_file = config.sops.secrets."anthropic-api-key".path;
          };
        };
      };
    };
}
