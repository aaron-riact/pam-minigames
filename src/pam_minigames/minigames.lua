-- Various mini-games
local Minigames = {}

function Minigames.math_game()
    local a, b = math.random(1, 10), math.random(1, 10)
    print("What is " .. a .. " + " .. b .. "?")
    local answer = io.read("*n")
    return answer == a + b
end

function Minigames.time_game()
    print("What is the current hour (24-hour format)?")
    local answer = io.read("*n")
    return answer == os.date("*t").hour
end

function Minigames.palindrome_game()
    print("Enter a word:")
    local word = io.read()
    return word == string.reverse(word)
end

return Minigames
