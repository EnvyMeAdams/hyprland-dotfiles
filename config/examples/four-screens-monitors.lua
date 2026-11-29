-- Example: four screens (DP-2, HDMI-A-1 turned upright, DP-1, HDMI-A-2).
-- Copy to ~/.config/hypr/local/monitors.lua and adjust.

hl.monitor({
    output    = "DP-1",
    mode      = "1920x1080@60.00",
    position  = "3000x0",
    scale     = 1,
    transform = 0,
})

hl.monitor({
    output    = "HDMI-A-1",
    mode      = "1920x1080@100.00",
    position  = "1920x0",
    scale     = 1,
    transform = 3,
})

hl.monitor({
    output    = "HDMI-A-2",
    mode      = "1920x1080@60.00",
    position  = "4920x0",
    scale     = 1.5,
    transform = 0,
})

hl.monitor({
    output    = "DP-2",
    mode      = "1920x1080@180",
    position  = "0x0",
    scale     = 1,
    transform = 0,
})
