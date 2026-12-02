script_key = "bad"
local using_key  = true
local ws_proceed = false
local free = false
local auth = {
  ["NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S"] = true,
}

-- which type to use (if it exists)
local active_key = script_key or SCRIPT_KEY or key or KEY

if not active_key then
  using_key = false
end

if using_key then
  ws_proceed = auth[active_key] == true
elseif not using_key then
  free == true
end

if ws_proceed then
  print("good key")
else
  print("bad key")
end

if free then
  print("free, no key")
end
