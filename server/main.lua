local function guarded(callback, fallback)
    if not D4TDataSecurity.ExportAllowed() then return fallback end
    return callback()
end

CreateThread(function()
    D4TDataSecurity.Boot()
end)

RegisterNetEvent('d4tData:server:ready', function()
    local source = source
    D4TDataSecurity.NewToken(source)
    D4TDataSync.SendSnapshot(source)
end)

RegisterNetEvent('d4tData:server:rotate', function(token)
    local source = source
    if not D4TDataSecurity.TokenValid(source, token) then return end
    D4TDataSecurity.NewToken(source)
end)

RegisterNetEvent('d4tData:server:set', function(token, scope, targetId, key, value, replicate)
    local source = source
    scope = D4TDataTypes.NormalizeScope(scope)
    if not scope then return end
    if not D4TDataSecurity.TokenValid(source, token) then return end
    if not D4TDataSecurity.RateAllowed(source) then return end
    if not D4TDataValidator.ClientKey(key) then return end
    if scope == 'player' and not D4TDataConfig.allowClientPlayerWrite then return end
    if scope ~= 'player' and not D4TDataConfig.allowClientEntityWrite then return end
    if scope == 'player' and tonumber(targetId) ~= tonumber(source) then return end
    D4TDataSecurity.TouchToken(source)
    D4TDataSync.Set(scope, tonumber(targetId), key, value, replicate ~= false)
end)

RegisterNetEvent('d4tData:server:remove', function(token, scope, targetId, key, replicate)
    local source = source
    scope = D4TDataTypes.NormalizeScope(scope)
    if not scope then return end
    if not D4TDataSecurity.TokenValid(source, token) then return end
    if not D4TDataSecurity.RateAllowed(source) then return end
    if not D4TDataValidator.ClientKey(key) then return end
    if scope == 'player' and tonumber(targetId) ~= tonumber(source) then return end
    D4TDataSecurity.TouchToken(source)
    D4TDataSync.Remove(scope, tonumber(targetId), key, replicate ~= false)
end)

AddEventHandler('playerDropped', function()
    local source = source
    D4TDataSecurity.Forget(source)
    D4TDataSync.Flush('player', source, true)
end)

function SetPlayer(targetId, key, value, replicate)
    return guarded(function() return D4TDataSync.Set('player', tonumber(targetId), key, value, replicate) end, false)
end

function GetPlayer(targetId, key)
    return guarded(function() return D4TDataStore.Get('player', tonumber(targetId), key) end, nil)
end

function HasPlayer(targetId, key)
    return guarded(function() return D4TDataStore.Has('player', tonumber(targetId), key) end, false)
end

function RemovePlayer(targetId, key, replicate)
    return guarded(function() return D4TDataSync.Remove('player', tonumber(targetId), key, replicate) end, false)
end

function PatchPlayer(targetId, values, replicate)
    return guarded(function() return D4TDataSync.Patch('player', tonumber(targetId), values, replicate) end, false)
end

local function setScoped(scope, targetId, key, value, replicate)
    return guarded(function() return D4TDataSync.Set(scope, tonumber(targetId), key, value, replicate) end, false)
end

local function getScoped(scope, targetId, key)
    return guarded(function() return D4TDataStore.Get(scope, tonumber(targetId), key) end, nil)
end

local function hasScoped(scope, targetId, key)
    return guarded(function() return D4TDataStore.Has(scope, tonumber(targetId), key) end, false)
end

local function removeScoped(scope, targetId, key, replicate)
    return guarded(function() return D4TDataSync.Remove(scope, tonumber(targetId), key, replicate) end, false)
end

local function patchScoped(scope, targetId, values, replicate)
    return guarded(function() return D4TDataSync.Patch(scope, tonumber(targetId), values, replicate) end, false)
end

function SetEntity(targetId, key, value, replicate) return setScoped('entity', targetId, key, value, replicate) end
function GetEntity(targetId, key) return getScoped('entity', targetId, key) end
function HasEntity(targetId, key) return hasScoped('entity', targetId, key) end
function RemoveEntity(targetId, key, replicate) return removeScoped('entity', targetId, key, replicate) end
function PatchEntity(targetId, values, replicate) return patchScoped('entity', targetId, values, replicate) end

function SetVehicle(targetId, key, value, replicate) return setScoped('vehicle', targetId, key, value, replicate) end
function GetVehicle(targetId, key) return getScoped('vehicle', targetId, key) end
function HasVehicle(targetId, key) return hasScoped('vehicle', targetId, key) end
function RemoveVehicle(targetId, key, replicate) return removeScoped('vehicle', targetId, key, replicate) end
function PatchVehicle(targetId, values, replicate) return patchScoped('vehicle', targetId, values, replicate) end

function SetObject(targetId, key, value, replicate) return setScoped('object', targetId, key, value, replicate) end
function GetObject(targetId, key) return getScoped('object', targetId, key) end
function HasObject(targetId, key) return hasScoped('object', targetId, key) end
function RemoveObject(targetId, key, replicate) return removeScoped('object', targetId, key, replicate) end
function PatchObject(targetId, values, replicate) return patchScoped('object', targetId, values, replicate) end

function SetPed(targetId, key, value, replicate) return setScoped('ped', targetId, key, value, replicate) end
function GetPed(targetId, key) return getScoped('ped', targetId, key) end
function HasPed(targetId, key) return hasScoped('ped', targetId, key) end
function RemovePed(targetId, key, replicate) return removeScoped('ped', targetId, key, replicate) end
function PatchPed(targetId, values, replicate) return patchScoped('ped', targetId, values, replicate) end

function Snapshot(scope)
    return guarded(function() return D4TDataStore.Snapshot(scope) end, nil)
end

function FlushEntity(targetId, replicate)
    return guarded(function() return D4TDataSync.Flush('entity', tonumber(targetId), replicate) end, false)
end

function FlushPlayer(targetId, replicate)
    return guarded(function() return D4TDataSync.Flush('player', tonumber(targetId), replicate) end, false)
end

function AllowResource(resource)
    return guarded(function() return D4TDataSecurity.AllowResource(resource) end, false)
end

function DenyResource(resource)
    return guarded(function() return D4TDataSecurity.DenyResource(resource) end, false)
end
