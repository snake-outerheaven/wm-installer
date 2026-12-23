# Blackbox

A small, flat stacking window manager with a toolbar, in Gruvbox dark.

Blackbox has no key bindings: xbindkeys reads `~/.config/blackbox/xbindkeysrc`.

| Keys or mouse | Action |
|---|---|
| Super+Enter | terminal |
| Super+d | run a program (dmenu) |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+q | close the window |
| Super+f / Super+m | fullscreen / maximize |
| Super+1..4 | go to workspace |
| Super+Shift+1..4 | send the window to a workspace |
| Super+Shift+x | lock |
| Super+Shift+e | quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, volume, brightness |
| Right click on the background | menu: programs, workspaces, style, lock, quit |
| Middle click on the background | workspaces and windows |

`~/.blackboxrc` is copied once, not linked: Blackbox rewrites it.

## Limits

- Tested only on Linux, with Blackbox 0.70.1: Super+Enter, going to and sending to a workspace,
  Menu > Quit, Super+Shift+e, the wallpaper.
- Fullscreen and close were checked by sending the messages wmctrl sends, not with wmctrl or its keys.
- Not tested: OpenBSD, dmenu, Firefox, ranger, cmus, copyq, i3lock, laptop keys, screenshot.
- Keys do nothing while a Blackbox menu is open.
- `tests/blackbox.sh` clicks Quit by position, which assumes the Go Mono font.
