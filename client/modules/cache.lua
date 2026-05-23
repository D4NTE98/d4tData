D4TDataCache = {
    data = {
        player = {},
        entity = {},
        vehicle = {},
        object = {},
        ped = {}
    },
    watchers = {}
}

local function clone(value)
    if type(value) ~= 'table' then return value end
    local output = {}
    for key, entry in pairs(value) do
        output[key] = clone(entry)
    end
    return output
end

local function bucket(scope, targetId, create)
    scope = D4TDataTypes.NormalizeScope(scope)
    targetId = tonumber(targetId)
    if not scope or not targetId then return nil end
    if not D4TDataCache.data[scope][targetId] and create then
        D4TDataCache.data[scope][targetId] = {}
    end
    return D4TDataCache.data[scope][targetId]
end

local function notify(scope, targetId, key, value, action)
    local group = D4TDataCache.watchers[key]
    if not group then return end
    for handle, callback in pairs(group) do
        if callback then callback(scope, targetId, key, clone(value), action, handle) end
    end
end

function D4TDataCache.Set(scope, targetId, key, value)
    local state = bucket(scope, targetId, true)
    if not state then return false end
    state[key] = clone(value)
    notify(scope, tonumber(targetId), key, value, 'set')
    return true
end

function D4TDataCache.Remove(scope, targetId, key)
    local state = bucket(scope, targetId, false)
    if not state then return false end
    state[key] = nil
    notify(scope, tonumber(targetId), key, nil, 'remove')
    return true
end

function D4TDataCache.Flush(scope, targetId)
    scope = D4TDataTypes.NormalizeScope(scope)
    targetId = tonumber(targetId)
    if not scope or not targetId then return false end
    D4TDataCache.data[scope][targetId] = nil
    return true
end

function ReadLocal(scope, targetId, key)
    local state = bucket(scope, targetId, false)
    if not state then return nil end
    if key == nil then return clone(state) end
    return clone(state[key])
end

function HasLocal(scope, targetId, key)
    local state = bucket(scope, targetId, false)
    if not state then return false end
    return state[key] ~= nil
end

function WatchKey(key, callback)
    if type(key) ~= 'string' or type(callback) ~= 'function' then return nil end
    local handle = ('watch:%s:%s'):format(key, GetGameTimer() + math.random(1000, 9999))
    D4TDataCache.watchers[key] = D4TDataCache.watchers[key] or {}
    D4TDataCache.watchers[key][handle] = callback
    return handle
end

function UnwatchKey(handle)
    if type(handle) ~= 'string' then return false end
    for key, group in pairs(D4TDataCache.watchers) do
        if group[handle] then
            group[handle] = nil
            return true
        end
    end
    return false
end
