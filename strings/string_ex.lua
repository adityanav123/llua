local function see_table(t)
    for k, v in pairs(t) do
        print(string.format("  %s = %s", tostring(k), tostring(v)))
    end
end

local function reverse_man(str)
    -- Strings in LUA Are Immutable
    local chars = {} -- creating an empty table
    -- unpack
    for i = 1, #str do
        chars[i] = str:sub(i, i)
    end

    local st = 0
    local mid = #str // 2

    for i = 1, mid do -- strings are 1-indexed
        local j = #str - i + 1
        chars[i], chars[j] = chars[j], chars[i]
    end
    return table.concat(chars)
end

local function reverse_man2(str)
    local chars = {}
    for i = #str, 1, -1 do
        chars[#chars + 1] = str:sub(i, i)
    end
    return table.concat(chars)
end

local function count_vowels(str)
    local count = 0
    local vowels = "aeiou"
    for i = 1, #str do
        if vowels:find(str:sub(i, i):lower()) ~= nil then
            count = count + 1
        end
    end
    return count
end

local function title_case(str)
    local words = {} -- empty table
    for word in str:gmatch("%S+") do
        words[#words + 1] = word:sub(1, 1):upper() .. word:sub(2)
    end
    return table.concat(words, " ")
end


local function get_hex(str)
    local response = {}
    for words in str:gmatch("0x%x+") do
        response[#response + 1] = words
    end
    return table.concat(response, " ")
end


local function template_engine(template, vars)
    for val in template:gmatch("{{%w+}}") do
        print(string.format("%s", val))
    end

    local res, counter = string.gsub(template, "{{(%w+)}}", vars)
    return res
end

local function parse_cfg(config_str)
    local cfg_table = {}
    for key, val in config_str:gmatch("(%w+)%s*=%s*(%w+)") do
        -- print(string.format("key (%s) : value (%s)", key, val))
        cfg_table[key] = val
    end
    return cfg_table
end

local function word_freq(str)
    local freq_counter = {}
    for word in str:gmatch("%S+") do
        freq_counter[word] = (freq_counter[word] or 0) + 1
    end
    return freq_counter
end


local str = "my name is aditya navphule"
print(string.format("After Reversing (%s) : %s", str, reverse_man(str)))
print(string.format("After Reversing2 (%s) : %s", str, reverse_man2(str)))
print(string.format("Vowels Count: %d", count_vowels(str)))
print(string.format("Title Case: %s", title_case(str)))
print(string.format("Hex values: %s", get_hex("0x001afg qbaditya 0xDEF")))

local template = "Hello {{name}}, {{size}}GB left"
local vars = { name = "Aditya", size = "128" }
print(string.format("Template Engine(%s) => %s", template, template_engine(template, vars)))


-- Key value config
local cfg = [[
device = eMMC
blocks = 1024
vendor = Samsung
debug = true
]]
local cfg_table = parse_cfg(cfg)
print("parsed config: ")
see_table(cfg_table)

print(string.format("\n\nfrequency table: "))
local freq_cnt = word_freq("aditya navphule anshul navphule")
see_table(freq_cnt)
