D4TDataConfig = {
    debug = false,
    tokenLength = 48,
    tokenRotateMinutes = 20,
    maxKeyLength = 64,
    maxStringLength = 512,
    maxTableDepth = 4,
    maxTableEntries = 40,
    clientRateLimit = {
        windowSeconds = 5,
        maxWrites = 20
    },
    defaultReplication = true,
    allowClientPlayerWrite = true,
    allowClientEntityWrite = true,
    protectedKeys = {
        money = true,
        cash = true,
        bank = true,
        permissions = true,
        group = true,
        role = true,
        token = true,
        license = true,
        identifier = true
    },
    resourceAcl = {
        d4tCore = true,
        d4tData = true
    },
    clientWritableKeys = {
        status = true,
        animation = true,
        state = true,
        voice = true,
        ui = true,
        seatbelt = true,
        radio = true,
        temp = true
    }
}
