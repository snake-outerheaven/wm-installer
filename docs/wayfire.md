# wayfire

3D compositor in Wayland: cube, expo, scale, wobbly windows. Not started by ~/.xinitrc.

Start: stop xenodm (`doas rcctl stop xenodm`), log in on a text console and run
`sh ~/.config/wm-installer/start/wayfire.wayland`.

| Key or mouse | Does |
|---|---|
| Super+Return | alacritty |
| Super+d, "menu" in the bar | menu: terminal, Firefox, files, music, run, lock, quit |
| Super+w, Super+e, Super+o | Firefox, ranger, cmus |
| Super+v | CopyQ |
| Super+Shift+q, Super+f | close, fullscreen |
| Super+1..9, Super+Shift+1..9 | go to / take window to workspace |
| Super+Tab, Super+p | expo, scale |
| Ctrl+Alt+drag | rotate the cube |
| Super+Shift+x, Super+Shift+e | lock (swaylock), quit |
| Print | screenshot to ~/Downloads (grim) |

Volume keys use sndioctl. Locks after 5 idle minutes (swayidle).

## Limits

- **Never run**: it needs a GPU and the test machine has no /dev/dri. Treat the config as
  untried (port: 0.11.0).
- No brightness keys: xbacklight is X only. Quit is `pkill` of your own wayfire.
- `sh tests/wayfire.sh` checked only the menu entries for terminal, files and music (with a
  fake wmenu) and that each plugin exists in wayfire 0.8 on Linux. With /dev/dri it also
  starts wayfire and tries two keys; that part has never run.
