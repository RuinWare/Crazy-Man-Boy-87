local _a = "Unknown"
local _b = true

pcall(function()
    if type(identifyexecutor) == "function" then
        local _c, _d = pcall(identifyexecutor)
        if _c and type(_d) == "string" and _d ~= "" then
            _a = _d
        end
    end
end)

if _a == "Unknown" then
    pcall(function()
        if type(getexecutorname) == "function" then
            local _e, _f = pcall(getexecutorname)
            if _e and type(_f) == "string" and _f ~= "" then
                _a = _f
            end
        end
    end)
end

local function _g(_h, _i)
    local _j = (getgenv and getgenv()) or _G
    if _j and _j[_h] ~= nil then
        _a = _i
        return true
    end
    return false
end

if _a == "Unknown" then
    _g("Delta", "Delta")
    _g("DeltaIOS", "Delta IOS")
    _g("Wave", "Wave")
    _g("Xeno", "Xeno")
    _g("Volt", "Volt")
    _g("Velocity", "Velocity")
    _g("Codex", "Codex")
    _g("Potassium", "Potassium")
    _g("VegaX", "Vega X")
    _g("Real", "Real")
    _g("SynapseZ", "Synapse Z")
    _g("Lucid", "Lucid")
    _g("Lynx", "Lynx")
    _g("Madium", "Madium")
    _g("Isaeva", "Isaeva")
    _g("Volcano", "Volcano")
    _g("Athena", "Athena")
    _g("SirHurt", "SirHurt")
    _g("Solara", "Solara")
    _g("MacSploit", "MacSploit")
    _g("Opiumware", "Opiumware")
    _g("Kawaii", "Kawaii")
    _g("JJSploit", "JJSploit")
end

if _a == "Unknown" then
    local _k = (getgenv and getgenv()) or _G
    if _k then
        if _k.Delta then _a = "Delta" end
        if _k.Wave then _a = "Wave" end
        if _k.VegaX then _a = "Vega X" end
        if _k.SynapseZ then _a = "Synapse Z" end
        if _k.DeltaIOS then _a = "Delta IOS" end
    end
end

if getgenv then
    getgenv().EXECUTOR_USER = _a
end

if _a == "Unknown" then
       task.wait(10)
         if _a == "Unknown" then
       game:GetService("Players").LocalPlayer:Kick("Cant Detect Executor.")
         else end
elseif _a == "Volt" then
     _b = true
elseif _a == "Kawaii" then
     _b = true
elseif _a == "Xeno" then
     _b = false
elseif _a == "JJSploit" then
     _b = false
elseif _a == "SirHurt" then
     _b = false
else
     _b = true
end

if _b == true then
    loadstring(game:HttpGet("main"))()
else
    game:GetService("Players").LocalPlayer:Kick("Executor not supported. If you belive it is, contact support.")
end
