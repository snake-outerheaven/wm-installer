# Openbox

A stacking window manager with a tint2 panel, a dynamic system menu, in Gruvbox dark.

| Keys or mouse | Action |
|---|---|
| Super+Enter | terminal |
| Super+d, right click on the background | menu: programs, workspaces, system, lock, quit |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+q | close the window |
| Super+f / Super+m / Super+n | fullscreen / maximize / minimize |
| Super+Left, Super+Right | left half, right half |
| Alt+Tab | next window |
| Super+1..4 | go to workspace |
| Super+Shift+1..4 | send the window to a workspace |
| Super+Shift+r | reload |
| Super+Shift+x | lock |
| Super+Shift+e | quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, volume, brightness |
| Middle click on the background | window list |
| Super+left drag, Super+right drag on the frame | move, resize |
| Panel | Terminal, Firefox, Files, Music, workspaces, tray, clock |

`~/.config/openbox/autostart` starts the panel. XDG autostart entries are not run.

## Limits

- Tested only on Linux, with Openbox 3.6.1: Super+Enter, Super+d, Super+2, Super+Shift+q,
  Super+Shift+e, Quit from the menu, the panel, the system menu script, the wallpaper.
- tint2 is packaged only for some OpenBSD architectures (amd64 is expected to be one; not checked
  on a machine).
- Not tested: OpenBSD (including the system menu there), panel clicks, mouse actions, Firefox,
  ranger, cmus, copyq, i3lock, laptop keys, screenshot.
