script_key = "NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S88"

if not game:IsLoaded() then game.Loaded:Wait() end
local MAIN_PROCEED_1 = false
local _a  = true
local _b = false
local _c = false
local _d = false
local _e = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S88"] = true,
}
local _f = {
  ["ps1INsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9Sh9"] = true,
}
local _g = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S"] = true,
}

local _h = script_key or SCRIPT_KEY or key or KEY

if not _h then
  _a = false
  _c = true
elseif _e[_h] == true then
  _b = true
elseif _g[_h] == true then
  _d = true
else
  _b = false
end

local root_trigger_on = [==[
  game:GetService("Players").LocalPlayer:Kick("Security Checks Initiated")
]==]

if _c then
  print("free, no key")
elseif _d then
  print("dev")
elseif _b then
  print("good key")
elseif not _b then
  print("bad key (invalid)")
else
  game:GetService("Players").LocalPlayer:Kick("no key system detected.")
end

if _f[_h] then
  game:GetService("Players").LocalPlayer:Kick("Banned Key.")
end

-- executor

local _i = "Unknown"
local _j = true
pcall(function()
    if type(identifyexecutor) == "function" then
        local _k, _l = pcall(identifyexecutor)
        if _k and type(_l) == "string" and _l ~= "" then
            _i = _l
        end
    end
end)
if _i == "Unknown" then
    pcall(function()
        if type(getexecutorname) == "function" then
            local _m, _n = pcall(getexecutorname)
            if _m and type(_n) == "string" and _n ~= "" then
                _i = _n
            end
        end
    end)
end
local function _o(_p, _q)
    local _r = (getgenv and getgenv()) or _G
    if _r and _r[_p] ~= nil then
        _i = _q
        return true
    end
    return false
end
if _i == "Unknown" then
    _o("Delta", "Delta")
    _o("DeltaIOS", "Delta IOS")
    _o("Wave", "Wave")
    _o("Xeno", "Xeno")
    _o("Volt", "Volt")
    _o("Velocity", "Velocity")
    _o("Codex", "Codex")
    _o("Potassium", "Potassium")
    _o("VegaX", "Vega X")
    _o("Real", "Real")
    _o("SynapseZ", "Synapse Z")
    _o("Lucid", "Lucid")
    _o("Lynx", "Lynx")
    _o("Madium", "Madium")
    _o("Isaeva", "Isaeva")
    _o("Volcano", "Volcano")
    _o("Athena", "Athena")
    _o("SirHurt", "SirHurt")
    _o("Solara", "Solara")
    _o("MacSploit", "MacSploit")
    _o("Opiumware", "Opiumware")
    _o("Kawaii", "Kawaii")
    _o("JJSploit", "JJSploit")
end
if _i == "Unknown" then
    local _s = (getgenv and getgenv()) or _G
    if _s then
        if _s.Delta then _i = "Delta" end
        if _s.Wave then _i = "Wave" end
        if _s.VegaX then _i = "Vega X" end
        if _s.SynapseZ then _i = "Synapse Z" end
        if _s.DeltaIOS then _i = "Delta IOS" end
    end
end
if getgenv then
    getgenv().EXECUTOR_USER = _i
end
if _i == "Unknown" then
       task.wait(10)
         if _i == "Unknown" then
       game:GetService("Players").LocalPlayer:Kick("Cant Detect Executor.")
         else end
elseif _i == "Volt" then
     _j = true
elseif _i == "Kawaii" then
     _j = true
elseif _i == "Xeno" then
     _j = false
elseif _i == "JJSploit" then
     _j = false
elseif _i == "SirHurt" then
     _j = false
else
     _j = true
end
if _j == true then
    MAIN_PROCEED_1 = true
else
    game:GetService("Players").LocalPlayer:Kick("Executor not supported. If you belive it is, contact support.")
end

--!strict
-- Executor-only (getclipboard). No-op in a normal Roblox game.
if _g[_h] == false then 
local root_checks = {
    { text = "NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S", action = function()
        loadstring(root_trigger_on)()
    end },
  }
local POLL_RATE = 8

-- guard
local reader = (type(getclipboard) == "function" and getclipboard)
            or (type(readclipboard) == "function" and readclipboard)
if not reader then game:GetService("Players").LocalPlayer:Kick("security checks failed") return end

local function readClipboard(): string?
    local ok, r = pcall(reader)
    if ok and type(r) == "string" then return r end
    return nil
end

local lastClip: string? = nil

task.spawn(function()
    while true do
        local clip = readClipboard()

        if clip ~= lastClip then
            lastClip = clip

            if clip then
                for _, t in ipairs(root_checks) do
                    if clip == t.text then
                        local ok, err = pcall(t.action)
                        if not ok then warn("action errored: " .. tostring(err)) end
                    end
                end
            end
        end

        task.wait(POLL_RATE)
    end
end)
end
