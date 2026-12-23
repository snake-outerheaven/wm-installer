# StumpWM

Keyboard tiling configured in Common Lisp: mode line on top, Gruvbox dark.

| Key | Does |
|---|---|
| Super+Return | terminal |
| Super+d / Super+m | run a command / menu |
| Super+w / e / o / v | Firefox / ranger / cmus / CopyQ |
| Super+Shift+q | close window |
| Super+f | fullscreen |
| Super+s / Super+Shift+s | split left-right / top-bottom |
| Super+r | remove frame |
| Super+arrows or h j k l | focus frame |
| Super+Tab | next window in the frame |
| Super+1..4 | workspaces (groups) |
| Super+Shift+1..4 | send window to a workspace |
| Super+Shift+x / Super+Shift+e | lock / end session (no question) |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndio, xbacklight |
| C-t, then a key | StumpWM's own keys (C-t ? lists them); c b e m, C-l as above |

There is no mouse menu. The first workspace starts with three frames. StumpWM
paints the root window itself, so the start file sets the wallpaper again.

## Limits

- Tested only on Linux (Debian) with StumpWM 22.11 on SBCL 2.2.9; the OpenBSD port
  is 26.11, much newer.
- Tested: split, wallpaper, Super+Return, workspaces 1 and 2, close, menu entry
  and end session.
- Not tested: the other keys and menu entries, sending windows, lock, volume,
  brightness, screenshot.
- Core X font only (no Xft). Super+Shift+1..4 assume a US layout.
- On Linux the first start compiles Lisp and takes a while.
