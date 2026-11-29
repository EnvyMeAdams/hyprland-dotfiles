-- Which workspaces go on which screen. Each machine keeps its own in
-- ~/.config/hypr/local/workspaces.lua (not in this repo). Without one, Hyprland
-- starts on workspace 1 of whatever screen is there.
-- (Rules naming a screen this machine doesn't have made Hyprland start on
-- workspace 11.) Example: config/examples/four-screens-workspaces.lua.

local own = (os.getenv("HOME") or "") .. "/.config/hypr/local/workspaces.lua"
pcall(dofile, own)
