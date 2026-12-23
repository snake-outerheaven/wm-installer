# wm2

A minimal window manager with sideways tabs. It is configured only when compiled, so its gray
tabs and menu stay as they are: only the wallpaper, client colors and keys are set here.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d | session menu (dmenu): terminal, Firefox, files, music, run, lock, end session |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+x | lock |
| Print | screenshot to ~/Downloads |
| volume and brightness keys | sndioctl, xbacklight |
| Super+Shift+d | run a program (dmenu) |
| Super+Shift+e | end the session |
| left click on the background | wm2 menu: New (the terminal chosen when wm2 was compiled) and hidden windows |
| click on a tab | raise |
| square on the tab | hide (hold: close) |

Keys come from xbindkeys (~/.config/wm2/xbindkeysrc); the menu is ~/.local/bin/wm2-menu.

## Limits
- No workspaces, no maximize, no key to close: use the tab.
- Focus follows the pointer (as built on Debian; the port may be built differently).
- wm2's own menu cannot hold Firefox, lock or quit: use Super+d.
- Tested only on Linux with Debian's wm2 (version 4), not on OpenBSD. Tested: Super+Return,
  Super+d > Terminal and > End session. Tab and menu clicks, other entries and the lock were
  not run.
