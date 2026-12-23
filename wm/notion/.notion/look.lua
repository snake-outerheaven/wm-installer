-- Gruvbox dark look
if not gr.select_engine("de") then return end
de.reset()
local font="xft:Go Mono:size=11"
local function color(bg, fg, edge)
    return {background_colour=bg, foreground_colour=fg,
            highlight_colour=edge or bg, shadow_colour=edge or bg}
end
local function sub(name, t) return de.substyle(name, t) end
local base = color("#3c3836", "#ebdbb2", "#504945")
base.padding_pixels=4; base.highlight_pixels=1; base.shadow_pixels=1
base.border_style="elevated"; base.font=font; base.text_align="center"
de.defstyle("*", base)
de.defstyle("frame", {
    background_colour="#282828", transparent_background=true,
    padding_pixels=3, highlight_pixels=2, shadow_pixels=2, spacing=2,
    padding_colour="#504945", highlight_colour="#504945", shadow_colour="#504945",
    sub("active", {padding_colour="#d79921", highlight_colour="#d79921", shadow_colour="#d79921"}),
})
de.defstyle("frame-tiled", {padding_pixels=3, highlight_pixels=1, shadow_pixels=1, spacing=2})
de.defstyle("tab", {
    font=font, padding_pixels=5, spacing=2,
    sub("active-selected", color("#d79921", "#282828", "#fabd2f")),
    sub("active-unselected", color("#504945", "#ebdbb2", "#665c54")),
    sub("inactive-selected", color("#665c54", "#fbf1c7")),
    sub("inactive-unselected", color("#3c3836", "#a89984")),
    text_align="center",
})
local st = color("#282828", "#ebdbb2", "#3c3836")
st.font=font; st.padding_pixels=5; st.text_align="left"
de.defstyle("stdisp", st)
local menu = color("#3c3836", "#ebdbb2", "#665c54")
menu.font=font; menu.padding_pixels=6; menu.text_align="left"
de.defstyle("tab-menuentry", {text_align="left",
    sub("*-selected", color("#d79921", "#282828")),
    sub("*-unselected", color("#3c3836", "#ebdbb2")),
})
gr.refresh()
