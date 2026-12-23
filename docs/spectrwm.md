# spectrwm

Tiling in Gruvbox dark: master on top, stack below, gaps and its own bar at the bottom.

| Keys | What |
|---|---|
| Super+Return / Super+d | terminal / launcher (dmenu) |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v / Super+Shift+x | clipboard / lock |
| Super+Shift+q / Super+f | close / full screen |
| Super+1..9 / Super+Shift+1..9 | go to workspace / send window |
| Super+j / Super+k | next / previous window |
| Super+Shift+Return | swap with the master |
| Super+Space | change the layout |
| Super+q / Super+Shift+e | reload / quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super + left / right button | move / resize |

File: `~/.spectrwm.conf` (given with `-c`). Other default keys: spectrwm(1).

## Limits
- Tested on Linux only, with 3.5.1; OpenBSD 8.0 has 3.7.0.
- The bar shows only the current and busy workspaces (the full list came out broken in 3.5.1).
- Tested: start, wallpaper, Super+Return, Super+2, Print, Super+Shift+e.
- Not tested: the other keys, mouse, volume, brightness, lock, real alacritty, Firefox, ranger, cmus.
