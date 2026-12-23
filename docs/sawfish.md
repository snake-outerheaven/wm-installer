# Sawfish

A floating window manager scripted in Lisp, with a small Gruvbox dark theme (focus: yellow title bar, red close button).

| Keys / mouse | Action |
|---|---|
| Super+Return | terminal |
| Super+d | dmenu (run a program) |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v | CopyQ |
| Super+Shift+q | close window |
| Super+f / Super+m | full screen / maximize |
| Super+1..9 | workspace |
| Super+Shift+1..9 | send window to workspace |
| Super+Shift+x | lock |
| Super+Shift+r / Super+Shift+e | restart / end session |
| Print, volume, brightness keys | screenshot to ~/Downloads, volume, brightness |
| Middle click on the background | menu: terminal, Firefox, files, music, lock, restart, end session |

Config: `~/.sawfish/rc`, `~/.sawfish/themes/Gruvbox/theme.jl`, menu colors in `~/.config/sawfish/gtkrc`.
In Sawfish bindings the Super key is written `Super-`, not `W-`.

## Limits

- Tested only on Linux (Sawfish 1.11.90, Xvfb). OpenBSD has 1.13.0: not tested.
- Shift+number reaches Sawfish as a symbol: Super+Shift+n is bound for the US layout plus the Brazilian 6. Other layouts need other names.
- The menu colors also apply to GTK2 programs started from Sawfish.
- On the Linux test machine an error window appears at start (`No such file or directory, gnome`). It was not checked on OpenBSD.
- Not tested: Firefox, ranger, cmus, dmenu, lock, screenshot, volume and brightness keys, full screen, maximize.
- The Sawfish configurator writes `~/.sawfish/custom`; the installer does not touch it.
