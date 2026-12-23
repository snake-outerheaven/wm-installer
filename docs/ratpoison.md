# Ratpoison

Keyboard-only tiling: the screen is split into frames, no decorations, Gruvbox dark.

| Key | Does |
|---|---|
| Super+Return | terminal |
| Super+d / Super+m | launcher (dmenu) / menu |
| Super+w / e / o / v | Firefox / ranger / cmus / CopyQ |
| Super+Shift+q | close window |
| Super+f / Super+Shift+f | only this frame / undo |
| Super+s / Super+Shift+s | split left-right / top-bottom |
| Super+r | remove frame |
| Super+arrows or h j k l | focus frame |
| Super+Tab | next window in the frame |
| Super+1..4 | workspaces |
| Super+Shift+1..4 | take the window to a workspace (follows it) |
| Super+Shift+x / Super+Shift+e | lock / end session (no question) |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndio, xbacklight |
| C-t, then a key | ratpoison's own keys (C-t ? lists them); c b e m, C-l as above |

There is no mouse menu. Workspaces come from the `rpws` script of the package.
Workspace 1 starts with three frames, the others with one.

## Limits

- Tested only on Linux (Debian) with ratpoison 1.4.9, the same version as the port.
- Tested: three frames, Super+Return, workspaces 1 and 2, send, close, menu entry
  and end session.
- Not tested: the other keys and menu entries, lock, volume, brightness,
  screenshot, `rpws` on OpenBSD.
- The message bar's border takes the text color, not `barbordercolor`.
- Super+Shift+1..4 assume a US layout.
