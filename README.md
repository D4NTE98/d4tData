# d4tData

Advanced synchronized entity data system for FiveM built for d4tCore.

## Features

- Secure synchronized data storage
- Player, vehicle, ped and object data support
- Resource ACL protection
- Token-based validation
- Automatic token rotation
- Rate limiting protection
- Client-side cache system
- Change watchers and listeners
- Lightweight and optimized architecture

## Folder Structure

```text
d4tData/
├── client/
├── server/
├── shared/
├── docs/
├── fxmanifest.lua
└── README.md
```

## Exports

### Server

```lua
exports.d4tData:setEntityData(entity, key, value)
exports.d4tData:getEntityData(entity, key)
exports.d4tData:removeEntityData(entity, key)
```

### Client

```lua
exports.d4tData:getCachedData(entity, key)
exports.d4tData:addWatcher(key, callback)
```

## Security

- Every player receives a unique session token
- Client requests are validated server-side
- Resource-based ACL system
- Invalid requests are automatically blocked
- Spam protection with rate limits

## Installation

1. Put `d4tData` into your resources folder
2. Add `ensure d4tData` to your server.cfg
3. Start the server

## Compatibility

- FiveM
- OneSync
- d4tCore

## License

Private framework resource.
