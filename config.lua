Config = {}

-- Tanzimat Asli
Config.Locale = 'fa' -- Zaban Farsi

-- Tanzimat Battle Pass
Config.BattlePass = {
    -- Name Mashin Jaeize
    RewardVehicle = 'neon', -- Esm Mashin ke mikhahid jaeize bedahid
    
    -- Tedad Afradi ke mitavanand jaeize ra daryaft konand
    MaxRewardRecipients = 10, -- Haddaksar tedad player hayi ke mitavanand jaeize begirand
    
    -- Tanzimat Timer
    ActivityCheckInterval = 60000, -- Har 60 saniye check mishavad (be mili saniye)
    ActivityPointsPerCheck = 1, -- Emtiaz Faaliat dar har check
    
    -- Emtiaz mored niaz baraye takmil battle pass
    RequiredPoints = 1000, -- Emtiaz kol mored niaz
    
    -- Tanzimat Jaeize
    Reward = {
        vehicle = 'neon', -- Model Mashin
        vehicleProps = {
            modEngine = 3,
            modBrakes = 2,
            modTransmission = 2,
            modSuspension = 3,
            modTurbo = true,
            plate = 'BATTLEPASS',
            fuelLevel = 100.0,
            dirtLevel = 0.0
        },
        -- Mitavanid jaeize haye ezafi ham ezafe konid
        items = {
            -- {item = 'lockpick', amount = 5},
            -- {item = 'money', amount = 50000}
        }
    },
    
    -- Tanzimat UI
    UI = {
        position = 'right', -- 'left' ya 'right'
        showProgress = true,
        showTimeRemaining = true
    }
}

-- Faaliat hayi ke emtiaz midahand
Config.Activities = {
    ['driving'] = {
        enabled = true,
        points = 1,
        description = 'Ranandegi'
    },
    ['walking'] = {
        enabled = true,
        points = 0.5,
        description = 'Payade royi'
    },
    ['shooting'] = {
        enabled = true,
        points = 2,
        description = 'Tirandazi'
    },
    ['mission'] = {
        enabled = true,
        points = 10,
        description = 'Anjam Mamuriat'
    }
}

-- Payam haye System
Config.Messages = {
    ['battlepass_completed'] = 'Tabrik! Battle Pass shoma takmil shod!',
    ['reward_received'] = 'Jaeize shoma daryaft shod: %s',
    ['reward_limit_reached'] = 'Motasefane tedad jaeize ha be had nasab resid ast.',
    ['progress_update'] = 'Pishraft Battle Pass: %d/%d',
    ['already_received'] = 'Shoma ghablan in jaeize ra daryaft karde id.'
}

