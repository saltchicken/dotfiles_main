---@module 'hl'

--###############

--## MONITORS ###

--###############

-- See https://wiki.hypr.land/Configuring/Monitors/

local mainMod = "SUPER"

local mon_main = "DP-4"
local mon_below = "HDMI-A-3"
local mon_virtual = "VIRTUAL-1"

hl.monitor({
	output = mon_main,
	mode = "5120x1440@60",
	position = "0x0",
	scale = 1,
})

hl.monitor({
	output = mon_virtual,
	mode = "1920x1080@60",
	position = "5501x0",
	scale = 1,
})

hl.monitor({
	output = mon_below,
	mode = "2560x1600@60",
	position = "-5120x0",
	scale = 1,
})

hl.workspace_rule({
	workspace = 9,
	monitor = mon_virtual,
	default = true,
})

hl.workspace_rule({
	workspace = 10,
	monitor = mon_below,
	default = true,
})

hl.window_rule({
	name = "center-yad-ollama-vision",
	match = {
		class = "^yad$",
		title = "^Ollama Vision.*",
	},
	float = true,
	center = true,
})

hl.window_rule({
	name = "center-yad-select-images",
	match = {
		class = "^yad$",
		title = "^Select Image.*",
	},
	float = true,
	center = true,
})

--##################

--## MY PROGRAMS ###

--##################

local terminal = "kitty"

local fileManager = "dolphin"

local menu = "fuzzel"

--####################

--## ENVIRONMENT VARIABLES ###

--####################

hl.env("XCURSOR_SIZE", 24)

hl.env("HYPRCURSOR_SIZE", 24)

-- Qt environment
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

--####################

--## LOOK AND FEEL ###

--####################

-- Refer to https://wiki.hypr.land/Configuring/Variables/

-- https://wiki.hypr.land/Configuring/Variables/#general

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 0,
		-- https://wiki.hypr.land/Configuring/Variables/#variable-types for info about colors
		-- Set to true enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,
		-- Please see https://wiki.hypr.land/Configuring/Tearing/ before you turn this on
		allow_tearing = true,
		layout = "master",
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
	},
})

-- https://wiki.hypr.land/Configuring/Variables/#decoration

hl.config({
	decoration = {
		rounding = 0,
		rounding_power = 1.0,
		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
		-- https://wiki.hypr.land/Configuring/Variables/#blur
		blur = {
			enabled = false,
			size = 1,
			passes = 1,
			vibrancy = 0.1696,
		},
	},
})

-- https://wiki.hypr.land/Configuring/Variables/#animations

hl.config({
	animations = {
		enabled = false,
		-- Default curves, see https://wiki.hypr.land/Configuring/Animations/#curves
		--        NAME,           X0,   Y0,   X1,   Y1
		-- Default animations, see https://wiki.hypr.land/Configuring/Animations/
		--           NAME,          ONOFF, SPEED, CURVE,        [STYLE]
	},
})

hl.config({
	render = {
		direct_scanout = true,
	},
})

-- See https://wiki.hypr.land/Configuring/Dwindle-Layout/ for more

hl.config({
	dwindle = {
		preserve_split = true,
	},
})

-- See https://wiki.hypr.land/Configuring/Master-Layout/ for more

hl.config({
	master = {
		new_status = "slave",
		orientation = "center",
		slave_count_for_center_master = 0,
		mfact = 0.5,
		new_on_active = "after",
		drop_at_cursor = true,
	},
})

-- https://wiki.hypr.land/Configuring/Variables/#misc

hl.config({
	misc = {
		force_default_wallpaper = -1,
		-- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true,
		-- If true disables the random hyprland logo / anime girl background. :(
	},
})

--############

--## INPUT ###

--############

-- https://wiki.hypr.land/Configuring/Variables/#input

hl.config({
	input = {
		kb_layout = "us",
		follow_mouse = 1,
		touchpad = {
			natural_scroll = false,
		},
		-- 1. Ignore tiny mouse nudges inside the same window
		mouse_refocus = false,
		-- 2. Stop focus-stealing between tiled and floating windows
		float_switch_override_focus = 0,
	},
})

-- See https://wiki.hypr.land/Configuring/Gestures

-- TODO: manual review: gesture = 3, "horizontal", "workspace"

-- Example per-device config

-- See https://wiki.hypr.land/Configuring/Keywords/#per-device-input-configs for more

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

hl.device({
	name = "wacom-cintiq-16-pen",
	output = mon_below,
})

--##################

--## KEYBINDINGS ###

--##################

-- See https://wiki.hypr.land/Configuring/Keywords/

-- Example binds, see https://wiki.hypr.land/Configuring/Binds/ for more

hl.bind(mainMod .. " + " .. "RETURN", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + " .. "Q", hl.dsp.window.close())

hl.bind(
	mainMod .. " + " .. "M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)

hl.bind(mainMod .. " + " .. "E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + " .. "V", hl.dsp.window.float())

hl.bind(mainMod .. " + " .. "SPACE", hl.dsp.exec_cmd(menu))

-- Master Layout Controls

hl.bind(mainMod .. " + " .. "F", hl.dsp.layout("swapwithmaster"))

hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "h", hl.dsp.layout("swapnext"))

hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "l", hl.dsp.layout("swapprev"))

hl.bind(mainMod .. " + " .. "O", hl.dsp.layout("orientationcycle right center"))

-- False Fullscreen state
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 2, action = "toggle" }))

-- Toggle off Wacom
hl.bind(mainMod .. " + ALT + 0", hl.dsp.dpms({ action = "toggle", monitor = mon_below }))

hl.bind(mainMod .. " + ALT + 1", hl.dsp.dpms({ action = "toggle", monitor = mon_main }))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("sketchlayer"))

hl.bind(
	mainMod .. " + P",
	hl.dsp.exec_cmd(
		'sh -c \'f="$HOME/Pictures/screenshot-$(date +%F-%H%M%S).png"; grim -g "$(slurp)" "$f" && echo -n "$f" | wl-copy\''
	)
)

hl.bind(
	mainMod .. " + SHIFT + P",
	hl.dsp.exec_cmd(
		'sh -c \'f="$HOME/Pictures/screenshot-$(date +%F-%H%M%S).png"; grim -g "$(slurp)" "$f" && wl-copy < "$f"\''
	)
)

-- Ollama Vision Screenshot
hl.bind(mainMod .. " + CTRL + SHIFT + P", hl.dsp.exec_cmd("/home/saltchicken/.config/hypr/scripts/viz/viz.sh"))

-- Move focus with mainMod + arrow keys

hl.bind(mainMod .. " + " .. "h", hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + " .. "l", hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + " .. "k", hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + " .. "j", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9], move window with mainMod + SHIFT + [0-9]
local ws_keys = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 0 }
for i, key in ipairs(ws_keys) do
	local ws = (key == 0) and 10 or key
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = ws }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = ws }))
end

-- Example special workspace (scratchpad)

hl.bind(mainMod .. " + " .. "D", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "D", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll

hl.bind(mainMod .. " + " .. "mouse_down", hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mainMod .. " + " .. "mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging

hl.bind(mainMod .. " + " .. "mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind(mainMod .. " + " .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true })

-- Requires playerctl

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--#############################

--## WINDOWS AND WORKSPACES ###

--#############################

-- See https://wiki.hypr.land/Configuring/Window-Rules/ for more

-- See https://wiki.hypr.land/Configuring/Workspace-Rules/ for workspace rules

-- Example windowrules that are useful

hl.window_rule({
	name = "suppress-maximize-events",
	match = {
		class = ".*",
	},
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Hyprland-run windowrule

hl.window_rule({
	name = "move-hyprland-run",
	match = {
		class = "hyprland-run",
	},
	move = { 20, "monitor_h-120" },
	float = true,
})

-- Target specific apps for the large 1440p size

hl.window_rule({
	name = "default-1440p",
	match = {
		class = "^(kitty|dolphin)$",
	},
	pseudo = false,
	size = { 2560, 1440 },
	center = true,
})

-- 2. Force common file dialogues to float and center at a normal size

hl.window_rule({
	name = "center-file-dialogs",
	match = {
		title = "^(Open|Save|Confirm|Choose).*",
	},
	float = true,
	center = true,
	size = { 800, 600 },
})

-- Google Chrome: open floating at fixed position

hl.window_rule({
	name = "chrome-floating",
	match = {
		class = "google-chrome",
	},
	float = true,
	size = { 1405, 1141 },
	move = { 3686, 67 },
})

-- 3. Force system/authentication popups to float and center

hl.window_rule({
	name = "center-polkit",
	match = {
		class = ".*polkit.*",
	},
	float = true,
	center = true,
	size = { 500, 300 },
})

hl.window_rule({
	name = "kitty-magic",
	match = {
		class = "^magic-term$",
	},
	workspace = "special:magic",
	pseudo = true,
	size = { 1800, 1200 },
})

--###############################
--## STATEFUL FLOATING LOGIC   ##
--###############################

local single_instance_apps = {
	["org.freecad.FreeCAD"] = true,
	["krita"] = true,
}

-- Table to store our internal counts
local app_window_counts = {}

-- Event: Window Opens
hl.on("window.open", function(window)
	if not window or not window.class then
		return
	end

	local class = window.class

	if single_instance_apps[class] then
		-- Increment the count (or initialize to 1 if it doesn't exist yet)
		app_window_counts[class] = (app_window_counts[class] or 0) + 1

		-- If count is greater than 1, it's a popup
		if app_window_counts[class] > 1 then
			hl.exec_cmd("hyprctl dispatch setfloating")
			hl.exec_cmd("hyprctl dispatch centerwindow")
		end
	end
end)

-- Event: Window Closes
hl.on("window.close", function(window)
	if not window or not window.class then
		return
	end

	local class = window.class

	if single_instance_apps[class] then
		-- Decrement the count safely
		if app_window_counts[class] and app_window_counts[class] > 0 then
			app_window_counts[class] = app_window_counts[class] - 1
		end
	end
end)

--################################

--## Autostart ##

--################################

hl.on("hyprland.start", function()
	hl.exec_cmd("dunst")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("[workspace special:magic silent] kitty --class magic-term")
end)
