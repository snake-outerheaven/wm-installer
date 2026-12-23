# fvwm3
Flat floating windows in Gruvbox dark, with a side panel: clock, 2x2 pager and program buttons.

| Keys / mouse | What it does |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d, click on the background | menu: programs, workspaces, lock, restart, end session |
| Super+w / e / o / v | Firefox / ranger / cmus / copyq |
| Super+Shift+q | close the window |
| Super+f | maximize (again: restore) |
| Super+1..4, pager, menu | workspace (code, web, media, extra) |
| Super+Shift+1..4 | send the window to a workspace |
| Alt+Tab | next window |
| Super+Shift+x / e | lock / end session |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super+left / right drag | move / resize |

Config: `~/.config/fvwm3/` (separate from fvwm2).

## Limits
- Tested only on Linux with fvwm3 1.0.6a at 1280x720; not on OpenBSD.
- The OpenBSD port has 1.1.0, newer than the tested one: check the pager and the panel there.
- Clicked in tests: the Terminal button. The pager and the other buttons were not clicked.
- Not tried: lock, Firefox, ranger, cmus, copyq, volume, brightness and Print keys, several monitors.
