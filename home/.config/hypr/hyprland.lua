-- Hyprland 0.55 Lua Config
-- Migrated from hyprland.conf

------------------
---- MONITORS ----
------------------
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = 1.0,
})


---------------------
---- MY PROGRAMS ----
---------------------
local terminal    = "/usr/bin/kitty"
local fileManager = "/usr/bin/nautilus"
local menu        = "/usr/bin/rofi -show drun"


-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hypridle")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("XCURSOR_SIZE", "18")
hl.env("HYPRCURSOR_SIZE", "18")
hl.env("GTK_THEME", "adw-gtk3-dark")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")


-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 0,

        col = {
            active_border   = "rgba(808080ff)",
            inactive_border = "rgba(333333ff)",
        },

        resize_on_border = false,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.8,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled           = false,
            size              = 5,
            passes            = 3,
            ignore_opacity    = true,
            new_optimizations = true,
            special           = false,
            popups            = true,
            xray              = true,
            vibrancy          = 0.1696,
        },
    },
})


-----------------------
---- ANIMATIONS -------
-----------------------
hl.curve("myBezier",   { type = "bezier", points = { {0.05, 0.9},  {0.1, 1.05}  } })
hl.curve("been",       { type = "bezier", points = { {0.24, 0.9},  {0.25, 0.91}  } })
hl.curve("been2",      { type = "bezier", points = { {0, 0.94},    {0.5, 0.99}    } })
hl.curve("menu_decel", { type = "bezier", points = { {0.1, 1},     {0, 1}         } })
hl.curve("linear",     { type = "bezier", points = { {0.0, 0.0},   {1.0, 1.0}     } })
hl.curve("wind",       { type = "bezier", points = { {0.05, 0.9},  {0.1, 1.05}    } })
hl.curve("winIn",      { type = "bezier", points = { {0.1, 1.1},   {0.1, 1.1}     } })
hl.curve("winOut",     { type = "bezier", points = { {0.3, -0.3},  {0, 1}         } })
hl.curve("slow",       { type = "bezier", points = { {0, 0.85},    {0.3, 1}       } })
hl.curve("overshot",   { type = "bezier", points = { {0.7, 0.6},   {0.1, 1.1}     } })
hl.curve("bounce",     { type = "bezier", points = { {1.1, 1.6},   {0.1, 0.85}    } })
hl.curve("sligshot",   { type = "bezier", points = { {1, -1},      {0.15, 1.25}   } })
hl.curve("niceCurve",  { type = "bezier", points = { {0, 1.5},     {0.5, -1.0}    } })

hl.animation({ leaf = "global",     enabled = false })
hl.animation({ leaf = "windowsIn",  enabled = false, speed = 5,  bezier = "slow",     style = "popin" })
hl.animation({ leaf = "windowsOut", enabled = false, speed = 7,  bezier = "been",     style = "popin 70%" })
hl.animation({ leaf = "windowsMove", enabled = false, speed = 5, bezier = "wind",     style = "slide" })
hl.animation({ leaf = "border",     enabled = false, speed = 1,  bezier = "linear" })
hl.animation({ leaf = "fade",       enabled = false, speed = 5,  bezier = "overshot" })
hl.animation({ leaf = "workspaces", enabled = false, speed = 5,  bezier = "wind" })
hl.animation({ leaf = "windows",    enabled = false, speed = 5,  bezier = "bounce",   style = "popin" })


-----------------------
---- WINDOW RULES ----
-----------------------

-- Tag rules (from tags.conf)
hl.window_rule({ name = "tag-mpv",        match = { class = "^([Mm]pv|vlc)$" },                                        tag = "+multimedia_video" })
hl.window_rule({ name = "tag-settings-1", match = { class = "^(nm-applet|nm-connection-editor|blueman-manager|org.gnome.FileRoller)$" }, tag = "+settings" })
hl.window_rule({ name = "tag-settings-2", match = { class = "^(org.gnome.DiskUtility|wihotspot(-gui)?)$" },             tag = "+settings" })
hl.window_rule({ name = "tag-viewer-1",   match = { class = "^(org.gnome.SystemMonitor)$" },                            tag = "+viewer" })
hl.window_rule({ name = "tag-viewer-2",   match = { class = "^(org.gnome.Evince)$" },                                   tag = "+viewer" })
hl.window_rule({ name = "tag-viewer-3",   match = { class = "^(eog|org.gnome.Loupe)$" },                                 tag = "+viewer" })

-- Opacity and blur rules
hl.window_rule({ name = "noblur-multimedia", match = { tag = "multimedia_video.*" },                          no_blur = true })
hl.window_rule({ name = "opacity-multimedia", match = { tag = "multimedia_video.*" },                          opacity = "1.0" })
hl.window_rule({ name = "opacity-settings",   match = { tag = "settings.*" },                                  opacity = "0.8" })
hl.window_rule({ name = "opacity-nautilus",   match = { class = "^(org.gnome.Nautilus)$" },                    opacity = "0.8" })
hl.window_rule({ name = "opacity-editors",    match = { class = "^(gedit|org.gnome.TextEditor|mousepad)$" },    opacity = "0.9" })
hl.window_rule({ name = "opacity-pavu",       match = { class = "^(org.pulseaudio.pavucontrol)$" },            opacity = "0.9" })
hl.window_rule({ name = "opacity-kitty",      match = { class = "^(kitty)$" },                                 opacity = "0.9" })
hl.window_rule({ name = "opacity-discord",    match = { class = "^(discord|vesktop|org.telegram.desktop)$" },   opacity = "0.85 override 0.7 override 1 override" })
hl.window_rule({ name = "opacity-spotify",    match = { class = "^(Spotify)$" },                                opacity = "0.8 override 0.6 override 1 override" })
hl.window_rule({ name = "opacity-zen",        match = { class = "^(zen)$" },                                    opacity = "0.9 override 0.7 override 1 override" })

-- Float rules
hl.window_rule({ name = "float-settings",     match = { tag = "settings.*" },                    float = true })
hl.window_rule({ name = "float-viewer",       match = { tag = "viewer.*" },                      float = true })
hl.window_rule({ name = "float-multimedia",    match = { tag = "multimedia_video.*" },            float = true })
hl.window_rule({ name = "size-multimedia",     match = { tag = "multimedia_video.*" },            size = "900 506" })
hl.window_rule({ name = "float-pavucontrol",  match = { class = "^(org.pulseaudio.pavucontrol)$" }, float = true })
hl.window_rule({ name = "size-pavucontrol",   match = { class = "^(org.pulseaudio.pavucontrol)$" }, size = "50% 60%" })

-- Suppress maximize requests
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Fix XWayland dragging
hl.window_rule({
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

-- Popups and dialogues
hl.window_rule({ name = "float-save",  match = { title = "^(Save As|Save a File|Pick Files)$" },       float = true })
hl.window_rule({ name = "size-save",   match = { title = "^(Save As|Save a File|Pick Files)$" },       size = "50% 60%" })
hl.window_rule({ name = "center-save", match = { title = "^(Save As|Save a File|Pick Files)$" },       center = true })
hl.window_rule({ name = "float-open",  match = { initial_title = "(Open Files)" },                     float = true })
hl.window_rule({ name = "size-open",   match = { initial_title = "(Open Files)" },                     size = "70% 60%" })
hl.window_rule({ name = "float-shortcuts", match = { title = "^shortcuts$" },                           float = true, size = "700 600", center = true })

-- Float all windows by default (like a traditional floating WM)
hl.window_rule({ name = "float-all", match = { class = ".*" }, float = true })


-----------------------
---- LAYER RULES ------
-----------------------
hl.layer_rule({ name = "blur-waybar",           match = { namespace = "waybar" },                    blur = false })
hl.layer_rule({ name = "blur-logout",           match = { namespace = "logout_dialog" },             blur = true })
hl.layer_rule({ name = "blur-swaync-control",   match = { namespace = "swaync-control-center" },     blur = true })
hl.layer_rule({ name = "blur-swaync-notif",     match = { namespace = "swaync-notification-window" }, blur = true })
hl.layer_rule({ name = "xray-swaync-control",   match = { namespace = "swaync-control-center" },     xray = true })
hl.layer_rule({ name = "xray-swaync-notif",     match = { namespace = "swaync-notification-window" }, xray = true })


-----------------------
---- LAYOUT ----------
-----------------------
hl.config({
    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },
})


----------------
----  MISC  ----
----------------
hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },

    render = {
        new_render_scheduling = true,
    },
})


---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse   = 1,
        sensitivity    = -0.2,
        accel_profile  = "adaptive",
        force_no_accel = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

-- 3-finger workspace swipe
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- Per-device config
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

-- Core binds
hl.bind(mainMod .. " + Return",                                         hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Return",                                 hl.dsp.exec_cmd("[float; size 800 550] " .. terminal))
hl.bind(mainMod .. " + Q",                                              hl.dsp.window.close())
hl.bind(mainMod .. " + Slash",                                          hl.dsp.exec_cmd("/usr/bin/kitty --title shortcuts less ~/.config/hypr/shortcuts.txt"))
hl.bind("CTRL + ALT + Delete",                                          hl.dsp.exit())
hl.bind(mainMod .. " + E",                                              hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Space",                                          hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D",                                              hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P",                                              hl.dsp.window.pseudo())
hl.bind(mainMod .. " + R",                                              hl.dsp.exec_cmd("~/.config/hypr/scripts/wbrestart.sh"))
hl.bind(mainMod .. " + B",                                              hl.dsp.exec_cmd('xdg-open "https://"'))
hl.bind(mainMod .. " + L",                                              hl.dsp.exec_cmd("~/.config/hypr/scripts/hyprlock.sh"))
hl.bind(mainMod .. " + SHIFT + F",                                      hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + S",                                      hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh"))

-- HyprMod settings GUI
hl.bind("ALT + M",              hl.dsp.exec_cmd("~/.local/bin/hyprmod"))

-- Floating clock
hl.bind("ALT + T",              hl.dsp.exec_cmd("[float; size 400 200; center] kitty ~/.local/bin/tty-clock -cs -C 7"))
hl.bind(mainMod .. " + W",                                              hl.dsp.exec_cmd("~/.config/hypr/scripts/wppicker.sh"))
hl.bind(mainMod .. " + SHIFT + Q",                                      hl.dsp.exec_cmd("~/.config/hypr/scripts/KillActiveProcess.sh"))
hl.bind(mainMod .. " + C",                                              hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(mainMod .. " + CTRL + B",                                       hl.dsp.exec_cmd("~/.config/hypr/scripts/WaybarStyles.sh"))
hl.bind(mainMod .. " + ALT + B",                                        hl.dsp.exec_cmd("~/.config/hypr/scripts/WaybarLayout.sh"))
hl.bind(mainMod .. " + H",                                              hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + SHIFT + E",                                      hl.dsp.exec_cmd("/usr/bin/kitty /usr/bin/yazi"))

-- Move focus
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "d" }))

-- Move windows
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "d" }))

-- Resize windows
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -30, y = 0 }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 30,  y = 0 }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.resize({ x = 0,   y = -30 }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.resize({ x = 0,   y = 30 }))

-- Workspaces
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Mouse drag/resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media keys (locked + repeating for volume)
hl.bind("XF86AudioRaiseVolume",    hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --inc"),    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",    hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --dec"),    { locked = true, repeating = true })
hl.bind("XF86AudioMute",           hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",     hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh --inc"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",   hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh --dec"), { locked = true, repeating = true })

-- Media player (locked only)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- HyprMod managed settings
require("hyprland-gui")
