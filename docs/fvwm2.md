# fvwm2
CDE look: front panel with four workspaces, Motif frames, Gruvbox dark. Package `fvwm2` (not the old `fvwm` of base).

| Keys / mouse | What it does |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d, click on the background | menu: programs, wallpaper, help, lock, restart, end session |
| Super+w / e / o / v | Firefox / ranger / cmus / copyq |
| Super+Shift+q | close the window |
| Super+f | maximize (again: restore) |
| Super+1..4, panel buttons | workspace |
| Super+Shift+1..4 | send the window to a workspace |
| Alt+Tab | next window |
| Super+Shift+x / e | lock / end session |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super+left / right drag | move / resize |

Panel, left to right: clock, calendar (`cal`), files, terminal, local mail (`mail`), lock, workspaces,
EXIT (ends the session at once), Firefox, print queue (`lpq`), wallpaper menu, applications, help (`man fvwm2`).
The arrows above the icons open the menu. Config: `~/.config/fvwm2/`.

## Limits
- Tested only on Linux with fvwm 2.7.0 at 1280x720 (same version as the port); not on OpenBSD.
- Clicked in tests: terminal icon, one workspace button. The other icons were not clicked.
- Not tried: lock, Firefox, ranger, cmus, copyq, volume and brightness keys, window mouse actions.
- The panel is 1248 px wide: it does not fit a narrower screen. With several monitors it is centered on the whole area.
- The print queue only has something to show with lpd enabled; `mail` shows local mail only.
