# evilwm

A minimal floating window manager: colored frames only (yellow on focus), no bar, no menu.

| Keys / mouse | Action |
|---|---|
| Super+Return | terminal |
| Super+d | dmenu (run a program) |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v | CopyQ |
| Super+Shift+q or Super+Escape | close window |
| Super+f | maximize (again to restore) |
| Super+h/j/k/l | move window (with Shift: resize) |
| Super+i | show name and size of the window |
| Super+p | pin window to all desktops |
| Super+1..4 | virtual desktop |
| Super+Shift+1..4 | send window to desktop |
| Super+Shift+x | lock |
| Super+Shift+e | end session |
| Print, volume, brightness keys | screenshot to ~/Downloads, volume, brightness |
| Alt+left / right / middle drag or click | move / resize / lower |

Config: `~/.evilwmrc` (evilwm) and `~/.config/evilwm/xbindkeysrc` (program keys).

## Limits

- There is no menu: everything is a key.
- Tested only on Linux (evilwm 1.4.2, Xvfb). OpenBSD has 1.5: not tested, including the `bind` lines.
- Not tested: Firefox, cmus, dmenu, lock, screenshot, volume and brightness, close, maximize, pin, mouse.
