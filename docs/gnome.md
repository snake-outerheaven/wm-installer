# gnome

GNOME 49 on X11: dark, yellow accent (the closest to #d79921), four workspaces.

| Key | Does |
|---|---|
| Super+Return | alacritty |
| Super (tap) / Super+d | overview / application grid |
| Super+w, Super+e, Super+o | Firefox, ranger, cmus |
| Super+v | CopyQ |
| Super+Shift+q, Super+f | close, fullscreen |
| Super+1..4, Super+Shift+1..4 | go to / send to workspace |
| Super+Shift+x, Super+Shift+e | lock (i3lock), log out |
| Print | screenshot to ~/Downloads (scrot) |

Mouse and volume/brightness keys are GNOME's own. The dash has terminal, Firefox, files,
music and lock; log out is in the top right menu.

## Before the first start

As root: `rcctl enable messagebus && rcctl start messagebus`. Then `startx` (or xenodm).

The port's README asks for gdm (`rcctl disable xenodm; rcctl enable gdm`): without it GNOME's
own screen lock and session tracking do not work properly. gdm does not read ~/.xinitrc,
so run `sh ~/.config/gnome/setup.sh` once inside the session, and no idle i3lock is started.

## Settings

`~/.config/gnome/settings.ini` is loaded into dconf only while `~/.config/gnome/loaded`
is missing. Your later changes in Settings stay. It overwrites the same keys of an older
GNOME setup of yours, saved first in `~/.config/gnome/before-wm-installer.dconf`.

## Limits

- X11 only: the OpenBSD port builds mutter without its native (Wayland) backend. The X11
  session exists in 49; GNOME 50 removes it upstream (the port is held at 49).
- Tested on Linux with GNOME 46, under Xvfb, with a private bus standing in for the system
  bus. Checked: settings loaded, Super+Return, Super+f, Super+1/2, Super+Shift+q.
- Not tested: OpenBSD, GNOME 49, gdm, the accent color (46 ignores it), lock, log out,
  screenshot, volume, brightness, the dash launchers.
