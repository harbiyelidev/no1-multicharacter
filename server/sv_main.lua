local Config <const> = require 'config.main'
local hasLoaded = {}

AddEventHandler('QBCore:Server:PlayerLoaded', function(Player)
    Wait(1000)

    local playerId = Player.PlayerData.source
    hasLoaded[playerId] = true
end)

AddEventHandler('QBCore:Server:OnPlayerUnload', function(playerId)
    hasLoaded[playerId] = false
end)

RegisterNetEvent('esx:playerLoaded', function(playerId, xPlayer, isNew)
    Wait(1000)
    hasLoaded[playerId] = true
end)

RegisterNetEvent('esx:playerDropped', function(playerId, reason)
    hasLoaded[playerId] = false
end)

RegisterNetEvent('playerDropped', function(reason)
    local playerId = source
    hasLoaded[playerId] = false
end)

RegisterNetEvent('no1-multicharacter:server:checkPlayerData', function()
    local playerId = source
    if not playerId then
        Debug('error', 'Player ID is nil in checkPlayerData event.')
        return
    end

    if hasLoaded[playerId] then
        Debug('info', 'Player %d has already loaded character data.', playerId)
        return
    end

    local playerIdentifier = GetPlayerIdentifierByType(playerId, 'license2') or GetPlayerIdentifierByType(playerId, 'license')

    if not playerIdentifier then
        Debug('error', 'No valid identifier found for player %d.', playerId)
        return
    end

    SetPlayerRoutingBucket(playerId, playerId + 1000)

    local query = 'SELECT * FROM ' .. Config.PlayersTableName .. ' WHERE ' .. Config.PlayerIdentifierColumn .. ' = ?'
    local PlayerData = MySQL.single.await(query, { playerIdentifier })

    if PlayerData and PlayerData[Config.PlayerCitizenIDColumn] then
        local success = Framework.Login(playerId, PlayerData[Config.PlayerCitizenIDColumn])

        if success then
            hasLoaded[playerId] = true

            Debug('success', 'Player data loaded successfully for player %d with identifier %s.', playerId, playerIdentifier)
            print('^2[no1-multicharacter]^7 ' .. GetPlayerName(playerId) .. ' (PlayerID: ' .. playerId .. ' | CitizenID: ' .. PlayerData[Config.PlayerCitizenIDColumn] .. ') has successfully loaded their character!')

            Framework.RefreshCommand(playerId)
            TriggerClientEvent('no1-multicharacter:client:loadCharacter', playerId)
        else
            Debug('error', 'Failed to load player data for player %d with identifier %s.', playerId, playerIdentifier)
            return
        end
    else
        local success = Framework.Login(playerId, nil, {
            cid = 1,
            charinfo = {
                cid = 1,
                firstname = GetPlayerName(playerId),
                lastname = 'NO1_PVP',
                birthdate = '29-10-1923',
                height = '193',
                nationality = 'Turkey',
                gender = 'm',
            }
        })

        if success then
            while not hasLoaded[playerId] do
                Wait(100)
            end

            Debug('success', 'New player data created and loaded for player %d with identifier %s.', playerId, playerIdentifier)
            print('^2[no1-multicharacter]^7 ' .. GetPlayerName(playerId) .. ' (PlayerID: ' .. playerId .. ') has successfully created a character!')

            Framework.RefreshCommand(playerId)
            TriggerClientEvent('no1-multicharacter:client:firstLogin', playerId)
        else
            Debug('error', 'Failed to create new player data for player %d with identifier %s.', playerId, playerIdentifier)
            return
        end
    end
end)

RegisterNetEvent('no1-multicharacter:server:changeRoutingBucket', function(isCharacterCreation)
    local playerId = source
    if not playerId then
        Debug('error', 'Player ID is nil in changeRoutingBucket event.')
        return
    end

    if isCharacterCreation then
        SetPlayerRoutingBucket(playerId, playerId + 2000)
        Debug('info', 'Player %d routing bucket changed for character creation.', playerId)
    else
        SetPlayerRoutingBucket(playerId, 0)
        Debug('info', 'Player %d routing bucket reset to default.', playerId)
    end
end)