script_key = ""

local _a  = true
local _b = false
local _c = false
local _d = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S"] = true,
}

local _e = {
  ["ps1INsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9Sh9"] = true,
}


local _f = script_key or SCRIPT_KEY or key or KEY

if not _f then
  _a = false
  _c = true
elseif _d[_f] == true then
  _b = true
else
  _b = false
end

if _c then
  print("free, no key")
elseif _b then
  print("good key")
elseif not _b then
  print("bad key (invalid)")
else
  game:GetService("Players").LocalPlayer:Kick("no key system detected? 😭🙏")
end

if _e[_f] then
  game:GetService("Players").LocalPlayer:Kick("Banned Key.")
end

-- Executor

local _g = "Unknown"
local _h = true

pcall(function()
    if type(identifyexecutor) == "function" then
        local _i, _j = pcall(identifyexecutor)
        if _i and type(_j) == "string" and _j ~= "" then
            _g = _j
        end
    end
end)

if _g == "Unknown" then
    pcall(function()
        if type(getexecutorname) == "function" then
            local _k, _l = pcall(getexecutorname)
            if _k and type(_l) == "string" and _l ~= "" then
                _g = _l
            end
        end
    end)
end

local function _m(_n, _o)
    local _p = (getgenv and getgenv()) or _G
    if _p and _p[_n] ~= nil then
        _g = _o
        return true
    end
    return false
end

if _g == "Unknown" then
    _m("Delta", "Delta")
    _m("DeltaIOS", "Delta IOS")
    _m("Wave", "Wave")
    _m("Xeno", "Xeno")
    _m("Volt", "Volt")
    _m("Velocity", "Velocity")
    _m("Codex", "Codex")
    _m("Potassium", "Potassium")
    _m("VegaX", "Vega X")
    _m("Real", "Real")
    _m("SynapseZ", "Synapse Z")
    _m("Lucid", "Lucid")
    _m("Lynx", "Lynx")
    _m("Madium", "Madium")
    _m("Isaeva", "Isaeva")
    _m("Volcano", "Volcano")
    _m("Athena", "Athena")
    _m("SirHurt", "SirHurt")
    _m("Solara", "Solara")
    _m("MacSploit", "MacSploit")
    _m("Opiumware", "Opiumware")
    _m("Kawaii", "Kawaii")
    _m("JJSploit", "JJSploit")
end

if _g == "Unknown" then
    local _q = (getgenv and getgenv()) or _G
    if _q then
        if _q.Delta then _g = "Delta" end
        if _q.Wave then _g = "Wave" end
        if _q.VegaX then _g = "Vega X" end
        if _q.SynapseZ then _g = "Synapse Z" end
        if _q.DeltaIOS then _g = "Delta IOS" end
    end
end

if getgenv then
    getgenv().EXECUTOR_USER = _g
end

if _g == "Unknown" then
       task.wait(10)
         if _g == "Unknown" then
       game:GetService("Players").LocalPlayer:Kick("Cant Detect Executor.")
         else end
elseif _g == "Volt" then
     _h = true
elseif _g == "Kawaii" then
     _h = true
elseif _g == "Xeno" then
     _h = false
elseif _g == "JJSploit" then
     _h = false
elseif _g == "SirHurt" then
     _h = false
else
     _h = true
end

if _h == true then
    loadstring(game:HttpGet("main"))()
else
    game:GetService("Players").LocalPlayer:Kick("Executor not supported. If you belive it is, contact support.")
end
