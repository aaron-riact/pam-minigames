local colors = require("pam_minigames.colors")

local function add_padding(text, amount)
    amount = amount or 1
    local padding = string.rep(" ", amount)
    return padding .. text .. padding
end

local function print_header(header_text, header_color)
    header_color = header_color or colors.GREEN
    if #header_text > 0 then
        header_text = add_padding(header_text)
    end
    io.write(header_color .. "\n===" .. header_text .. "===\n" .. colors.ENDC)
end

local function print_section(text, text_color, header_text, header_color)
    text_color = text_color or colors.BLUE
    header_text = header_text or ""
    header_color = header_color or colors.GREEN
    text = text:gsub("\n", "\n\t")
    print_header(header_text, header_color)
    io.write(text_color .. "\t" .. text .. colors.ENDC .. "\n")
end

return {
    add_padding = add_padding,
    print_header = print_header,
    print_section = print_section
}
