# Enlightenment (E16)

The `enlightenment` package of OpenBSD is E16 (DR16, 1.0.32), a floating window manager,
not the newer EFL desktop (E17 and later), which has no port.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d | menu: terminal, Firefox, files, music, lock, end session |
| Super+w / e / o / v | Firefox / ranger / cmus / CopyQ |
| Super+f | maximize (toggle) |
| Super+Shift+q | close window |
| Super+1..4 / Super+Shift+1..4 | go to desktop / send window there |
| Super+Shift+x | lock |
| Super+Shift+e | end session |
| Print | screenshot to ~/Downloads |
| Volume and brightness keys | sndioctl, xbacklight |
| Click on the background | E16's own menus and settings |

## Limits

- **Not run at all**: E16 was not installed where this was written. Keys, menu, `eesh`
  commands and `tests/enlightenment.sh` come from E16's documentation.
- Only `xbindkeysrc` was run, on Linux, with stand-ins for the programs it calls.
- No Gruvbox theme: an E16 theme is a set of images. The window borders are E16's default.
- The theme's desktop background may cover the wallpaper after a change of desktop.
  If so, choose it in the background settings (middle click on the desktop).
- On first run E16 generates its menus in `~/.e16/menus`; ours is `wm-installer.menu`
  there. If E16's own menus are missing, move that file away and start E16 again.
