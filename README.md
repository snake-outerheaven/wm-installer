# wm-installer

An OpenBSD desktop with a choice of three window managers on one shared base:

- **cwm**, floating (from base): no bar, no compositor, every key in `~/.cwmrc`.
- **i3**, tiling: the stock OpenBSD i3 config with minimal changes, and a minimal i3status bar at the top.
- **amiwm**, floating: an Amiga Workbench look, driven by menus and the mouse, with four screens; built from ports.

Everything uses the **Gruvbox dark** palette (`#ebdbb2` on `#282828`) with a yellow accent (`#d79921`).
The main terminal is Alacritty (`~/.config/alacritty/alacritty.toml`), with the 16 Gruvbox dark ANSI colors; xterm stays as a fallback with the same palette.

**Rule:** everything lives in `$HOME` and is applied with `stow`. Nothing is installed outside `$HOME`
except packages (`doas pkg_add`); `/etc`, `doas.conf`, services and network are yours.

## Install

`install.sh` installs the missing packages, applies the dotfiles
and records which window manager the session starts.

First, as root, set up `/etc/doas.conf`; then `doas pkg_add git`.

```sh
git clone https://github.com/snake-outerheaven/wm-installer ~/wm-installer
cd ~/wm-installer
sh install.sh -n cwm    # dry run: shows what it would do, nothing changes
sh install.sh cwm       # install and apply, with cwm
sh install.sh i3        # or with i3
sh install.sh amiwm     # or with amiwm (needs /usr/ports, see below)
```

The choice goes to `~/.config/wm-installer/wm`, and the last line of `~/.xinitrc` runs it
(cwm if the file is missing or the chosen WM is not installed). To switch, run the installer
again with the other name and restart X.
To update: `git pull`, then run the installer again with your WM.
`sh test.sh` tests the installer in a temporary `$HOME` (it needs `stow`);
`sh test-session.sh` starts each installed WM on a virtual screen (Xvfb).

| Group | Packages |
|---|---|
| Session | `alacritty stow git dbus dunst libnotify copyq xclip i3lock scrot feh xdg-utils xdg-user-dirs` |
| i3 only | `i3 i3status dmenu` |
| amiwm only | `ImageMagick` (wallpaper) and `xbindkeys` (global keys); amiwm is built from ports |
| Fonts | `go-fonts` (Go Mono), `noto-fonts noto-cjk noto-emoji` (accents, CJK and emoji in Firefox) |
| Theme | `gnome-themes-extra papirus-icon-theme` |
| Apps | `firefox ranger cmus htop mpv zathura zathura-pdf-mupdf libreoffice` |
| Extras | `vim fastfetch curl lsblk` |

`cwm`, `xterm`, `xidle`, `xsetroot`, `xprop`, `xbacklight` and `sndioctl` are already in base.
A file of yours where a link should go is moved to `~/.wm-installer-backup-DATE`; nothing is deleted.
At the end, `xdg-user-dirs-update` creates the user folders (Documents, Downloads, Pictures...) in the `$LANG` language.

## Layout

Each folder is a stow package. The base is shared; one folder per window manager sits on top.

| Package | Goes to | What for |
|---|---|---|
| `cwm` | `~/.cwmrc` | cwm: look, groups, menus and **every key** |
| `i3` | `~/.config/i3/config`, `~/.config/i3status/config` | i3 and its bar |
| `amiwm` | `~/.amiwmrc`, `~/.xbindkeysrc`, `~/.local/bin/amiwm-wallpaper`, `~/.local/share/amiwm/` | Look, Tools menu, global keys and wallpapers |
| `alacritty` | `~/.config/alacritty/alacritty.toml` | The main terminal (Gruvbox dark, Ctrl+Shift+C/V copy and paste) |
| `x11` | `~/.xinitrc`, `~/.xsession`, `~/.Xresources`, the default wallpaper | The session (D-Bus, wallpaper, dunst, copyq, xidle, then the WM) and the xterm colors |
| `dunst` | `~/.config/dunst/dunstrc` | Notifications |
| `copyq` | `~/.config/copyq/calm.ini` | Theme; apply once with `copyq loadTheme ~/.config/copyq/calm.ini` |
| `gtk` | `~/.gtkrc-2.0`, `~/.config/gtk-3.0/settings.ini` | GTK apps in dark Adwaita with Papirus icons |
| `tmux`, `cmus`, `mpv`, `zathura` | Each in its place in `~/` or `~/.config/` | Terminal apps |

By hand, without the installer:

```sh
cd ~/wm-installer                  # stow uses the parent of this folder (~) as the target
stow -n -v --no-folding cwm x11    # show what it would do
stow --no-folding cwm x11          # apply; add any other package you want
mkdir -p ~/.config/wm-installer && echo cwm > ~/.config/wm-installer/wm
```

If a file of yours is already in place, `stow` warns and leaves it alone: move yours first.
Undo a package: `stow -D cwm`, then move your files back from the backup folder.

**Wallpaper:** pick one once with `feh --bg-fill path/to/image`. feh writes `~/.fehbg`
(outside the repo) and `.xinitrc` runs it on every `startx`. Without `~/.fehbg` it uses
`~/.wallpaper.png` if present; with neither, the pixel art sunset that comes with the installer
(`~/.local/share/wm-installer/wallpaper.png`, 1920x1080, Gruvbox colors).
Don't use graphical theme tools (lxappearance): they write over the stow links, inside the repo.

**Auto lock:** xidle runs `i3lock` after 5 idle minutes, in every WM.
To lock before suspending too (lid closed, `zzz`), that needs `/etc`, so it is optional and by hand:

```sh
doas mkdir -p /etc/apm
printf '#!/bin/sh\npkill -USR1 -x xidle\nsleep 1\n' | doas tee /etc/apm/suspend >/dev/null
doas chmod 755 /etc/apm/suspend && doas ln -sf suspend /etc/apm/hibernate
doas rcctl enable apmd && doas rcctl start apmd
```

## cwm

After editing `~/.cwmrc`: `cwm -n -c ~/.cwmrc` tests it, `Super+Shift+r` reloads.

**Auto groups:** only CopyQ, which shows in every group. Other programs open in the current group.
**App keys:** Super+w Firefox, Super+e ranger, Super+o cmus (find a window by name: Super+Tab).

**Battery:** `Super+i` shows the charge. Suspending on low battery needs `/etc`, so it stays out of
the repo and is optional: `doas rcctl enable apmd && doas rcctl set apmd flags -A -z 10 && doas rcctl restart apmd`.

| Key (Super = Windows key) | Action |
|---|---|
| `Super+Enter` | Terminal |
| `Super+d` | cwm launcher (`menu-exec`): searches the whole `$PATH` |
| `Super+Tab` | Switch window (cwm menu) |
| `Alt+Tab` / `Alt+Shift+Tab` | Cycle the windows of the group |
| `Super+/` | Program menu |
| `Super+Shift+w` | Hidden windows |
| `Super+s` | SSH to a host in `known_hosts` |
| `Super+v` | CopyQ history |
| `Super+i` | Time, date, volume and battery in a notification |
| `Super+g` | Current group in a notification |
| `Super+h/j/k/l` | Snap to an edge |
| `Super+Shift+h/j/k/l` | Move (60 px per press) |
| `Super+Ctrl+h/j/k/l` | Resize (60 px per press) |
| `Super+c` / `Super+m` / `Super+Shift+m` / `Super+f` | Center / maximize / maximize vertically / fullscreen |
| `Super+-` / `Super+p` / `Super+n` | Hide / pin to all groups / name it |
| `Super+Shift+q` | Close window |
| `Super+1..9` / `Super+Shift+1..9` | Go to group / send window |
| ``Super+` `` / `Super+←/→` | Previous group / cycle groups |
| `Print` / `Super+Print` | Screenshot of the screen / an area (`scrot`, to `~/Downloads`) |
| Volume and brightness keys | `sndioctl` / `xbacklight` |
| `Super+Shift+x` / `Super+Shift+r` / `Super+Shift+e` | Lock / reload cwm / quit |

| Mouse | Action |
|---|---|
| `Super` + left / right / middle | Move / resize / send to back |
| On the background: left / middle / right | Window / program / group menu |

## i3

The base is the default i3 and i3status config exactly as OpenBSD installs it (with the patches
from the `x11/i3` and `x11/i3status` ports). Checked in the ports tree: `i3-4.25.1`, `i3status-2.15`, `dmenu-5.4`.
`i3 -C -c ~/.config/i3/config` validates the config.

| File | Change from the defaults | Why |
|---|---|---|
| `~/.config/i3/config` | `set $mod Mod4` | Super instead of Alt, as in cwm |
| | `font pango:Go Mono 10` | Same font as cwm |
| | `dex` commented out, `exec i3-config-wizard` removed | No OpenBSD port; the config already exists |
| | Volume keys use `sndioctl` | The default uses `pactl` (PulseAudio); OpenBSD has sndio in base |
| | `dmenu_run`, window and bar colors | Gruvbox dark palette |
| | `Super+Enter` runs `alacritty` | The main terminal, instead of `i3-sensible-terminal` |
| | Roman workspace names, `strip_workspace_numbers yes` | I to X |
| | Brightness keys use `xbacklight` | Same as cwm |
| | `position top` in `bar` | Bar at the top |
| | `default_border pixel 2` | No title bars, just the border |
| | `gaps inner 6` | A small gap between windows, like `gap 6` in cwm |
| | `Super+v` CopyQ, `Super+Shift+x` lock | Same keys as cwm; vertical split moved to `Super+Shift+v` |
| | `Print` / `Super+Print` | Same scrot commands as cwm, to `~/Downloads` |
| `~/.config/i3status/config` | Free space on `/home`, load, battery (`apm`), volume, `dd/mm HH:MM`; no network | Only the system essentials |

Keys are the i3 defaults with Super. Full reference: <https://i3wm.org/docs/userguide.html>.

## amiwm

amiwm's license keeps it out of the package mirrors, so `pkg_add amiwm` finds nothing.
With a [ports tree](https://www.openbsd.org/faq/ports/ports.html) in `/usr/ports` (or `$PORTSDIR`),
`install.sh amiwm` builds and installs `x11/amiwm` with `doas make install`. Without one it says so,
applies the dotfiles anyway, and the session starts cwm until amiwm is there.

| Do this | Result |
|---|---|
| Hold the right button on the top bar | Menus; ours is **Tools** (terminal, Firefox, files, music, clipboard, volume, screenshot, lock, end session) |
| Click the backdrop, then `Alt` + the letter in the menu | The same, by keyboard |
| Click the button at the right end of the top bar | Next screen: Workbench, II, III, IV (new windows open in the one in front) |
| Drag the top bar down | The screen slides and shows the one behind it |
| Screens > New Screen / Delete Screen | One more screen (plain gray) / remove it, if it has no windows |
| Drag the title bar / the bottom right corner | Move / resize |
| Tools > End session | Closes everything and ends the session |

**Window** and **Icons** in the top bar do nothing: amiwm draws the Amiga menus but does not implement them.
**Workbench** (Execute Command, Quit) may not answer either, depending on the version; use **Tools**.

The port has no Keyboard module, so xbindkeys does the global keys, with the same ones as cwm:
`Super+Enter` terminal, `Super+w/e/o/v` Firefox, ranger, cmus and CopyQ, `Super+Shift+x` lock, `Print` / `Super+Print`,
volume and brightness. No key changes the screen: that is the mouse only.

amiwm covers the root window, so `~/.fehbg` is not used. The first screen shows `~/.wallpaper.png` if present, else the
installer's; the others, `~/.local/share/amiwm/2.png` to `4.png`. To try one: `amiwm-wallpaper image [screen]`.
