local ALLOWED_GROUPS = require("pam_minigames.consts").ALLOWED_GROUPS

-- Stub for getting system groups. Replace with actual implementation if available.
local function get_system_groups()
    -- Each group is a table: {gr_name = "groupname", gr_mem = {"user1", "user2"}}
    -- You must implement this to reflect your system's groups.
    return {}
end

local function is_user_allowed(username, allowed_groups)
    allowed_groups = allowed_groups or ALLOWED_GROUPS
    local groups = get_system_groups()
    for _, group in ipairs(groups) do
        if group.gr_name and group.gr_mem then
            if vim.tbl_contains(group.gr_mem, username) and vim.tbl_contains(allowed_groups, group.gr_name) then
                return true
            end
        end
    end
    return false
end

return {
    is_user_allowed = is_user_allowed
}
