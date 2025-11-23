local Config = require 'config.main'

CreateThread(function()
    while true do
        if NetworkIsSessionStarted() then
            ShutdownLoadingScreen()
            ShutdownLoadingScreenNui()

            DoScreenFadeOut(0)

            local ped = PlayerPedId()
            FreezeEntityPosition(ped, true)
            SetEntityInvincible(ped, true)
            SetEntityVisible(ped, false, false)

            TriggerServerEvent('no1-multicharacter:server:checkPlayerData')
            return
        end
        Wait(0)
    end
end)

RegisterNetEvent('no1-multicharacter:client:loadCharacter', function()
    local ped = cache.ped

    SetEntityCoordsNoOffset(ped, Config.DefaultSpawn.x, Config.DefaultSpawn.y, Config.DefaultSpawn.z, false, false, false)
    SetEntityHeading(ped, Config.DefaultSpawn.w)
    SetEntityInvincible(ped, false)
    SetEntityVisible(ped, true, false)

    Wait(3000)

    DoScreenFadeIn(2000)
    FreezeEntityPosition(ped, false)

    if Framework.GetFrameworkName() == 'es_extended' then
        TriggerServerEvent("esx:onPlayerSpawn")
        TriggerEvent("esx:onPlayerSpawn")
        TriggerEvent("playerSpawned")
        TriggerEvent("esx:restoreLoadout")
    else
        TriggerServerEvent('QBCore:Server:OnPlayerLoaded')
        TriggerEvent('QBCore:Client:OnPlayerLoaded')
        TriggerEvent(Config.ReviveEvent)
    end

    TriggerServerEvent('no1-multicharacter:server:changeRoutingBucket', false)
end)

RegisterNetEvent('no1-multicharacter:client:firstLogin', function()
    local ped = cache.ped

    SetEntityCoordsNoOffset(ped, Config.DefaultSpawn.x, Config.DefaultSpawn.y, Config.DefaultSpawn.z, false, false, false)
    SetEntityHeading(ped, Config.DefaultSpawn.w)
    SetEntityInvincible(ped, false)
    SetEntityVisible(ped, true, false)

    Wait(3000)

    FreezeEntityPosition(ped, false)
    Config.CreateCharacterExports()

    DoScreenFadeIn(2000)

    if Framework.GetFrameworkName() == 'es_extended' then
        TriggerServerEvent("esx:onPlayerSpawn")
        TriggerEvent("esx:onPlayerSpawn")
        TriggerEvent("playerSpawned")
        TriggerEvent("esx:restoreLoadout")
    else
        TriggerServerEvent('QBCore:Server:OnPlayerLoaded')
        TriggerEvent('QBCore:Client:OnPlayerLoaded')
    end
end)