# sway

i3 in Wayland: tabbed tiling, waybar, Gruvbox dark. Not started by ~/.xinitrc.

Start: stop xenodm (`doas rcctl stop xenodm`), log in on a text console and run
`sh ~/.config/wm-installer/start/sway.wayland` (it uses the port's startsway.sh).

| Key or mouse | Does |
|---|---|
| Super+Return | alacritty |
| Super+d | menu in the bar: t terminal, w Firefox, f files, m music, r run, l lock, q quit |
| Super+w, Super+e, Super+o | Firefox, ranger, cmus |
| Super+v | CopyQ |
| Super+Shift+q, Super+f | close, fullscreen |
| Super+h/j/k/l, +Shift | focus, move |
| Super+a, Super+s, Super+t | tabbed, stacking, split |
| Super+b, Super+Shift+v | split horizontal, vertical |
| Super+Shift+space | float |
| Super+1..9, Super+Shift+1..9 | go to / send to workspace |
| Super+Shift+x, Super+Shift+e, Super+Shift+r | lock (swaylock), quit, reload |
| Print | screenshot to ~/Downloads (grim) |
| Super+left / right drag | move / resize a floating window |

Volume keys use sndioctl. Locks after 5 idle minutes (swayidle).

## Limits

- No brightness keys: xbacklight is X only. Some ThinkPads change it in firmware.
- Needs a DRM driver (/dev/dri/card0). Firefox runs through Xwayland.
- Tested on Linux with sway 1.9 (the port has 1.12), headless with the pixman renderer:
  `sh tests/sway.sh` runs `sway -C`, starts it and presses keys with wtype.
- Not tested: OpenBSD, startsway.sh, a real screen, swaylock, swayidle, copyq, Firefox,
  volume keys, wmenu-run.
