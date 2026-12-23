# LXQt

LXQt desktop with openbox as window manager, Gruvbox dark with a yellow accent.

| Keys (Super = Windows key) | Action |
|---|---|
| Super+Enter / Super+d | terminal / launcher (lxqt-runner) |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v | show copyq |
| Super+Shift+q or Alt+F4 | close the window |
| Super+f / Super+m / Super+- | fullscreen / maximize / minimize |
| Super+1..9 / Super+Shift+1..9 | go to desktop / send window there |
| Alt+Tab | next window |
| Super+Shift+x | lock (i3lock) |
| Super+Shift+r / Super+Shift+e | reload openbox / log out (asks first) |
| Print, volume, brightness | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super+drag left / right | move / resize |
| Right click or Super+/ / middle click | menu / window list (on the desktop) |

The right click opens the openbox menu; the desktop's own settings are in LXQt Configuration.

Settings are copies (yours to change): `~/.config/lxqt/` (panel, theme, openbox keys in
`openbox/rc.xml`), `~/.config/pcmanfm-qt/lxqt/settings.conf` (wallpaper). The theme files and the
desktop menu (`~/.config/lxqt/openbox/menu.xml`) are links. Plain openbox keeps `~/.config/openbox`.
The screen locks after 5 idle minutes (xidle + i3lock); XScreenSaver autostart is turned off.

## Limits

- Tested only on Linux with LXQt 1.4 and openbox 3.6.1. OpenBSD 8.0 has LXQt 2.5: not run.
- Not tested: the lock, volume and brightness keys, the Firefox/ranger/cmus/copyq keys,
  power actions (they need the permissions in the OpenBSD package READMEs).
- No volume plugin in the panel (it wants PulseAudio): use the volume keys.
