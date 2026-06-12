hl.gesture({
    fingers = 3,
    direction = "pinch",
    action = "fullscreen"
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 5,
        gaps_workspaces = 50,

        border_size = 1,

        col = {
            active_border = {
                colors = { "rgba(33ccffee)", "rgba(00ff99ee)"},
                angle = 45
            },
            inactive_border = "rgba(595959aa)"
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",

        snap = {
            enabled = true
        }

    },

    decoration = {
        rounding = 3,
        rounding_power = 2,

        blur = {
            enabled = true,
            xray = true,
            special = false,
            new_optimizations = true,
            size = 10,
            passes = 3,
            brightness = 1,
            noise = 0.05,
            contrast = 0.89,
            vibrancy = 0.5,
            vibrancy_darkness = 0.5,
            popups = false,
            popups_ignorealpha = 0.6,
            input_methods = true,
            input_methods_ignorealpha = 0.8
        },
        shadow = {
            enabled = true,
            range = 20,
            offset = {0, 2},
            render_power = 10,
            color = "rgba(00000020)"

        },

        dim_inactive = true,
        dim_strength = 0.05,
        dim_special = 0.2
    },

    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = false
        -- precise_mouse_move = true,
    },

    cursor = {
        no_break_fs_vrr = 0,
        no_hardware_cursors = 0,
        zoom_factor = 1.0,
        inactive_timeout = 120,
        hide_on_key_press = true
    },
    input = {
        kb_layout = "us,ru",
        kb_variant = ",",
        kb_options = "grp:win_space_toggle",
        repeat_delay = 250,
        repeat_rate = 35,
        follow_mouse = 1,

        touchpad = {
            disable_while_typing = true,
            clickfinger_behavior = true,
            tap_to_click = true,
            scroll_factor = 1
        }
    },

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        focus_on_activate = true,
        on_focus_under_fullscreen = 2,
        allow_session_lock_restore = true,

    },

    xwayland = {
        force_zero_scaling = true
    }
})


hl.curve("easeOutQuint", {
    type = "bezier",
    points = {{0.23, 1}, {0.32, 1}}
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {{0.65, 0.05}, {0.36, 1}}
})

hl.curve("linear", {
    type = "bezier",
    points = {{0, 0}, {1, 1}}
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {{0.5, 0.5}, {0.75, 1}}
})

hl.curve("quick", {
    type = "bezier",
    points = {{0.15, 0}, {0.1,  1}}
})

-------------------
---- ANIMATION ----
-------------------

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 100,
    bezier = "default"
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5.39,
    bezier = "easeOutQuint"
})

-- windows

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4.79,
    bezier = "easeOutQuint"
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4.1,
    bezier = "easeOutQuint",
    style = "popin 87%"
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.49,
    bezier = "linear",
    style = "popin 87%"
})


-- fade

hl.animation({
    leaf = "fade",
    enabled = false,
    speed = 3.03,
    bezier = "quick"
})

hl.animation({
    leaf = "fadeIn",
    enabled = false,
    speed = 1.73,
    bezier = "almostLinear"
})

hl.animation({
    leaf = "fadeOut",
    enabled = false,
    speed = 1.46,
    bezier = "almostLinear"
})

-- layers

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3.81,
    bezier = "easeOutQuint"
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "fade"
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "fade"
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = false,
    speed = 1.79,
    bezier = "almostLinear"
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = false,
    speed = 1.39,
    bezier = "almostLinear"
})

-- workspaces

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade"
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 1.21,
    bezier = "almostLinear",
    style = "fade"
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade"
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7,
    bezier = "quick"
})