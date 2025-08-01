local colors = require("pam_minigames.colors")
local print_section = require("pam_minigames.utils.print_utils").print_section

local function get_input(prompt)
    io.write(prompt)
    return io.read()
end

local function math_game()
    -- Authenticates the user using a math problem.
    local first_number = math.random(-20, 50)
    local second_number = math.random(-20, 50)

    print_section(
        string.format(
            "Hey There! I will authenticate you if you help me with my math homework!\nCan you solve this problem: %d + %d = ?", 
            first_number, second_number
        ),
        colors.BLUE,
        "Have you done your homework?",
        colors.YELLOW
    )

    local answer = get_input(colors.YELLOW .. "\nAnswer: " .. colors.ENDC)
    return tonumber(answer) == (first_number + second_number)
end

local function time_game()
    -- Authenticates the user by asking him the time.
    print_section(
        "Hello There! Can you tell me what the time is? Answer quickly! The clock is ticking!",
        colors.BLUE,
        "WTF is the Time??",
        colors.YELLOW
    )

    local answer = get_input(colors.YELLOW .. "\nAnswer (hh:mm format): " .. colors.ENDC)
    local current_time = os.date("*t")

    local correct_answer
    if current_time.min < 10 then
        correct_answer = string.format("%d:0%d", current_time.hour, current_time.min)
    else
        correct_answer = string.format("%d:%d", current_time.hour, current_time.min)
    end

    return answer == correct_answer
end

local function palindrome_game()
    -- Authenticates the user by asking to enter a palindrome word.
    print_section(
        "You are Lucky! I will accept every password that is a palindrome!",
        colors.BLUE,
        "Pa.. Pa.. Palindrome",
        colors.YELLOW
    )

    local answer = get_input(colors.YELLOW .. "\nAnswer: " .. colors.ENDC)
    return answer == answer:reverse()
end

return {
    math_game = math_game,
    time_game = time_game,
    palindrome_game = palindrome_game
}
