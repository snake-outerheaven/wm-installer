# Lumina

A light Qt desktop (1.6.2) with Fluxbox as its window manager; Gruvbox window borders.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d | menu: terminal, Firefox, files, music, lock, end session |
| Super+Space | Lumina search |
| Super+w / e / o / v | Firefox / ranger / cmus / CopyQ |
| Super+f / Super+Shift+f | maximize / fullscreen |
| Super+Shift+q | close window |
| Super+1..4 / Super+Shift+1..4 | go to workspace / send window there |
| Super+Shift+x | lock |
| Super+Shift+e | end session |
| Print | screenshot to ~/Downloads |
| Volume and brightness keys | sndioctl, xbacklight |
| Right click on the desktop | Lumina's menu (its Leave button saves and logs out) |

## Limits

- **Lumina was not run**: it was not installed where this was written. Keys, menu, style
  and `tests/lumina.sh` were tried with plain Fluxbox 1.3.7 on Linux standing in for it.
- Not verified: that Lumina keeps the seeded `fluxbox-keys` and `fluxbox-init` on its
  first start. If keys do nothing, compare them with `seed/lumina` in the repository.
- Super+Shift+e kills the session: Lumina does not get to save anything.
- Lumina draws its own wallpaper over the installer's. To use ours, pick
  `~/.local/share/wm-installer/wallpapers/16-colonia.png` in Lumina's settings.
- Panel and Qt colors are Lumina's defaults. Idle lock is left to Lumina (xscreensaver).
