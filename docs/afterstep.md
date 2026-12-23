# AfterStep

A NeXTSTEP-style desktop in Gruvbox dark: a wharf on the left, a window list on top, a pager.

| Key or mouse | What it does |
|---|---|
| Super+Return / Super+w | alacritty / Firefox |
| Super+e / Super+o | ranger / cmus |
| Super+d, or left or right click on the background | menu |
| Super+v | copyq |
| Super+Shift+q | close the window under the pointer |
| Super+f | fullscreen, and back (window under the pointer) |
| Super+1..4, Super+Shift+1..4 | go to a desk, send the window under the pointer there |
| Super+Tab, middle click on the background | window list |
| Alt+Tab | next window |
| Super+drag, left or right button | move, resize |
| Super+Shift+x | lock |
| Super+Shift+r / Super+Shift+e | restart / quit (no question asked) |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |

## Settings

`~/.afterstep/autoexec`, `wharf` and `pager` are links to this repo.
The files in `~/.afterstep/non-configurable` are copies, because AfterStep's own tools replace
them: `0_feel` (keys, mouse, menu), `0_look` (fonts, frames), `0_colorscheme` and
`0_background`. To change the wallpaper, edit the image path in `0_background`: a wallpaper
picked with feh lasts only until you change desks.
Colors of the clock and the calculator: `~/.config/afterstep/Xresources`.
Go Mono is linked into `~/.afterstep/desktop/fonts` when the session starts.
AfterStep also writes caches in `~/.afterstep` and two `~/.gtkrc*_afterstep` files.

## Limits

- Tested only on Linux (Debian, AfterStep 2.2.12, the version of the OpenBSD port), in Xvfb.
- Not tested: OpenBSD itself, Firefox, ranger, cmus, the lock, mouse move and resize,
  clicking the wharf.
- Sound, brightness, screenshot and copyq keys were checked once, with stand-in programs.
- The wharf hides the button of a program that is not installed.
- Menu thumbnails are off (`MenuMiniPixmaps 0`): with them the first start took about a minute.
