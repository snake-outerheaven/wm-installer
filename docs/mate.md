# MATE

MATE desktop in Gruvbox dark: one top panel, four workspaces, accent border on the focused window.

| Keys | Action |
|---|---|
| Super+Return / Super+d | terminal / run dialog |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard (copyq) |
| Super+Shift+q | close |
| Super+f / Super+m | fullscreen / maximize |
| Super+1..4 / Super+Shift+1..4 | go to workspace / send the window there |
| Super+Shift+x | lock (i3lock) |
| Super+Shift+e | log out dialog |
| Print | screenshot into ~/Downloads |
| Volume and brightness keys | sndioctl and xbacklight |
| Mouse | panel: Applications, Places, System (log out); buttons for terminal, Firefox, files (Caja), music (cmus), lock |

The settings are loaded from `~/.config/mate/settings.dconf` on the first start only, over any
MATE settings you already have (saved first in `~/.config/mate/before-wm-installer.dconf`); later changes stay. To load them again, delete
`~/.config/mate/settings-loaded`. MATE needs the system bus:
`doas rcctl enable messagebus && doas rcctl start messagebus`.
The theme is `~/.themes/wm-mate` (colors over GTK's dark Adwaita, plus window frames).

## Limits

- Tested only on Linux (MATE 1.26, panel 1.27, Xvfb, 1280x720, no system bus); OpenBSD has 1.28.
- Without a system bus the panel does not register in time, so the desktop (wallpaper) and the
  logout dialog only work after about half a minute. Stock settings did the same.
- Not tested: OpenBSD itself, shutdown/reboot, locking, sound and brightness keys, the
  screensaver, notifications, GTK2 programs, copyq.
- No battery indicator was set up.
- dunst (from the shared base) and mate-notification-daemon both offer notifications.
