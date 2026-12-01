script_key = ""
-- inside:
getgenv().passed = false
loader = [==[
print("ohio")
]==]

if script_key == "money" or "crazy00" then
  loadstring(loader)()
else
  game:GetService("Players").LocalPlayer:Kick("Invalid or expired key")
end

local BANNED_KEYS = "money1"

if script_key == BANNED_KEYS then
  game:GetService("Players").LocalPlayer:Kick("grrr")
else end
