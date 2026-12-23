-- Notion: static tiling with tabbed frames (Gruvbox dark)
META="Mod4+"
ALTMETA="Mod1+"
ioncore.set{dblclick_delay=250, kbresize_delay=1500}
XTERM="alacritty"
dopath("cfg_defaults")
dopath("mod_statusbar")

-- First workspace: a large frame on the left, two stacked on the right
local function frame()
    return {type="WSplitRegion", regparams={type="WFrame", frame_style="frame-tiled"}}
end
local function split(dir, tls, brs, tl, br)
    return {type="WSplitSplit", dir=dir, tls=tls, brs=brs, tl=tl, br=br}
end
local function tiling(tree)
    return {managed={{type="WTiling", bottom=true, split_tree=tree}}}
end
ioncore.deflayout("default", tiling(split("horizontal", 55, 45,
    frame(), split("vertical", 1, 1, frame(), frame()))))
ioncore.deflayout("full", tiling(frame()))

-- Workspaces 2 to 4 start as one frame each
ioncore.get_hook("ioncore_post_layout_setup_hook"):add(function()
    local scr = ioncore.find_screen_id(0)
    local first = scr:mx_current()
    while scr:mx_count() < 4 do
        ioncore.create_ws(scr, {switchto=false}, "full")
    end
    if first then first:goto_focus() end
end)

-- Move the current tab to workspace n (to its first frame)
local function find_frame(reg)
    if obj_is(reg, "WFrame") then return reg end
    local found
    if reg.managed_i then
        reg:managed_i(function(r) found = find_frame(r); return found == nil end)
    end
    return found
end
function send_ws(cwin, n)
    local ws = ioncore.find_screen_id(0):mx_nth(n - 1)
    local target = ws and find_frame(ws)
    if target then target:attach(cwin, {switchto=true}) end
end

-- Free the default frame keys that are used below
defbindings("WFrame.toplevel", {
    kpress(META.."D", nil),
    kpress(META.."F", nil),
    kpress(META.."V", nil),
})
defbindings("WFrame", {
    kpress(META.."V", nil),
})
defbindings("WTiling", {
    kpress(META.."W", nil),
})

local function run(cmd) return "ioncore.exec_on(_, [["..cmd.."]])" end
local shot = "scrot -e 'mkdir -p ~/Downloads && mv $f ~/Downloads/'"

defbindings("WScreen", {
    kpress(META.."Return", run("alacritty")),
    kpress(META.."W", run("firefox")),
    kpress(META.."E", run("alacritty -e ranger")),
    kpress(META.."O", run("alacritty -e cmus")),
    kpress(META.."V", run("copyq toggle")),
    kpress(META.."Shift+X", run("/usr/local/bin/i3lock -c 282828")),
    kpress(META.."Shift+E", "ioncore.shutdown()"),
    kpress("Print", run(shot)),
    kpress("AnyModifier+XF86AudioRaiseVolume", run("sndioctl -q output.level=+0.1")),
    kpress("AnyModifier+XF86AudioLowerVolume", run("sndioctl -q output.level=-0.1")),
    kpress("AnyModifier+XF86AudioMute", run("sndioctl -q output.mute=!")),
    kpress("AnyModifier+XF86MonBrightnessUp", run("xbacklight -inc 10")),
    kpress("AnyModifier+XF86MonBrightnessDown", run("xbacklight -dec 10")),
})

defbindings("WMPlex.toplevel", {
    kpress(META.."D", "mod_query.query_exec(_)"),
    kpress(META.."Shift+Q", "WRegion.rqclose_propagate(_, _sub)", "_sub:non-nil"),
})

defbindings("WFrame.toplevel", {
    kpress(META.."F", "WGroup.set_fullscreen(_sub, 'toggle')", "_sub:WGroupCW"),
    kpress(META.."Left", "ioncore.goto_next(_, 'left')"),
    kpress(META.."Right", "ioncore.goto_next(_, 'right')"),
    kpress(META.."Up", "ioncore.goto_next(_, 'up')"),
    kpress(META.."Down", "ioncore.goto_next(_, 'down')"),
    kpress(META.."Shift+1", "send_ws(_sub, 1)", "_sub:non-nil"),
    kpress(META.."Shift+2", "send_ws(_sub, 2)", "_sub:non-nil"),
    kpress(META.."Shift+3", "send_ws(_sub, 3)", "_sub:non-nil"),
    kpress(META.."Shift+4", "send_ws(_sub, 4)", "_sub:non-nil"),
})
defbindings("WGroupCW", {
    kpress_wait(META.."F", "WGroup.set_fullscreen(_, 'toggle')"),
})

defmenu("mainmenu", {
    menuentry("Terminal", run("alacritty")),
    menuentry("Firefox",  run("firefox")),
    menuentry("Files",    run("alacritty -e ranger")),
    menuentry("Music",    run("alacritty -e cmus")),
    menuentry("Run...",   "mod_query.query_exec(_)"),
    menuentry("Lock",     run("/usr/local/bin/i3lock -c 282828")),
    submenu("Session",    "sessionmenu"),
})
defmenu("sessionmenu", {
    menuentry("Restart",     "ioncore.restart()"),
    menuentry("End session", "ioncore.shutdown()"),
})

-- Terminals fill the frame with no leftover gap
defwinprop{class="XTerm", ignore_resizeinc=true}
defwinprop{class="Alacritty", ignore_resizeinc=true}
