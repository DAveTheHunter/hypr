#!/usr/bin/env lua

-- Change "BAT1" to "BAT0" if your system uses a different identifier
local battery_path = "/sys/class/power_supply/BAT1/"

local function read_file(path)
    local file = io.open(path, "r")
    if not file then return nil end
    local content = file:read("*all")
    file:close()
    return content:gsub("%s+", "") -- Remove whitespace/newlines
end

while true do
    local capacity = tonumber(read_file(battery_path .. "capacity"))
    local status = read_file(battery_path .. "status")

    if capacity and status then
        -- Trigger critical alert at or below 15% when unplugged
        if status == "Discharging" and capacity <= 15 then
            -- Uses your default notification daemon (mako, swaync, etc.)
            os.execute('notify-send -u critical "Battery Low" "Level is at ' .. capacity .. '%!"')
            
            -- Sleep for 5 minutes before checking again to avoid spam
            os.execute("sleep 300") 
        else
            -- Normal check interval (every 60 seconds)
            os.execute("sleep 60")
        end
    else
        -- Fallback loop if battery paths fail temporarily
        os.execute("sleep 10")
    end
end

