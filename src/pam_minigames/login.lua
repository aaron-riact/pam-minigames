local site = require("site")  -- Stub: handle site.main logic if needed

-- site.main() equivalent in Lua, if needed

local random = math.random
local pathlib = require("pathlib")  -- Stub: implement or replace with appropriate Lua filesystem/path library

local math_game = require("pam_minigames.minigames.math_game")
local palindrome_game = require("pam_minigames.minigames.palindrome_game")
local time_game = require("pam_minigames.minigames.time_game")
local is_user_allowed = require("pam_minigames.utils.utils").is_user_allowed
local colors = require("pam_minigames.colors")
local print_header = require("pam_minigames.utils.print_utils").print_header
local print_section = require("pam_minigames.utils.print_utils").print_section

local games_list = {math_game, palindrome_game, time_game}

local function get_user(pamh)
    -- Returns the username that interacts with the PAM module
    -- pamh:get_user(nil) expected to return username
    local ok, user_or_err = pcall(function() return pamh:get_user(nil) end)
    if ok then
        return user_or_err
    else
        return pamh.exception.pam_result
    end
end

local function pam_sm_authenticate(pamh, flags, argv)
    local user = get_user(pamh)
    if not is_user_allowed(user) then
        return pamh.PAM_USER_UNKNOWN
    end

    local game_idx = random(1, #games_list)
    local game = games_list[game_idx]

    if game() then
        print_header("AUTHENTICATED!")
        return pamh.PAM_SUCCESS
    else
        print_header("UNAUTHENTICATED!", colors.RED)
    end

    return pamh.PAM_AUTH_ERR
end

local function pam_sm_open_session(pamh, flags, argv)
    local user = get_user(pamh)
    if not is_user_allowed(user) then
        return pamh.PAM_USER_UNKNOWN
    end

    local home_dir_path = "/home/" .. user
    local home_dir = pathlib.Path(home_dir_path)  -- You must implement Path object or use LuaFileSystem

    if not home_dir:exists() then
        print_section(
            "Hmmm... someone here doesnt have a home directory...\n" ..
            "Don't worry, I am on it!\n",
            colors.BLUE,
            "Pam Message!",
            colors.PURPLE
        )
        home_dir:mkdir()
    end

    return pamh.PAM_SUCCESS
end

local function pam_sm_close_session(pamh, flags, argv)
    return pamh.PAM_SUCCESS
end

local function pam_sm_setcred(pamh, flags, argv)
    return pamh.PAM_SUCCESS
end

local function pam_sm_acct_mgmt(pamh, flags, argv)
    return pamh.PAM_SUCCESS
end

local function pam_sm_chauthtok(pamh, flags, argv)
    return pamh.PAM_SUCCESS
end

return {
    pam_sm_authenticate = pam_sm_authenticate,
    pam_sm_open_session = pam_sm_open_session,
    pam_sm_close_session = pam_sm_close_session,
    pam_sm_setcred = pam_sm_setcred,
    pam_sm_acct_mgmt = pam_sm_acct_mgmt,
    pam_sm_chauthtok = pam_sm_chauthtok
}
