-- Internal panel (WUXGA 1920x1200): native 1.0 scale. A fractional scale made
-- XWayland clients (Steam, games) render at 1536x960 and get upscaled, which
-- left them blurry; at 1.0 everything renders at native resolution.
-- (find a monitor name/description with: hyprctl monitors)
hl.monitor({
	output = "eDP-1",
	mode = "1920x1200@60",
	position = "0x0",
	scale = 1,
})

-- Generic rule for any other monitor: preferred mode, automatic placement and
-- a scale chosen by Hyprland.
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})
