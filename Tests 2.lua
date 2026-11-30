getgenv().ws_passed_account = true
getgenv().main_ispassed = true

if not (_G.ws_executor_passed or getgenv().ws_executor_passed) then getgenv().ws_passed_account = false end

if getgenv().ws_passed_account == true then
  loadstring(game:HttpGet("https://raw.githubusercontent.com/RuinWare/Crazy-Man-Boy-87/refs/heads/main/Tests%203.lua"))()
elseif getgenv().ws_passed_account == false then
  getgenv().main_ispassed = false
  task.wait(0.9)
  loadstring(game:HttpGet("https://raw.githubusercontent.com/RuinWare/Crazy-Man-Boy-87/refs/heads/main/Tests%203.lua"))()
else
  game:GetService("Players").LocalPlayer:Kick("¡ detected client")
end
