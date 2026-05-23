RegisterNetEvent('d4tData:client:snapshot', function(snapshot)
    if type(snapshot) == 'table' then
        D4TDataCache.data = snapshot
    end
end)

RegisterNetEvent('d4tData:client:set', function(scope, targetId, key, value)
    D4TDataCache.Set(scope, targetId, key, value)
end)

RegisterNetEvent('d4tData:client:remove', function(scope, targetId, key)
    D4TDataCache.Remove(scope, targetId, key)
end)

RegisterNetEvent('d4tData:client:flush', function(scope, targetId)
    D4TDataCache.Flush(scope, targetId)
end)

local function push(scope, targetId, key, value, replicate)
    if not D4TDataToken.value then return false end
    TriggerServerEvent('d4tData:server:set', D4TDataToken.value, scope, tonumber(targetId), key, value, replicate ~= false)
    return true
end

local function drop(scope, targetId, key, replicate)
    if not D4TDataToken.value then return false end
    TriggerServerEvent('d4tData:server:remove', D4TDataToken.value, scope, tonumber(targetId), key, replicate ~= false)
    return true
end

function PushPlayer(key, value, replicate)
    return push('player', GetPlayerServerId(PlayerId()), key, value, replicate)
end

function PushEntity(netId, key, value, replicate)
    return push('entity', netId, key, value, replicate)
end

function DropPlayer(key, replicate)
    return drop('player', GetPlayerServerId(PlayerId()), key, replicate)
end

function DropEntity(netId, key, replicate)
    return drop('entity', netId, key, replicate)
end
