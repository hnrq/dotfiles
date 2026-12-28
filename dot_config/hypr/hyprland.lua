-- Hyprland Lua Configuration
-- Migrated to Lua syntax (hyprland.lua) for Hyprland 0.55+ / 0.57 compatibility

-- Colors
local colors = require("themes.colors")

-- Monitors
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

-- Window Rules
hl.window_rule({
    name    = "noblur_title",
    match   = { class = "^()$", title = "^()$" },
    no_blur = true,
})

hl.window_rule({
    name    = "noblur_slop",
    match   = { class = "^(slop)$" },
    no_blur = true,
})

hl.window_rule({
    name    = "ghostty_opaque",
    match   = { class = "^(com\\.mitchellh\\.ghostty|ghostty)$" },
    opaque  = true,
    opacity = "1.0 override 1.0 override",
})

-- Workspaces
hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true, default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "DP-2", persistent = true })

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/autostart &")
end)

-- General Configuration
hl.config({
    general = {
        gaps_in     = 8,
        gaps_out    = 8, -- PANEL_HEIGHT - gap = 24 - 16 = 8
        border_size = 0,
        col = {
            active_border   = colors.color4 or "rgb(72BE44)",
            inactive_border = colors.color0 or "rgb(454946)",
        },
        layout = "dwindle",
    },

    dwindle = {
        -- 'pseudotile' was removed in Hyprland 0.55+ as it was non-functional
        preserve_split = true,
    },

    input = {
        kb_layout    = "us",
        kb_variant   = "intl",
        follow_mouse = 1, -- focus_follows_pointer true
        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll = false,
        },
    },

    decoration = {
        rounding           = 0,
        active_opacity     = 1.0,
        inactive_opacity   = 1.0,
        fullscreen_opacity = 1.0,

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            new_optimizations = true,
            ignore_opacity    = true,
            xray              = true,
        },

        shadow = {
            enabled      = true,
            range        = 30,
            render_power = 3,
            color        = 0x66000000,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Animation Curves (Beziers)
hl.curve("linear",          { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("md3_standard",    { type = "bezier", points = { {0.2, 0},     {0, 1}       } })
hl.curve("md3_decel",       { type = "bezier", points = { {0.05, 0.7},  {0.1, 1}     } })
hl.curve("md3_accel",       { type = "bezier", points = { {0.3, 0},     {0.8, 0.15}  } })
hl.curve("overshot",        { type = "bezier", points = { {0.05, 0.9},  {0.1, 1.1}   } })
hl.curve("crazyshot",       { type = "bezier", points = { {0.1, 1.5},   {0.76, 0.92} } })
hl.curve("hyprnostretch",   { type = "bezier", points = { {0.05, 0.9},  {0.1, 1.0}   } })
hl.curve("fluent_decel",    { type = "bezier", points = { {0.1, 1},     {0, 1}       } })
hl.curve("easeInOutCirc",   { type = "bezier", points = { {0.85, 0},    {0.15, 1}    } })
hl.curve("easeOutCirc",     { type = "bezier", points = { {0, 0.55},    {0.45, 1}    } })
hl.curve("easeOutExpo",     { type = "bezier", points = { {0.16, 1},    {0.3, 1}     } })

-- Animations
hl.animation({ leaf = "windows",          enabled = true, speed = 3,   bezier = "md3_decel",  style = "popin 60%" })
hl.animation({ leaf = "border",           enabled = true, speed = 10,  bezier = "default" })
hl.animation({ leaf = "fade",             enabled = true, speed = 2.5, bezier = "md3_decel" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 3.5, bezier = "easeOutExpo", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3,   bezier = "md3_decel",  style = "slidevert" })

-- Keybindings
local mainMod = "SUPER"

-- Quit Hyprland
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())

-- Screenshots
-- OSX style: Cmd+Shift+4 (SUPER+SHIFT+4) save to file, Cmd+Shift+Ctrl+4 (SUPER+CONTROL+SHIFT+4) to clipboard
hl.bind(mainMod .. " + SHIFT + 4",           hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/$(date +%s).png'))
hl.bind(mainMod .. " + CONTROL + SHIFT + 4", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("Print",                             hl.dsp.exec_cmd("grim ~/Pictures/$(date +%s).png"))
hl.bind("SHIFT + Print",                     hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/$(date +%s).png'))
hl.bind("CONTROL + SHIFT + Print",           hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("CONTROL + Print",                   hl.dsp.exec_cmd("grim - | wl-copy"))

-- Window Controls
hl.bind(mainMod .. " + X", hl.dsp.window.close())
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Switch workspace (SUPER + [0-9]) & Move active window to workspace (SUPER + SHIFT + [0-9])
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move focus
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move window
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Resize window
hl.bind(mainMod .. " + CONTROL + left",  hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + right", hl.dsp.window.resize({ x = 20, y = 0, relative = true }),  { repeating = true })
hl.bind(mainMod .. " + CONTROL + up",    hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + down",  hl.dsp.window.resize({ x = 0, y = 20, relative = true }),  { repeating = true })

-- Applications
hl.bind(mainMod .. " + space",          hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd("ghostty"))
hl.bind(mainMod .. " + Z",              hl.dsp.exec_cmd("ghostty"))
hl.bind(mainMod .. " + E",              hl.dsp.exec_cmd("ghostty -e ranger"))

-- Media keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0 && wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0 && wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),                                               { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                                                            { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                                                            { locked = true, repeating = true })
hl.bind("XF86Sleep",             hl.dsp.exec_cmd("systemctl suspend"),                                                                        { locked = true })

-- Config reload & Gaps
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.reload_config())
hl.bind(mainMod .. " + SHIFT + G", function()
    local cur = hl.get_config("general.gaps_in")
    local val = type(cur) == "table" and cur.top or cur
    local next_gap = (val == 0) and 8 or 0
    hl.config({
        general = {
            gaps_in  = next_gap,
            gaps_out = next_gap,
        },
    })
end)

-- Mouse window drag & resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
