-- Example: workspaces 1-5 on DP-2, 6-10 on HDMI-A-1 (goes with four-screens-monitors.lua).
-- Copy to ~/.config/hypr/local/workspaces.lua.
for ws = 1, 10 do
    local first = (ws == 1 or ws == 6)
    hl.workspace_rule({
        workspace = tostring(ws),
        monitor   = ws <= 5 and "DP-2" or "HDMI-A-1",
        default   = first or nil,
    })
end
