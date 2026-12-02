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
