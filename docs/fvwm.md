# fvwm

The fvwm 2.2.5 that comes in OpenBSD base (`/usr/X11R6/bin/fvwm`), in Gruvbox with four desks and a pager.
It is not the `fvwm2` or `fvwm3` package: their configs do not work here. Config: `~/.fvwmrc`; manual: `fvwm(1)`.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (xterm) |
| Super+d | run a program (dmenu) |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+1..4 / Super+Shift+1..4 | go to desk / send the window |
| Alt+Tab / Alt+Shift+Tab | next / previous window |
| Super+Shift+q / Super+f | close / maximize |
| Super+Shift+x / r / e | lock / restart fvwm / end the session |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| left or right click on the background | main menu |
| middle click on the background | window list |
| Super+left / right drag | move / resize |
| title bar: drag / double click | move / maximize |
| title buttons | left: window menu (double click closes); right: iconify, maximize |

## Limits
- **Not run with 2.2.5 yet.** The syntax was checked against the 2.2.5 manual and sources, and the
  session was tested on Linux with fvwm 2.7.0, which still reads the old syntax.
- Core X fonts only, no EWMH: other programs do not know the current desk.
