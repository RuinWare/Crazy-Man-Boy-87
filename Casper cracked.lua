local casperAntiAFKSource = [==[
	if not game:IsLoaded() then game.Loaded:Wait() end

	local Players = game:GetService("Players")
	local VirtualUser = game:GetService("VirtualUser")
	local TweenService = game:GetService("TweenService")
	local UserInputService = game:GetService("UserInputService")
	local LocalPlayer = Players.LocalPlayer

	local env = (getgenv and getgenv()) or _G
	local Source = env.CasperAntiAFKSource

	if env.CasperAntiAFKCleanup then
		pcall(env.CasperAntiAFKCleanup)
	end

	local Enabled = true
	local Prevented = 0
	local StartedAt = os.clock()
	local LastPreventedAt = 0

	local BG      = Color3.fromRGB(20, 22, 28)
	local STROKE  = Color3.fromRGB(45, 49, 60)
	local GREEN   = Color3.fromRGB(34, 197, 94)
	local RED     = Color3.fromRGB(239, 68, 68)
	local OFFGRAY = Color3.fromRGB(60, 64, 75)
	local TEXT    = Color3.fromRGB(235, 238, 245)
	local SUBTEXT = Color3.fromRGB(150, 156, 170)

	local IdledConnection = LocalPlayer.Idled:Connect(function()
		if not Enabled then return end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)

		pcall(function()
			local VIM = game:GetService("VirtualInputManager")
			VIM:SendKeyEvent(true, Enum.KeyCode.F15, false, game)
			VIM:SendKeyEvent(false, Enum.KeyCode.F15, false, game)
		end)

		Prevented += 1
		LastPreventedAt = os.clock()
	end)

	local queue = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
	local queued = false

	local TeleportConnection = LocalPlayer.OnTeleport:Connect(function(state)
		if queued or not queue or not Source then return end
		if state == Enum.TeleportState.Started or state == Enum.TeleportState.InProgress then
			queued = true
			pcall(function()
				queue("local s=" .. string.format("%q", Source) .. " getgenv().CasperAntiAFKSource=s loadstring(s)()")
			end)
		end
	end)

	local function new(class, props)
		local obj = Instance.new(class)
		local parent = props.Parent
		props.Parent = nil
		for k, v in pairs(props) do obj[k] = v end
		if parent then obj.Parent = parent end
		return obj
	end

	local function tween(obj, info, props)
		local t = TweenService:Create(obj, info, props)
		t:Play()
		return t
	end

	pcall(function()
		local old = game:GetService("CoreGui"):FindFirstChild("AntiAFK")
		if old then old:Destroy() end
	end)

	local gui = new("ScreenGui", {
		Name = "AntiAFK",
		ResetOnSpawn = false,
		DisplayOrder = 999,
	})
	local ok = pcall(function()
		gui.Parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
	end)
	if not ok or not gui.Parent then
		gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	env.CasperAntiAFKCleanup = function()
		Enabled = false
		IdledConnection:Disconnect()
		TeleportConnection:Disconnect()
		gui:Destroy()
	end

	local POP_IN   = TweenInfo.new(0.5,  Enum.EasingStyle.Back,  Enum.EasingDirection.Out)
	local FADE_IN  = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	local OUT      = TweenInfo.new(0.22, Enum.EasingStyle.Quad,  Enum.EasingDirection.In)
	local OUT_TIME = 0.22

	local main = new("CanvasGroup", {
		Parent = gui,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(240, 164),
		Position = UDim2.new(0.5, 0, 0.18, 82),
		BackgroundColor3 = BG,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		Active = true,
	})
	new("UICorner", {Parent = main, CornerRadius = UDim.new(0, 12)})
	new("UIStroke", {Parent = main, Color = STROKE, Thickness = 1, Transparency = 0.3})
	local mainScale = new("UIScale", {Parent = main, Scale = 0.85})

	new("TextLabel", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 10),
		Size = UDim2.new(1, -60, 0, 20),
		Font = Enum.Font.GothamBold,
		Text = "🛡️ Anti AFK",
		TextSize = 14,
		TextColor3 = TEXT,
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	local close = new("TextButton", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -30, 0, 8),
		Size = UDim2.fromOffset(22, 22),
		Font = Enum.Font.GothamBold,
		Text = "X",
		TextSize = 14,
		TextColor3 = SUBTEXT,
	})

	local minimise = new("TextButton", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -54, 0, 8),
		Size = UDim2.fromOffset(22, 22),
		Font = Enum.Font.GothamBold,
		Text = "-",
		TextSize = 20,
		TextColor3 = SUBTEXT,
	})

	local dot = new("Frame", {
		Parent = main,
		Position = UDim2.fromOffset(14, 42),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = GREEN,
		BorderSizePixel = 0,
	})
	new("UICorner", {Parent = dot, CornerRadius = UDim.new(1, 0)})

	local status = new("TextLabel", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(28, 37),
		Size = UDim2.new(1, -40, 0, 16),
		Font = Enum.Font.GothamMedium,
		Text = "Active — you won't be kicked",
		TextSize = 12,
		TextColor3 = SUBTEXT,
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	local toggle = new("TextButton", {
		Parent = main,
		Position = UDim2.fromOffset(14, 62),
		Size = UDim2.new(1, -28, 0, 40),
		BackgroundColor3 = GREEN,
		Font = Enum.Font.GothamBold,
		Text = "ON",
		TextSize = 16,
		TextColor3 = Color3.new(1, 1, 1),
		AutoButtonColor = false,
		BorderSizePixel = 0,
	})
	new("UICorner", {Parent = toggle, CornerRadius = UDim.new(0, 9)})

	local resetsLabel = new("TextLabel", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 114),
		Size = UDim2.new(0.5, -14, 0, 16),
		Font = Enum.Font.Gotham,
		Text = "Idle resets: 0",
		TextSize = 12,
		TextColor3 = SUBTEXT,
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	local timeLabel = new("TextLabel", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0, 114),
		Size = UDim2.new(0.5, -14, 0, 16),
		Font = Enum.Font.Gotham,
		Text = "⏱ 00:00",
		TextSize = 12,
		TextColor3 = SUBTEXT,
		TextXAlignment = Enum.TextXAlignment.Right,
	})

	new("TextLabel", {
		Parent = main,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 140),
		Size = UDim2.new(1, 0, 0, 16),
		Font = Enum.Font.GothamMedium,
		Text = "made by Casper",
		TextSize = 11,
		TextColor3 = SUBTEXT,
		TextTransparency = 0.35,
	})

	local mini = new("TextButton", {
		Parent = gui,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(34, 34),
		Position = UDim2.new(1, -33, 0, 77),
		BackgroundColor3 = BG,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = "AFK",
		TextSize = 11,
		TextColor3 = GREEN,
		TextTransparency = 1,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		Visible = false,
	})
	new("UICorner", {Parent = mini, CornerRadius = UDim.new(1, 0)})
	local miniStroke = new("UIStroke", {Parent = mini, Color = GREEN, Thickness = 1.5, Transparency = 1})
	local miniScale = new("UIScale", {Parent = mini, Scale = 0.4})

	local token = 0

	local function showMain()
		token += 1
		main.Visible = true
		tween(main, FADE_IN, {GroupTransparency = 0})
		tween(mainScale, POP_IN, {Scale = 1})
	end

	local function hideMain(callback)
		token += 1
		local my = token
		tween(main, OUT, {GroupTransparency = 1})
		tween(mainScale, OUT, {Scale = 0.85})
		task.delay(OUT_TIME, function()
			if my ~= token then return end
			main.Visible = false
			if callback then callback() end
		end)
	end

	local function showMini()
		token += 1
		mini.BackgroundTransparency = 1
		mini.TextTransparency = 1
		miniStroke.Transparency = 1
		miniScale.Scale = 0.4
		mini.Visible = true
		tween(mini, FADE_IN, {BackgroundTransparency = 0, TextTransparency = 0})
		tween(miniStroke, FADE_IN, {Transparency = 0.2})
		tween(miniScale, POP_IN, {Scale = 1})
	end

	local function hideMini(callback)
		token += 1
		local my = token
		tween(mini, OUT, {BackgroundTransparency = 1, TextTransparency = 1})
		tween(miniStroke, OUT, {Transparency = 1})
		tween(miniScale, OUT, {Scale = 0.4})
		task.delay(OUT_TIME, function()
			if my ~= token then return end
			mini.Visible = false
			if callback then callback() end
		end)
	end

	showMain()

	local function setEnabled(state)
		Enabled = state
		tween(toggle, TweenInfo.new(0.25), {BackgroundColor3 = state and GREEN or OFFGRAY})
		tween(dot, TweenInfo.new(0.25), {BackgroundColor3 = state and GREEN or RED})
		tween(mini, TweenInfo.new(0.25), {TextColor3 = state and GREEN or RED})
		tween(miniStroke, TweenInfo.new(0.25), {Color = state and GREEN or RED})
		toggle.Text = state and "ON" or "OFF"
		status.Text = state and "Active — you won't be kicked" or "Paused — you can be kicked"
		status.TextColor3 = SUBTEXT
	end

	toggle.MouseButton1Click:Connect(function()
		setEnabled(not Enabled)
	end)

	-- Close confirmation popup (plain frames, no nested CanvasGroup)
	local fadeItems = {}
	local function addFade(obj, shown)
		local hidden = {}
		for k in pairs(shown) do hidden[k] = 1 end
		for k, v in pairs(hidden) do obj[k] = v end
		table.insert(fadeItems, {obj = obj, shown = shown, hidden = hidden})
	end

	local dim = new("Frame", {
		Parent = main,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		Active = true,
		Visible = false,
		ZIndex = 10,
	})
	new("UICorner", {Parent = dim, CornerRadius = UDim.new(0, 12)})
	addFade(dim, {BackgroundTransparency = 0.35})

	local dialog = new("Frame", {
		Parent = main,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(206, 112),
		BackgroundColor3 = Color3.fromRGB(28, 31, 39),
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 11,
	})
	new("UICorner", {Parent = dialog, CornerRadius = UDim.new(0, 10)})
	local dialogStroke = new("UIStroke", {Parent = dialog, Color = STROKE, Thickness = 1})
	local dialogScale = new("UIScale", {Parent = dialog, Scale = 0.9})
	addFade(dialog, {BackgroundTransparency = 0})
	addFade(dialogStroke, {Transparency = 0})

	local dTitle = new("TextLabel", {
		Parent = dialog,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 10),
		Size = UDim2.new(1, -28, 0, 18),
		Font = Enum.Font.GothamBold,
		Text = "Close Anti AFK?",
		TextSize = 13,
		TextColor3 = TEXT,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 12,
	})
	addFade(dTitle, {TextTransparency = 0})

	local dMsg = new("TextLabel", {
		Parent = dialog,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 30),
		Size = UDim2.new(1, -28, 0, 34),
		Font = Enum.Font.GothamMedium,
		Text = "It will stop working and you may get kicked for being idle.",
		TextSize = 11,
		TextColor3 = SUBTEXT,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 12,
	})
	addFade(dMsg, {TextTransparency = 0})

	local function makeButton(text, x, color, textColor)
		local b = new("TextButton", {
			Parent = dialog,
			Position = UDim2.fromOffset(x, 74),
			Size = UDim2.fromOffset(85, 26),
			BackgroundColor3 = color,
			Font = Enum.Font.GothamBold,
			Text = text,
			TextSize = 12,
			TextColor3 = textColor,
			AutoButtonColor = false,
			BorderSizePixel = 0,
			ZIndex = 12,
		})
		new("UICorner", {Parent = b, CornerRadius = UDim.new(0, 7)})
		addFade(b, {BackgroundTransparency = 0, TextTransparency = 0})
		return b
	end

	local cancelBtn  = makeButton("Cancel", 14, OFFGRAY, TEXT)
	local confirmBtn = makeButton("Close", 107, RED, Color3.new(1, 1, 1))

	local confirmToken = 0

	local function setConfirm(show, instant)
		confirmToken += 1
		local my = confirmToken

		if show then
			dim.Visible = true
			dialog.Visible = true
			for _, it in ipairs(fadeItems) do tween(it.obj, FADE_IN, it.shown) end
			dialogScale.Scale = 0.9
			tween(dialogScale, POP_IN, {Scale = 1})
			return
		end

		if instant then
			for _, it in ipairs(fadeItems) do
				for k, v in pairs(it.hidden) do it.obj[k] = v end
			end
			dim.Visible = false
			dialog.Visible = false
			return
		end

		for _, it in ipairs(fadeItems) do tween(it.obj, OUT, it.hidden) end
		tween(dialogScale, OUT, {Scale = 0.9})
		task.delay(OUT_TIME, function()
			if my ~= confirmToken then return end
			dim.Visible = false
			dialog.Visible = false
		end)
	end

	local function hideConfirm(instant) setConfirm(false, instant) end

	close.MouseButton1Click:Connect(function() setConfirm(true) end)
	cancelBtn.MouseButton1Click:Connect(function() setConfirm(false) end)

	confirmBtn.MouseButton1Click:Connect(function()
		Enabled = false
		IdledConnection:Disconnect()
		TeleportConnection:Disconnect()
		env.CasperAntiAFKCleanup = nil
		hideMain(function() gui:Destroy() end)
	end)

	minimise.MouseButton1Click:Connect(function()
		hideConfirm(true)
		hideMain(showMini)
	end)

	local function restore()
		hideMini(showMain)
	end

	local dragging, dragStart, startPos

	main.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = main.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	local miniDragging, miniMoved, miniDragStart, miniStartPos = false, false, nil, nil

	mini.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			miniDragging = true
			miniMoved = false
			miniDragStart = input.Position
			miniStartPos = mini.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if miniDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - miniDragStart
			if delta.Magnitude > 5 then miniMoved = true end
			if miniMoved then
				mini.Position = UDim2.new(miniStartPos.X.Scale, miniStartPos.X.Offset + delta.X, miniStartPos.Y.Scale, miniStartPos.Y.Offset + delta.Y)
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if miniDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			miniDragging = false
			if not miniMoved then
				restore()
			end
		end
	end)

	task.spawn(function()
		while gui.Parent do
			local elapsed = math.floor(os.clock() - StartedAt)
			local h = math.floor(elapsed / 3600)
			local m = math.floor(elapsed / 60) % 60
			local s = elapsed % 60

			timeLabel.Text = "⏱ " .. (h > 0 and string.format("%d:%02d:%02d", h, m, s) or string.format("%02d:%02d", m, s))
			resetsLabel.Text = "Idle resets: " .. Prevented

			if Enabled and os.clock() - LastPreventedAt < 2.5 then
				status.Text = "✓ AFK kick prevented!"
				status.TextColor3 = GREEN
			else
				status.Text = Enabled and "Active — you won't be kicked" or "Paused — you can be kicked"
				status.TextColor3 = SUBTEXT
			end

			task.wait(1)
		end
	end)
]==]

local getgenv_ = getgenv

if not getgenv_ then
	(getgenv_ or _G).CasperAntiAFKSource = casperAntiAFKSource
	loadstring(casperAntiAFKSource)()

	return
end

getgenv_ = getgenv()
(getgenv_ or _G).CasperAntiAFKSource = casperAntiAFKSource
loadstring(casperAntiAFKSource)()
