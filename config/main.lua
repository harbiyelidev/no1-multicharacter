return {
    ---@type boolean Enable/Disable debug messages.
    Debug = true, -- Enable debug console messages for troubleshooting

    -- !NOTE!
    -- You can add the translation files you have created for the script to the script in the next updates by contacting the support requests/snippets channels or the authorized person named @vezironi (no.1).
    -- !NOTE!

    Locale = 'en',

    PlayersTableName = 'players',
    PlayerIdentifierColumn = 'license',
    PlayerCitizenIDColumn = 'citizenid',

    DefaultSpawn = vec4(39.61, -1094.72, 28.32, 172.93),
    ReviveEvent = 'hospital:client:Revive',

    CreateCharacterExports = function()
        if GetResourceState('rcore_clothing') == 'started' then
            if Framework.GetFrameworkName() == 'es_extended' then
                TriggerEvent('esx_skin:resetFirstSpawn')
                TriggerEvent('esx_skin:playerRegistered')
            else
                TriggerEvent('qb-clothes:client:CreateFirstCharacter')
            end
        elseif GetResourceState('illenium-appearance') == 'started' then
            if Framework.GetFrameworkName() == 'es_extended' then
                TriggerEvent('esx_skin:resetFirstSpawn')
                TriggerEvent('esx_skin:playerRegistered')
            else
                TriggerEvent('qb-clothes:client:CreateFirstCharacter')
            end
        elseif GetResourceState('fivem-appearance') == 'started' then
            local config = {
                ped = true,
                headBlend = true,
                faceFeatures = true,
                headOverlays = true,
                components = true,
                props = true,
                allowExit = true,
                tattoos = true
            }

            exports['fivem-appearance']:startPlayerCustomization(function(appearance)
                TriggerServerEvent('0r-multicharacterv3:server:changeRoutingBucket', true)
            end, config)
        elseif GetResourceState('crm-appearance') == 'started' then
            TriggerEvent('crm-appearance:init-new-character', 'crm-male', function()
                TriggerServerEvent('0r-multicharacterv3:server:changeRoutingBucket', true)
            end)
        elseif GetResourceState('bl_appearance') == 'started' then
            exports.bl_appearance:InitialCreation(function()
                TriggerServerEvent('0r-multicharacterv3:server:changeRoutingBucket', true)
            end)
        elseif GetResourceState('qb-clothing') == 'started' then
            TriggerEvent('qb-clothes:client:CreateFirstCharacter')
        elseif GetResourceState('skinchanger') == 'started' then
            TriggerEvent('esx_skin:openSaveableMenu', function()
                TriggerServerEvent('0r-multicharacterv3:server:changeRoutingBucket', true)
            end,
            function()
                TriggerServerEvent('0r-multicharacterv3:server:changeRoutingBucket', true)
            end)
        elseif GetResourceState('qb-clothing') == 'started' then
            TriggerEvent('qb-clothes:client:CreateFirstCharacter')
        elseif GetResourceState('0r-clothing') == 'started' then
            if Framework.GetFrameworkName() == 'es_extended' then
                TriggerEvent('esx_skin:resetFirstSpawn')
                TriggerEvent('esx_skin:playerRegistered')
            else
                TriggerEvent('qb-clothes:client:CreateFirstCharacter')
            end
        else
            -- TriggerEvent('qb-clothes:client:CreateFirstCharacter')
        end
    end
}