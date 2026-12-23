# Xfce

Xfce desktop in Gruvbox dark: one top panel, four workspaces, accent border on the focused window.

| Keys | Action |
|---|---|
| Super+Return / Super+d | terminal / application finder |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard (copyq) |
| Super+Shift+q or Alt+F4 | close |
| Super+f / Super+m | fullscreen / maximize |
| Alt+Tab | next window |
| Super+1..4 / Super+Shift+1..4 | go to workspace / send the window there |
| Super+Shift+x | lock (i3lock) |
| Super+Shift+e | log out dialog |
| Print | screenshot into ~/Downloads |
| Volume and brightness keys | sndioctl and xbacklight |
| Mouse | "Menu" on the panel: terminal, Firefox, files (Thunar), music, all applications, lock, end session |

The settings in `~/.config/xfce4` are copied once and then yours. If you already have Xfce
settings, those files are kept, so you get your keys and look, not these.
For shutdown and reboot: `doas rcctl enable messagebus && doas rcctl start messagebus`.
The theme is `~/.themes/wm-xfce` (colors over GTK's dark Adwaita, plus window frames).

## Limits

- Tested only on Linux (Xfce 4.18, Xvfb, 1280x720, no system bus); OpenBSD has 4.20.
- Not tested: OpenBSD itself, shutdown/reboot, locking, sound and brightness keys, real
  monitors and hotplug, the screensaver, notifications, GTK2 programs, copyq.
- The wallpaper is set for the monitors connected at login; pick it in Desktop settings for others.
- No battery indicator in the panel: `apm` in a terminal, or add a plugin from xfce-extras.
- dunst (from the shared base) and xfce4-notifyd both offer notifications; either may answer.
