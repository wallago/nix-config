{
  flake.homeModules.starship =
    { pkgs, ... }:
    {
      programs.starship = {
        enable = true;
        enableFishIntegration = true;
        extraPackages = [ pkgs.jj-starship ];

        settings = {
          format = "$directory$git_commit$custom$line_break$all$line_break$character";
          git_branch.disabled = true;
          git_status.disabled = true;
          custom.jj = {
            when = "jj-starship detect";
            shell = [ "jj-starship" ];
            format = "$output ";
          };
          # Most recent tag reachable from HEAD; git_commit only shows a tag when HEAD is on it.
          custom.last_tag = {
            when = "git describe --tags --abbrev=0 >/dev/null 2>&1";
            command = "git describe --tags --abbrev=0 2>/dev/null";
            symbol = " ";
            style = "bold yellow";
            format = "[$symbol$output]($style) ";
          };
        };
      };

    };
}
