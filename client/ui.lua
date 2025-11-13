-- File UI baraye namayesh battle pass dar HUD (ekhtiari)

local QBCore = exports['qb-core']:GetCoreObject()
local showBattlePass = false
local battlePassData = {
    points = 0,
    required = 0,
    progress = 0
}

-- Be rooz resani dade haye UI
RegisterNetEvent('onyxpass:updateProgress', function(points, required)
    battlePassData.points = points
    battlePassData.required = required
    battlePassData.progress = (points / required) * 100
end)

-- Namayesh/Makhfi kardan UI
RegisterCommand('togglebattlepass', function()
    showBattlePass = not showBattlePass
end, false)

-- Render UI
CreateThread(function()
    while true do
        Wait(0)
        if showBattlePass and battlePassData.required > 0 then
            local progressBarWidth = 200
            local progressBarHeight = 10
            local x = 0.85
            local y = 0.05
            
            -- Pas zamine
            DrawRect(x, y, 0.15, 0.08, 0, 0, 0, 150)
            
            -- Matn battle pass
            DrawText('Battle Pass', x - 0.07, y - 0.02, 0.4, 255, 255, 255, 255, 1, 1, true)
            
            -- Navar pishraft
            local progressWidth = (battlePassData.progress / 100) * progressBarWidth
            DrawRect(x - 0.075 + (progressWidth / 2) / 1920, y + 0.02, progressWidth / 1920, progressBarHeight / 1080, 0, 255, 0, 255)
            DrawRect(x - 0.075, y + 0.02, progressBarWidth / 1920, progressBarHeight / 1080, 255, 255, 255, 100)
            
            -- Matn emtiaz
            local pointsText = string.format('%d / %d', battlePassData.points, battlePassData.required)
            DrawText(pointsText, x - 0.07, y + 0.03, 0.3, 255, 255, 255, 255, 1, 1, true)
        else
            Wait(500)
        end
    end
end)

-- Tabe rasm matn
function DrawText(text, x, y, scale, r, g, b, a, font, outline, center)
    local screenW, screenH = GetActiveScreenWidth(), GetActiveScreenHeight()
    local px, py = screenW * x, screenH * y
    
    SetTextFont(font or 4)
    SetTextProportional(0)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextDropShadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    if outline then SetTextOutline() end
    SetTextCentre(center or false)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(px, py)
end

