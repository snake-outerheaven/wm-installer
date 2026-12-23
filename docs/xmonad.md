# xmonad

Haskell tiling in Gruvbox dark: three columns (master in the middle), gaps, lemonbar and a grid menu.

| Keys | What |
|---|---|
| Super+Return / Super+d | terminal / launcher (dmenu) |
| Super+g | grid menu: terminal, Firefox, files, music, lock, quit |
| Super+w / Super+e / Super+o | Firefox / ranger / cmus |
| Super+v / Super+Shift+x | clipboard / lock |
| Super+Shift+q / Super+f | close / full screen |
| Super+1..9 / Super+Shift+1..9 | go to workspace / send window |
| Super+j / Super+k | next / previous window |
| Super+Space / Super+b | next layout / hide the panel |
| Super+q / Super+Shift+e | recompile and restart / quit |
| Print, volume and brightness keys | screenshot to ~/Downloads, sndioctl, xbacklight |
| Super + left / right button | move / resize a floating window |

## First start
There is no package of the Haskell libraries: `ghc` and `cabal-install` compile `~/.xmonad/xmonad.hs`
with xmonad and xmonad-contrib downloaded from Hackage. The first `startx` does it in a plain xterm
(network needed, takes long). If it fails, the last build that worked starts, or cwm if there is none; to retry: `cd ~/.xmonad && cabal update && xmonad --recompile`.

## Limits
- Tested on Linux only, with xmonad 0.17.2, contrib 0.17.1 and GHC 9.4.7, compiled by `ghc` alone.
  OpenBSD 8.0 has xmonad 0.18.1 and GHC 9.10.3.
- **Not tested: the cabal build** (`~/.xmonad/build`, `xmonad-config.cabal`), so nothing of the first start on OpenBSD.
- GHC may need more memory than the login class allows (login.conf `datasize`).
- Not tested: the other keys, mouse, volume, brightness, lock, real alacritty, Firefox, ranger, cmus.
