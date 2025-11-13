local QBCore = exports['qb-core']:GetCoreObject()
local PlayerData = {}
local currentPoints = 0
local requiredPoints = 0
local isTracking = false

-- Bar gozari dade haye player
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    PlayerData = QBCore.Functions.GetPlayerData()
    Wait(1000)
    TriggerServerEvent('onyxpass:getProgress')
    StartActivityTracking()
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    PlayerData = {}
    StopActivityTracking()
end)

-- Be rooz resani pishraft
RegisterNetEvent('onyxpass:updateProgress', function(points, required)
    currentPoints = points
    requiredPoints = required
    UpdateUI()
end)

-- Takmil battle pass
RegisterNetEvent('onyxpass:battlepassCompleted', function()
    PlaySoundFrontend(-1, "CHECKPOINT_PERFECT", "HUD_MINI_GAME_SOUNDSET", 1)
    QBCore.Functions.Notify(Config.Messages['battlepass_completed'], 'success', 5000)
end)

-- Daryaft jaeize
RegisterNetEvent('onyxpass:rewardClaimed', function()
    UpdateUI()
end)

-- Shoroo radyabi faaliat
function StartActivityTracking()
    if isTracking then return end
    isTracking = true
    
    CreateThread(function()
        local lastVehicle = nil
        local lastPosition = nil
        local activityCheckTimer = 0
        
        while isTracking do
            Wait(1000) -- Check har saniye
            
            local ped = PlayerPedId()
            local vehicle = GetVehiclePedIsIn(ped, false)
            local position = GetEntityCoords(ped)
            
            -- Radyabi ranandegi
            if vehicle ~= 0 and vehicle ~= lastVehicle then
                if GetPedInVehicleSeat(vehicle, -1) == ped then
                    TriggerServerEvent('onyxpass:updateActivity', 'driving')
                end
                lastVehicle = vehicle
            end
            
            -- Radyabi payade royi
            if vehicle == 0 then
                if lastPosition then
                    local distance = #(position - lastPosition)
                    if distance > 5.0 then -- Agar bish az 5 metr harekat karde
                        activityCheckTimer = activityCheckTimer + 1
                        if activityCheckTimer >= 30 then -- Har 30 saniye
                            TriggerServerEvent('onyxpass:updateActivity', 'walking')
                            activityCheckTimer = 0
                        end
                    end
                end
                lastPosition = position
            end
            
            -- Check monazam baraye faaliat
            if GetGameTimer() % Config.BattlePass.ActivityCheckInterval < 1000 then
                if vehicle ~= 0 then
                    TriggerServerEvent('onyxpass:updateActivity', 'driving')
                elseif IsPedOnFoot(ped) then
                    TriggerServerEvent('onyxpass:updateActivity', 'walking')
                end
            end
        end
    end)
    
    -- Radyabi tirandazi
    CreateThread(function()
        while isTracking do
            Wait(100)
            if IsPedShooting(PlayerPedId()) then
                TriggerServerEvent('onyxpass:updateActivity', 'shooting')
                Wait(2000) -- Jelo giri az spam
            end
        end
    end)
end

-- Tavaqof radyabi faaliat
function StopActivityTracking()
    isTracking = false
end

-- Command baraye baz kardan UI
RegisterCommand('battlepass', function()
    OpenBattlePassUI()
end, false)

-- Command baraye daryaft jaeize
RegisterCommand('claimreward', function()
    TriggerServerEvent('onyxpass:claimReward')
end, false)

-- Tabe baraye baz kardan UI
function OpenBattlePassUI()
    SendNUIMessage({
        action = 'open',
        points = currentPoints,
        required = requiredPoints,
        progress = (currentPoints / requiredPoints) * 100
    })
    SetNuiFocus(true, true)
end

-- Tabe baraye be rooz resani UI
function UpdateUI()
    SendNUIMessage({
        action = 'update',
        points = currentPoints,
        required = requiredPoints,
        progress = (currentPoints / requiredPoints) * 100
    })
end

-- Bastan UI
RegisterNUICallback('close', function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

-- Daryaft jaeize az UI
RegisterNUICallback('claimReward', function(data, cb)
    TriggerServerEvent('onyxpass:claimReward')
    cb('ok')
end)

-- Namayesh notification
RegisterNetEvent('onyxpass:notify', function(type, message)
    QBCore.Functions.Notify(message, type, 5000)
end)

-- Namayesh pishraft dar HUD
CreateThread(function()
    while true do
        Wait(1000)
        if PlayerData.citizenid then
            local progressPercent = (currentPoints / requiredPoints) * 100
            if progressPercent > 0 then
                -- Mitavanid in ra be HUD khod ezafe konid
            end
        end
    end
end)

