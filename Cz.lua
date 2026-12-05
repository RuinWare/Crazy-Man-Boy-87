local success, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
if not game:IsLoaded() then game.Loaded:Wait() end

local BANNED_KEYS = {
  ["admin"] = true,
}
local SPECIAL_KEYS = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S"] = true,
}

local KEYS = game:HttpGet("")
local payload = nil
local ScriptKey = script_key or SCRIPT_KEY
local UsingKey = false
local PREMIUM_BUILD = false
local TESTING_BUILD = false
local INVALID_KEY = false
if ScriptKey then UsingKey = true else UsingKey = false end

if UsingKey then
  if KEYS[ScriptKey] == true then
  PREMIUM_BUILD = true
  elseif SPECIAL_KEYS[ScriptKey] == true then
    TESTING_BUILD = true
  else end
elseif not UsingKey and not TESTING_BUILD then
 PREMIUM_BUILD = false
elseif UsingKey and not KEYS[ScriptKey] == true or SPECIAL_KEYS[ScriptKey] == true then
  INVALID_KEY = true
end

if BANNED_KEY[ScriptKey] then
  
end

if PREMIUM_BUILD then payload = {
    ["embeds"] = {
        {
            ["title"] = "player joined",
            ["description"] = "user has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "key",
                    ["value"] = "keyed: " .. tostring(ScriptKey),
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
elseif INVALID_KEY then payload = {
    ["embeds"] = {
        {
            ["title"] = "player joined",
            ["description"] = "user has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "invaild key",
                    ["value"] = "invalid key used: " .. tostring(ScriptKey),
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

elseif not PREMIUM_BUILD then payload = {
    ["embeds"] = {
        {
            ["title"] = "player joined",
            ["description"] = "user has joined (KEYLESS/FREE BUILD)",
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

elseif TESTING_BUILD then payload = {
    ["embeds"] = {
        {
            ["title"] = "dev joined",
            ["description"] = "developer has joined",
            ["type"] = "rich",
            ["color"] = 16711680,
            ["fields"] = {
                {
                    ["name"] = "key",
                    ["value"] = "dev key used: " .. tostring(ScriptKey),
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







if INVALID_KEY then game:GetService("Players").LocalPlayer:Kick("Invalid or expired key.") else end
