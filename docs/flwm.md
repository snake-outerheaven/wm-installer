# flwm

A tiny FLTK window manager: title bars on the left side, one menu on the background.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d | run a program (dmenu) |
| Super+w / e / o | Firefox / ranger / cmus |
| Super+v | clipboard history (copyq) |
| Super+Shift+x | lock |
| Print | screenshot to ~/Downloads |
| volume and brightness keys | sndioctl, xbacklight |
| Super+Shift+e | end the session |
| click on the background | menu: windows, programs, New desktop, Exit |
| title bar buttons | close and resize/maximize |

The programs of the menu are the scripts in ~/.wmx (a folder is a submenu). Keys come from
xbindkeys (~/.config/flwm/xbindkeysrc). Colors are command line options in the start file.

## Limits
- No Super key to close, maximize or change desktop: use the title bar and the menu.
- flwm has no separate color for the focused window, so there is no yellow accent on it; the
  menu highlight is white and the font is FLTK's own.
- ~/.wmx is also the menu folder of wmx.
- Tested only on Linux with a 2015 git snapshot of flwm 1.02; OpenBSD 8.0 has flwm 1.0.2.
  Tested: menu > Terminal, Super+Return, Super+Shift+e. Exit, desktops, the other menu
  entries and keys, and the lock were not run.
