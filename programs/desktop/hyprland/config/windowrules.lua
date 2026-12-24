
-- something important
hl.window_rule({
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

--# Alacritty
hl.window_rule({
    match = {
        class = "^(Alacritty)$",
    },
    float = true,
    size = "1284 900",
})

-- Thunar
hl.window_rule({
    match = {
        class = "^(Thunar)$",
    },
    float = true,
    size = "1200 800",
})

hl.window_rule({
    match = {
        class = "^(thunar)$",
    },
    float = true,
    size = "1200 800",
})


--# Bluetooth
hl.window_rule({
    match = {
        class = "^(.blueman-manager-wrapped)$",
    },
    float = true,
    size = "600 400",
})


--# Pavu Control
hl.window_rule({
    match = {
        class = "^(org.pulseaudio.pavucontrol)$",
        title = "^(Volume Control)$",
    },
    float = true,
})

--# Steam Window Rules
hl.window_rule({
    match = {
        class = "^(steam)$",
        title = "^(Steam Settings)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(steam)$",
        title = "^(Friends List)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(steam)$",
        title = "^(Steam)$",
    },
    float = false,
    workspace = "2",
})

hl.window_rule({
    match = {
        class = "title:^(.*Steam.*)$",
    },
    workspace = "2 silent",
})


--# Fluxer
hl.window_rule({
    match = {
        class = "^(app.fluxer.FluxerDesktop)$",
    },
    workspace = "3",
    workspace = "3 silent",
    float = true,
    size = "1500 1000",
})

-- Pear-Desktop YT Music
hl.window_rule({
    match = {
        class = "^(com.github.th_ch.youtube_music)$",
    },
    float = true,
    size = "1200 900",
    workspace = "3 silent",
})


--# Cool Retro Term
hl.window_rule({
    match = {
        class = "^(cool-retro-term.)$",
    },
    animation = "popin 75%",
})

-- Project Diablo II
hl.window_rule({
    match = {
        title = "^(Project Diablo 2 Launcher)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(Diablo II)$",
    },
    fullscreen = true;
})


--# Workspace Rules
hl.workspace_rule({
    workspace = "1",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "2",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "3",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "4",
    monitor = "HDMI-A-1",
})

-- Noctalia 
hl.window_rule({
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = "monitor_w*0.5625 monitor_h*0.85",
})
