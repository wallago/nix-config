# Changelog

## 0.4.1 - 2026-12-18

### 🚀 Features

- *(flake)* Pin inputs with tack  by @wallago in [#102](https://github.com/wallago/nix-config/pull/102)
- *(monitor)* Add resource agent on anemone, cuttlefish and krill by @wallago
- *(zen)* Add supabase pin and derive space/pin ids by @wallago
- *(desktop)* Add stremio  by @wallago in [#91](https://github.com/wallago/nix-config/pull/91)
- *(ai)* Install claude and codex with shared global rules  by @wallago in [#97](https://github.com/wallago/nix-config/pull/97)
- *(monitor)* Setup it on coral by @wallago
- *(zen)* Keep only dev in the secondary profile  by @wallago in [#96](https://github.com/wallago/nix-config/pull/96)
- *(starship)* Show the most recent tag in the prompt  by @wallago in [#94](https://github.com/wallago/nix-config/pull/94)
- *(gaming)* Install the hdv sniffer and deals app  by @wallago in [#93](https://github.com/wallago/nix-config/pull/93)
- *(praline)* Pin praline to v0.4.1  by @wallago in [#90](https://github.com/wallago/nix-config/pull/90)
- *(gh)* Add `--free` option to `gh setup` for free-plan repos  by @wallago in [#89](https://github.com/wallago/nix-config/pull/89)
- *(gh)* Harden `gh setup` ruleset and gate merges on a `CI` check  by @wallago in [#59](https://github.com/wallago/nix-config/pull/59)
- Deploy guide, install to any address and switch-remote  by @wallago in [#86](https://github.com/wallago/nix-config/pull/86)
- *(kagu)* Focus monitors with Hyp+H and Hyp+L  by @wallago in [#85](https://github.com/wallago/nix-config/pull/85)
- *(kagu)* Follow the Hyp monitor keys and Dofus Super+4  by @wallago in [#83](https://github.com/wallago/nix-config/pull/83)
- *(headscale)* Run the external network on Headscale  by @wallago in [#74](https://github.com/wallago/nix-config/pull/74)
- Let another flake add hosts on top of these modules  by @wallago in [#77](https://github.com/wallago/nix-config/pull/77)
- *(kagu)* Follow the reworked keymap and enable it on squid  by @wallago in [#79](https://github.com/wallago/nix-config/pull/79)
- *(skimmer)* Add it to coral by @wallago
- *(desktop)* Use the Dux Greeter as the login screen  by @wallago in [#73](https://github.com/wallago/nix-config/pull/73)
- *(gaming/dofus)* Add Ganymede as an app slot on Mod+8  by @wallago in [#70](https://github.com/wallago/nix-config/pull/70)
- *(gaming/dofus)* Add a Ganymede launcher  by @wallago in [#69](https://github.com/wallago/nix-config/pull/69)
- *(gaming/dofus)* Map wheel click to ready / end turn  by @wallago in [#62](https://github.com/wallago/nix-config/pull/62)
- *(todo)* Bump new version  by @wallago in [#67](https://github.com/wallago/nix-config/pull/67)
- *(desktop)* Use the Dux Shell lock screen  by @wallago in [#66](https://github.com/wallago/nix-config/pull/66)
- *(desktop)* Lock the screen after 5 minutes idle  by @wallago in [#65](https://github.com/wallago/nix-config/pull/65)
- *(mind)* Add pulbilc url params by @wallago
- *(productivity/mind)* Add mind to krill  by @wallago in [#63](https://github.com/wallago/nix-config/pull/63)
- *(todo)* Add missing params by @wallago
- *(lib/zen)* Add new sites by @wallago
- *(dofus)* Make it work with niri by @wallago
- *(zen)* Add sites for media by @wallago
- *(lib/zen)* Add sites by @wallago
- *(cheatsheet)* Follow the Kagu keymap's mou move and game layer  by @wallago in [#56](https://github.com/wallago/nix-config/pull/56)
- *(shell)* Navigate fish vi normal mode with NEIO  by @wallago in [#55](https://github.com/wallago/nix-config/pull/55)
- Kagu keyboard cheatsheet pages and niri binds  by @wallago in [#51](https://github.com/wallago/nix-config/pull/51)
- *(niri)* Hide cursor when not using it by @wallago
- *(gaming)* Play Dofus 3 natively in a TTY Xorg session  by @wallago in [#49](https://github.com/wallago/nix-config/pull/49)
- *(cheatsheet)* Add zellij keybinds page  by @wallago in [#54](https://github.com/wallago/nix-config/pull/54)
- *(niri)* Make startup keyboard layout configurable, QWERTY on sponge  by @wallago in [#52](https://github.com/wallago/nix-config/pull/52)
- *(sponge)* Set default keybord to qwerty by @wallago

### 🐛 Bug Fixes

- *(workflows/cd)* Run the Attic push on every push to main  by @wallago in [#103](https://github.com/wallago/nix-config/pull/103)
- *(nvidia)* Switch nvtopPackages.nvidia to nvtop by @wallago
- *(hdv)* Set right arguments by @wallago
- *(niri)* Re-maximize session windows that unmaximize themselves by @wallago
- *(zen)* New behavior by @wallago
- *(gaming)* Hand zaap:// login links back to the Ankama Launcher  by @wallago in [#95](https://github.com/wallago/nix-config/pull/95)
- *(headscale)* Let the ext recipes prompt for sudo and update join notes  by @wallago in [#82](https://github.com/wallago/nix-config/pull/82)
- *(skimmer)* Drop the unused pkgs argument  by @wallago in [#80](https://github.com/wallago/nix-config/pull/80)
- *(niri)* Make Kagu's Hyp digits open slots and Hyp H/L and arrows move columns  by @wallago in [#81](https://github.com/wallago/nix-config/pull/81)
- *(skimmer)* Set right settings by @wallago
- *(gaming/dofus)* Let Ganymede receive its ganymede:// login link  by @wallago in [#76](https://github.com/wallago/nix-config/pull/76)
- *(gaming/dofus)* Match Ganymede's real app-id  by @wallago in [#72](https://github.com/wallago/nix-config/pull/72)
- *(niri)* Give slots outside com.slot. the slot window rules  by @wallago in [#71](https://github.com/wallago/nix-config/pull/71)
- Clear deprecated-option evaluation warnings  by @wallago in [#64](https://github.com/wallago/nix-config/pull/64)
- *(krill/todo)* Missing https for public url by @wallago
- *(lib/app)* Remove broken option by @wallago
- *(zen/pins)* Pins switching workspaces by @wallago
- *(zen/media)* Rename attributes by @wallago
- *(jujutsu)* Alias for pr, use bookmark if present by @wallago
- *(zellij)* Drop unbinds that cancelled the NEIO binds  by @wallago in [#53](https://github.com/wallago/nix-config/pull/53)

### 🚜 Refactor

- *(hosts)* [**breaking**] Remove cuttlefish host  by @wallago in [#98](https://github.com/wallago/nix-config/pull/98)
- *(productivity)* Remove sprout by @wallago

### 🎨 Styling

- *(niri)* Format blur.nix by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.4.0
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump inputs by @wallago
- Bump stuff by @wallago
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump lock by @wallago
- *(skimmer)* Bump stuff by @wallago
- *(headscale)* Setup secrets by @wallago
- *(flake)* Bump lock by @wallago
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump lock by @wallago
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Update by @wallago
- *(flake)* Bump mind lock by @wallago
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago


**Full Changelog**: https://github.com/wallago/nix-config/compare/v0.3.0...v0.4.1

## 0.3.0 - 2026-11-04

### 🚀 Features

- *(zen)* Adding a second profile (entertainment) by @wallago
- *(rss)* Update skimmer + miniflux by @wallago
- *(banner)* Adding project banner by @wallago
- *(jujutsu)* Add tools for diff / merge / resolve by @wallago
- *(nvidia)* Add monitoring tool by @wallago
- *(zen/pins)* Refactor sites by @wallago
- *(niri/slots)* Setup slots behavior by @wallago
- *(skimmer)* Setup it on coral by @wallago
- *(cheatsheet)* Gen cheatsheet from niri (or more) by @wallago
- *(atuin)* Add settings by @wallago
- *(atuin)* Add server and client by @wallago
- *(nginx)* Allow specific network if needed by @wallago

### 🐛 Bug Fixes

- *(cd)* Remove anemone (its specific one) by @wallago
- *(cd)* Give the right pkgs by @wallago
- *(niri/binds)* Change power menu bind by @wallago
- *(atuin)* Change some related settings tmw by @wallago
- *(kicad)* Add x11 env setup to make it work smooth by @wallago
- *(cd)* Revert change by @wallago
- *(cd)* Change attic url by @wallago

### 🚜 Refactor

- *(zen)* Change how zen is define by @wallago in [#38](https://github.com/wallago/nix-config/pull/38)
- *(cd)* Remove unused deps by @wallago
- *(nix/cache)* Update pub key by @wallago
- *(nvim/tips)* Change how often seen tips by @wallago
- *(sponge)* Change monitor frame rate by @wallago
- *(miniflux)* Change how password is handle by @wallago
- *(zen/pins)* Change arch by @wallago
- *(justfile)* Add a command to fresh install config by @wallago
- *(netrc)* Update attic token by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.3.0 by @wallago
- *(topology)* Refresh diagrams by @wallago
- Push vonpvmwwsqms  by @wallago in [#48](https://github.com/wallago/nix-config/pull/48)
- *(claude)* Update ruleset for mutation repo by @wallago
- *(cd)* Adding missing hosts by @wallago
- *(merge)* Bumps by @wallago
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(claude)* Change default mode by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(topology)* Refresh diagrams by @wallago


**Full Changelog**: https://github.com/wallago/nix-config/compare/v0.2.0...v0.3.0

## 0.2.0 - 2026-08-26

### 🚀 Features

- *(hosts/cuttlefish)* Update hardware by @wallago
- *(gh)* Add alias commands by @wallago
- *(nvim/checkmate)* Add auto done when checked by @wallago
- *(desktop)* Adding file explorer by @wallago
- *(praline)* Adding settings by @wallago
- *(developer)* Adding praline tool by @wallago
- *(jj)* Update config by @wallago
- *(nvim/blink)* Update bindings by @wallago
- *(flake)* Bump lock and add praline and rm noctalia by @wallago
- *(nvim/binds)* Change some nav binding by @wallago
- *(todo)* Adding home session as todo entry by @wallago
- *(nvim/todo)* Adding some update to checkmate and pm by @wallago
- *(gh)* Adding it by @wallago
- *(blink)* Rework mouvement by @wallago
- *(todo)* New way to manage my tasks by @wallago
- *(docker)* Adding it by @wallago
- *(ssh)* Adding a new host by @wallago
- *(niri)* Create a floating crashpad term by @wallago
- *(wireguard)* Adding new project by @wallago
- *(nvim/windows)* Add a command to toggle maximized split window by @wallago
- *(zen/pins)* Adding sites + resorting by @wallago
- *(developer/dev-apps)* Adding unity by @wallago
- *(developer)* Adding probe-rs module by @wallago
- *(nvim)* Add bindings + add actions-preview by @wallago
- *(dev-apps)* Adding rustdesk by @wallago
- *(nvim)* Add tips plugin by @wallago
- *(squid)* Add ssh alias for wg1 by @wallago

### 🐛 Bug Fixes

- *(waypipe)* Add an older ffmpeg lib by @wallago
- *(niri)* Niri haven't follow newest nixpkg by @wallago
- *(netrc)* Changing group to allow `nh` to use cache by @wallago
- *(cuttlefish)* Change hardware by @wallago
- *(attic)* Db address by @wallago

### 🚜 Refactor

- *(claude)* Change how claude is handle by @wallago
- *(overlays)* Remove unnecessary changes by @wallago
- *(eilmeldung)* Now in hm by @wallago
- *(nvim/binds)* Add custom key on visual mode too by @wallago
- *(ai/claude)* Handle claude declaratively by @wallago
- *(sponge)* Changing notes dir by @wallago
- *(nvim)* Plugins and how lua are handles by @wallago
- *(wireguard)* Change preferences settings by @wallago
- *(ssh)* Change how ssh alias are handle by @wallago
- *(wireguard)* Change how handle wg by @wallago
- *(wireguard)* Update one client by @wallago
- *(nvim)* Bindings by @wallago
- *(syncthing)* Make it less redundant and more logical by @wallago
- *(nvim)* Bindings by @wallago
- *(provision-iso)* Remove unused user password by @wallago
- *(wireguard)* Make a lib to share data between hosts by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.2.0 by @wallago
- *(flake)* Bump lock by @wallago
- *(zen)* Bump version by @wallago
- *(flake)* Bump lock by @wallago
- *(merge)* Fetch main by @wallago
- *(merge)* From wallago/dependabot/nix/flake-inputs-bd14fc9949 by @wallago in [#30](https://github.com/wallago/nix-config/pull/30)
- *(topology)* Refresh diagrams by @wallago
- *(repo)* Adding pull request template by @wallago


**Full Changelog**: https://github.com/wallago/nix-config/compare/v0.1.1...v0.2.0

## 0.1.1 - 2026-07-14

### 🚀 Features

- *(topology)* Add anemone by @wallago
- *(sponge)* Add boot emulated systems module by @wallago
- *(hosts)* Add new host named anemone by @wallago
- *(coral/wireguard)* Add a new host on wg1 by @wallago
- *(boot)* Add boot emulated systems by @wallago
- *(sponge)* Add disk and dialout groups by @wallago
- *(justfile)* Add cmd to make boot key from iso by @wallago
- *(iso)* Add provision-iso "host" by @wallago
- *(wireguard/server)* Add new host and enhance firewall by @wallago
- *(squid)* Add lanzaboote by @wallago
- *(lanzaboote)* Adding lanzaboote by @wallago
- *(claude)* Set fable 5 as default model by @wallago
- *(sponge)* Update ssh key by @wallago
- *(sponge)* Update prefs by @wallago
- *(squid)* Adding new groups to user by @wallago
- *(groups)* Adding new groups with options by @wallago
- *(sponge)* Update desktop boot routine by @wallago
- *(typos)* Remove changelog file check by @wallago
- *(boot)* Adding plymouth by @wallago
- *(zen/pins)* Add site by @wallago
- *(boot)* Add a limit of config by @wallago
- *(qylock)* Update it by @wallago
- *(lsp)* Add spell checker for text files by @wallago

### 🐛 Bug Fixes

- *(nvim/bufferline)* Change back bindings by @wallago
- *(nixos/overlays)* Remove unnecessary patch by @wallago
- *(nvim)* Try to remove bindings conflicts by @wallago
- *(nvim/lsp)* Replace ltex by harper by @wallago
- *(sponge)* Change nvme device by a fresh install by @wallago
- *(gpu/nvidia)* Stop driver to crash randomly by @wallago
- *(changelog)* Corrected grammatical issues by @wallago

### 🚜 Refactor

- *(anemone)* Statix fix by @wallago
- *(secrets)* Creates modules for each secrets common setup by @wallago
- *(disko)* Make a default module by @wallago
- *(squid)* Update prefs by @wallago
- *(desktop-shell)* Remove unused module by @wallago
- *(wallago)* Removing hardcoded groups by @wallago
- *(zen)* Align with deadnix by @wallago
- *(browser)* Delete unused imports by @wallago
- *(zen)* Change how profiles are set by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.1.1 by @wallago
- *(topology)* Refresh diagrams by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(CLAUDE)* Bump rules by @wallago
- *(flake)* Bump lock by @wallago


**Full Changelog**: https://github.com/wallago/nix-config/compare/v0.1.0...v0.1.1

## 0.1.0 - 2026-06-30

### 🚀 Features

- *(topology)* Add a cmd justfile to build it and update it by @wallago

### 🐛 Bug Fixes

- *(gpu/nvidia)* Stop driver to crash randomly by @wallago

### 🚜 Refactor

- *(topology)* Changes some network params by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.1.0 by @wallago
- *(readme)* Keep it simple and clear by @wallago
- *(topology)* Refresh diagrams by @wallago


**Full Changelog**: https://github.com/wallago/nix-config/compare/v0.0.2...v0.1.0

## 0.0.2 - 2026-06-29

### 🚀 Features

- *(topology)* Enhance arch by @wallago

### 🚜 Refactor

- *(cliff)* Changes naming of cats by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.0.2 by @wallago
- *(topology)* Refresh diagrams by @wallago


**Full Changelog**: https://github.com/wallago/nix-config/compare/v0.0.1...v0.0.2

## 0.0.1 - 2026-06-29

### 🚀 Features

- *(devshell)* Adding missing tools by @wallago
- *(topology)* Init doc by @wallago
- *(topology)* Adding it by @wallago
- *(zen/pins)* Adding some sites by @wallago
- *(developer)* Adding a dev open port TCP by @wallago
- *(krill/github-runners)* Adding a new runner by @wallago
- *(productivity)* Adding util tool for bagels by @wallago
- *(workflows)* Add release cliff setup by @wallago
- *(miniflux)* Use feedburner a proxy for reddit rss by @wallago
- *(netrc)* Pass it as general to allow every hosts to access attic by @wallago
- *(devshell)* Adding deps by @wallago
- *(nvim/lsp)* Add just lsp by @wallago
- *(hosts)* Adding cuttlefish by @wallago
- *(bagels)* Adding an expense tracker by @wallago
- *(syncthing)* Add multi folders support by @wallago
- *(just)* Add and refactor stuff arround just by @wallago
- *(lsp)* Add nix map to list options and improve nixd lsp by @wallago
- *(bufferline)* Add a map to close buffer and go prev by @wallago
- *(home)* Add gnupg support for home manager by @wallago
- *(sponge)* Update session / workspaces preferences by @wallago
- Add matcha as mail client by @wallago
- *(attic)* Switch from sqlite to postgresql by @wallago
- *(syncthing)* Add squid metadata by @wallago
- *(telekasten)* Make it better by @wallago
- *(conform)* Adding formatter tools by @wallago
- *(nvim)* Bump plugins by @wallago
- *(kulala)* Adding kulala to do like postman by @wallago
- *(fish)* Adding tool to open image in term by @wallago
- *(nvim)* Adding scope to buffer/tab behavior by @wallago
- *(nvim)* Adding telekasten plugin by @wallago
- *(wireguard)* Adding worm host to wg0 by @wallago
- *(syncthing)* Add syncthing to sponge + coral + squid by @wallago
- *(fish)* Adding fzf by @wallago
- *(hosts)* Add krill + migrate gh from coral to krill by @wallago
- *(ssh)* Add auth key by @wallago
- *(sops)* Bump coral + clean up by @wallago
- *(githug-runners)* Add runner for nix-config by @wallago
- *(gh-runners)* Setup by @wallago
- *(ai/claude)* Bump config by @wallago
- *(github-runners)* Setup it and use it in CD by @wallago
- *(ssh)* Adding cuttlefish host shortcut by @wallago
- *(nvim)* Adding neorg by @wallago
- *(cuttlefish)* WIP add host by @wallago
- *(ai/claude)* Tighten agent permissions by @wallago
- *(ai/claude)* Tighten agent permissions, add devshell local settings by @wallago
- *(direnv)* Source .env via dotenv and ignore it by @wallago
- Add attic by @wallago
- Add ssh wg0 setup for squid by @wallago
- Add nginx to coral by @wallago
- Add miniflux to coral by @wallago
- Nvim theme by @wallago
- Improve nvim by @wallago
- Improve nvim setup by @wallago
- Improve nvim setup by @wallago
- Cheatsheet by @wallago
- *(developer)* Add flatpak by @wallago
- Iersnt by @wallago
- Add wireguard by @wallago
- Add steam by @wallago
- C by @wallago
- Add cheatsheet by @wallago
- Update niri by @wallago
- Add rss client by @wallago
- Add - plugins by @wallago
- Add - plugins by @wallago
- Add lualine plugins by @wallago
- Add lualine plugins by @wallago
- Add treesitter plugins by @wallago
- Add conform plugins by @wallago
- Add nvim by @wallago
- Add git + jj by @wallago
- *(bluetooth)* Add some new tools (better workflows) by @wallago
- *(hyprland)* Add new kb by @wallago
- *(nvim)* Add dadbod sql inter + dotenv by @wallago
- *(postgres)* Add vpn remote access by @wallago
- *(coral)* Add obsidian stuff to make it live sync by @wallago
- *(jj)* Add jj diffconflicts in nvim for resolve by @wallago
- *(nixos)* Add nertc by @wallago
- *(nvim)* Add resolve plugin for jj by @wallago
- *(flake)* Add nixos official cache + bump lock by @wallago
- *(coral/atticd)* Setup it by @wallago
- *(fish)* Upgrade jj prompt by @wallago
- *(peripherals)* Remove unused stuff by @wallago
- *(wallago)* Add input groups by @wallago
- *(coral/wireguard)* Add new project by @wallago
- *(eilmeldung)* Remap keybindings by @wallago
- *(coral/wireguard)* Update swr 2026 key by @wallago
- *(zellij)* Add rss tab at start by @wallago
- *(hosts/coral/wireguard)* Add new project by @wallago
- *(nvim)* Add nvim fidget plugin by @wallago
- *(nvim)* Add nvim dap plugin by @wallago
- *(nvim/remapping)* Add some key for visual by @wallago
- *(sponge)* Add anydesk by @wallago
- *(nvim)* Add kulala plugin by @wallago
- *(nvim)* Add tips plugins by @wallago
- *(nvim)* Remapping by @wallago
- *(jj)* Add diff editor with hunk by @wallago
- *(nvim/cheatsheet)* Add toml file to keep keybindings clear by @wallago
- *(nvim/which_key_nvim)* Add cheatsheet key by @wallago
- *(nvim/alpha_nvim)* Simplify it by @wallago
- *(eilmeldung)* Dump repo by @wallago
- *(nvim)* Update alpha_nvim configuration by @wallago
- *(nvim/alpha_nvim)* Add keymapings by @wallago
- *(nvim/alpha_nvim)* Add keymapings by @wallago
- *(nvim)* Add alpha nvim by @wallago
- *(home/specialisation)* Add wallpaper + mode dynamic loading by @wallago
- *(ghostty)* Update color palette by @wallago
- *(fish)* Prompt for git and jj by @wallago
- *(nvim)* Add jj as plugin by @wallago
- *(desktop)* Add portal gtk by @wallago
- *(zellij)* Add a layout monitoring and load it at first pane by @wallago
- *(shell)* Add tips by @wallago
- *(nvim)* Add extraLuaPackages + cleanup by @wallago
- *(coral/wireguard)* Add sponge to wg1 by @wallago
- *(coral)* Add allowed ssh key by @wallago
- *(cuttlefish)* Add allowed ssh key by @wallago
- *(sponge)* Add pubkey ssh and add allowed ssh key by @wallago
- *(squid)* Add pubkey ssh and add allowed ssh key by @wallago
- *(modules/nixos)* Add ssh by @wallago
- *(hyprland)* Add a new kb by @wallago
- *(sops)* Add a user age key by @wallago
- *(flake)* Add gateway in inputs by @wallago
- *(cuttlefish)* Update wireguard params by @wallago
- *(cuttlefish)* Add gateway services by @wallago
- *(wireguard)* Add an interface + clean up by @wallago
- *(wallago)* Add dialout access by @wallago
- *(sponge)* Add feat info by @wallago
- *(misc)* Update by @wallago
- *(squid)* Add wireguard client by @wallago
- *(sponge)* Add wireguard client by @wallago
- *(cuttlefish)* Add new host and remove old one by @wallago
- *(nixos)* Add wireguard client service as feat by @wallago
- *(coral)* Add wireguard service by @wallago
- *(tuna)* Add new user by @wallago
- *(miniflux)* Add miniflux + add nginx add route by @wallago
- *(eilmeldung)* Add it by @wallago
- *(minicava)* Remove it by @wallago
- Update flake by @wallago
- *(keyring)* Add keyring into default by @wallago
- *(nvim)* Fix nav by @wallago
- Add new kb by @wallago
- Add device by @wallago
- Add auto layout by @wallago
- Add monitor scaling by @wallago
- Change layout and stuffs by @wallago
- *(nvim)* Add spectre by @wallago
- *(nvim)* Add some stuffs by @wallago
- *(nvim)* Add plugin blankline by @wallago
- *(nixos/gpu)* Enhances config by @wallago
- *(home/nautilus)* Add desktop files explorer app by @wallago
- *(cli/fish)* Add logout cmd by @wallago
- *(nixos)* Add fatpak as common package by @wallago
- *(firefox)* Update it by @wallago
- *(hyprland)* Update it by @wallago
- *(home)* Add waypipe by @wallago
- *(hypridle)* Update it by @wallago
- *(hyprlock)* Update it by @wallago
- *(oama)* Update to give offline access by @wallago
- *(nixos/feat)* Add regreet (login) by @wallago
- *(home/nix)* Update gc by @wallago
- *(desktop)* Add wayosd by @wallago
- *(games)* Add gamescope for steam and heroic + cleanup by @wallago
- *(flake)* Add inputs by @wallago
- *(nixos/feat)* Add bambu studio feat by @wallago
- *(hosts/sponge)* Add bambulab studio by @wallago
- *(hosts)* Add games feat for squid and sponge by @wallago
- *(nixos/feat)* Add games feature by @wallago
- *(hosts/coral)* Finalize setup by @wallago
- *(nixos)* Add games feat by @wallago
- *(hosts/coral)* Setup reverse proxy by @wallago
- *(flake)* Add coral host by @wallago
- *(hosts)* Add coral host by @wallago
- *(jj)* Remove signing for jj by @wallago
- *(git)* Remove signing commit for now by @wallago
- *(rewind)* Add a cache purge for cloudflare by @wallago
- *(nvim)* Add prettier for python file by @wallago
- *(hosts/sponge)* Add printer by @wallago
- *(hosts/octopus/rewind)* Update new rewind version by @wallago
- *(hosts/octopus/rewind)* Add github client tokens by @wallago
- *(waybar)* Add unread mail by @wallago
- *(home)* Add docker by @wallago
- *(hosts/octopus/psql)* Add rewind2 db by @wallago
- *(home/ghostty)* Add shortcut to scroll inside term by @wallago
- *(nixos/feat)* Add printer by @wallago
- *(hosts/spong)* Add bluetooth by @wallago
- *(back/flake)* Bump lock by @wallago
- *(back/flake)* Bump lock by @wallago
- *(home/desktop)* Add nautilus + teams by @wallago
- *(project-banner)* Add it by @wallago
- *(octopus/services)* Add markeeper by @wallago
- *(home/hyprland)* Add move/resize window + toggle floating by @wallago
- *(home/git)* Add hooks and setup config by @wallago
- *(hosts/octopus/services/rewind)* Add frontend app by @wallago
- *(hosts/octopus/services/rewind)* Add frontend by @wallago
- *(cli/fish)* Add alias by @wallago
- *(cli/fish)* Add alias by @wallago
- *(cli/fish)* Add and update some alias by @wallago
- *(feat/cli/fish)* Update shell alias and shell abvs by @wallago
- *(feat/cli/bat)* Add bat plugins by @wallago
- *(feat/productivity/mail)* Add archive by @wallago
- *(hosts/octopus/secrets)* Add henrotte.work ssl by @wallago
- *(hosts/octopus/services/rewind)* Setup it by @wallago
- *(hosts/octopus/services)* Init rewind by @wallago
- *(hosts)* Add sound for those hosts by @wallago
- *(nixos/feat)* Add sound by @wallago
- *(home/users/wallago)* Add wip host by @wallago
- *(hosts)* Add wip user by @wallago
- *(nixos/users/wallago)* Add Team dir by default by @wallago
- *(hosts/octopus/secrets)* Update values by @wallago
- *(hosts/octopus/services/postgres)* Add user password by @wallago
- *(sops)* Add octopus secrets by @wallago
- *(hosts/octopus/services/prostgres)* Add backup by @wallago
- *(nixos/feat/bluetooth)* Add enable on power by @wallago
- *(hosts/octopus/services/postgres)* Allow remote conn + create rewind by @wallago
- *(devShell)* Add nix-deployer tool by @wallago
- *(flake)* Add nix-bootstrap / nix-deployer in inputs by @wallago
- *(shell)* Add nix-bootstrap tool by @wallago
- *(nixos/feat/gpu)* Add vulkan-loader in 64 and 32 by @wallago
- *(hosts/octopus)* Add service postgresql by @wallago
- *(home/users/wallago/squid)* Add feat games by @wallago
- *(home/feat/hyprland/windowrulev2)* Add steam windows by @wallago
- *(home/feat/games)* Improving behavior of steams and workaround by @wallago
- *(nixos/feat/gpu)* Update graphics settings by @wallago
- *(nixos)* Add local stuff about location by @wallago
- *(nixos/common/network)* Enable firewall by @wallago
- *(nixos/common/ssh)* Explicitly allow tcp 2222 by @wallago
- *(hosts/octopus)* Add services by @wallago
- *(devShells)* Add helpers by @wallago
- *(nixos/users)* Update octopus user by @wallago
- *(home/feat)* Add games by @wallago
- *(home/common)* Add gamemode by @wallago
- *(home/feat/pass)* Add key signing by @wallago
- *(home/users/wallago/squid)* Add productivity by @wallago
- *(neovim/plugins/conform)* Add formatter for toml by @wallago
- *(modules)* Add nixos-homeManager modules by @wallago
- *(mail)* Make it work by @wallago
- *(oama)* Add oama module by @wallago
- *(yubikey)* Reorganized how to manage yubikey by @wallago
- *(hydra)* Add hydra json by @wallago
- *(.envrc)* Add use flake by @wallago
- *(neovim/plugin/conform)* Update http file formatter by @wallago
- *(neovim)* Update diagnostics by @wallago
- *(neovim/plugin/which_key_nvim)* Manage key mappings by @wallago
- *(neovim/plugin/rest-nvim)* Add cmd to parse output correctly by @wallago
- *(neovim/plugins)* Add lspsaga by @wallago
- *(neovim/plugins)* Add rest plugin and support http file by @wallago
- *(neovim/plugins/treesitter)* Add sql by @wallago
- *(neovim/plugins/conform)* Add sql formatter by @wallago
- *(flake)* Add cachix by @wallago
- *(persist)* Avoid the manual step on first boot for machine-id by @wallago
- *(squid/u2f)* Add u2f mappings for wallago by @wallago
- *(sponge/u2f)* Add u2f mappings for wallago by @wallago
- *(u2f)* Add configurable U2F mapping option by @wallago
- *(develop)* Add pam-u2f package by @wallago
- *(sops)* Update age keys and yubikey PGP fingerprint by @wallago
- *(squid/bluetooth)* Add bluetooth feat to squid by @wallago
- *(bluetooth)* Add bluetooth as nixos feature by @wallago
- *(nix)* Update version by @wallago
- Add peripherals to some hosts by @wallago
- *(nixos/feat/peripherals)* Add drivers for peripherals by @wallago
- *(nixos/common)* Add usb tools by @wallago
- *(waybar)* Adding gpg status by @wallago
- *(hyprlock)* Adding finger print by @wallago
- *(logind)* Adding suspend/lock/poweroff for lid and power on laptop by @wallago
- Set location automatically by @wallago
- Tpm by @wallago
- *(gpg)* Adding gpg basic function by @wallago
- *(home/hyprland)* Adding window swallowing by @wallago

### 🐛 Bug Fixes

- *(cliff)* Update credentials by @wallago
- *(justfile)* Remove cargo version related command by @wallago
- *(workflows/topology)* Wrong output name by @wallago
- *(nix)* Register binary caches in nix.settings so builds use them by @wallago
- *(miniflux)* Adding reddit auth by @wallago
- *(matcha)* Remove outlook and fix gmail access config file by @wallago
- *(wireguard)* Adding a new key for cuttlefish by @wallago
- *(nvidia)* Update packages to latest by @wallago
- *(telekasten)* Applying render markdown instead of legacy by @wallago
- *(gaming)* Find a setup to solve the sync of steam games by @wallago
- *(matcha)* Add python3 as deps by @wallago
- *(nvim)* Change bindings for tabs / bufffers by @wallago
- *(nvim/kulala)* Adding fix via overlays by @wallago
- *(miniflux)* Bump feeds + changes preferences path by @wallago
- *(gpu)* Changes some settings for gpu driver crashing by @wallago
- *(jujutsu)* Using builtin merging tool by @wallago
- Bump update changes by @wallago
- *(workflows)* Ci cd fix by @wallago
- *(hosts/krill)* Related integrations stuffs by @wallago
- *(cd)* Bump info for attic deployment by @wallago
- *(cd)* Bump info for attic deployment by @wallago
- *(nvim/neorg)* Add deps and fix settings by @wallago
- *(jj)* Use builtin as diff by @wallago
- *(miniflux)* Adding seeding and backup by @wallago
- *(nginx)* Removing buffering by @wallago
- *(workflows/cd)* Route Attic push past Cloudflare via origin IP by @wallago
- *(workflows/cd)* Use 'nix profile add' over deprecated 'install' by @wallago
- *(workflows/cd)* Allow a huge body size for attic deployement by @wallago
- Missing plugins by @wallago
- Nvidia by @wallago
- *(fish)* Remove grep alias cause its conflict with some apps by @wallago
- *(coral)* Change some stuffs by @wallago in [#10](https://github.com/wallago/nix-config/pull/10)
- *(coral/attic)* Setup server by @wallago
- *(peripherals)* Change config to work with xbox controller by @wallago
- *(nvim/mermaid)* Change plugins by @wallago
- *(firefox)* Make teams meeting working by @wallago
- *(nvim)* Remapping syntaxe issues by @wallago
- *(nvim)* Rust lsp related stuff by @wallago
- *(nvim)* Checkhealth by @wallago
- *(zellij)* Change keymap by @wallago
- *(hyprland)* Keyboard mapping issue for Super key by @wallago
- *(nvim/rest)* Add some deps by @wallago
- *(nix)* Apply update compliance by @wallago
- *(wireguard)* Match expected params by @wallago
- *(sponge)* Missing dep by @wallago
- *(hyprland)* Set keybindings for brightnessctl by @wallago
- *(hyprland)* Add missing dep by @wallago
- Update deps by @wallago
- *(mail)* Remove copy due to gmail (already done by it) by @wallago
- *(nixos/feat/games)* Rename file by @wallago
- *(hosts/coral)* Add docker for github runner deps by @wallago
- *(nixos/feat)* Remove games by @wallago
- *(hosts/coral)* Finalize setup by @wallago
- *(rewind)* Purge all endpoints by @wallago
- *(nix)* Increase download buffer size by @wallago
- *(hosts/octopus/rewind)* Change github tokens to prod by @wallago
- *(hosts/octopus/rewind)* Passing github tokens by @wallago
- Merge remote-tracking branch 'origin/main' by @wallago
- *(u2f/sponge)* Change wallago u2f by @wallago
- *(mail)* Remove waybar mail due to oama issue ... by @wallago
- Merge remote-tracking branch 'refs/remotes/origin/main' by @wallago
- *(octopus/rewind)* Front package renamed by @wallago
- *(octopus/rewind)* Change package by @wallago
- *(home/git)* Allow initial commit by @wallago
- *(rewind)* Frontend wrongly link by @wallago
- *(waybar)* Some display bug fix by @wallago
- *(nvim/plugins/which_key_nvim)* Update lsp keybindings by @wallago
- *(flake|nix)* Set all on same state version by @wallago
- *(feat/cli/bat)* Fmt by @wallago
- *(feat/desktop/hyprland/windowrulev2)* Picture in pictrue new rules by @wallago
- *(hosts/octopus/services/rewind)* Make it work with TLS by @wallago
- *(nixos/feat/sound)* Fix params by @wallago
- *(hosts/octopus/services/postgres)* Better handling user passwd by @wallago
- *(hosts/octopus/services/postgres)* Persistence issue with dir by @wallago
- *(nixos/common/tpm)* Test for a tpm tool doesn't pass for py3.13 by @wallago
- *(home/feat/games)* Remove mangohud by @wallago
- *(neovim/plugins/conform)* Fix sql formatter by @wallago
- *(plankton)* Syntax fix by @wallago
- *(plankton)* Reduce swap size by @wallago
- *(wallpapers)* Change string to path by @wallago
- *(wallpapers)* Change string to path by @wallago
- *(wallpaper)* Path to string to match nix-themes update by @wallago
- *(colorscheme)* Update module to match nix-themes update by @wallago
- *(wallpaper)* Update it to match the update by @wallago
- *(nix)* Nix flake registry were wrong sets by @wallago
- *(ssh)* Remove plankton from knowing hosts by @wallago
- *(user/nixos)* Need this to config it by @wallago
- *(nix)* Need to specify the system by @wallago
- Wrong params by @wallago
- Remove timezone repetition by @wallago
- *(gpg)* Change file name by @wallago
- Update nix index repo by @wallago
- *(waybar)* Battery detection automatically by @wallago
- *(home/nvim)* Fixing oil plugins when deleting files/dirs by @wallago
- *(home/nvim)* Fixing conform plugins when deleting files/dirs by @wallago
- Rust toolchains by @wallago

### 🚜 Refactor

- *(justfile)* Make it more clear by @wallago
- *(flake)* Remove unused inputs by @wallago
- *(cuttlefish)* Statix by @wallago
- *(zen)* Adding vars by @wallago
- *(preferences/desktop)* Chaege sessions / workspaces by @wallago
- *(claude)* Remove default mode as plan by @wallago
- *(lsp)* Change actions mapping by @wallago
- *(nh)* Update how it called by @wallago
- *(zen)* Apply statix rules by @wallago
- *(eilmeldung)* Place it in detecated dir by @wallago
- *(zen)* Create perso / work profiles by @wallago
- Deadnix by @wallago
- *(neorg)* Removing it by @wallago
- *(neorg)* Removing it by @wallago
- *(ssh)* Setup auth keys by @wallago
- Statix by @wallago
- *(secrets)* Change yk + changes some stuffs related by @wallago
- *(ai/claude)* Settings a set in devshell by @wallago
- Set hostName as special args + add preferences insides services by @wallago
- *(sponge)* Change nvme paht by @wallago
- *(grub)* Specify device to nodev by @wallago
- *(cuttlefish)* Changing hardware by @wallago
- *(coral/sevices)* Cleanup some stuffs by @wallago
- *(nixos/users)* Updata + desc given groups by @wallago
- *(zellij)* Make it as idependent feat by @wallago
- *(desktop/hypridle)* Fmt by @wallago
- *(nixos)* Replace deprecated pkgs.system with pkgs.stdenv.hostPlatform.system by @wallago
- *(flake)* Clean stuff by @wallago
- Cleanup before merging by @wallago
- *(nvim)* Cleanup some stuffs by @wallago
- *(nvim)* Changes keymap + remove spectre by @wallago
- *(nvim/ufo)* Remove mapping by @wallago
- Remove unecessary file by @wallago
- *(nvim)* Put lua in dir by @wallago
- *(cli)* Fmt by @wallago
- *(nvim/which-key-nvim)* Add jj keybindgs by @wallago
- *(git)* Fmt by @wallago
- *(jj)* Add aliases ... by @wallago
- *(steam)* Change names by @wallago
- *(secrets)* Changes wg endpoint by @wallago
- *(plankton)* Cleanup by @wallago
- *(nixos/users)* Simplify it by @wallago
- *(sponge/screens)* Update with new setup by @wallago
- Update stuffs by @wallago
- Clean up by @wallago
- *(misc)* Clean up and update some stuffs by @wallago
- *(hyprland)* Sync with new update by @wallago
- *(coral/nginx)* Change how ssl is handled by @wallago
- Clean up some stuffs by @wallago
- Stuff by @wallago
- Misc by @wallago
- *(firefox)* Update settings by @wallago
- *(yubikey)* Add the posibility to sign with multi keys by @wallago
- *(hosts/octopus/rewind)* Cleanup unused stuff by @wallago
- *(flake/inputs)* Update rewind inputs by @wallago
- *(yubikey)* Update data by @wallago
- *(yubikey)* Define only one key by @wallago
- *(yubikey)* Define only one key by @wallago
- *(flake)* Update inputs by @wallago
- *(flake)* Change themes input by @wallago
- *(home/git)* Change some settings by @wallago
- *(firefox)* Change home page url by @wallago
- *(direnv)* Remove unwanted logs and add timeout on warning by @wallago
- *(rewind)* App port setup by @wallago
- *(hosts/octopus/services/rewind)* Update service name by @wallago
- *(waybar/unread-mail)* Update style by @wallago
- *(home/waybar)* Adjust css + formating unread mail by @wallago
- *(pass)* Remove unnecessary comments by @wallago
- *(hosts/octopus/secrets)* Update passords by @wallago
- *(flake)* Update lock by @wallago
- *(home/hyprland)* Make unfocus window with full opacity by @wallago
- *(devShell)* Add comment by @wallago
- *(hosts)* Remove wip by @wallago
- *(waybar)* Rename pulseaudio to sound by @wallago
- *(waybar)* Rename pulseaudio to sound by @wallago
- *(sops/wip)* Update key and encoding file by @wallago
- *(flake)* Update lock by @wallago
- *(flake)* Update lock by @wallago
- *(hosts/octopus/services)* Rename postgre to postgres by @wallago
- *(flake)* Update lock by @wallago
- *(hosts/octopus/services)* Rename postgre to postgres by @wallago
- *(shell)* Reorganize build packages to have them at run time by @wallago
- *(nixos/feat/peripherals)* Add steam hardware by @wallago
- *(home/feat/games/mangohud)* Update keybindings by @wallago
- *(nixos/common/boot)* Set default value by @wallago
- *(sops/users/octopus)* Update to it by @wallago
- *(nixos/common/secrets)* Update by @wallago
- *(flake)* Cleanup unused stuff by @wallago
- *(yubikeys)* Update path by @wallago
- *(flake)* Update lock by @wallago
- *(home/feat/productivity/mail)* Cleanup stuff by @wallago
- *(nixos/common/secrets.yaml)* Update and add mail password by @wallago
- *(home/oama)* Make better comment by @wallago
- *(neovim/plugins/which_key)* Fix name by @wallago
- *(home/pass)* Add comment by @wallago
- *(user/wallago/sponge)* Resize screen 3 by @wallago
- *(home/users/nixos)* Cleanup stuff by @wallago
- *(home/users/wallago)* Cleanup stuff + set hash passwd with sops by @wallago
- *(flake)* Update lock by @wallago
- *(flake)* Update lock by @wallago
- *(neovim/plugins/lspsaga)* Update UI by @wallago
- *(neovim/plugin/lspconfig)* Increase log by @wallago
- *(neovim/plugin/which_key_nvim)* Clean key mappings by @wallago
- *(neovim)* Clear comment by @wallago
- Clean repo by @wallago
- *(rust)* Remove rust from config by @wallago
- *(develop)* Remove unused pkgs by @wallago
- *(flake)* Cleanup by @wallago
- *(colorscheme)* Simplify it by @wallago
- *(cachix)* Update public key by @wallago
- *(homeManager)* Update it by @wallago
- *(boot)* Remove useless line by @wallago
- *(nix)* Flake default registry disable and make new one as default by @wallago
- *(hosts)* Cleanup comment and fmt by @wallago
- *(users/wallago)* Update yubikey 001 path by @wallago
- *(yubikey/001)* Update public ssh key by @wallago
- *(hosts/plankton)* Make it more cleaner by @wallago
- *(secrets)* Update keys to decrypt file by @wallago
- *(yubikey)* Update fingerprint for authentication and encryption keys by @wallago
- *(gpg)* Update path to yubikey 001 public key by @wallago
- Rename yubikey 001 public key for clarity by @wallago
- *(disko)* Make it cleaner by @wallago
- Update syntaxes with nix upgrade by @wallago
- *(disko)* Make a template with optional argument to pass by @wallago
- Fmt by @wallago
- Update path file by @wallago
- *(nixos/users/wallago)* Change path by @wallago

### 📚 Documentation

- *(claude)* Document dendritic layout and just workflow by @wallago

### 🎨 Styling

- *(eilmeldung)* Resize panels by @wallago
- *(home/sponge)* Change wallpaper by @wallago
- *(home/squid)* Change wallpaper by @wallago
- *(hyprland)* Change some styling stuff by @wallago

### ⚙️ Miscellaneous Tasks

- *(release)* V0.0.1 by @wallago
- *(flake)* Bump lock by @wallago
- *(typos)* Add "fo" by @wallago
- *(justfile)* Refactor it by @wallago
- *(flake)* Bump lock by @wallago
- *(sops)* Add comments by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- Merge pull request #17 from wallago/dependabot/nix/flake-inputs-7d896a0fb1 by @wallago in [#17](https://github.com/wallago/nix-config/pull/17)
- Merged bookmarks by @wallago
- *(flake)* Bump lock by @wallago in [#16](https://github.com/wallago/nix-config/pull/16)
- *(flake)* Bump lock by @wallago
- *(workflows/cd)* Push Attic paths individually, drop origin-IP bypass by @wallago
- Remove stray empty .config.programs.less.enable by @wallago
- *(workflows/cd)* Plumb CACHE_ORIGIN_IP secret for direct Attic push by @wallago
- *(zen)* Bump keyboard shortcuts version to 19 by @wallago
- *(workflows)* Set dependabot by @wallago
- *(workflows)* Set up ci/cd by @wallago
- Merging by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bumb lock by @wallago
- *(flake)* Bump lock by @wallago
- *(nix)* Update stateVersion by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(router)* Add a encrypted backup of router config by @wallago
- *(flake)* Dump lock by @wallago
- *(shell)* Format by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Change inputs rewind by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- Align with update by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Change branch for rewind by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(home/logind)* Align with update by @wallago
- *(home/ssh)* Align with update by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Dump lock by @wallago
- *(flake)* Bump lock by @wallago
- *(shell)* Remove unnecessary comments by @wallago
- *(flake)* Bump lock by @wallago
- *(flake)* Update lock by @wallago
- *(nix)* Update flake inputs by @wallago
- *(nix)* Update flake.lock by @wallago
- *(nix)* Update flake.lock with new Raspberry Pi setup and package updates by @wallago
- *(nix)* Update by @wallago
- *(nix)* Update flake.lock by @wallago
- *(sops)* Rotate encryption keys in .sops.yaml by @wallago
- *(secrets)* Update secrets keys by @wallago
- *(secrets)* Update content and encrypt it with new keys by @wallago

### Add

- Monitors options by @wallago
- *(monitors)* Scaling params by @wallago

### Clean

- Remove help file by @wallago

### Fmt

- Swtich from lvm to btrfs by @wallago
- Persist path as params by @wallago
- Color scheme by @wallago
- Color theme by @wallago
- Nvim plugins by @wallago
- Color scheme by @wallago
- Theme by @wallago

### Refacot

- Fmt by @wallago

### Refact

- *(hyprland/keybindings/screenshot)* Change keybindings by @wallago

### Upgrade

- Disko for enma from lvm to brtfs by @wallago

### Wip

- *(workflows)* Work on ci/cd by @wallago
- *(workflows)* Work on ci/cd by @wallago
- *(workflows)* Work on ci/cd by @wallago
- On ci by @wallago
- Statix + deadnix by @wallago
- Working by @wallago
- Working by @wallago
- Working by @wallago
- Working by @wallago
- It build by @wallago
- IE by @wallago
- Working on sops + users by @wallago
- Working on env dev by @wallago
- Working on sops + users by @wallago
- Work on hm by @wallago
- *(xbox)* Try to make controller working in bth by @wallago
- *(eilmeldung)* Intergration in progress by @wallago
- *(flake)* Remove deps by @wallago
- *(nvim)* Remapping keys by @wallago
- *(nvim)* Remapping keys by @wallago
- *(nvim)* Remapping keys by @wallago
- *(nvim)* Refactor plugins and add cheatsheet by @wallago
- *(gpg)* Add and remove options by @wallago
- *(hosts/octopus/services/postgres)* Make some config tests by @wallago
- Derivation colorscheme generation during eval time by @wallago
- Try to implement a minimal host by @wallago
- Try to implement a minimal host by @wallago
- *(olala)* Y a du monde by @wallago


## New Contributors
* @dependabot[bot] made their first contribution

<!-- generated by git-cliff -->
