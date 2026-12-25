# Adding a window manager

One folder in `wm/`, nothing to change in `install.sh`:

| File | What it is |
|---|---|
| `wm/NAME/.config/wm-installer/start/NAME.wm` | The description and the start commands |
| `wm/NAME/...` | Its config, laid out as in `$HOME`; `stow` links it |
| `docs/NAME.md` | Keys, what is special, limits |
| `tests/NAME.sh` | Optional: more checks for `test-session.sh` |

The start file is read by `~/.xinitrc` with `.` and looks like this:

```sh
# about: one line, shown by install.sh -l
# packages: names for pkg_add, separated by spaces
# wallpaper: 03-dunas        one of ~/.local/share/wm-installer/wallpapers
# note: one line, shown at the end of the installation
command -v PROGRAM >/dev/null || return
helper &
exec PROGRAM
```

`sh test.sh` and `sh test-session.sh NAME` check it.
