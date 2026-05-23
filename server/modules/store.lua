D4TDataStore = {
    data = {
        player = {},
        entity = {},
        vehicle = {},
        object = {},
        ped = {}
    }
}

local function clone(value)
    if type(value) ~= 'table' then return value end
    local output = {}
    for key, entry in pairs(value) do
        output[key] = clone(entry)
    end
    return output
end

local function targetBucket(scope, targetId, create)
    scope = D4TDataTypes.NormalizeScope(scope)
    if not scope then return nil end
    if not D4TDataValidator.TargetId(targetId) then return nil end
    if not D4TDataStore.data[scope][targetId] and create then
        D4TDataStore.data[scope][targetId] = {}
    end
    return D4TDataStore.data[scope][targetId]
end

function D4TDataStore.Set(scope, targetId, key, value)
    if not D4TDataValidator.Key(key) or not D4TDataValidator.Value(value) then return false end
    local bucket = targetBucket(scope, targetId, true)
    if not bucket then return false end
    bucket[key] = clone(value)
    return true, clone(value)
end

function D4TDataStore.Get(scope, targetId, key)
    local bucket = targetBucket(scope, targetId, false)
    if not bucket then return nil end
    if key == nil then return clone(bucket) end
    if not D4TDataValidator.Key(key) then return nil end
    return clone(bucket[key])
end

function D4TDataStore.Has(scope, targetId, key)
    local bucket = targetBucket(scope, targetId, false)
    if not bucket then return false end
    if not D4TDataValidator.Key(key) then return false end
    return bucket[key] ~= nil
end

function D4TDataStore.Remove(scope, targetId, key)
    local bucket = targetBucket(scope, targetId, false)
    if not bucket then return false end
    if not D4TDataValidator.Key(key) then return false end
    if bucket[key] == nil then return false end
    bucket[key] = nil
    return true
end

function D4TDataStore.Patch(scope, targetId, values)
    if type(values) ~= 'table' then return false end
    local changed = {}
    for key, value in pairs(values) do
        if D4TDataStore.Set(scope, targetId, key, value) then
            changed[key] = clone(value)
        end
    end
    return true, changed
end

function D4TDataStore.Flush(scope, targetId)
    scope = D4TDataTypes.NormalizeScope(scope)
    if not scope or not D4TDataValidator.TargetId(targetId) then return false end
    D4TDataStore.data[scope][targetId] = nil
    return true
end

function D4TDataStore.Snapshot(scope)
    scope = D4TDataTypes.NormalizeScope(scope)
    if scope then return clone(D4TDataStore.data[scope]) end
    return clone(D4TDataStore.data)
end
