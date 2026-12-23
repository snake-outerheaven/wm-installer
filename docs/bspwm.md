# bspwm

Binary tree tiling with wide gaps, keys in sxhkd, floating polybar (workspaces, title, date, time).

| Key (Super = Windows key) | Action |
|---|---|
| `Super+Enter` | Terminal |
| `Super+d` | Menu (dmenu): terminal, firefox, files, music, lock, end session |
| `Super+w` / `Super+e` / `Super+o` | Firefox / ranger / cmus |
| `Super+v` | CopyQ history |
| `Super+Shift+q` / `Super+f` | Close window / fullscreen |
| `Super+h/j/k/l` | Focus left / down / up / right |
| `Super+Shift+h/j/k/l` | Swap with that neighbor |
| `Super+Space` / `Super+t` | Float window / tiled or monocle |
| `Super+1..9` / `Super+Shift+1..9` | Go to workspace / send window |
| `Print` / `Super+Print` | Screenshot of the screen / an area (to `~/Downloads`) |
| Volume and brightness keys | `sndioctl` / `xbacklight` |
| `Super+Shift+x` | Lock |
| `Super+Shift+r` / `Super+Escape` | Reload bspwm / reload the keys |
| `Super+Shift+e` | End session |

| Mouse | Action |
|---|---|
| `Super` + left drag | Move (floating) or swap (tiled) |
| `Super` + middle / right drag | Resize by side / corner |
| Click a workspace on the bar | Go to it |

Config in `~/.config/bspwm/`: `bspwmrc` (must stay executable), `sxhkdrc`, `polybar.ini`, `menu.sh`.
The bar has no battery, network or CPU modules.

## Limits

- Tested only on Linux, with bspwm 0.9.10, sxhkd 0.6.2 and polybar 3.7.1 (the ports have 0.9.11,
  0.6.2 and 3.7.2), on a virtual screen: start, wallpaper, bar, `Super+Enter`, menu > terminal,
  `Super+1/2`, reload, `Super+Shift+q`, `Super+Shift+e`.
- Not tested: OpenBSD, the other keys and the mouse; Firefox, ranger, cmus, CopyQ and i3lock were not run.
