# KDE Plasma

Plasma on X11 with a Gruvbox dark color scheme and a yellow accent.

| Keys (Super = Windows key) | Action |
|---|---|
| Super+Enter / Super+d | terminal / KRunner |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v | show copyq |
| Super+Shift+q or Alt+F4 | close the window |
| Super+f / Super+m | fullscreen / maximize |
| Super+1..9 / Super+Shift+1..9 | go to desktop / send window there |
| Super+Shift+x | lock (i3lock); Super+l is Plasma's own lock |
| Super+Shift+e | log out (asks first) |
| Print, volume, brightness | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super | application menu (also Lock and Log Out) |

Before the first login: `doas usermod -L kde your-user` (the kde-plasma package README; the
default login class is too small). For shutdown and reboot read that README too.

Settings in `~/.config` (kdeglobals, kwinrc, kglobalshortcutsrc...) are copies, yours from then
on. The color scheme, the key commands (`~/.local/share/applications/wm-kde-*.desktop`) and the
wallpaper helper are links. The wallpaper is set once, on the first login.

## Limits

- Tested only on Linux with Plasma 5.27. OpenBSD 8.0 has Plasma 6.7: not run. The shortcut file
  holds both formats; the Plasma 6 groups (`[services][...]`) were never exercised.
- Not tested: ck-launch-session, lock, volume, brightness, the Firefox/ranger/cmus/copyq keys,
  power actions.
- The panel is Plasma's default. Shift+number keys assume the US or ABNT2 symbols.
