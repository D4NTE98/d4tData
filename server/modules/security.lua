D4TDataSecurity = {
    tokens = {},
    buckets = {},
    resourceAcl = {}
}

local charset = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'

local function randomString(length)
    local output = {}
    for index = 1, length do
        local position = math.random(1, #charset)
        output[index] = charset:sub(position, position)
    end
    return table.concat(output)
end

local function now()
    return os.time()
end

local function sourceKey(source)
    return tostring(source)
end

function D4TDataSecurity.Boot()
    math.randomseed(os.time() + GetGameTimer())
    for resource, allowed in pairs(D4TDataConfig.resourceAcl) do
        D4TDataSecurity.resourceAcl[resource] = allowed == true
    end
end

function D4TDataSecurity.NewToken(source)
    local token = randomString(D4TDataConfig.tokenLength)
    D4TDataSecurity.tokens[sourceKey(source)] = {
        value = token,
        expires = now() + (D4TDataConfig.tokenRotateMinutes * 60)
    }
    TriggerClientEvent('d4tData:client:token', source, token)
    return token
end

function D4TDataSecurity.TokenValid(source, token)
    local state = D4TDataSecurity.tokens[sourceKey(source)]
    if not state then return false end
    if state.value ~= token then return false end
    if state.expires < now() then return false end
    return true
end

function D4TDataSecurity.TouchToken(source)
    local state = D4TDataSecurity.tokens[sourceKey(source)]
    if state then
        state.expires = now() + (D4TDataConfig.tokenRotateMinutes * 60)
    end
end

function D4TDataSecurity.Forget(source)
    D4TDataSecurity.tokens[sourceKey(source)] = nil
    D4TDataSecurity.buckets[sourceKey(source)] = nil
end

function D4TDataSecurity.RateAllowed(source)
    local key = sourceKey(source)
    local bucket = D4TDataSecurity.buckets[key]
    local timestamp = now()
    if not bucket or bucket.reset <= timestamp then
        D4TDataSecurity.buckets[key] = {
            count = 1,
            reset = timestamp + D4TDataConfig.clientRateLimit.windowSeconds
        }
        return true
    end
    bucket.count = bucket.count + 1
    return bucket.count <= D4TDataConfig.clientRateLimit.maxWrites
end

function D4TDataSecurity.ResourceAllowed(resource)
    if resource == nil or resource == '' then return false end
    return D4TDataSecurity.resourceAcl[resource] == true
end

function D4TDataSecurity.AllowResource(resource)
    if type(resource) ~= 'string' or resource == '' then return false end
    D4TDataSecurity.resourceAcl[resource] = true
    return true
end

function D4TDataSecurity.DenyResource(resource)
    if type(resource) ~= 'string' or resource == '' then return false end
    D4TDataSecurity.resourceAcl[resource] = nil
    return true
end

function D4TDataSecurity.ExportAllowed()
    return D4TDataSecurity.ResourceAllowed(GetInvokingResource() or GetCurrentResourceName())
end
