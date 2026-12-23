# herbstluftwm

Manual tiling in Gruvbox dark: frames stay visible even when empty, tabbed windows, lemonbar on top.

| Keys | What |
|---|---|
| Super+Return / Super+d | terminal / launcher (dmenu) |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v / Super+Shift+x | clipboard / lock |
| Super+Shift+q / Super+f | close / full screen |
| Super+1..9 / Super+Shift+1..9 | go to tag / send window |
| Super+h j k l / Super+Shift+h j k l | focus / move window |
| Super+Tab | next window in the frame |
| Super+i / Super+u / Super+r | split right / split below / remove frame |
| Super+Space | change the frame's layout |
| Super+Shift+r / Super+Shift+e | reload / quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super + left / right button | move / resize a floating window |

Files: `~/.config/herbstluftwm/autostart` and `panel.sh`.

## Limits
- Tested on Linux only, with 0.9.5; OpenBSD 8.0 has 0.9.6.
- Tested: start, wallpaper, Super+Return, Super+2, panel window, Super+Shift+e.
- Not tested: the other keys, mouse, volume, brightness, lock, real alacritty, Firefox, ranger, cmus.
