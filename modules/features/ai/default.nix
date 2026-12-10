{ inputs, ... }:
{
  flake.homeModules.ai =
    { lib, pkgs, ... }:
    let
      # One source of truth for both agents: every .md in ./rules.
      rulesDir = ./rules;
      ruleFiles = lib.attrNames (
        lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".md" name) (
          builtins.readDir rulesDir
        )
      );
    in
    {
      programs = {
        # ~/.claude/rules/*.md, loaded as user memory in every directory.
        # settings.json stays unmanaged so /model and permission answers can be saved.
        claude-code = {
          enable = true;
          package = inputs.claude-code.packages.${pkgs.stdenv.hostPlatform.system}.default;
          inherit rulesDir;
        };

        # Codex reads a single ~/.codex/AGENTS.md, so the same rules are concatenated.
        codex = {
          enable = true;
          context = lib.concatMapStringsSep "\n" (name: builtins.readFile (rulesDir + "/${name}")) ruleFiles;
        };

        fish.shellAliases = {
          chat = "env -C ~/chat claude";
          chatc = "env -C ~/chat claude -c";
          chatr = "env -C ~/chat claude -r";
        };
      };

      home.file."chat/CLAUDE.md".text = ''
        This is a general conversation space, not a code project.
        Answer conversationally and concisely. Don't scan files or run
        commands unless I ask. Web search is fine when facts may be current.
      '';
    };
}
