# ctwm

twm with four workspaces (Base, Web, Code, Media), 3D borders and a window list, in Gruvbox.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d | run a program (dmenu) |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+x | lock |
| Print | screenshot to ~/Downloads |
| volume and brightness keys | sndioctl, xbacklight |
| Super+1..4 | go to workspace |
| Super+Shift+1..4 | send the window under the pointer there |
| Super+Left / Right | previous / next workspace |
| Super+Shift+q | close the window under the pointer |
| Super+f | maximize |
| Super+Shift+e | end the session |
| left click on the background | main menu: programs, lock, end session (hold and release) |
| middle / right click on the background | window operations / window list |
| Super+left / right drag | move / resize |

## Limits
- Focus follows the pointer: window keys act on the window under it.
- ctwm runs its config through m4. On Linux it logs "syscmd subprocess: No child processes"
  from m4 on start; harmless there.
- An unknown keyword makes ctwm skip the rest of its block: check with `ctwm --cfgchk`.
- Tested only on Linux with ctwm 4.1.0 (the version in ports), not on OpenBSD. Tested:
  Super+Return, Super+1..3, Super+Shift+3, Super+Shift+q, Super+Shift+e. Menu entries, other
  keys, programs and the lock were not run.
