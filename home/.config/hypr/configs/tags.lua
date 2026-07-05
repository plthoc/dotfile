-- Window tags: assign tags based on class
hl.window_rule({ name = "tag-mpv", match = { class = "^([Mm]pv|vlc)$" }, tag = "+multimedia_video" })
hl.window_rule({ name = "tag-settings-1", match = { class = "^(nm-applet|nm-connection-editor|blueman-manager|org.gnome.FileRoller)$" }, tag = "+settings" })
hl.window_rule({ name = "tag-settings-2", match = { class = "^(org.gnome.DiskUtility|wihotspot(-gui)?)$" }, tag = "+settings" })
hl.window_rule({ name = "tag-viewer-1", match = { class = "^(org.gnome.SystemMonitor)$" }, tag = "+viewer" }) -- system monitor
hl.window_rule({ name = "tag-viewer-2", match = { class = "^(org.gnome.Evince)$" }, tag = "+viewer" }) -- document viewer
hl.window_rule({ name = "tag-viewer-3", match = { class = "^(eog|org.gnome.Loupe)$" }, tag = "+viewer" }) -- image viewer
