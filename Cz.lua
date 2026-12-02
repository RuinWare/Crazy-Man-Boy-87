using_key = true
-- the keys
local auth = {
  "NsjrnvGpwr8hMZBcGNCcJxZHf5wjVq9S" = true,
}
-- key detection (if it exists)
if not script_key then
  if not SCRIPT_KEY then
    if not key then
      if not KEY then
        using_key = false
      end
    end
  end
end

if not script_key and not SCRIPT_KEY and not key and not KEY then
        using_key = false
      end

if script_key then
  if auth[script_key] then
    ws_proceed = true
elseif SCRIPT_KEY then
  if auth[SCRIPT_KEY] then
    ws_proceed = true
elseif
  if auth[key] then
    ws_proceed = true
elseif
  if auth[KEY] then
    ws_proceed = true
else
    ws_proceed = false
end
