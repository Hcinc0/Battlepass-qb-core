-- Database va tavabe marbut be database

-- Ejad jadval dar surat adam vojood
CreateThread(function()
    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS `battlepass_progress` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `citizenid` varchar(50) NOT NULL,
            `points` int(11) DEFAULT 0,
            `completed` tinyint(1) DEFAULT 0,
            `reward_received` tinyint(1) DEFAULT 0,
            `last_activity` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
            PRIMARY KEY (`id`),
            UNIQUE KEY `citizenid` (`citizenid`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})
    
    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS `battlepass_rewards` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `citizenid` varchar(50) NOT NULL,
            `vehicle_model` varchar(50) NOT NULL,
            `received_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
            PRIMARY KEY (`id`),
            KEY `citizenid` (`citizenid`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], {})
    
    print('^2[OnyxPass]^7 Database ba movafaghiat ejad shod!')
end)

-- Daryaft pishraft player
function GetPlayerProgress(citizenid)
    local result = MySQL.Sync.fetchAll('SELECT * FROM battlepass_progress WHERE citizenid = ?', {citizenid})
    if result[1] then
        return result[1]
    else
        -- Ejad record jadid
        MySQL.Async.execute('INSERT INTO battlepass_progress (citizenid, points, completed, reward_received) VALUES (?, 0, 0, 0)', {citizenid})
        return {
            citizenid = citizenid,
            points = 0,
            completed = 0,
            reward_received = 0
        }
    end
end

-- Be rooz resani emtiaz player
function UpdatePlayerPoints(citizenid, points)
    MySQL.Async.execute('UPDATE battlepass_progress SET points = points + ?, last_activity = CURRENT_TIMESTAMP WHERE citizenid = ?', {points, citizenid})
end

-- Barresi takmil battle pass
function CheckBattlePassCompletion(citizenid)
    local progress = GetPlayerProgress(citizenid)
    if progress.points >= Config.BattlePass.RequiredPoints and progress.completed == 0 then
        MySQL.Async.execute('UPDATE battlepass_progress SET completed = 1 WHERE citizenid = ?', {citizenid})
        return true
    end
    return false
end

-- Daryaft tedad jaeize haye dade shode
function GetRewardCount()
    local result = MySQL.Sync.fetchAll('SELECT COUNT(*) as count FROM battlepass_rewards')
    return result[1] and result[1].count or 0
end

-- Sabt daryaft jaeize
function RegisterReward(citizenid, vehicleModel)
    MySQL.Async.execute('INSERT INTO battlepass_rewards (citizenid, vehicle_model) VALUES (?, ?)', {citizenid, vehicleModel})
end

-- Barresi daryaft ghabli jaeize
function HasReceivedReward(citizenid)
    local result = MySQL.Sync.fetchAll('SELECT * FROM battlepass_rewards WHERE citizenid = ?', {citizenid})
    return result[1] ~= nil
end
