# wm-installer

An OpenBSD desktop: pick one window manager, on one shared base.

Everything uses the **Gruvbox dark** palette (`#ebdbb2` on `#282828`) with a yellow accent (`#d79921`), the same
keys wherever the program allows it, and pixel art wallpapers. The terminal is xterm
(Go Mono 8; copy and paste with Ctrl+Shift+C and Ctrl+Shift+V).

**Rule:** everything lives in `$HOME` and is applied with `stow`. Nothing is installed outside `$HOME`
except packages (`doas pkg_add`); `/etc`, `doas.conf`, services and network are yours.

## Install

First, as root, set up `/etc/doas.conf`; then `doas pkg_add git`.

```sh
git clone https://github.com/snake-outerheaven/wm-installer ~/wm-installer
cd ~/wm-installer
sh install.sh -l        # list the names
sh install.sh -n cwm    # dry run: shows what it would do, nothing changes
sh install.sh cwm       # install and apply
```

To switch, run it again with another name and restart X. To update: `git pull`, then run it again with your name.
The choice goes to `~/.config/wm-installer/wm`; if that program is missing, the session starts cwm, which is in base.

## Window managers

The three that come in OpenBSD base, and i3.

| Name | What it is | From | Ran on |
|---|---|---|---|
| [`cwm`](docs/cwm.md) | floating, no bar, every key in `~/.cwmrc` | base | OpenBSD |
| [`fvwm`](docs/fvwm.md) | fvwm 2.2.5: its default config, pager and nine pages, in Gruvbox | base | OpenBSD |
| [`twm`](docs/twm.md) | the classic one: window list and menus | base | OpenBSD |
| [`i3`](docs/i3.md) | manual tiling: the stock config with minimal changes and i3status | package | OpenBSD |

## The base

| Group | Packages |
|---|---|
| Session | `stow git dbus dunst libnotify copyq xclip i3lock scrot feh xdg-utils xdg-user-dirs` |
| Fonts | `go-fonts` (Go Mono), `noto-fonts noto-cjk noto-emoji` (accents, CJK and emoji in Firefox) |
| Theme | `gnome-themes-extra papirus-icon-theme` |
| Apps | `firefox ranger cmus htop mpv zathura zathura-pdf-mupdf libreoffice` |
| Extras | `vim fastfetch curl lsblk` |

`cwm`, `fvwm`, `twm`, `xterm`, `xidle`, `xsetroot`, `xbacklight` and `sndioctl` are already in base. The packages of each
window manager are in the `# packages:` line of its start file.
A file of yours where a link should go is moved to `~/.wm-installer-backup-DATE`; nothing is deleted.
The repo once had many more window managers: links left from them go to that folder too.

## Layout

| Folder | What it is |
|---|---|
| `x11` | The session: `~/.xinitrc`, `~/.xsession`, `~/.Xresources` and the wallpapers |
| `dunst copyq gtk tmux cmus mpv zathura` | The shared programs, one stow package each |
| `wm/NAME` | A window manager: a stow package that describes itself |
| `docs/NAME.md` | Its keys and limits. To add one: [docs/README.md](docs/README.md) |
| `tests/NAME.sh` | Its own checks |

`sh test.sh` tests the installer in a temporary `$HOME` (needs `stow`); `sh test-session.sh [NAME...]` starts the
installed ones on a virtual screen (needs `Xvfb`).

By hand, without the installer:

```sh
cd ~/wm-installer
stow --no-folding -t ~ x11 dunst gtk tmux      # the base packages you want
stow --no-folding -d wm -t ~ cwm               # the window manager
mkdir -p ~/.config/wm-installer && echo cwm > ~/.config/wm-installer/wm
```

To undo one: `stow -D --no-folding -d wm -t ~ cwm`, then move your files back from the backup folder.
CopyQ's theme is applied once with `copyq loadTheme ~/.config/copyq/calm.ini`.

## Session

**Wallpaper:** pick one once with `feh --bg-fill path/to/image`. feh writes `~/.fehbg`
(outside the repo) and `.xinitrc` runs it on every `startx`. Without `~/.fehbg` it uses
`~/.wallpaper.png` if present; with neither, the one that comes with the window manager. All of them
(1920x1080, Gruvbox colors) are in `~/.local/share/wm-installer/wallpapers`.
Don't use graphical theme tools (lxappearance): they write over the stow links, inside the repo.

**Auto lock:** xidle runs `i3lock` after 5 idle minutes in every window manager.
To lock before suspending too (lid closed, `zzz`), that needs `/etc`, so it is optional and by hand:

```sh
doas mkdir -p /etc/apm
printf '#!/bin/sh\npkill -USR1 -x xidle\nsleep 1\n' | doas tee /etc/apm/suspend >/dev/null
doas chmod 755 /etc/apm/suspend && doas ln -sf suspend /etc/apm/hibernate
doas rcctl enable apmd && doas rcctl start apmd
```
