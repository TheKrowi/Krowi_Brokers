-- Run from the repo root with the kit's Lua: lua51\lua.exe docs\work\2026-12-23-review-fixes\repro.lua
-- Loads the real files on small stand-ins for the game; each check failed before its fix. Exits 1 on a failure.
local root = arg[1] or "."
local failed = 0
local function Check(name, got, want)
    local ok = got == want
    if not ok then failed = failed + 1 end
    print((ok and "PASS " or "FAIL ") .. name .. ": got " .. tostring(got) .. ", want " .. tostring(want))
end
local function Env()
    local e = { timers = {}, now = 0 }
    e.C_Timer = { After = function(s, f) table.insert(e.timers, { e.now + s, f }) end }
    function e.Run(untilTime, hook)
        while true do
            table.sort(e.timers, function(a, b) return a[1] < b[1] end)
            local t = e.timers[1]
            if not t or t[1] > untilTime then break end
            table.remove(e.timers, 1)
            e.now = t[1]
            if hook then hook(e.now) end
            t[2]()
        end
    end
    e._G = e
    return setmetatable(e, { __index = _G })
end
local function Load(path, env, addon)
    local f = assert(io.open(root .. "/" .. path, "rb"))
    local s = f:read("*a"):gsub("^\239\187\191", "")
    f:close()
    local chunk = assert(loadstring(s, "@" .. path))
    setfenv(chunk, env)
    chunk("x", addon)
end
local function Nothing() end
local L = setmetatable({}, { __index = function(_, k) return k end })
local function Open(prefix, frameName)
    local e = Env()
    local sub, parent, dividers = {}, { L = L }, 0
    e.KROWI_LIBMAN = { NewSubmodule = function() return sub, parent end }
    e.TITAN_ID, e.TITAN_PANEL_DISPLAY_PREFIX = "Titan", prefix
    e.LibStub = function() return { GetLocale = function() return L end } end
    Load("Integrations/Titan.lua", e, {})
    local addon = { Menu = {} }
    parent:RegisterCreateTitanOptionsMenu("Test", addon)
    local builder = setmetatable({ CreateDivider = function() dividers = dividers + 1 end },
        { __index = function() return function() return {} end end })
    local caller = { GetName = function() return frameName end, GetParent = Nothing }
    local ok = pcall(addon.Menu.CreateTitanOptionsMenu, builder, {}, caller)
    return ok and (dividers > 0 and "Titan options" or "no Titan options") or "error"
end
Check("Titan 9.3.7 (no prefix), not on a Titan bar", Open(nil, "SomeOtherBar"), "no Titan options")
Check("Titan 9.3.7 (no prefix), on a Titan bar", Open(nil, "TitanPanelBarButton"), "Titan options")
Check("older Titan (prefix), on its display bar", Open("Titan_Bar__Display_", "Titan_Bar__Display_Bar"), "Titan options")
os.exit(failed == 0 and 0 or 1)