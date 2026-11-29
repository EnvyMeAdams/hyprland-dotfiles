-- Monitors. Each machine keeps its own layout in ~/.config/hypr/local/monitors.lua
-- (not in this repo). Without one, every screen uses its best mode, side by side.
-- Example layouts: config/examples/.

local own = (os.getenv("HOME") or "") .. "/.config/hypr/local/monitors.lua"
if not pcall(dofile, own) then
    hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
end
