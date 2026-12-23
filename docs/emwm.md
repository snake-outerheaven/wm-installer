# emwm
Enhanced Motif window manager (mwm fork) in Gruvbox dark, with an icon box. **emwm itself was never run.**

| Keys / mouse | What it does |
|---|---|
| Super+Return | terminal (alacritty) |
| left or right button on the background | menu: programs, System (lock, volume), restart, end session |
| Super+d | the same menu (with a window focused, restart and end session are greyed out) |
| Super+w / e / o / v | Firefox / ranger / cmus / copyq |
| Super+Shift+q | close the window |
| Super+f | maximize (Alt+F5 restores) |
| Alt+Tab, Alt+Shift+Tab | next / previous window |
| Shift+Esc, right button on a frame | window menu |
| Super+Shift+x / e | lock / end session (asks first) |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |

No workspaces. Files: `~/.emwmrc`, `~/.config/emwm/Xresources` (class `Emwm`).

## Limits
- emwm was not available: neither this config nor `tests/emwm.sh` was run with it.
- Only the .emwmrc syntax and menu behavior were tried, with Motif's mwm on Linux (resources renamed
  to Mwm in a scratch copy): Super+Return, Super+d, Print, mute, end session by key and by menu.
  Greyed-out entries above were seen in mwm; emwm may differ.
- The port has emwm 1.3; the gallery photo of this look was taken with mwm.
- Wallpaper assumes emwm, like mwm, does not paint the root window.
