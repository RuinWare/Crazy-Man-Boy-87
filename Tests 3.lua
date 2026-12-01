local passed_failed_load = "https://raw.githubusercontent.com/RuinWare/Crazy-Man-Boy-87/refs/heads/main/loader/failed"
if getgenv().main_ispassed ==  false then
  loadstring(game:HttpGet(passed_failed_load))()
elseif getgenv().main_ispassed == true then
  loadstring(game:HttpGet(passed_load))()
end
