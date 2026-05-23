D4TDataSync = {}

local function emitSet(scope, targetId, key, value, replicate)
    if replicate == false then return end
    TriggerClientEvent('d4tData:client:set', -1, scope, targetId, key, value)
end

local function emitRemove(scope, targetId, key, replicate)
    if replicate == false then return end
    TriggerClientEvent('d4tData:client:remove', -1, scope, targetId, key)
end

function D4TDataSync.Set(scope, targetId, key, value, replicate)
    local ok, stored = D4TDataStore.Set(scope, targetId, key, value)
    if not ok then return false end
    emitSet(scope, targetId, key, stored, replicate)
    return true
end

function D4TDataSync.Remove(scope, targetId, key, replicate)
    local ok = D4TDataStore.Remove(scope, targetId, key)
    if not ok then return false end
    emitRemove(scope, targetId, key, replicate)
    return true
end

function D4TDataSync.Patch(scope, targetId, values, replicate)
    if type(values) ~= 'table' then return false end
    local ok = false
    for key, value in pairs(values) do
        if D4TDataSync.Set(scope, targetId, key, value, replicate) then
            ok = true
        end
    end
    return ok
end

function D4TDataSync.Flush(scope, targetId, replicate)
    local ok = D4TDataStore.Flush(scope, targetId)
    if ok and replicate ~= false then
        TriggerClientEvent('d4tData:client:flush', -1, scope, targetId)
    end
    return ok
end

function D4TDataSync.SendSnapshot(source)
    TriggerClientEvent('d4tData:client:snapshot', source, D4TDataStore.Snapshot())
end
