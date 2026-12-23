# Window Maker

A NeXTSTEP desktop in Gruvbox dark: a dock on the right, a clip for workspaces, miniwindows.

| Key or mouse | What it does |
|---|---|
| Super+Return / Super+w | alacritty / Firefox |
| Super+e / Super+o | ranger / cmus |
| Super+d | run a command |
| Super+v | copyq |
| Super+Shift+q | close the window |
| Super+f | maximize, and back |
| Super+minus | miniaturize |
| Super+1..4, Super+Shift+1..4 | go to a workspace, send the window there |
| Alt+Tab, Super+Tab | next window, window list |
| Super+/ or right click on the background | root menu |
| Super+drag, left or right button | move, resize |
| Super+Shift+x | lock |
| Super+Shift+e, then Return | quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| Double click on a dock or clip icon | launch |

The program keys are shortcuts of root menu entries: change both in one place,
`~/GNUstep/Defaults/WMRootMenu`. Preferences (WPrefs) is in the Session menu.

## Settings

The files in `~/GNUstep/Defaults` are copied once, not linked: Window Maker rewrites them.
They take no comments. An existing `~/GNUstep` of yours is kept as it is, and then these keys
and colors are not applied: move it away and install again. The icons are in `~/.config/wmaker/icons`.

## Limits

- Tested only on Linux (Debian, Window Maker 0.96.0, the version of the OpenBSD port), in Xvfb.
- Not tested: OpenBSD itself, the dock and clip launchers, WPrefs, Firefox, ranger, cmus,
  copyq, the lock, sound, brightness and screenshot keys, mouse move and resize.
- There are four workspaces, so Super+5..9 do nothing.
