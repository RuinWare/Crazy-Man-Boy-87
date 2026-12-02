getgenv().Isvalid = nil
if script_key then
   if keys[script_key] then
    getgenv().Isvalid = true
else
    getgenv().Isvalid = false
  end
elseif SCRIPT_KEY then
     if keys[SCRIPT_KEY] then
    getgenv().Isvalid = true
else
    getgenv().Isvalid = false
  end
elseif key then
     if keys[key] then
    getgenv().Isvalid = true
else
    getgenv().Isvalid = false
  end
elseif KEY then
     if valid_keys[KEY] then
    getgenv().Isvalid = true
else
    getgenv().Isvalid = false
  end
end
