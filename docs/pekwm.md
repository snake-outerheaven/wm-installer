# pekwm

Stacking window manager with tabbed frames, solid Gruvbox theme, no panel.

| Keys / mouse | Action |
|---|---|
| Super+Enter | terminal (alacritty) |
| Super+D, right click on the background | menu |
| Super+W / E / O | Firefox / files (ranger) / music (cmus) |
| Super+V | show or hide the clipboard (copyq) |
| Super+Shift+Q | close |
| Super+F / Super+X / Super+S | fullscreen / maximize / shade |
| Super+1..4, Super+Shift+1..4 | go to / send to workspace |
| Super+Tab | next tab in the frame |
| Super+Z, Super+A, Super+G | mark window, attach marked, detach tab |
| Alt+Tab | next window |
| Super+Shift+R | reload the config |
| Super+Shift+X | lock |
| Super+Shift+E | quit (no confirmation) |
| Print | screenshot in ~/Downloads |
| Volume and brightness keys | sndioctl, xbacklight |

Terminals whose window name starts with `tab` share one frame (`~/.pekwm/autoproperties`).

## Limits

- Tested only on Linux with pekwm 0.1.18. OpenBSD has 0.4.4, a much newer version.
- Unchecked on 0.4.4 (it was not run; the pekwm.se pages do not list the changes):
  - whether the config, keys, menu and theme syntax is still accepted as is;
  - the button hover color: the theme says `Hoover` (0.1.18), pekwm.se says `Hover`;
  - whether it rewrites files in `~/.pekwm` (they are links into the repository) or
    asks to update the config on first start;
  - the separate keys_menu, keys_moveresize and keys_inputdialog files that the port
    installs: here those sections stay in `keys`;
  - `pekwm_panel`, which the port ships: not configured, not started.
- From the port's file list only: `mouse_system` and `mouse_click`, which `mouse` includes,
  are installed in /etc/pekwm.
- Not tested: OpenBSD, Firefox, ranger, cmus, copyq, i3lock, Print, volume and brightness keys.
