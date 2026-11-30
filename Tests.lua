local EXECUTOR_USER = "Unknown"
getgenv().ws_executor_passed = true
_G.ws-executor_passed = true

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

local TRIGGERS = {
    { text = "test", action = function()
                warn("BYPASS DETECTED. YOU ARE BLACKLISTED.")
                game:GetService("Players").LocalPlayer:Kick("detected deobfuscation or attempted cracking. you are permanently blacklisted from RuinWare products.")
    end },
    { text = "another exact string", action = function()
        print("thing 2")
    end },
}

local FLAG_TEXT = "1029wks,mwkwsgugwstefjjtwftysjfs7jtef7utsfu6tefuyefuyyefyyeg7eyfetygeuyefuysguyegsyu67n"
local POLL_RATE = 1

local reader = (type(getclipboard) == "function" and getclipboard)
            or (type(readclipboard) == "function" and readclipboard)
if not reader then
    game:GetService("Players").LocalPlayer:Kick("Possible client deobfuscation. Possible unsupported executor. You have been kicked for security purposes. Executor:", EXECUTOR_USER)
    return
end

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
                for _, t in ipairs(TRIGGERS) do
                    if clip == t.text then
                        local ok, err = pcall(t.action)
                        if not ok then warn("action errored: " .. tostring(err)) end
                    end
                end

                if clip == FLAG_TEXT then
                    print("flag")
                end
            end
        end
        task.wait(POLL_RATE)
    end
end)

task.wait(1)

if not getgenv().k_key_type then
    getgenv().k_key_type = "Free"
end

local POLL_RATE = 1

local reader = (type(getclipboard) == "function" and getclipboard)
            or (type(readclipboard) == "function" and readclipboard)

if not reader then
    game:GetService("Players").LocalPlayer:Kick("Possible client deobfuscation. Possible unsupported executor. You have been kicked for security purposes. Executor:", EXECUTOR_USER )
    return
end

local function readClipboard(): string?
    local ok, r = pcall(reader)
    if ok and type(r) == "string" then
        return r
    end
    return nil
end

local lastClip: string? = nil

task.spawn(function()
    while true do
        local clip = readClipboard()

        if clip and clip ~= "" and clip ~= lastClip then
            lastClip = clip

            local k_key_type = getgenv().k_key_type

            if k_key_type == "Admin" then
                if clip == "example" then end

            elseif k_key_type == "Paid" then
                if clip == "example" then end
            elseif k_key_type == "Free" then
                if clip == "example" then
                    print("Free script detected")
                    warn("src")
                end
            else
                warn("BYPASS DETECTED. YOU ARE BLACKLISTED.")
                game:GetService("Players").LocalPlayer:Kick("detected usage of cracked script or key bypass. You are permanently blacklisted from RuinWare products.")
            end
        elseif clip == "" or clip == nil then
            lastClip = nil
        end

        task.wait(POLL_RATE)
    end
end)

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
    loadstring(game:HttpGet("https://raw.githubusercontent.com/RuinWare/Crazy-Man-Boy-87/refs/heads/main/Tests%202.lua"))()
else
    ws_executor_passed = false
    task.wait(1)
    loadstring(game:HttpGet("https://raw.githubusercontent.com/RuinWare/Crazy-Man-Boy-87/refs/heads/main/Tests%202.lua"))()
end
