# twm

The classic X window manager (in base, /usr/X11R6/bin/twm), in Gruvbox with a window list.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (xterm) |
| Super+d | run a program (dmenu) |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+x | lock |
| Print / Super+Print | screenshot of the screen / of an area picked with the mouse, to ~/Downloads |
| volume and brightness keys | sndioctl, xbacklight |
| Super+Shift+q | close the window under the pointer |
| Super+f | maximize |
| Super+Shift+e | end the session |
| left click on the background | main menu: programs, lock, end session (hold and release) |
| middle / right click on the background | window operations / window list |
| Super+left / right drag | move / resize |
| drag the title bar | move |

## Limits
- No workspaces. Alacritty opens but takes no keys here (it has no WM_HINTS input hint).
- Focus follows the pointer: window keys act on the window under it.
- Title colors go by program name; only some have their own.
- In a UTF-8 locale twm logs "font for charset ... is lacking" warnings; harmless here.
- Tested only on Linux (Debian's twm), not on OpenBSD. Tested: Super+Return, the menu (Terminal,
  End session), Super+Shift+q and typing in the terminal. Other keys, programs and the lock were not run.
