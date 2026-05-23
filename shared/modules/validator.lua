D4TDataValidator = {}

local function tableCount(value)
    local count = 0
    for _ in pairs(value) do
        count = count + 1
        if count > D4TDataConfig.maxTableEntries then return count end
    end
    return count
end

local function validValue(value, depth)
    local valueType = type(value)
    if valueType == 'nil' then return true end
    if valueType == 'boolean' or valueType == 'number' then return true end
    if valueType == 'string' then return #value <= D4TDataConfig.maxStringLength end
    if valueType ~= 'table' then return false end
    if depth >= D4TDataConfig.maxTableDepth then return false end
    if tableCount(value) > D4TDataConfig.maxTableEntries then return false end
    for key, entry in pairs(value) do
        local keyType = type(key)
        if keyType ~= 'string' and keyType ~= 'number' then return false end
        if keyType == 'string' and #key > D4TDataConfig.maxKeyLength then return false end
        if not validValue(entry, depth + 1) then return false end
    end
    return true
end

function D4TDataValidator.Key(key)
    if type(key) ~= 'string' then return false end
    if key == '' or #key > D4TDataConfig.maxKeyLength then return false end
    if key:find('[^%w_:%-%.]') then return false end
    return true
end

function D4TDataValidator.Value(value)
    return validValue(value, 0)
end

function D4TDataValidator.ClientKey(key)
    if not D4TDataValidator.Key(key) then return false end
    if D4TDataConfig.protectedKeys[key] then return false end
    local root = key:match('^([^:%.]+)') or key
    if D4TDataConfig.clientWritableKeys[key] or D4TDataConfig.clientWritableKeys[root] then return true end
    return false
end

function D4TDataValidator.TargetId(targetId)
    return type(targetId) == 'number' and targetId > 0
end
