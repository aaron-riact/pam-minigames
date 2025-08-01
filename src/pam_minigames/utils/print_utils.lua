-- Utility functions for formatted printing
local PrintUtils = {}

function PrintUtils.print_with_color(text, color)
    print(color .. text .. "\27[0m")
end

return PrintUtils
