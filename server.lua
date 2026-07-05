local QBCore = exports['qb-core']:GetCoreObject()

-- allowed restart warnings (in seconds)
local allowed = {
    [1800] = true, -- 30 min
    [900]  = true, -- 15 min
    [300]  = true, -- 5 min
}

RegisterNetEvent('txAdmin:events:scheduledRestart', function(data)
    local seconds = data.secondsRemaining

    -- ignore everything except 30 / 15 / 5 min
    if not allowed[seconds] then return end

    local minutes = math.floor(seconds / 60)

    local message = ("Tsunami in %d minutes."):format(minutes) -- The Message that goes under the title

    local players = QBCore.Functions.GetPlayers()

    for _, src in pairs(players) do
        exports["lb-phone"]:SendNotification(src, {
            app = "Weather", -- must match LB Phone Weather app id
            title = "YOUR SERVER NAME Weather Service", -- The Title For The Notification
            content = message
        })
    end
end)
