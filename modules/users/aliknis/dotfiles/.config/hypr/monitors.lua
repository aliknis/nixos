------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

-- Laptop screen (primary)
hl.monitor({
	-- output = "eDP-1",
	output = "",
	mode = "1920x1080@60", -- or "preferred"
	-- position = "0x0",
	-- scale = 1,
})

-- Projector on HDMI: duplicates the laptop screen
hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred", -- let the projector pick its native mode
	position = "auto",
	scale = 1,
	mirror = "eDP-1",
})

-- Fallback for any other screen you plug in (USB-C/DP projectors, etc.): mirror too
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
	mirror = "eDP-1",
})
