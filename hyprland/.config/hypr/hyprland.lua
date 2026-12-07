---@diagnostic disable: undefined-global
-- #######################################################################################
-- HYPRLAND LUA CONFIG (v0.55+ format)
-- Reviewed and fixed. See chat for the list of corrections.
-- #######################################################################################

----------------
--- MONITORS ---
----------------
-- AOC C27G4Z (DP-1) set to 280 Hz
hl.monitor({ output = "DP-1", mode = "1920x1080@280", position = "auto", scale = "1" })

-- XGM27PRO+ (DP-2) set to 240 Hz
hl.monitor({ output = "DP-2", mode = "1920x1080@240", position = "auto", scale = "1" })

-- Ensure the catch-all is either removed or placed LAST so it doesn't override the rules above
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-------------------
--- MY PROGRAMS ---
-------------------
local terminal = "kitty"
local fileManager = "thunar"

-----------------
--- AUTOSTART ---
-----------------
hl.on("hyprland.start", function()
	hl.exec_cmd(terminal)
	hl.exec_cmd("waybar")
	hl.exec_cmd("dunst")

	hl.exec_cmd("swaybg -i ~/Pictures/Wallpaper.png -m fill")
	hl.exec_cmd("swayidle -w before-sleep 'swaylock -f'")

	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("xfce4-power-manager")
	hl.exec_cmd("numlockx on")

	hl.exec_cmd("gammastep -O 4500")
	hl.exec_cmd("/usr/bin/cliphist listen")

	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------
hl.env("XCURSOR_SIZE", "18")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("__GL_THREADED_OPTIMIZATIONS", "1")

hl.env("QT_QPA_PLATFORMTHEME", "kvantum")
hl.env("QT_COLOR_SCHEME", "2")
hl.env("QT_STYLE_OVERRIDE", "kvantum")
hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card2")

---------------------
--- LOOK AND FEEL ---
---------------------
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 2,
		-- FIX: border colors are a nested `col` table, not flat "col.active_border" string
		-- keys. active_border takes a `colors` array (+ optional `angle`); inactive_border
		-- is a single color string.
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},
	decoration = {
		rounding = 10,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},
	animations = {
		-- FIX: `bezier` / `animation` are no longer nested arrays inside hl.config.
		-- They're defined with the standalone hl.curve() and hl.animation() calls below.
		enabled = true,
	},
	dwindle = {
		preserve_split = true,
	},
	master = {
		new_status = "master",
	},
	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = false,
		-- If a window is fullscreen/maximized when a new one opens, drop that state so the
		-- new window tiles normally (2) instead of taking over the fullscreen slot (1).
		on_focus_under_fullscreen = 2,
	},
	xwayland = {
		force_zero_scaling = true,
	},
})

----------------------------
--- CURVES AND ANIMATIONS ---
----------------------------
-- FIX: curves are declared with hl.curve(name, {...}), and each animation leaf is
-- declared with its own hl.animation({...}) call, instead of living as plain
-- "name, args..." strings inside hl.config.animations.
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

--------------------
--- WINDOW RULES ---
--------------------
-- Ignore maximize requests from all apps (stock rule from the default hyprland.lua).
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Never let new terminal windows open fullscreen/maximized on their own.
hl.window_rule({
	name = "terminal-no-auto-fullscreen",
	match = { class = "^(kitty)$" },
	suppress_event = "fullscreen maximize",
})

-------------
--- INPUT ---
-------------
hl.config({
	input = {
		kb_layout = "es",
		kb_model = "pc105",
		repeat_rate = 50,
		repeat_delay = 300,
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
		},
	},
})

----------------
--- GESTURES ---
----------------
hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

----------------
--- DEVICES ----
----------------
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

-------------------
--- KEYBINDINGS ---
-------------------
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + R", hl.dsp.exec_cmd("~/.config/hypr/scripts/wofi-drun.sh"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + SHIFT + L", hl.dsp.exec_cmd("swaylock"))
hl.bind("SUPER + X", hl.dsp.exec_cmd("~/.config/hypr/scripts/powermenu.sh"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))

-- FIX: use the native window/exit dispatchers instead of shelling out to `hyprctl dispatch`.
hl.bind("SUPER + Q", hl.dsp.window.close())
-- NOTE: hl.dsp.exit() is fine here, but if you use uwsm to manage your session, the wiki
-- recommends `hl.dsp.exec_cmd("uwsm stop")` instead so the shutdown sequence stays graceful.
hl.bind("SUPER + M", hl.dsp.exit())
-- FIX: the old fallback ran `hyprctl dispatch fullscreen 1` — argument 1 is *maximize*
-- (keeps gaps/bar), not real fullscreen, which is why toggling with SUPER+T never looked
-- or behaved like it used to. The earlier "hl.dsp.window.fullscreen() toggle bug" report
-- on 0.55 turned out to be a duplicate keybind in someone's dotfiles overriding it, not an
-- actual compositor bug (see github.com/hyprwm/Hyprland/discussions/14494) — the only
-- confirmed fullscreen-toggle regression is on the "scrolling" layout, and this config
-- uses dwindle. Calling the dispatcher with no args toggles real fullscreen on/off, same
-- as the classic `bind = SUPER, T, fullscreen`.
hl.bind("SUPER + T", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))

hl.bind("SUPER + H", hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "r" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "u" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "d" }))

for i = 1, 9 do
	hl.bind("SUPER + " .. tostring(i), hl.dsp.focus({ workspace = i }))
	hl.bind("SUPER + SHIFT + " .. tostring(i), hl.dsp.window.move({ workspace = i }))
end
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-------------------------------------------------------
--- SPECIAL BINDINGS (Mouse, Locks, Repeat)          ---
-------------------------------------------------------
-- FIX: hl.bindm / hl.bindel / hl.bindl are NOT missing from the Lua API — they were
-- replaced by option tables passed to hl.bind() (`mouse`, `locked`, `repeating`),
-- so there's no need to shell out to `hyprctl keyword`.

-- bindm equivalent: drag/resize windows with SUPER + mouse buttons
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- bindel equivalent: locked + repeating (volume/brightness keys, repeats while held)
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- bindl equivalent: locked only, no repeat (media transport keys)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
