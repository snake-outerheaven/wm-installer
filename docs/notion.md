# Notion

Static tiling: fixed frames that hold tabs, Gruvbox dark, status bar.

| Key or mouse | Does |
|---|---|
| Super+Return | terminal |
| Super+d | run a command |
| Super+w / e / o / v | Firefox / ranger / cmus / CopyQ |
| Super+Shift+q | close the tab's window |
| Super+f | fullscreen (Super+q too) |
| Super+1..9 | workspaces (four exist) |
| Super+Shift+1..4 | send the window to that workspace |
| Super+arrows | focus another frame |
| Super+Tab | next frame |
| Super+i / Super+x | split the frame / remove it |
| Super+r | resize the frame (arrows, then Return) |
| F12 | menu |
| Super+Shift+x / Super+Shift+e | lock / end session (no question) |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndio, xbacklight |

Workspace 1 starts with three frames, 2 to 4 with one. An empty frame shows the
wallpaper. Notion saves the layout in `~/.notion/default-session--*` on exit and
restores it: delete that folder to get the initial layout back.

The first start shows Notion's welcome window: close it with "okay".

## Limits

- Tested only on Linux (Debian) with Notion 4.0.2; the OpenBSD port is 4.0.5, whose
  default keys may differ from the ones listed here.
- Tested: three frames, Super+Return, workspaces, send, menu entry and end session.
- Not tested: the other keys and menu entries, mouse, lock, volume, brightness,
  screenshot, the status bar's load values on OpenBSD.
