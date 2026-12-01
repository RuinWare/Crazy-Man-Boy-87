script_key = "money"
-- inside:

loader = [==[
print("ohio")
]==]

if script_key = ("money" or "crazy00") then
  getgenv().passed = true
else end

local BANNED_KEYS = "money1"

if script_key = BANNED_KEYS then
  game:GetService("Players").LocalPlayer:Kick("grrr")
else end

if getgenv().passed then
  loadstring(loader)()
else
  game:GetService("Players").LocalPlayer:Kick("Invalid or expired key")
end
