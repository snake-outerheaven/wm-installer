# WindowLab

A floating window manager with one top bar: taskbar, and menu while the right button is held.

| Keys / mouse | Action |
|---|---|
| Right button held on the bar | menu: terminal, Firefox, files, music, lock, end session |
| Left click on the bar | switch window |
| Title bar buttons | hide, maximize, close |
| Alt+F11 | full screen (again to restore) |
| Super+Return | terminal |
| Super+d | dmenu (run a program) |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v | CopyQ |
| Super+Shift+x | lock |
| Super+Shift+e | end session |
| Print, volume, brightness keys | screenshot to ~/Downloads, volume, brightness |

Menu: `~/.windowlab/windowlab.menurc`. Colors and font: on the command line in
`~/.config/wm-installer/start/windowlab.wm`. Keys: `~/.config/windowlab/xbindkeysrc`.

## Limits

- No workspaces, and no Super+Shift+q or Super+f: use the close button and Alt+F11.
- Focus is `#b57614`, not the usual `#d79921`: the light title text is hard to read on the lighter yellow.
- Tested only on Linux (WindowLab 1.40, Xvfb), the same version OpenBSD has; its OpenBSD build was not tested.
- Not tested: Firefox, ranger, cmus, dmenu, lock, screenshot, volume and brightness, title bar buttons.
