# Adding a window manager or desktop

One folder in `wm/`, nothing to change in `install.sh`:

| File | What it is |
|---|---|
| `wm/NAME/.config/wm-installer/start/NAME.KIND` | The description and the start commands. KIND: `wm`, `de` (desktop) or `wayland` |
| `wm/NAME/...` | Its config, laid out as in `$HOME`; `stow` links it |
| `seed/NAME/...` | Only for files that the program itself rewrites: copied once, never overwritten. `@HOME@` becomes the real `$HOME` |
| `docs/NAME.md` | Keys, what is special, limits |
| `tests/NAME.sh` | Optional: more checks for `test-session.sh` |

The start file is read by `~/.xinitrc` with `.` and looks like this:

```sh
# about: one line, shown by install.sh -l
# packages: names for pkg_add, separated by spaces
# ports: category/port       only if there is no package
# wallpaper: 03-dunas        one of ~/.local/share/wm-installer/wallpapers
# process: name              only if the running process is not called like the program
# note: one line, shown at the end of the installation
command -v PROGRAM >/dev/null || return
helper &
exec PROGRAM
```

`sh test.sh` and `sh test-session.sh NAME` check it.
