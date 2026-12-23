# amiwm

amiwm's license keeps it out of the package mirrors, so `pkg_add amiwm` finds nothing.
With a [ports tree](https://www.openbsd.org/faq/ports/ports.html) in `/usr/ports` (or `$PORTSDIR`),
`install.sh amiwm` builds and installs `x11/amiwm` with `doas make install`. Without one it says so,
applies the dotfiles anyway, and the session starts cwm until amiwm is there.

| Do this | Result |
|---|---|
| Hold the right button on the top bar | Menus; ours is **Tools** (terminal, Firefox, files, music, clipboard, volume, screenshot, lock, end session) |
| Click the backdrop, then `Alt` + the letter in the menu | The same, by keyboard |
| Click the button at the right end of the top bar | Next screen: Workbench, II, III, IV (new windows open in the one in front) |
| Drag the top bar down | The screen slides and shows the one behind it |
| Screens > New Screen / Delete Screen | One more screen (plain gray) / remove it, if it has no windows |
| Drag the title bar / the bottom right corner | Move / resize |
| Tools > End session | Closes everything and ends the session |

**Window** and **Icons** in the top bar do nothing: amiwm draws the Amiga menus but does not implement them.
**Workbench** (Execute Command, Quit) may not answer either, depending on the version; use **Tools**.

The port has no Keyboard module, so xbindkeys does the global keys, with the same ones as cwm:
`Super+Enter` terminal, `Super+w/e/o/v` Firefox, ranger, cmus and CopyQ, `Super+Shift+x` lock, `Print` / `Super+Print`,
volume and brightness. No key changes the screen: that is the mouse only.

amiwm covers the root window, so `~/.fehbg` is not used. The first screen shows `~/.wallpaper.png` if present, else the
installer's; the others, three of `~/.local/share/wm-installer/wallpapers/`. To try one: `amiwm-wallpaper image [screen]`.
