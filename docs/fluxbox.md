# Fluxbox

A stacking window manager with tabbed windows and a toolbar, in Gruvbox dark.

| Keys or mouse | Action |
|---|---|
| Super+Enter | terminal |
| Super+d, right click on the background | menu: programs, workspaces, style, lock, quit |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+q | close the window |
| Super+f / Super+m / Super+n | fullscreen / maximize / minimize |
| Super+Tab, Super+Shift+Tab | next, previous tab |
| Super+g | take the window out of its tab group |
| Alt+Tab | next window |
| Super+1..4 | go to workspace |
| Super+Shift+1..4 | send the window to a workspace |
| Super+Shift+r | reload |
| Super+Shift+x | lock |
| Super+Shift+e | quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, volume, brightness |
| Middle drag a title onto another | group them as tabs |
| Super+left drag, Super+right drag | move, resize |
| Middle click on the background | workspaces |

`~/.fluxbox/init` is copied once, not linked: Fluxbox rewrites it. Keys, menu and style are
links in `~/.config/fluxbox`; the unused defaults Fluxbox puts in `~/.fluxbox` can be ignored.

## Limits

- Tested only on Linux, with Fluxbox 1.3.7: Super+Enter, Super+d, Super+2, Super+Shift+q,
  Super+Shift+e, Quit from the menu, the wallpaper.
- Not tested: OpenBSD, tabs, mouse actions, Firefox, ranger, cmus, copyq, i3lock, laptop keys,
  screenshot.
