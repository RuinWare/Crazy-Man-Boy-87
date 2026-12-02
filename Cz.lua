script_key = "bad"

local using_key  = true
local ws_proceed = false
local free = false
local auth = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S"] = true,
}

local BANNED_KEYS = {
  ["ps1INsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9Sh9"]
}

-- which type to use (if it exists)
local active_key = script_key or SCRIPT_KEY or key or KEY

if not active_key then
  using_key = false
  free = true
elseif auth[active_key] == true then
  ws_proceed = true
else
  ws_proceed = false  -- invalid key: a key was given but it's not authorized
end

if free then
  print("free, no key")
elseif ws_proceed then
  print("good key")
elseif not ws_proceed then
  print("bad key (invalid)")
else
  game:GetService("Players").LocalPlayer:Kick("no key system detected? 😭🙏")
end

if BANNED_KEYS[active_key] then
  game:GetService("Players").LocalPlayer:Kick("Banned Key.")
