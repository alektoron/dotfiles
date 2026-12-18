-- Laptop (eDP-1)
hl.workspace_rule({ workspace = "2",  monitor = "eDP-1", default = true })
hl.workspace_rule({ workspace = "4",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "6",  monitor = "eDP-1" })

-- External Samsung (DP-7)
hl.workspace_rule({ workspace = "1",  monitor = "DP-7", default = true })
hl.workspace_rule({ workspace = "3",  monitor = "DP-7" })
hl.workspace_rule({ workspace = "5",  monitor = "DP-7" })

local pip = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$"
hl.window_rule({
    match = { title = pip },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
    move = { "(monitor_w*0.73)", "(monitor_h*0.72)" },
    size = { "(monitor_w*0.25)", "(monitor_h*0.25)" }
})

-- Disable blur for xwayland context menus
hl.window_rule({match = {class = "^()$", title = "^()$" },                   no_blur = true })

-- Disable blur for every window
hl.window_rule({match = {class = ".*" }, no_blur = true })

hl.window_rule({ match = { class = "code" }, workspace = 1 })

hl.window_rule({ match = { class = "kitty" }, workspace = 2 })
hl.window_rule({ match = { class = "Alacritty" }, workspace = 2 })
hl.window_rule({ match = { class = "org.wezfurlong.wezterm" }, workspace = 2 })
hl.window_rule({ match = { class = "foot" }, workspace = 2 })

hl.window_rule({ match = { class = "firefox" }, workspace = 3 })
hl.window_rule({ match = { class = "brave-browser" }, workspace = 3 })
hl.window_rule({ match = { class = "google-chrome" }, workspace = 3 })
hl.window_rule({ match = { class = "chromium" }, workspace = 3 })
hl.window_rule({ match = { class = "steam" }, workspace = 3 })
hl.window_rule({ match = { class = "steamwebhelper" }, workspace = 3 })

hl.window_rule({ match = { class = "telegram-desktop" }, workspace = 4 })
hl.window_rule({ match = { class = "org.telegram.desktop" }, workspace = 4 })
