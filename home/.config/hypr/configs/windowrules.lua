-- Window rules: opacity, blur, float, size, etc.

-- BLUR
hl.window_rule({ name = "noblur-multimedia", match = { tag = "multimedia_video.*" }, no_blur = true })
hl.window_rule({ name = "opacity-multimedia", match = { tag = "multimedia_video.*" }, opacity = "1.0" })
hl.window_rule({ name = "opacity-settings", match = { tag = "settings.*" }, opacity = "0.8" })
hl.window_rule({ name = "opacity-nautilus", match = { class = "^(org.gnome.Nautilus)$" }, opacity = "0.8" })
hl.window_rule({ name = "opacity-editors", match = { class = "^(gedit|org.gnome.TextEditor|mousepad)$" }, opacity = "0.9" })
hl.window_rule({ name = "opacity-pavucontrol", match = { class = "^(org.pulseaudio.pavucontrol)$" }, opacity = "0.9" })
hl.window_rule({ name = "opacity-kitty", match = { class = "^(kitty)$" }, opacity = "0.9" })
hl.window_rule({ name = "opacity-discord", match = { class = "^(discord|vesktop|org.telegram.desktop)$" }, opacity = "0.85 override 0.7 override 1 override" })
hl.window_rule({ name = "opacity-spotify", match = { class = "^(Spotify)$" }, opacity = "0.8 override 0.6 override 1 override" })
hl.window_rule({ name = "opacity-zen", match = { class = "^(zen)$" }, opacity = "0.9 override 0.7 override 1 override" })

-- FLOAT
hl.window_rule({ name = "float-settings", match = { tag = "settings.*" }, float = true })
hl.window_rule({ name = "float-viewer", match = { tag = "viewer.*" }, float = true })
hl.window_rule({ name = "float-multimedia", match = { tag = "multimedia_video.*" }, float = true })
hl.window_rule({ name = "size-multimedia", match = { tag = "multimedia_video.*" }, size = "900 506" })
hl.window_rule({ name = "float-pavucontrol", match = { class = "^(org.pulseaudio.pavucontrol)$" }, float = true })
hl.window_rule({ name = "size-pavucontrol", match = { class = "^(org.pulseaudio.pavucontrol)$" }, size = "50% 60%" })

-- Suppress maximize requests
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Fix XWayland dragging issues
hl.window_rule({
    name = "fix-xwayland-drags",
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
hl.window_rule({ name = "float-save-dialog", match = { title = "^(Save As|Save a File|Pick Files)$" }, float = true })
hl.window_rule({ name = "size-save-dialog", match = { title = "^(Save As|Save a File|Pick Files)$" }, size = "50% 60%" })
hl.window_rule({ name = "center-save-dialog", match = { title = "^(Save As|Save a File|Pick Files)$" }, center = true })
hl.window_rule({ name = "float-open-dialog", match = { initial_title = "(Open Files)" }, float = true })
hl.window_rule({ name = "size-open-dialog", match = { initial_title = "(Open Files)" }, size = "70% 60%" })

-- Layer rules: blur and xray for surfaces
hl.layer_rule({ name = "blur-waybar", match = { namespace = "waybar" }, blur = false })
hl.layer_rule({ name = "blur-logout", match = { namespace = "logout_dialog" }, blur = true })
hl.layer_rule({ name = "blur-swaync-control", match = { namespace = "swaync-control-center" }, blur = true })
hl.layer_rule({ name = "blur-swaync-notif", match = { namespace = "swaync-notification-window" }, blur = true })
hl.layer_rule({ name = "xray-swaync-control", match = { namespace = "swaync-control-center" }, xray = true })
hl.layer_rule({ name = "xray-swaync-notif", match = { namespace = "swaync-notification-window" }, xray = true })
