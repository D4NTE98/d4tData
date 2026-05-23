D4TDataTypes = {
    player = 'player',
    entity = 'entity',
    vehicle = 'vehicle',
    object = 'object',
    ped = 'ped'
}

function D4TDataTypes.IsScope(scope)
    return scope == 'player' or scope == 'entity' or scope == 'vehicle' or scope == 'object' or scope == 'ped'
end

function D4TDataTypes.NormalizeScope(scope)
    if type(scope) ~= 'string' then return nil end
    scope = scope:lower()
    if D4TDataTypes.IsScope(scope) then return scope end
    return nil
end
