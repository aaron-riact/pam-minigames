-- Utility functions
local Utils = {}

function Utils.validate_username(username)
    return #username > 3
end

function Utils.validate_password(password)
    return #password > 6
end

return Utils
