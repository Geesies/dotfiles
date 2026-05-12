--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "private_windows",
    match = {tag = "private"},
    no_screen_share = true,
    border_color = "rgb(ff0000) rgba(ff000099)",
})

hl.window_rule({
    name = "discord-special",
    match = { class = "^discord$" },
    workspace = "special:discord",
})

hl.window_rule({
    name = "music-special",
    match = { class = "^com\\.github\\.neithern\\.g4music$" },
    workspace = "special:music",
})

hl.workspace_rule({ workspace = "1", monitor = "HDMI-A-2", persistent = true})
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-2", persistent = true})
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-2", persistent = true})
hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true})
hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true})
hl.workspace_rule({ workspace = "6", monitor = "DP-1", persistent = true})
hl.workspace_rule({ workspace = "7", monitor = "DP-1", persistent = true})
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1", persistent = true})
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-1", persistent = true})
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1", persistent = true})
