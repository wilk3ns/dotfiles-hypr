local cursor_theme = "MacOS-Tahoe-Cursor"
local cursor_size = "24"

local function apply_cursor()
    hl.exec_cmd("hyprctl setcursor " .. cursor_theme .. " " .. cursor_size)
end

-- Run after default execs (Bibata) so macOS cursor wins
hl.on("hyprland.start", function ()
    apply_cursor()
    hl.exec_cmd("sleep 0.5 && hyprctl setcursor " .. cursor_theme .. " " .. cursor_size)
    hl.exec_cmd("sleep 2 && hyprctl setcursor " .. cursor_theme .. " " .. cursor_size)
end)
