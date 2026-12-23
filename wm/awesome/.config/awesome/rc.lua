-- awesome 4.3, Gruvbox dark. Test after editing: awesome -k
local gears = require("gears")
local awful = require("awful")
require("awful.autofocus")
local wibox = require("wibox")
local beautiful = require("beautiful")

beautiful.init(gears.filesystem.get_configuration_dir() .. "theme.lua")

local mod, term = "Mod4", "alacritty"
local lock = "/usr/local/bin/i3lock -c 282828"
awful.layout.layouts = { awful.layout.suit.tile, awful.layout.suit.tile.bottom,
                         awful.layout.suit.fair, awful.layout.suit.max,
                         awful.layout.suit.floating }

-- main menu: Super+d or "menu" on the bar; arrows and Enter work
local menu = awful.menu({ items = {
  { "  Terminal",    term },
  { "  Firefox",     "firefox" },
  { "  Files",       term .. " -e ranger" },
  { "  Music",       term .. " -e cmus" },
  { "  Lock",        lock },
  { "  Reload",      awesome.restart },
  { "  End session", function() awesome.quit() end },
}})

local function block(w, color)
  return wibox.widget {
    { w, left = 10, right = 10, widget = wibox.container.margin },
    fg = color, bg = "#3c3836", widget = wibox.container.background }
end

awful.screen.connect_for_each_screen(function(s)
  awful.tag({ "I","II","III","IV","V","VI","VII","VIII","IX" }, s, awful.layout.layouts[1])
  local layout = wibox.widget.textbox()
  local function update()
    layout.text = awful.layout.getname(awful.layout.get(s)) end
  tag.connect_signal("property::layout", update)
  tag.connect_signal("property::selected", update)
  update()
  s.bar = awful.wibar({ position = "top", screen = s })
  local launcher = block(wibox.widget.textbox(" menu "), "#fabd2f")
  launcher:buttons(awful.button({}, 1, function() menu:toggle() end))
  s.bar:setup {
    layout = wibox.layout.align.horizontal,
    { layout = wibox.layout.fixed.horizontal, spacing = 6,
      launcher,
      awful.widget.taglist { screen = s, filter = awful.widget.taglist.filter.all,
        buttons = awful.button({}, 1, function(t) t:view_only() end),
        style = { font = "Go Mono Bold 11" },
        widget_template = {
          { { id = "text_role", widget = wibox.widget.textbox },
            left = 9, right = 9, widget = wibox.container.margin },
          id = "background_role", widget = wibox.container.background } } },
    { awful.widget.tasklist { screen = s,
        filter = awful.widget.tasklist.filter.currenttags,
        buttons = awful.button({}, 1, function(c) client.focus = c; c:raise() end) },
      left = 16, right = 16, widget = wibox.container.margin },
    { layout = wibox.layout.fixed.horizontal, spacing = 6,
      block(layout, "#8ec07c"),
      block(wibox.widget.textclock("%d/%m/%Y"), "#83a598"),
      block(wibox.widget.textclock("%H:%M"), "#fabd2f") },
  }
end)

-- keys (mod = Super)
local k = awful.key
local function run(cmd) return function() awful.spawn(cmd) end end
local shot = "scrot -e 'mkdir -p ~/Downloads && mv $f ~/Downloads/'"
local shot_area = "scrot -s -e 'mkdir -p ~/Downloads && mv $f ~/Downloads/'"
local globals = gears.table.join(
  k({mod}, "Return", run(term)),
  k({mod}, "d", function() menu:toggle() end),
  k({mod}, "w", run("firefox")),
  k({mod}, "e", run(term .. " -e ranger")),
  k({mod}, "o", run(term .. " -e cmus")),
  k({mod}, "v", run("copyq toggle")),
  k({mod, "Shift"}, "x", run(lock)),
  k({mod, "Shift"}, "e", function() awesome.quit() end),
  k({mod, "Control"}, "r", awesome.restart),
  k({mod}, "j", function() awful.client.focus.byidx(1) end),
  k({mod}, "k", function() awful.client.focus.byidx(-1) end),
  k({mod}, "h", function() awful.tag.incmwfact(-0.05) end),
  k({mod}, "l", function() awful.tag.incmwfact(0.05) end),
  k({mod}, "space", function() awful.layout.inc(1) end),
  k({}, "Print", run(shot)),
  -- on release: scrot -s cannot grab while the key is still down
  k({mod}, "Print", function() end, run(shot_area)),
  k({}, "XF86AudioRaiseVolume", run("sndioctl -q output.level=+0.1")),
  k({}, "XF86AudioLowerVolume", run("sndioctl -q output.level=-0.1")),
  k({}, "XF86AudioMute", run("sndioctl -q output.mute=!")),
  k({}, "XF86AudioMicMute", run("sndioctl -q input.mute=!")),
  k({}, "XF86MonBrightnessUp", run("xbacklight -inc 10")),
  k({}, "XF86MonBrightnessDown", run("xbacklight -dec 10")))
for i = 1, 9 do
  globals = gears.table.join(globals,
    k({mod}, "#" .. i + 9, function()
      local t = awful.screen.focused().tags[i]; if t then t:view_only() end end),
    k({mod, "Shift"}, "#" .. i + 9, function()
      if client.focus then local t = client.focus.screen.tags[i]
        if t then client.focus:move_to_tag(t) end end end))
end
root.keys(globals)

local client_keys = gears.table.join(
  k({mod, "Shift"}, "q", function(c) c:kill() end),
  k({mod}, "f", function(c) c.fullscreen = not c.fullscreen; c:raise() end),
  k({mod, "Control"}, "space", awful.client.floating.toggle))
local client_buttons = gears.table.join(
  awful.button({}, 1, function(c) client.focus = c; c:raise() end),
  awful.button({mod}, 1, awful.mouse.client.move),
  awful.button({mod}, 3, awful.mouse.client.resize))

awful.rules.rules = {
  { rule = {}, properties = {
      border_width = beautiful.border_width, border_color = beautiful.border_normal,
      focus = awful.client.focus.filter, raise = true, screen = awful.screen.preferred,
      keys = client_keys, buttons = client_buttons, size_hints_honor = false,
      titlebars_enabled = true } },
  { rule_any = { class = { "copyq", "XClock", "XCalc" } }, properties = { floating = true } },
}

-- title bar with the window name
client.connect_signal("request::titlebars", function(c)
  awful.titlebar(c, { size = 24 }):setup {
    { align = "center", widget = awful.titlebar.widget.titlewidget(c) },
    layout = wibox.layout.flex.horizontal }
end)
client.connect_signal("focus",   function(c) c.border_color = beautiful.border_focus end)
client.connect_signal("unfocus", function(c) c.border_color = beautiful.border_normal end)
