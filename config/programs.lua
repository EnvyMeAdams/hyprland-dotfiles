-- Default applications, used by keybinds.lua.

-- The first of these that's installed (so one repo works on machines with
-- different apps).
local function first_installed(...)
    for _, cmd in ipairs({ ... }) do
        -- Lua 5.1/LuaJIT return 0 on success, 5.2+ return true.
        local ok = os.execute("command -v " .. cmd .. " >/dev/null 2>&1")
        if ok == true or ok == 0 then
            return cmd
        end
    end
    return (select(1, ...))
end

return {
    terminal    = "kitty",
    fileManager = first_installed("nemo", "thunar"),
    browser     = "firefox",
}
