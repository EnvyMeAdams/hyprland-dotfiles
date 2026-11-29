-- Example: workspaces 1-10 on a laptop's built-in screen.
-- Copy to ~/.config/hypr/local/workspaces.lua.
for ws = 1, 10 do
    hl.workspace_rule({
        workspace = tostring(ws),
        monitor   = "eDP-1",
        default   = (ws == 1) or nil,
    })
end
