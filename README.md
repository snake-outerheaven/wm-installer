# wm-installer

An OpenBSD desktop: pick one window manager or desktop, on one shared base.

Everything uses the **Gruvbox dark** palette (`#ebdbb2` on `#282828`) with a yellow accent (`#d79921`), the same
keys wherever the program allows it, and pixel art wallpapers. The main terminal is Alacritty; xterm stays as a fallback.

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

## What there is

"Ran on" is honest about the tests: *Linux* means a real session on a virtual screen there, with the version
that Linux had, not on OpenBSD yet. Each page lists the keys and the limits.

### Window managers

| Name | What it is | Ran on |
|---|---|---|
| [`afterstep`](docs/afterstep.md) | a NeXTSTEP-style desktop with a wharf, a window list and a pager | Linux |
| [`amiwm`](docs/amiwm.md) | an Amiga Workbench look with four sliding screens | OpenBSD |
| [`awesome`](docs/awesome.md) | Lua tiling WM with its own bar, menu and title bars | Linux |
| [`blackbox`](docs/blackbox.md) | small, flat stacking WM with a toolbar; keys come from xbindkeys | Linux |
| [`bspwm`](docs/bspwm.md) | binary tree tiling, keys in sxhkd, floating polybar | Linux |
| [`ctwm`](docs/ctwm.md) | twm with four workspaces and 3D borders, in Gruvbox | Linux |
| [`cwm`](docs/cwm.md) | floating, from base: no bar, every key in ~/.cwmrc | OpenBSD |
| [`emwm`](docs/emwm.md) | enhanced Motif window manager: icon box and a hand-written root menu | **never run** |
| [`enlightenment`](docs/enlightenment.md) | Enlightenment E16 (DR16), themed floating window manager | **never run** |
| [`evilwm`](docs/evilwm.md) | minimal floating WM: colored frames only, no bar, no menu | Linux |
| [`fluxbox`](docs/fluxbox.md) | stacking WM with tabbed windows, a toolbar and its own key bindings | Linux |
| [`flwm`](docs/flwm.md) | a tiny window manager with sideways title bars, in Gruvbox | Linux |
| [`fvwm2`](docs/fvwm2.md) | CDE look: front panel, four workspaces and Motif frames | Linux |
| [`fvwm3`](docs/fvwm3.md) | flat floating fvwm3 with a side panel, pager and clock | Linux |
| [`herbstluftwm`](docs/herbstluftwm.md) | manual tiling: visible frames, tabs and a lemonbar panel | Linux |
| [`i3`](docs/i3.md) | manual tiling: the stock OpenBSD config with minimal changes and i3status | OpenBSD |
| [`icewm`](docs/icewm.md) | Windows 95 look in Gruvbox: Start button, quick launch and taskbar | Linux |
| [`jwm`](docs/jwm.md) | top panel with pager and load meter, launcher dock, flat Gruvbox windows | Linux |
| [`notion`](docs/notion.md) | static tiling with tabbed frames (Ion3 heir), Gruvbox dark | Linux |
| [`openbox`](docs/openbox.md) | stacking WM with a tint2 panel and a dynamic system menu | Linux |
| [`pekwm`](docs/pekwm.md) | stacking with tabbed frames, solid Gruvbox theme, no panel | Linux |
| [`ratpoison`](docs/ratpoison.md) | keyboard-only tiling in frames, no decorations, Gruvbox dark | Linux |
| [`sawfish`](docs/sawfish.md) | floating WM scripted in Lisp, with its own Gruvbox theme | Linux |
| [`spectrwm`](docs/spectrwm.md) | tiling, master on top of the stack, its own bar at the bottom | Linux |
| [`stumpwm`](docs/stumpwm.md) | keyboard tiling in Common Lisp, mode line, Gruvbox dark | Linux |
| [`twm`](docs/twm.md) | the classic X window manager, in Gruvbox | Linux |
| [`windowlab`](docs/windowlab.md) | floating WM with one top bar that is both taskbar and menu | Linux |
| [`wm2`](docs/wm2.md) | minimal sideways tabs, configured only when compiled | Linux |
| [`wmaker`](docs/wmaker.md) | a NeXTSTEP desktop with a dock, a clip and miniwindows | Linux |
| [`xmonad`](docs/xmonad.md) | three columns, gaps, grid menu and lemonbar; configured in Haskell | Linux |

### Desktops

They bring their own panel, notifications and settings program. Most need the system bus (`messagebus`), and some
ask for steps in `/etc`: the installer never does those, the pages list them.

| Name | What it is | Ran on |
|---|---|---|
| [`cde`](docs/cde.md) | CDE, the classic Unix desktop, with a Gruvbox palette | **never run** |
| [`gnome`](docs/gnome.md) | GNOME 49 on X11, dark with yellow accent, keys as in cwm | Linux |
| [`kde`](docs/kde.md) | KDE Plasma desktop (X11): Gruvbox colors, keys like cwm | Linux |
| [`lumina`](docs/lumina.md) | Lumina, a light Qt desktop on top of Fluxbox | **never run** |
| [`lxqt`](docs/lxqt.md) | LXQt desktop with openbox: Gruvbox panel and menu, keys like cwm | Linux |
| [`mate`](docs/mate.md) | MATE desktop in Gruvbox dark: one top panel, four workspaces | Linux |
| [`xfce`](docs/xfce.md) | Xfce desktop in Gruvbox dark: one top panel, four workspaces | Linux |

### Wayland

Started from the console with xenodm stopped, not by `startx`: installing one leaves your X choice as it was.

| Name | What it is | Ran on |
|---|---|---|
| [`labwc`](docs/labwc.md) | stacking compositor like Openbox: root menu and taskbar | Linux |
| [`sway`](docs/sway.md) | i3 in Wayland: tabbed tiling, waybar, keys as in cwm | Linux |
| [`wayfire`](docs/wayfire.md) | 3D compositor: cube, expo and scale, with decorations and taskbar | **never run** |

## The base

| Group | Packages |
|---|---|
| Session | `alacritty stow git dbus dunst libnotify copyq xclip i3lock scrot feh xdg-utils xdg-user-dirs` |
| Fonts | `go-fonts` (Go Mono), `noto-fonts noto-cjk noto-emoji` (accents, CJK and emoji in Firefox) |
| Theme | `gnome-themes-extra papirus-icon-theme` |
| Apps | `firefox ranger cmus htop mpv zathura zathura-pdf-mupdf libreoffice` |
| Extras | `vim fastfetch curl lsblk` |

`cwm`, `twm`, `xterm`, `xidle`, `xsetroot`, `xbacklight` and `sndioctl` are already in base. The packages of each
window manager are in the `# packages:` line of its start file.
A file of yours where a link should go is moved to `~/.wm-installer-backup-DATE`; nothing is deleted.

## Layout

| Folder | What it is |
|---|---|
| `x11` | The session: `~/.xinitrc`, `~/.xsession`, `~/.Xresources` and the wallpapers |
| `alacritty dunst copyq gtk tmux cmus mpv zathura` | The shared programs, one stow package each |
| `wm/NAME` | A window manager or desktop: a stow package that describes itself |
| `seed/NAME` | Settings that the program itself rewrites: copied once, never overwritten |
| `docs/NAME.md` | Its keys and limits. To add one: [docs/README.md](docs/README.md) |
| `tests/NAME.sh` | Its own checks |

`sh test.sh` tests the installer in a temporary `$HOME` (needs `stow`); `sh test-session.sh [NAME...]` starts the
installed ones on a virtual screen (needs `Xvfb`).

By hand, without the installer:

```sh
cd ~/wm-installer
stow --no-folding -t ~ x11 alacritty           # the base packages you want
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

**Auto lock:** xidle runs `i3lock` after 5 idle minutes in every X11 window manager, GNOME, LXQt and CDE.
MATE, Xfce, KDE and Lumina use their own screensaver, and the script below does nothing there: lock before suspending.
To lock before suspending too (lid closed, `zzz`), that needs `/etc`, so it is optional and by hand:

```sh
doas mkdir -p /etc/apm
printf '#!/bin/sh\npkill -USR1 -x xidle\nsleep 1\n' | doas tee /etc/apm/suspend >/dev/null
doas chmod 755 /etc/apm/suspend && doas ln -sf suspend /etc/apm/hibernate
doas rcctl enable apmd && doas rcctl start apmd
```
