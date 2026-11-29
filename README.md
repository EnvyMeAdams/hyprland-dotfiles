# hyprland-dotfiles

My Hyprland config (Lua), on Gentoo with OpenRC. The shell on top is the
Quickshell dynamic island from
[quickshell-dotfiles](https://github.com/EnvyMeAdams/quickshell-dotfiles).

```
install.sh                sets everything up (see Install)
hyprland.lua              entry point, loads config/ in order
config/                   one file per topic (monitors, keybinds, autostart…)
config/examples/          screen layouts to copy into local/
local/                    this machine's screens and workspaces (not in git)
xdg-portal-hyprland       starts the desktop portals without systemd
scripts/
  wallpaper-colors        terminal colours from the current wallpaper
kitty/kitty.conf          kitty settings (the terminal in use)
fastfetch/config.jsonc    fastfetch modules + image logo
shell/bashrc              ~/.bashrc (fastfetch with random logo + wallpaper colours)
shell/bash_profile        ~/.bash_profile (starts Hyprland on tty1)
ghostty/config            Ghostty settings (kept as an alternative)
```

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/EnvyMeAdams/hyprland-dotfiles/main/install.sh | sh
```

or, from a clone, `~/.config/hypr/install.sh`. It:

- clones this repo to `~/.config/hypr` (or updates it)
- links kitty, Ghostty, fastfetch, `~/.bashrc` and `~/.bash_profile` into it,
  moving anything it replaces to `<name>.old`
- adds the liquid glass theme for the file manager (`gtk/nemo-glass.css` or
  `gtk/thunar-glass.css`, scoped to that app) and makes it the default for
  folders. SUPER+E opens Nemo if it's installed, otherwise Thunar
- clones and installs the Quickshell island
  ([quickshell-dotfiles](https://github.com/EnvyMeAdams/quickshell-dotfiles));
  skip with `--no-island`
- builds the wallpaper colours once
- lists any programs that aren't installed, with the emerge command

It installs no packages and is safe to run again. Put your own pictures in
`~/.config/fastfetch/logos/`; they aren't in the repo.

## Each machine's own screens

Screens and workspaces belong to one machine, so they live **outside** the repo,
in `~/.config/hypr/local/` (ignored by git):

- `local/monitors.lua`: this machine's screens (`hl.monitor(...)` lines)
- `local/workspaces.lua`: which workspaces go on which screen

Without them, every screen uses its best mode side by side and Hyprland starts
on workspace 1. Examples to copy: `config/examples/` (a four-screen desk and a
laptop). Pulling an update never touches `local/`.

## Terminal colours

`scripts/wallpaper-colors --watch` runs at login. It reads the island's
wallpaper (a still frame for videos), builds a dark, see-through theme tinted to
match, and writes it whenever the wallpaper changes:

- kitty: `~/.config/kitty/themes/wallpaper.conf`. Open windows are recoloured
  right away (the script sends kitty SIGUSR1).
- Ghostty: `~/.config/ghostty/themes/wallpaper`, if you use it instead.
- fastfetch: `~/.config/fastfetch/wallpaper-colors` (`FF_KEYS`, `FF_TITLE`), passed
  as `--color-keys` / `--color-title` by a `fastfetch` function in `~/.bashrc`.

Needs `dev-python/pillow`, and `ffmpegthumbnailer` for video wallpapers.
