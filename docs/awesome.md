# awesome

Tiling window manager in Lua: top bar, menu, tags I to IX and title bars, no helpers (Gruvbox dark).

| Key (Super = Windows key) | Action |
|---|---|
| `Super+Enter` | Terminal |
| `Super+d` | Menu: terminal, Firefox, files, music, lock, reload, end session (arrows, Enter) |
| `Super+w` / `Super+e` / `Super+o` | Firefox / ranger / cmus |
| `Super+v` | CopyQ history |
| `Super+Shift+q` / `Super+f` | Close window / fullscreen |
| `Super+j` / `Super+k` | Next / previous window |
| `Super+h` / `Super+l` | Narrow / widen the master column |
| `Super+Space` / `Super+Ctrl+Space` | Next layout / float this window |
| `Super+1..9` / `Super+Shift+1..9` | Go to tag / send window |
| `Print` / `Super+Print` | Screenshot of the screen / an area (to `~/Downloads`) |
| Volume and brightness keys | `sndioctl` / `xbacklight` |
| `Super+Shift+x` | Lock |
| `Super+Ctrl+r` / `Super+Shift+e` | Reload / end session |

| Mouse | Action |
|---|---|
| `menu`, a tag or a window name on the bar | Menu / go to tag / focus |
| `Super` + left / right drag | Move / resize |

Config: `~/.config/awesome/rc.lua` and `theme.lua`; check it with `awesome -k`.

## Limits

- Tested only on Linux, with awesome 4.3 (the port has the same version) on a virtual screen:
  start, wallpaper, `Super+Enter`, two menu items, `Super+1/2`, `Super+Shift+q`.
- Not tested: OpenBSD, the other keys and the mouse; Firefox, ranger, cmus, CopyQ and i3lock were not run.
- awesome may warn about the system D-Bus and "Unknown child"; both are harmless.
