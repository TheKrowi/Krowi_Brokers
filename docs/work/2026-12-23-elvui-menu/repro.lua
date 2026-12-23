-- Run from the repo root with the kit's Lua: lua51\lua.exe docs\work\2026-12-23-elvui-menu\repro.lua
-- Loads the real file on small stand-ins for the game. Exits 1 on a failure.
local root = arg[1] or "."
local failed = 0
local function Check(name, got, want)
    local ok = got == want
    if not ok then failed = failed + 1 end
    print((ok and "PASS " or "FAIL ") .. name .. ": got " .. tostring(got) .. ", want " .. tostring(want))
end
local function Env()
    local e = {}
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
-- options: "disabled" (cannot load), "unloaded" (loads on demand) or "loaded"
local function Open(options, inCombat, frameName)
    local e = Env()
    local sub, parent, dividers, loads = {}, { L = L }, 0, 0
    local engine = {}
    local function LoadOptions() engine.Config = { {}, L } end
    if options == "loaded" then LoadOptions() end
    e.ElvUI = { engine }
    e.KROWI_LIBMAN = { NewSubmodule = function() return sub, parent end }
    e.InCombatLockdown = function() return inCombat end
    e.C_AddOns = {
        IsAddOnLoaded = function() return engine.Config ~= nil end,
        LoadAddOn = function()
            loads = loads + 1
            if options == "disabled" then return false, "DISABLED" end
            LoadOptions()
            return true
        end,
    }
    Load("Integrations/ElvUI.lua", e, {})
    local addon = { Menu = {} }
    parent:RegisterCreateElvUIOptionsMenu("Test", addon)
    local builder = setmetatable({ CreateDivider = function() dividers = dividers + 1 end },
        { __index = function() return function() return {} end end })
    local caller = { GetName = function() return frameName end, GetParent = Nothing }
    local ok = pcall(addon.Menu.CreateElvUIOptionsMenu, builder, {}, caller)
    return ok and (dividers > 0 and "ElvUI options" or "no ElvUI options") or "error", loads
end
local onBar = "ElvUI_DataPanel"
Check("ElvUI_Options disabled", Open("disabled", false, onBar), "no ElvUI options")
Check("ElvUI_Options disabled, in combat", Open("disabled", true, onBar), "no ElvUI options")
Check("ElvUI_Options loads on demand", Open("unloaded", false, onBar), "ElvUI options")
Check("ElvUI_Options not loaded, in combat", Open("unloaded", true, onBar), "no ElvUI options")
Check("ElvUI_Options not loaded, in combat: loads", select(2, Open("unloaded", true, onBar)), 0)
Check("ElvUI_Options loaded, in combat", Open("loaded", true, onBar), "ElvUI options")
Check("not on an ElvUI bar", Open("disabled", false, "SomeOtherBar"), "no ElvUI options")
os.exit(failed == 0 and 0 or 1)