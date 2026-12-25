# fvwm

The fvwm 2.2.5 of OpenBSD base (`/usr/X11R6/bin/fvwm`), with **its default config in Gruvbox dark**: same
pager, menus, mouse and nine pages. It is not the `fvwm2` or `fvwm3` package: their configs do not work here.
Config: `~/.fvwmrc`; the top of the file says what changed. Manual: `fvwm(1)`.

| Key | Action (added to the default ones) |
|---|---|
| Super+Return / d | terminal (xterm) / run a program (dmenu) |
| Super+w / e / o / v | Firefox / ranger / cmus / clipboard history |
| Super+1..9 / Super+Shift+1..9 | go to page / send the window: 1 2 3 on top, 7 8 9 below, as in the pager |
| Alt+Tab / Alt+Shift+Tab | next / previous window of the page |
| Super+f / Super+Shift+q | maximize / close |
| Super+Shift+x / r / e | lock / restart fvwm / end the session, without asking |
| Print / Super+Print | screenshot of the screen / of an area picked with the mouse, to ~/Downloads |
| volume and brightness keys | sndioctl, xbacklight |

| Default ones worth knowing | Action |
|---|---|
| Ctrl+arrows | next page |
| pointer against the edge of the screen | next page (root menu > Fvwm Simple Config Ops turns it off) |
| click on the pager | go to that page |
| background: left / middle / right click | root menu / window operations / window list |
| Alt+F1..F8 | menus, iconify, move, resize, change window |
| title bar: drag / double click | move / lower |
| title buttons | left: window menu (double click closes); right: iconify, maximize |

## Limits
- Tested on Linux with the real 2.2.5, built from the OpenBSD sources. Not tested there: lock,
  volume and brightness keys, and most of the modules in the menu.
- Core X fonts only, no EWMH: other programs do not know the current page.
