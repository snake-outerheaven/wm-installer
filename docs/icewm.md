# IceWM

Windows 95 look in Gruvbox: Start button, quick launch and taskbar.

| Keys / mouse | Action |
|---|---|
| Super+Enter | terminal (alacritty) |
| Super+D, Start button | Start menu |
| Super+W / E / O | Firefox / files (ranger) / music (cmus) |
| Super+V | show or hide the clipboard (copyq) |
| Super+Shift+Q | close |
| Super+F / Super+X / Super+N | fullscreen / maximize / minimize |
| Super+1..3, Super+Shift+1..3 | go to / send to workspace |
| Alt+Tab | next window |
| Super+Shift+X | lock |
| Super+Shift+E | quit (asks first: Alt+O confirms) |
| Print | screenshot in ~/Downloads |
| Volume and brightness keys | sndioctl, xbacklight |

`~/.icewm/theme` is a copy, not a link: IceWM rewrites it when you pick a theme.

## Limits

- Tested only on Linux with IceWM 3.4.5. OpenBSD has 4.2.0, a newer version: not tested.
- The OpenBSD port is built only for architectures with APM (amd64 is the usual case).
- The window buttons are the XPM files of IceWM's win95 theme, recolored.
- Not tested: OpenBSD, Firefox, ranger, cmus, copyq, i3lock, Print, volume and brightness keys.
