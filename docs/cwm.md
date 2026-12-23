# cwm

After editing `~/.cwmrc`: `cwm -n -c ~/.cwmrc` tests it, `Super+Shift+r` reloads.

**Auto groups:** only CopyQ, which shows in every group. Other programs open in the current group.
**App keys:** Super+w Firefox, Super+e ranger, Super+o cmus (find a window by name: Super+Tab).

**Battery:** `Super+i` shows the charge. Suspending on low battery needs `/etc`, so it stays out of
the repo and is optional: `doas rcctl enable apmd && doas rcctl set apmd flags -A -z 10 && doas rcctl restart apmd`.

| Key (Super = Windows key) | Action |
|---|---|
| `Super+Enter` | Terminal |
| `Super+d` | cwm launcher (`menu-exec`): searches the whole `$PATH` |
| `Super+Tab` | Switch window (cwm menu) |
| `Alt+Tab` / `Alt+Shift+Tab` | Cycle the windows of the group |
| `Super+/` | Program menu |
| `Super+Shift+w` | Hidden windows |
| `Super+s` | SSH to a host in `known_hosts` |
| `Super+v` | CopyQ history |
| `Super+i` | Time, date, volume and battery in a notification |
| `Super+g` | Current group in a notification |
| `Super+h/j/k/l` | Snap to an edge |
| `Super+Shift+h/j/k/l` | Move (60 px per press) |
| `Super+Ctrl+h/j/k/l` | Resize (60 px per press) |
| `Super+c` / `Super+m` / `Super+Shift+m` / `Super+f` | Center / maximize / maximize vertically / fullscreen |
| `Super+-` / `Super+p` / `Super+n` | Hide / pin to all groups / name it |
| `Super+Shift+q` | Close window |
| `Super+1..9` / `Super+Shift+1..9` | Go to group / send window |
| ``Super+` `` / `Super+←/→` | Previous group / cycle groups |
| `Print` / `Super+Print` | Screenshot of the screen / an area (`scrot`, to `~/Downloads`) |
| Volume and brightness keys | `sndioctl` / `xbacklight` |
| `Super+Shift+x` / `Super+Shift+r` / `Super+Shift+e` | Lock / reload cwm / quit |

| Mouse | Action |
|---|---|
| `Super` + left / right / middle | Move / resize / send to back |
| On the background: left / middle / right | Window / program / group menu |
