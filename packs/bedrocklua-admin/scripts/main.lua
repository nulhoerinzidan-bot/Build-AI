-- BedrockLua Admin Tools
-- Chat prefix: !lua
--
-- IMPORTANT: This pack only calls APIs documented by the current BedrockLua
-- runtime. In the current upstream source, engine command execution and
-- player/inventory accessors are UNVERIFIED and intentionally fail closed.
-- The command bridge will report that limitation instead of pretending a
-- feature worked.

local mc = import("@bedrocklua")
local world = mc.world

local PREFIX = "!lua"
local DIMENSION_ID = "minecraft:overworld"

local function log(message)
    world.sendMessage("[BedrockLua] " .. tostring(message))
end

local function trim(value)
    return (tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function split_first(value)
    local first, rest = tostring(value or ""):match("^(%S+)%s*(.-)$")
    return first or "", rest or ""
end

local function quote_name(name)
    -- Names are inserted as a quoted target token, not raw command syntax.
    name = tostring(name or "")
    name = name:gsub("\\", "\\\\"):gsub('"', '\\"')
    return '"' .. name .. '"'
end

local function run_as_player(player, command)
    local ok, dimension_or_error = pcall(function()
        return world.getDimension(DIMENSION_ID)
    end)
    if not ok or not dimension_or_error then
        return false, "Dimension API belum tersedia pada build ini."
    end

    local ok_run, result = pcall(function()
        -- This is the documented command entry point in BedrockLua. Upstream
        -- currently marks its native signature unresolved, so pcall protects
        -- the script and returns a useful status until it is verified.
        return dimension_or_error:runCommand(command)
    end)

    if not ok_run then
        return false, "Command bridge belum aktif: " .. tostring(result)
    end
    return true, result
end

local function execute_player_command(player, command)
    local name = player and (player.name or player.playerName)
    if not name then
        return false, "Nama pemain tidak tersedia dari event chat."
    end

    -- Replace @s with a quoted player name so a dimension-level command
    -- targets the sender rather than relying on a command executor entity.
    local target = quote_name(name)
    command = tostring(command):gsub("@s", target)
    return run_as_player(player, command)
end

local function reply(player, message)
    local name = player and (player.name or player.playerName) or "unknown"
    log("[" .. tostring(name) .. "] " .. tostring(message))
end

local function command_help(player)
    reply(player, "Perintah: !lua status | god on/off | gamemode <survival|creative|adventure|spectator> | jump [level] | nofall on/off | fly on/off | give <item> [jumlah] | weather <clear|rain|thunder> | time <day|night|angka> | enchant <jenis> [level] | enchantall | duplicate | cmd <perintah>")
    reply(player, "Catatan: fitur yang memerlukan command engine atau akses inventory tetap nonaktif sampai native API diverifikasi.")
end

local function run_simple(player, command)
    local ok, result = execute_player_command(player, command)
    if ok then
        reply(player, "Command dikirim.")
    else
        reply(player, result)
    end
end

local function handle(player, text)
    local input = trim(text:sub(#PREFIX + 1))
    local action, args = split_first(input)
    action = action:lower()
    args = trim(args)

    if action == "" or action == "help" then
        command_help(player)
        return
    end

    if action == "status" then
        reply(player, "Lua 5.4 aktif. Scheduler/event bus tersedia. Command engine, player accessor, dan inventory accessor belum diverifikasi di upstream.")
        return
    end

    if action == "god" then
        local state = args:lower()
        if state == "on" then
            run_simple(player, "effect @s resistance infinite 255 true")
        elseif state == "off" then
            run_simple(player, "effect @s clear")
        else
            reply(player, "Gunakan: !lua god on/off")
        end
        return
    end

    if action == "gamemode" then
        local mode = args:lower()
        local allowed = { survival = true, creative = true, adventure = true, spectator = true }
        if not allowed[mode] then
            reply(player, "Mode: survival, creative, adventure, spectator.")
            return
        end
        run_simple(player, "gamemode " .. mode .. " @s")
        return
    end

    if action == "jump" then
        local level = tonumber(args) or 2
        level = math.max(1, math.min(10, math.floor(level)))
        run_simple(player, "effect @s jump_boost 999999 " .. tostring(level - 1) .. " true")
        return
    end

    if action == "nofall" then
        local state = args:lower()
        if state == "on" then
            run_simple(player, "effect @s slow_falling 999999 0 true")
        elseif state == "off" then
            run_simple(player, "effect @s slow_falling 0 0 true")
        else
            reply(player, "Gunakan: !lua nofall on/off")
        end
        return
    end

    if action == "fly" then
        local state = args:lower()
        if state == "on" then
            run_simple(player, "gamemode creative @s")
        elseif state == "off" then
            run_simple(player, "gamemode survival @s")
        else
            reply(player, "Gunakan: !lua fly on/off. Ini memakai Creative mode sebagai fallback.")
        end
        return
    end

    if action == "give" then
        local item, amount = split_first(args)
        amount = tonumber(amount) or 1
        amount = math.max(1, math.min(64, math.floor(amount)))
        if item == "" or not item:match("^[%w_:%-%.]+$") then
            reply(player, "Contoh: !lua give minecraft:diamond 4")
            return
        end
        run_simple(player, "give @s " .. item .. " " .. tostring(amount))
        return
    end

    if action == "weather" then
        local weather = args:lower()
        local allowed = { clear = true, rain = true, thunder = true }
        if not allowed[weather] then
            reply(player, "Cuaca: clear, rain, thunder.")
            return
        end
        run_simple(player, "weather " .. weather)
        return
    end

    if action == "time" then
        local value = args:lower()
        local allowed = { day = true, noon = true, night = true, midnight = true, sunrise = true, sunset = true }
        if not allowed[value] and not value:match("^%d+$") then
            reply(player, "Contoh: !lua time day atau !lua time 12000")
            return
        end
        run_simple(player, "time set " .. value)
        return
    end

    if action == "enchant" then
        local enchantment, level_text = split_first(args)
        local level = tonumber(level_text) or 1
        level = math.max(1, math.min(5, math.floor(level)))
        if enchantment == "" or not enchantment:match("^[%w_]+$") then
            reply(player, "Contoh: !lua enchant sharpness 5 (item yang sedang dipegang).")
            return
        end
        run_simple(player, "enchant @s " .. enchantment .. " " .. tostring(level))
        return
    end

    if action == "enchantall" then
        reply(player, "Belum tersedia: runtime upstream belum menyediakan pembacaan slot inventory dan penulisan enchant ke semua item.")
        return
    end

    if action == "duplicate" then
        reply(player, "Belum tersedia: runtime upstream belum menyediakan akses inventory/slot untuk menyalin item secara aman.")
        return
    end

    if action == "cmd" then
        if args == "" then
            reply(player, "Contoh: !lua cmd time set day")
            return
        end
        if args:find("[\r\n]") then
            reply(player, "Command satu baris saja.")
            return
        end
        run_simple(player, args)
        return
    end

    reply(player, "Perintah tidak dikenal. Ketik !lua help.")
end

-- Consume only messages using our exact prefix. Event payload shape is
-- documented by the upstream example: sender.name and message.
world.beforeEvents.chatSend.subscribe(function(event)
    local message = tostring(event.message or "")
    if message:sub(1, #PREFIX):lower() ~= PREFIX then
        return
    end
    event.cancel = true
    handle(event.sender, message)
end)

log("Admin Tools loaded. Ketik !lua help di chat untuk daftar perintah.");
