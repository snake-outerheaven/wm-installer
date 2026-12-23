-- Status bar at the bottom
mod_statusbar.create{
    screen=0, pos='bl', fullsize=true, systray=false,
    template=" notion | load %load_1min %load_5min %load_15min %filler%date ",
}
mod_statusbar.launch_statusd{
    date={ date_format='%a %d/%m/%Y  %H:%M' },
    load={},
}
