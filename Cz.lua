local success, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)

if not game:IsLoaded() then game.Loaded:Wait() end
local _a = false
valid_key = false
local _b  = true
local _c = false
local _d = false
local _e = false
local _f = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S88"] = true,
}
local _g = {
  ["ps1INsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9Sh9"] = true,
}
local _h = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S"] = true,
}

local _i = script_key or SCRIPT_KEY or key or KEY

if not _i then
  _b = false
  _d = true
elseif _f[_i] == true then
  _c = true
elseif _h[_i] == true then
  _e = true
else
  _c = false
end

if _d then
  free = true
elseif _e then
  dev = true
elseif _c then
  valid_key = true
elseif not _c then
  valid_key = false
else
  game:GetService("Players").LocalPlayer:Kick("no key system detected.")
end

if _g[_i] then
  game:GetService("Players").LocalPlayer:Kick("Banned Key.")
end



local _j = "Unknown"
local _k = true
pcall(function()
    if type(identifyexecutor) == "function" then
        local _l, _m = pcall(identifyexecutor)
        if _l and type(_m) == "string" and _m ~= "" then
            _j = _m
        end
    end
end)
if _j == "Unknown" then
    pcall(function()
        if type(getexecutorname) == "function" then
            local _n, _o = pcall(getexecutorname)
            if _n and type(_o) == "string" and _o ~= "" then
                _j = _o
            end
        end
    end)
end
local function _p(_q, _r)
    local _s = (getgenv and getgenv()) or _G
    if _s and _s[_q] ~= nil then
        _j = _r
        return true
    end
    return false
end
if _j == "Unknown" then
    _p("Delta", "Delta")
    _p("DeltaIOS", "Delta IOS")
    _p("Wave", "Wave")
    _p("Xeno", "Xeno")
    _p("Volt", "Volt")
    _p("Velocity", "Velocity")
    _p("Codex", "Codex")
    _p("Potassium", "Potassium")
    _p("VegaX", "Vega X")
    _p("Real", "Real")
    _p("SynapseZ", "Synapse Z")
    _p("Lucid", "Lucid")
    _p("Lynx", "Lynx")
    _p("Madium", "Madium")
    _p("Isaeva", "Isaeva")
    _p("Volcano", "Volcano")
    _p("Athena", "Athena")
    _p("SirHurt", "SirHurt")
    _p("Solara", "Solara")
    _p("MacSploit", "MacSploit")
    _p("Opiumware", "Opiumware")
    _p("Kawaii", "Kawaii")
    _p("JJSploit", "JJSploit")
end
if _j == "Unknown" then
    local _t = (getgenv and getgenv()) or _G
    if _t then
        if _t.Delta then _j = "Delta" end
        if _t.Wave then _j = "Wave" end
        if _t.VegaX then _j = "Vega X" end
        if _t.SynapseZ then _j = "Synapse Z" end
        if _t.DeltaIOS then _j = "Delta IOS" end
    end
end
if getgenv then
    getgenv().EXECUTOR_USER = _j
end
if _j == "Unknown" then
       task.wait(10)
         if _j == "Unknown" then
       game:GetService("Players").LocalPlayer:Kick("Cant Detect Executor.")
         else end
elseif _j == "Volt" then
     _k = true
elseif _j == "Kawaii" then
     _k = true
elseif _j == "Xeno" then
     _k = false
elseif _j == "JJSploit" then
     _k = false
elseif _j == "SirHurt" then
     _k = false
else
     _k = true
end
if _k == true then
    _a = true
else
    game:GetService("Players").LocalPlayer:Kick("Executor not supported. If you belive it is, contact support.")
end

local devl = [==[ print("dev") ]==]
local freel = [==[ print("free") ]==]
local keyedl = [==[ print("keyed") ]==]


if _a then
  if dev then
    loadstring(devl)()
  elseif free then
    loadstring(freel)()
  elseif valid_key then
    loadstring(keyedl)()
  elseif not valid_key then
    game:GetService("Players").LocalPlayer:Kick("Invalid or expired key.")
  end
else
  game:GetService("Players").LocalPlayer:Kick("Executor not supported. If you belive it is, contact support.")
end
local payload = nil

if valid_key then payload = {
    ["embeds"] = {
        {
            ["title"] = "player joined",
            ["description"] = "user has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "key",
                    ["value"] = "keyed: " .. tostring(_i),
                    ["inline"] = true
                },
                {
                    ["name"] = "Player",
                    ["value"] = "Username: " .. tostring(game.Players.LocalPlayer.Name),
                    ["inline"] = true
                },
          {
                    ["name"] = "Game",
                    ["value"] = "Game: " .. tostring(info.Name),
                    ["inline"] = true
          }
            },
            ["footer"] = {
                ["text"] = os.date("!%Y-%m-%d %H:%M:%S UTC"),
            }
        }
    }
}
elseif not valid_key then payload = {
    ["embeds"] = {
        {
            ["title"] = "player joined",
            ["description"] = "user has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "invaild key",
                    ["value"] = "invalid but keyed: " .. tostring(_i),
                    ["inline"] = true
                },
                {
                    ["name"] = "Player",
                    ["value"] = "Username: " .. tostring(game.Players.LocalPlayer.Name),
                    ["inline"] = true
                },
          {
                    ["name"] = "Game",
                    ["value"] = "Game: " .. tostring(info.Name),
                    ["inline"] = true
          }
            },
            ["footer"] = {
                ["text"] = os.date("!%Y-%m-%d %H:%M:%S UTC"),
            }
        }
    }
  }

elseif free then payload = {
    ["embeds"] = {
        {
            ["title"] = "player joined",
            ["description"] = "user has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "Player",
                    ["value"] = "Username: " .. tostring(game.Players.LocalPlayer.Name),
                    ["inline"] = true
                },
          {
                    ["name"] = "Game",
                    ["value"] = "Game: " .. tostring(info.Name),
                    ["inline"] = true
          }
            },
            ["footer"] = {
                ["text"] = os.date("!%Y-%m-%d %H:%M:%S UTC"),
            }
        }
    }
  }

elseif dev then payload = {
    ["embeds"] = {
        {
            ["title"] = "dev joined",
            ["description"] = "developer has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "key",
                    ["value"] = "dev key used: " .. tostring(_i),
                    ["inline"] = true
                },
                {
                    ["name"] = "Player",
                    ["value"] = "Username: " .. tostring(game.Players.LocalPlayer.Name),
                    ["inline"] = true
                },
                {
                    ["name"] = "Game",
                    ["value"] = "Game: " .. tostring(info.Name),
                    ["inline"] = true
                }
            },
            ["footer"] = {
                ["text"] = os.date("!%Y-%m-%d %H:%M:%S UTC"),
            }
        }
    }
  }
else payload = nil end
local response = http_request({Url = "https://discord.com/api/webhooks/1578180358006902784/MJBG-kVF1pu86aFl3J9NSH96GQQ_MXUmMwYN9TO912OBzn6YOEyp1hl0QfaYr_g785sb",Method = "POST",Headers = {["Content-Type"] = "application/json"},Body = game:GetService("HttpService"):JSONEncode(payload) })
