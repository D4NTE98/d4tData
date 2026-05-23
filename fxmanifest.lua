fx_version 'cerulean'
game 'gta5'

name 'd4tData'
author 'D4NTE'
description 'Secure synchronized data layer for d4tCore resources'
version '1.0.0'
lua54 'yes'

shared_scripts {
    'shared/config.lua',
    'shared/modules/types.lua',
    'shared/modules/validator.lua'
}

client_scripts {
    'client/modules/token.lua',
    'client/modules/cache.lua',
    'client/modules/sync.lua',
    'client/main.lua'
}

server_scripts {
    'server/modules/security.lua',
    'server/modules/store.lua',
    'server/modules/sync.lua',
    'server/main.lua'
}

client_exports {
    'TokenReady',
    'ReadLocal',
    'HasLocal',
    'WatchKey',
    'UnwatchKey',
    'PushPlayer',
    'PushEntity',
    'DropPlayer',
    'DropEntity'
}

server_exports {
    'SetPlayer',
    'GetPlayer',
    'HasPlayer',
    'RemovePlayer',
    'PatchPlayer',
    'SetEntity',
    'GetEntity',
    'HasEntity',
    'RemoveEntity',
    'PatchEntity',
    'SetVehicle',
    'GetVehicle',
    'HasVehicle',
    'RemoveVehicle',
    'PatchVehicle',
    'SetObject',
    'GetObject',
    'HasObject',
    'RemoveObject',
    'PatchObject',
    'SetPed',
    'GetPed',
    'HasPed',
    'RemovePed',
    'PatchPed',
    'Snapshot',
    'FlushEntity',
    'FlushPlayer',
    'AllowResource',
    'DenyResource'
}
