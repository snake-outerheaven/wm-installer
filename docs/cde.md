# CDE

The Common Desktop Environment (2.5.4pre2), in `/usr/local/dt`, with a Gruvbox palette.

## Root steps, yours to decide

The port asks for these; the installer does none of them.

1. Put your hostname in `/etc/hosts`: `127.0.0.1 localhost HOST HOST.domain`
2. Add to `/etc/inetd.conf`:
   `dtspc stream tcp nowait root /usr/local/dt/bin/dtspcd dtspcd`
   `cmsd/2-5 dgram rpc/udp wait root /usr/local/dt/bin/rpc.cmsd rpc.cmsd`
3. `doas rcctl enable portmap inetd && doas rcctl start portmap inetd`

Security cost: two old daemons run **as root** and listen on the network, and both have a
history of remote root holes (dtspcd: CERT CA-2001-31; rpc.cmsd: CA-1999-08). portmap
opens one more port. Keep pf blocking them from outside, or do not do this on a machine
in an untrusted network. `rpc.ttdbserver` is not needed: leave it out.

| Key or mouse | Action |
|---|---|
| Super+Return | terminal (alacritty) |
| Super+d, right click on the background | menu: programs, lock, end session |
| Super+w / e / o / v | Firefox / ranger / cmus / CopyQ |
| Super+f / Super+Shift+f | maximize / restore |
| Super+Shift+q | close window |
| Super+1..4 | go to workspace |
| Super+Shift+1..4 | dialog to choose the window's workspaces |
| Super+Shift+x / Super+Shift+e | lock / end session |
| Super+left / right drag | move / resize |
| Print, volume and brightness keys | scrot, sndioctl, xbacklight |

## Limits

- **CDE was not run**: it was not installed where this was written, nor was
  `tests/cde.sh`. `dtwmrc` was only tried in Motif's mwm on Linux, with the CDE-only
  functions replaced. The palette and the other settings were not tried.
- If the colors are not Gruvbox, choose "Gruvbox" once in Style Manager > Color.
  A saved session keeps the colors it had.
- `~/.dtprofile` is not shipped: CDE creates it, without sourcing `~/.profile`. Keep it so
  if your profile runs `startx`.
- Do not append Xsession to `~/.xinitrc`, as the port README suggests: it already runs it.
- The wallpaper is the installer's default one, not the one in the start file.
