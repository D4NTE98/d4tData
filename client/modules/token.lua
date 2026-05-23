D4TDataToken = {
    value = nil,
    ready = false
}

RegisterNetEvent('d4tData:client:token', function(token)
    D4TDataToken.value = token
    D4TDataToken.ready = true
end)

CreateThread(function()
    Wait(500)
    TriggerServerEvent('d4tData:server:ready')
    while true do
        Wait((D4TDataConfig.tokenRotateMinutes * 60000) - 30000)
        if D4TDataToken.value then
            TriggerServerEvent('d4tData:server:rotate', D4TDataToken.value)
        end
    end
end)

function TokenReady()
    return D4TDataToken.ready == true and D4TDataToken.value ~= nil
end
