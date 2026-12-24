local VERSION = 1.1

-- VERSION AND NAME CHECKER DON'T DELETE THIS IF YOU WANT TO RECEIVE NEW UPDATES
local name = "[^4nek_notify^7]"

local function checkVersion(status, latestVersion)
    -- GitHub may not answer: say it and carry on.
    local newest = status == 200 and tonumber(latestVersion)
    if not newest then
        print(name .. " could not check for updates.")
    elseif VERSION < newest then
        print(name .. " ^1is outdated.\nCurrent version: ^8" .. VERSION .. "\nNewest version: ^2" .. newest .. "\n^3Update^7: https://github.com/TtvNekix/nek_notify")
    else
        print(name .. " is updated.")
    end
end

local function showUpdates(status, updates)
    if status == 200 and updates then
        print(name .. " Last Updates \n[\n" .. updates .. "]")
    end
end

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    Wait(2000)
    PerformHttpRequest("https://raw.githubusercontent.com/TtvNekix/notifychecker/main/version", checkVersion, "GET")
    PerformHttpRequest("https://raw.githubusercontent.com/TtvNekix/notifychecker/main/updates", showUpdates, "GET")
end)
-----------------------------------
