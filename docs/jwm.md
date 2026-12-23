# JWM

Top panel with pager, task list, load meter and clock; launcher dock on the left.

| Keys / mouse | Action |
|---|---|
| Super+Enter | terminal (alacritty) |
| Super+D, right click on the background, Menu button | menu |
| Super+W / E / O | Firefox / files (ranger) / music (cmus) |
| Super+V | show or hide the clipboard (copyq) |
| Super+Shift+Q | close |
| Super+F / Super+X / Super+N | fullscreen / maximize / minimize |
| Super+1..4, Super+Shift+1..4 | go to / send to workspace |
| Alt+Tab | next window |
| Drag title / border | move / resize |
| Super+Shift+R | reload the config |
| Super+Shift+X | lock |
| Super+Shift+E | quit (asks first: Enter confirms) |
| Print | screenshot in ~/Downloads |
| Volume and brightness keys | sndioctl, xbacklight |

The config is `~/.jwmrc`; its icons are in `~/.jwm/icons`.

## Limits

- Tested only on Linux with JWM 2.4.4. OpenBSD has 2.4.6: not tested.
- The load meter is `xload`.
- The small window previews in the pager partly cover the workspace name.
- Not tested: OpenBSD, Firefox, ranger, cmus, copyq, i3lock, Print, volume and brightness keys.
