local QBCore = exports['qb-core']:GetCoreObject()

-- Royedad baraye be rooz resani faaliat player
RegisterNetEvent('onyxpass:updateActivity', function(activityType)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    local citizenid = Player.PlayerData.citizenid
    local activity = Config.Activities[activityType]
    
    if not activity or not activity.enabled then return end
    
    -- Be rooz resani emtiaz
    UpdatePlayerPoints(citizenid, activity.points)
    
    -- Barresi takmil battle pass
    local completed = CheckBattlePassCompletion(citizenid)
    if completed then
        TriggerClientEvent('onyxpass:notify', src, 'success', Config.Messages['battlepass_completed'])
        TriggerClientEvent('onyxpass:battlepassCompleted', src)
    end
    
    -- Ersal be rooz resani be client
    local progress = GetPlayerProgress(citizenid)
    TriggerClientEvent('onyxpass:updateProgress', src, progress.points, Config.BattlePass.RequiredPoints)
end)

-- Royedad baraye daryaft jaeize
RegisterNetEvent('onyxpass:claimReward', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    local citizenid = Player.PlayerData.citizenid
    local progress = GetPlayerProgress(citizenid)
    
    -- Barresi takmil battle pass
    if progress.points < Config.BattlePass.RequiredPoints then
        TriggerClientEvent('onyxpass:notify', src, 'error', 'Shoma hanoz battle pass ra takmil nakarde id!')
        return
    end
    
    -- Barresi daryaft ghabli
    if HasReceivedReward(citizenid) then
        TriggerClientEvent('onyxpass:notify', src, 'error', Config.Messages['already_received'])
        return
    end
    
    -- Barresi mahdudiat tedad jaeize ha
    local rewardCount = GetRewardCount()
    if rewardCount >= Config.BattlePass.MaxRewardRecipients then
        TriggerClientEvent('onyxpass:notify', src, 'error', Config.Messages['reward_limit_reached'])
        return
    end
    
    -- Dadan jaeize
    local vehicleModel = Config.BattlePass.Reward.vehicle
    local vehicleProps = Config.BattlePass.Reward.vehicleProps
    
    -- Ezafe kardan mashin be garage
    MySQL.Async.execute([[
        INSERT INTO player_vehicles (citizenid, vehicle, hash, mods, plate, garage, state)
        VALUES (?, ?, ?, ?, ?, ?, ?)
    ]], {
        citizenid,
        vehicleModel,
        GetHashKey(vehicleModel),
        json.encode(vehicleProps),
        vehicleProps.plate or 'BATTLEPASS',
        'pillboxgarage',
        0
    })
    
    -- Dadan item haye ezafi
    if Config.BattlePass.Reward.items then
        for _, item in ipairs(Config.BattlePass.Reward.items) do
            if item.item == 'money' then
                Player.Functions.AddMoney('cash', item.amount)
            else
                Player.Functions.AddItem(item.item, item.amount)
            end
        end
    end
    
    -- Sabt daryaft jaeize
    RegisterReward(citizenid, vehicleModel)
    MySQL.Async.execute('UPDATE battlepass_progress SET reward_received = 1 WHERE citizenid = ?', {citizenid})
    
    -- Ettela resani
    TriggerClientEvent('onyxpass:notify', src, 'success', string.format(Config.Messages['reward_received'], vehicleModel))
    TriggerClientEvent('onyxpass:rewardClaimed', src)
end)

-- Royedad baraye daryaft pishraft
RegisterNetEvent('onyxpass:getProgress', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    local citizenid = Player.PlayerData.citizenid
    local progress = GetPlayerProgress(citizenid)
    
    TriggerClientEvent('onyxpass:updateProgress', src, progress.points, Config.BattlePass.RequiredPoints)
end)

-- Command baraye barresi pishraft (baraye admin)
QBCore.Commands.Add('battlepass', 'Barresi pishraft battle pass', {}, false, function(source, args)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    local citizenid = Player.PlayerData.citizenid
    local progress = GetPlayerProgress(citizenid)
    local rewardCount = GetRewardCount()
    
    TriggerClientEvent('chat:addMessage', src, {
        color = {255, 255, 0},
        multiline = true,
        args = {"[OnyxPass]", string.format("Emtiaz shoma: %d/%d | Jaeize haye dade shode: %d/%d", 
            progress.points, 
            Config.BattlePass.RequiredPoints,
            rewardCount,
            Config.BattlePass.MaxRewardRecipients
        )}
    })
end)

-- Command baraye tanzim emtiaz (baraye admin)
QBCore.Commands.Add('setbattlepass', 'Tanzim emtiaz battle pass (faghat admin)', {{name = 'id', help = 'Shenase player'}, {name = 'points', help = 'Emtiaz'}}, true, function(source, args)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    if not QBCore.Functions.HasPermission(src, 'admin') then
        TriggerClientEvent('onyxpass:notify', src, 'error', 'Shoma dastresi nadarid!')
        return
    end
    
    local targetId = tonumber(args[1])
    local points = tonumber(args[2])
    
    if not targetId or not points then
        TriggerClientEvent('chat:addMessage', src, {
            color = {255, 0, 0},
            args = {"[OnyxPass]", "Estefade: /setbattlepass [id] [points]"}
        })
        return
    end
    
    local TargetPlayer = QBCore.Functions.GetPlayer(targetId)
    if not TargetPlayer then
        TriggerClientEvent('onyxpass:notify', src, 'error', 'Player peida nashod!')
        return
    end
    
    local citizenid = TargetPlayer.PlayerData.citizenid
    MySQL.Async.execute('UPDATE battlepass_progress SET points = ? WHERE citizenid = ?', {points, citizenid})
    
    TriggerClientEvent('onyxpass:notify', src, 'success', string.format('Emtiaz player %s be %d tanzim shod', TargetPlayer.PlayerData.name, points))
    TriggerClientEvent('onyxpass:updateProgress', targetId, points, Config.BattlePass.RequiredPoints)
end)
