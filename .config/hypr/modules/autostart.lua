---------------------------------------------------------  AUTOSTART ------------------------------------------------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	------ seguridad y redes ----------
	hl.exec_cmd("nm-applet --indicator")
	hl.exec_cmd("hyprpolkitagent")
    ------ subsistema de wallpapers ( manejo de condicion de carrera)
	hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img $(grep '^wallpaper' ~/.config/waypaper/config.ini | cut -d= -f2 | xargs)")
	------- IGU -----------------
	hl.exec_cmd("swaync")
	hl.exec_cmd("waybar ")
end)
