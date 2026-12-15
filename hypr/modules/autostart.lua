------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar & awww-daemon & hypridle & /usr/lib/hyprpolkitagent/hyprpolkitagent")
	hl.exec_cmd("sleep 1 && waypaper --restore")
	--	hl.exec_cmd("sleep 3 && protonvpn-app --start-minimized")
	hl.exec_cmd("sleep 3 && solaar -w hide")
	hl.exec_cmd("swaync-daemon")
	hl.exec_cmd("sleep 1 && swaync")
	hl.exec_cmd("sleep 1 && swayosd-server")
end)
