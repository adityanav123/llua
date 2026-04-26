local function to_binary(val, bits)
    bits = bits or 8
    local s = {}
    for i = bits - 1, 0, -1 do
        s[#s + 1] = (val >> i) & 1
    end
    return table.concat(s)
end


local function extract_bits(val, st, width)
    return val >> st & ((1 << width) - 1)
end

local function set_bit(val, bit)
    return val | (1 << bit)
end

local function clear_bit(val, bit)
    -- print("binary val: " .. to_binary(val))
    -- print("mask: " .. to_binary(~(1 << bit)))
    return val & ~(1 << bit)
end

local function toggle_bit(val, bit)
    return val ~ (1 << bit)
end

local function swap_32(val)
    -- endian swap
    local b0 = val & 0xff
    local b1 = (val >> 8) & 0xff
    local b2 = (val >> 16) & 0xff
    local b3 = (val >> 24) & 0xff

    return (b0 << 24) | (b1 << 16) | (b2 << 8) | b3
end

local function hex_dump(str)
    local lines = {}
    for offset = 0, #str - 1, 16 do
        local hex_parts = {}
        local ascii_parts = {}
        for i = 1, 16 do
            local pos = offset + i
            local b = string.byte(str, pos)
            if b then
                hex_parts[#hex_parts+1] = string.format("%02x", b)
                ascii_parts[#ascii_parts+1] =
                    (b >= 0x20 and b <= 0x7e) and string.char(b) or "."
            else
                hex_parts[#hex_parts+1] = "  "
                ascii_parts[#ascii_parts+1] = " "
            end
        end
        lines[#lines+1] = string.format("%08x  %s | %s\n",
            offset,
            table.concat(hex_parts, " "),
            table.concat(ascii_parts))
    end
    return lines
end

print(string.format("Extract(0x%08x, 4, 26) : 0x%08x", 1466224, extract_bits(1466224, 4, 26)))
print(string.format("Original: %s |  setting 4th bit: %s", to_binary(143), to_binary(set_bit(143, 4))))
print(string.format("Original: %s |  clearing 3rd bit: %s", to_binary(143), to_binary(clear_bit(143, 3))))
print(string.format("Original: %s |  toggling 0th bit: %s", to_binary(143), to_binary(toggle_bit(143, 0))))
print(string.format("Original: 0x%06X |  endian swap: 0x%06X", 0xDEADBEEF, swap_32(0xDEADBEEF)))

print(string.format("hexdump (%s) \n %s", "Hello", table.concat(hex_dump("BOOT")), ""))
