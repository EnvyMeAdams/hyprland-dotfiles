-- Example: a laptop's built-in screen (here a 2560x1600 240 Hz panel), plus
-- any screen plugged in later. Copy to ~/.config/hypr/local/monitors.lua.
hl.monitor({ output = "eDP-1", mode = "2560x1600@240", position = "0x0", scale = 1.6 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
