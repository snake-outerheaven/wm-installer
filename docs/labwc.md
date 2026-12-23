# labwc

Stacking compositor like Openbox: root menu, taskbar, Gruvbox dark. Not started by ~/.xinitrc.

Start: stop xenodm (`doas rcctl stop xenodm`), log in on a text console and run
`sh ~/.config/wm-installer/start/labwc.wayland`.

| Key or mouse | Does |
|---|---|
| Super+Return | alacritty |
| Super+d, right click on the background | root menu: terminal, Firefox, files, music, lock, quit |
| Super+w, Super+e, Super+o | Firefox, ranger, cmus |
| Super+v | CopyQ |
| Super+Shift+q, Super+f | close, fullscreen |
| Super+1..4, Super+Shift+1..4 | go to / send to workspace |
| Super+Shift+x, Super+Shift+e | lock (swaylock), quit |
| Alt+Tab | next window |
| Print | screenshot to ~/Downloads (grim) |
| Drag title / border | move / resize |

Volume keys use sndioctl. Locks after 5 idle minutes (swayidle).

## Limits

- No brightness keys: xbacklight is X only.
- The port has no start script: the start file sets what startsway.sh sets for sway
  (XDG_RUNTIME_DIR, DRM device, LIBSEAT_BACKEND=noop). Needs /dev/dri/card0.
- Tested on Linux with labwc 0.7.1, much older than the port's 0.20.3, headless with pixman:
  `sh tests/labwc.sh` starts it, uses keys and the menu with wtype. labwc has no config check.
- Not tested: OpenBSD, a real screen, mouse, swaylock, swayidle, copyq, Firefox, volume keys.
