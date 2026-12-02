local EXECUTOR_USER = "Unknown"
k_testpassed = true

pcall(function()
    if type(identifyexecutor) == "function" then
        local ok, name = pcall(identifyexecutor)
        if ok and type(name) == "string" and name ~= "" then
            EXECUTOR_USER = name
        end
    end
end)

if EXECUTOR_USER == "Unknown" then
    pcall(function()
        if type(getexecutorname) == "function" then
            local ok, name = pcall(getexecutorname)
            if ok and type(name) == "string" and name ~= "" then
                EXECUTOR_USER = name
            end
        end
    end)
end

local function checkExecutorGlobal(globalName, displayName)
    local env = (getgenv and getgenv()) or _G
    if env and env[globalName] ~= nil then
        EXECUTOR_USER = displayName
        return true
    end
    return false
end

if EXECUTOR_USER == "Unknown" then
    checkExecutorGlobal("Delta", "Delta")
    checkExecutorGlobal("DeltaIOS", "Delta IOS")
    checkExecutorGlobal("Wave", "Wave")
    checkExecutorGlobal("Xeno", "Xeno")
    checkExecutorGlobal("Volt", "Volt")
    checkExecutorGlobal("Velocity", "Velocity")
    checkExecutorGlobal("Codex", "Codex")
    checkExecutorGlobal("Potassium", "Potassium")
    checkExecutorGlobal("VegaX", "Vega X")
    checkExecutorGlobal("Real", "Real")
    checkExecutorGlobal("SynapseZ", "Synapse Z")
    checkExecutorGlobal("Lucid", "Lucid")
    checkExecutorGlobal("Lynx", "Lynx")
    checkExecutorGlobal("Madium", "Madium")
    checkExecutorGlobal("Isaeva", "Isaeva")
    checkExecutorGlobal("Volcano", "Volcano")
    checkExecutorGlobal("Athena", "Athena")
    checkExecutorGlobal("SirHurt", "SirHurt")
    checkExecutorGlobal("Solara", "Solara")
    checkExecutorGlobal("MacSploit", "MacSploit")
    checkExecutorGlobal("Opiumware", "Opiumware")
    checkExecutorGlobal("Kawaii", "Kawaii")
    checkExecutorGlobal("JJSploit", "JJSploit")
end

if EXECUTOR_USER == "Unknown" then
    local env = (getgenv and getgenv()) or _G
    if env then
        if env.Delta then EXECUTOR_USER = "Delta" end
        if env.Wave then EXECUTOR_USER = "Wave" end
        if env.VegaX then EXECUTOR_USER = "Vega X" end
        if env.SynapseZ then EXECUTOR_USER = "Synapse Z" end
        if env.DeltaIOS then EXECUTOR_USER = "Delta IOS" end
    end
end

if getgenv then
    getgenv().EXECUTOR_USER = EXECUTOR_USER
end

if EXECUTOR_USER == "Unknown" then
       task.wait(10)
         if EXECUTOR_USER == "Unknown" then
       game:GetService("Players").LocalPlayer:Kick("Cant Detect Executor.")
         else end
elseif EXECUTOR_USER == "Volt" then
     k_testpassed = true
elseif EXECUTOR_USER == "Kawaii" then
     k_testpassed = true
elseif EXECUTOR_USER == "Xeno" then
     k_testpassed = false
elseif EXECUTOR_USER == "JJSploit" then
     k_testpassed = false
elseif EXECUTOR_USER == "SirHurt" then
     k_testpassed = false
else
     k_testpassed = true
end

if k_testpassed == true then
    loadstring(game:HttpGet("main"))()
else
    game:GetService("Players").LocalPlayer:Kick("Executor not supported. If you belive it is, contact support.")
end
