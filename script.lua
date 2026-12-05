task.wait(0.5)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("XenoTapHub") then
	playerGui.XenoTapHub:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "XenoTapHub"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 2147483647
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

screenGui:GetPropertyChangedSignal("Enabled"):Connect(function()
	if not screenGui.Enabled then
		screenGui.Enabled = true
	end
end)

local openCircleBtn = Instance.new("TextButton")
openCircleBtn.Name = "OpenCircleBtn"
openCircleBtn.Size = UDim2.new(0, 54, 0, 54)
openCircleBtn.Position = UDim2.new(0.02, 0, 0.42, 0)
openCircleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
openCircleBtn.Text = "⚡"
openCircleBtn.TextColor3 = Color3.fromRGB(46, 204, 113)
openCircleBtn.Font = Enum.Font.GothamBold
openCircleBtn.TextSize = 24
openCircleBtn.Active = true
openCircleBtn.Draggable = true
openCircleBtn.ZIndex = 50
openCircleBtn.Parent = screenGui

Instance.new("UICorner", openCircleBtn).CornerRadius = UDim.new(1, 0)

local circleStroke = Instance.new("UIStroke")
circleStroke.Color = Color3.fromRGB(46, 204, 113)
circleStroke.Thickness = 2
circleStroke.Parent = openCircleBtn
local mainWindow = Instance.new("Frame")
mainWindow.Name = "MainWindow"
mainWindow.Size = UDim2.new(0, 310, 0, 0)
mainWindow.Position = UDim2.new(0.08, 0, 0.25, 0)
mainWindow.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
mainWindow.BorderSizePixel = 0
mainWindow.ClipsDescendants = true
mainWindow.Visible = false
mainWindow.Active = true
mainWindow.Draggable = true
mainWindow.ZIndex = 20
mainWindow.Parent = screenGui

Instance.new("UICorner", mainWindow).CornerRadius = UDim.new(0, 16)

local winStroke = Instance.new("UIStroke")
winStroke.Color = Color3.fromRGB(50, 50, 65)
winStroke.Thickness = 1.5
winStroke.Parent = mainWindow

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 46)
header.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
header.BorderSizePixel = 0
header.ZIndex = 21
header.Parent = mainWindow

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 16)

local headerTitle = Instance.new("TextLabel")
headerTitle.Size = UDim2.new(0.65, 0, 1, 0)
headerTitle.Position = UDim2.new(0.05, 0, 0, 0)
headerTitle.BackgroundTransparency = 1
headerTitle.Text = "⚡ TapBonus Hub"
headerTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
headerTitle.Font = Enum.Font.GothamBold
headerTitle.TextSize = 16
headerTitle.TextXAlignment = Enum.TextXAlignment.Left
headerTitle.ZIndex = 22
headerTitle.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -68, 0.5, -14)
minBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
minBtn.Text = "—"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 13
minBtn.ZIndex = 22
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)

local killBtn = Instance.new("TextButton")
killBtn.Size = UDim2.new(0, 28, 0, 28)
killBtn.Position = UDim2.new(1, -35, 0.5, -14)
killBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
killBtn.Text = "X"
killBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
killBtn.Font = Enum.Font.GothamBold
killBtn.TextSize = 14
killBtn.ZIndex = 22
killBtn.Parent = header
Instance.new("UICorner", killBtn).CornerRadius = UDim.new(0, 8)

local scrollList = Instance.new("ScrollingFrame")
scrollList.Size = UDim2.new(1, -16, 1, -56)
scrollList.Position = UDim2.new(0, 8, 0, 50)
scrollList.BackgroundTransparency = 1
scrollList.BorderSizePixel = 0
scrollList.ScrollBarThickness = 4
scrollList.ScrollBarImageColor3 = Color3.fromRGB(46, 204, 113)
scrollList.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollList.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollList.ZIndex = 21
scrollList.Parent = mainWindow

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 10)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scrollList
local function createToggle(nameText, callback)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 48)
	card.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
	card.BorderSizePixel = 0
	card.ZIndex = 22
	card.Parent = scrollList
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.68, 0, 1, 0)
	label.Position = UDim2.new(0.04, 0, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = nameText
	label.TextColor3 = Color3.fromRGB(240, 240, 245)
	label.Font = Enum.Font.GothamSemibold
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.ZIndex = 23
	label.Parent = card

	local bg = Instance.new("TextButton")
	bg.Size = UDim2.new(0, 50, 0, 26)
	bg.Position = UDim2.new(1, -60, 0.5, -13)
	bg.BackgroundColor3 = Color3.fromRGB(65, 65, 78)
	bg.Text = ""
	bg.AutoButtonColor = false
	bg.ZIndex = 23
	bg.Parent = card
	Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 20, 0, 20)
	knob.Position = UDim2.new(0, 3, 0.5, -10)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.ZIndex = 24
	knob.Parent = bg
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local state = false
	bg.MouseButton1Click:Connect(function()
		state = not state
		local info = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		if state then
			TweenService:Create(bg, info, {BackgroundColor3 = Color3.fromRGB(46, 204, 113)}):Play()
			TweenService:Create(knob, info, {Position = UDim2.new(1, -23, 0.5, -10)}):Play()
		else
			TweenService:Create(bg, info, {BackgroundColor3 = Color3.fromRGB(65, 65, 78)}):Play()
			TweenService:Create(knob, info, {Position = UDim2.new(0, 3, 0.5, -10)}):Play()
		end
		callback(state)
	end)

	return label
end

local function createSlider(nameText, minVal, maxVal, defaultVal, callback)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 64)
	card.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
	card.BorderSizePixel = 0
	card.ZIndex = 22
	card.Parent = scrollList
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.65, 0, 0, 28)
	label.Position = UDim2.new(0.04, 0, 0, 4)
	label.BackgroundTransparency = 1
	label.Text = nameText
	label.TextColor3 = Color3.fromRGB(240, 240, 245)
	label.Font = Enum.Font.GothamSemibold
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.ZIndex = 23
	label.Parent = card

	local valLabel = Instance.new("TextLabel")
	valLabel.Size = UDim2.new(0.25, 0, 0, 28)
	valLabel.Position = UDim2.new(0.71, 0, 0, 4)
	valLabel.BackgroundTransparency = 1
	valLabel.Text = tostring(defaultVal)
	valLabel.TextColor3 = Color3.fromRGB(46, 204, 113)
	valLabel.Font = Enum.Font.GothamBold
	valLabel.TextSize = 14
	valLabel.TextXAlignment = Enum.TextXAlignment.Right
	valLabel.ZIndex = 23
	valLabel.Parent = card

	local barBg = Instance.new("TextButton")
	barBg.Size = UDim2.new(0.92, 0, 0, 10)
	barBg.Position = UDim2.new(0.04, 0, 0, 40)
	barBg.BackgroundColor3 = Color3.fromRGB(55, 55, 68)
	barBg.Text = ""
	barBg.AutoButtonColor = false
	barBg.ZIndex = 23
	barBg.Parent = card
	Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

	local startPct = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(startPct, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	fill.BorderSizePixel = 0
	fill.ZIndex = 24
	fill.Parent = barBg
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

	local dragging = false
	local function updateFromInput(input)
		if barBg.AbsoluteSize.X <= 0 then return end
		local pct = math.clamp((input.Position.X - barBg.AbsolutePosition.X) / barBg.AbsoluteSize.X, 0, 1)
		fill.Size = UDim2.new(pct, 0, 1, 0)
		local finalVal = math.floor(minVal + (maxVal - minVal) * pct)
		valLabel.Text = tostring(finalVal)
		callback(finalVal)
	end

	barBg.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			updateFromInput(input)
		end
	end)

	local endConn = UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	local moveConn = UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromInput(input)
		end
	end)

	screenGui.Destroying:Connect(function()
		endConn:Disconnect()
		moveConn:Disconnect()
	end)
end
local botCursor = Instance.new("ImageLabel")
botCursor.Size = UDim2.new(0, 36, 0, 36)
botCursor.AnchorPoint = Vector2.new(0.2, 0.15)
botCursor.BackgroundTransparency = 1
botCursor.Image = "rbxasset://textures/Cursors/KeyboardMouse/ArrowFarCursor.png"
botCursor.ImageColor3 = Color3.fromRGB(46, 204, 113)
botCursor.Visible = false
botCursor.ZIndex = 999
botCursor.Parent = screenGui

local isKilled = false
local isMenuOpen = false
local tapBonusEnabled = false
local autoFarmEnabled = false
local isPostThrowing = false
local throwOffsetMs = 0
local customWalkSpeed = 16
local customJumpPower = 50
local collectedCount = 0
local lastClick = 0
local lastThrowFire = 0
local activeTarget = nil
local cachedStarterPos = nil
local virtualPos = Vector2.new(500, 500)
local farmSessionId = 0

local function updateBotCursorVisibility()
	if (tapBonusEnabled or autoFarmEnabled) and not isKilled then
		if not botCursor.Visible then
			virtualPos = openCircleBtn.AbsolutePosition + Vector2.new(27, 27)
			botCursor.Position = UDim2.new(0, virtualPos.X, 0, virtualPos.Y)
			botCursor.Visible = true
		end
	else
		botCursor.Visible = false
	end
end

local farmLabel = createToggle("Авто-фарм TapBonus (0)", function(state)
	tapBonusEnabled = state
	updateBotCursorVisibility()
end)

local startAutoFarmLoop
createToggle("Авто фарм (ТП + 20 + 1к/сек)", function(state)
	autoFarmEnabled = state
	farmSessionId += 1
	updateBotCursorVisibility()
	if not state then
		isPostThrowing = false
	else
		startAutoFarmLoop(farmSessionId)
	end
end)

createSlider("Сдвиг тайминга (мс)", -25, 25, 0, function(val)
	throwOffsetMs = val
end)

createSlider("Скорость бега", 16, 200, 16, function(val)
	customWalkSpeed = val
end)

createSlider("Сила прыжка", 50, 300, 50, function(val)
	customJumpPower = val
end)

local function toggleMenu(openState)
	isMenuOpen = openState
	local info = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
	if isMenuOpen then
		mainWindow.Visible = true
		TweenService:Create(mainWindow, info, {Size = UDim2.new(0, 310, 0, 385)}):Play()
	else
		local tw = TweenService:Create(mainWindow, info, {Size = UDim2.new(0, 310, 0, 0)})
		tw:Play()
		tw.Completed:Connect(function()
			if not isMenuOpen and mainWindow and mainWindow.Parent then
				mainWindow.Visible = false
			end
		end)
	end
end

openCircleBtn.MouseButton1Click:Connect(function()
	toggleMenu(not isMenuOpen)
end)

minBtn.MouseButton1Click:Connect(function()
	toggleMenu(false)
end)

local function isVisibleOnScreen(obj)
	if not obj or not obj.Parent or not obj:IsA("GuiObject") or not obj.Visible then return false end
	if obj.AbsoluteSize.X <= 0 or obj.AbsoluteSize.Y <= 0 then return false end
	local current = obj.Parent
	while current and current ~= playerGui do
		if current:IsA("GuiObject") and not current.Visible then return false end
		if current:IsA("ScreenGui") and not current.Enabled then return false end
		current = current.Parent
	end
	return current == playerGui
end

local tapBonusPool = {}
for _, item in ipairs(playerGui:GetDescendants()) do
	if item.Name == "TapBonus" and item:IsA("GuiObject") then
		table.insert(tapBonusPool, item)
	end
end

local poolListener = playerGui.DescendantAdded:Connect(function(desc)
	if desc.Name == "TapBonus" and desc:IsA("GuiObject") then
		table.insert(tapBonusPool, desc)
	end
end)

local function getActiveTapBonus()
	if activeTarget and isVisibleOnScreen(activeTarget) then
		return activeTarget
	end
	activeTarget = nil

	for i = #tapBonusPool, 1, -1 do
		local item = tapBonusPool[i]
		if not item or not item.Parent then
			table.remove(tapBonusPool, i)
		elseif isVisibleOnScreen(item) then
			activeTarget = item
			return item
		end
	end
	return nil
end

local function getStarterAreaPosition()
	if cachedStarterPos then return cachedStarterPos end
	local area = workspace:FindFirstChild("StarterArea", true)
	if not area then return nil end
	if area:IsA("BasePart") then
		cachedStarterPos = area.Position
	elseif area:IsA("Model") then
		local primary = area.PrimaryPart or area:FindFirstChildWhichIsA("BasePart", true)
		cachedStarterPos = primary and primary.Position or area:GetPivot().Position
	end
	return cachedStarterPos
end
local postClickThreadId = 0

local function animateBotCursorClick()
	if not botCursor or isKilled then return end
	botCursor.Size = UDim2.new(0, 28, 0, 28)
	task.delay(0.06, function()
		if botCursor and not isKilled then
			botCursor.Size = UDim2.new(0, 36, 0, 36)
		end
	end)
end

local function virtualScreenClick(pos, targetGui)
	animateBotCursorClick()

	if targetGui and type(firesignal) == "function" then
		local list = {}
		if targetGui:IsA("GuiButton") then table.insert(list, targetGui) end
		for _, child in ipairs(targetGui:GetDescendants()) do
			if child:IsA("GuiButton") then table.insert(list, child) end
		end
		for _, btn in ipairs(list) do
			pcall(function()
				firesignal(btn.MouseButton1Down)
				firesignal(btn.MouseButton1Click)
				firesignal(btn.Activated)
				firesignal(btn.MouseButton1Up)
			end)
		end
	end

	pcall(function()
		VirtualInputManager:SendMouseMoveEvent(pos.X, pos.Y, game)
		VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
		VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
	end)
end

local function getThrowClickPosition()
	local seq = playerGui:FindFirstChild("ThrowSequence")
	local meter = seq and seq:FindFirstChild("Meter")
	local prompt = meter and meter:FindFirstChild("Prompt")
	if prompt and isVisibleOnScreen(prompt) then
		local inset = GuiService:GetGuiInset()
		return prompt.AbsolutePosition + (prompt.AbsoluteSize / 2) + inset, prompt
	end
	local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	return Vector2.new(vp.X * 0.5, vp.Y * 0.55), nil
end

local function isThrowMeterActive()
	local seq = playerGui:FindFirstChild("ThrowSequence")
	if not seq then return false end
	if seq:IsA("ScreenGui") and not seq.Enabled then return false end
	local meter = seq:FindFirstChild("Meter")
	return (meter and meter.Visible) == true
end

-- Делает ровно 1 клик каждую секунду после броска, пока не закончится сцена ThrowSequence
local function start1SecClickerUntilNextThrow()
	postClickThreadId += 1
	local myClickId = postClickThreadId
	local myFarmId = farmSessionId
	isPostThrowing = true

	task.spawn(function()
		task.wait(1.0)
		while not isKilled and autoFarmEnabled and farmSessionId == myFarmId and postClickThreadId == myClickId do
			local seqGui = playerGui:FindFirstChild("ThrowSequence")
			local seqWorld = workspace:FindFirstChild("ThrowSequence_" .. player.Name)

			-- Если сцена броска завершилась (пропал GUI и папка в Workspace) или началась новая шкала Meter — выходим и идём на новый бросок
			if (not seqGui and not seqWorld) or isThrowMeterActive() then
				break
			end

			local clickPos = getThrowClickPosition()
			virtualScreenClick(clickPos, nil)
			task.wait(1.0) -- Ровно 1 клик в секунду
		end

		if postClickThreadId == myClickId then
			isPostThrowing = false
		end
	end)
end

-- Мгновенный выстрел ровно на 20
local function executeThrowInput()
	if isKilled or not autoFarmEnabled then return end
	if tick() - lastThrowFire < 1.2 then return end
	lastThrowFire = tick()

	local clickPos, promptObj = getThrowClickPosition()
	virtualScreenClick(clickPos, promptObj)

	if type(keypress) == "function" and type(keyrelease) == "function" then
		keypress(0x20)
		keyrelease(0x20)
	end

	start1SecClickerUntilNextThrow()
end

-- Бесконечный цикл авто-фарма (ТП в StarterArea -> бросок 20 -> 1 клик/сек -> ТП на следующий бросок)
startAutoFarmLoop = function(mySession)
	task.spawn(function()
		local stuckAtStartTime = 0

		while not isKilled and autoFarmEnabled and farmSessionId == mySession do
			local seqGui = playerGui:FindFirstChild("ThrowSequence")
			local seqWorld = workspace:FindFirstChild("ThrowSequence_" .. player.Name)

			if isPostThrowing or seqGui or seqWorld then
				stuckAtStartTime = 0
				task.wait(0.15)
			else
				-- Предыдущий бросок полностью закончен -> ТП в StarterArea на следующий бросок
				local targetPos = getStarterAreaPosition()
				local char = player.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")

				if targetPos and hrp then
					local tpPos = targetPos + Vector3.new(0, 3, 0)
					local dist = (Vector3.new(tpPos.X, hrp.Position.Y, tpPos.Z) - hrp.Position).Magnitude

					if dist > 3.5 then
						stuckAtStartTime = tick()
						hrp.AssemblyLinearVelocity = Vector3.zero
						hrp.CFrame = CFrame.new(tpPos)
					else
						if stuckAtStartTime == 0 then
							stuckAtStartTime = tick()
						elseif tick() - stuckAtStartTime > 0.8 then
							stuckAtStartTime = tick()
							hrp.AssemblyLinearVelocity = Vector3.zero
							hrp.CFrame = CFrame.new(tpPos + Vector3.new(0, 0, 7))
							task.wait(0.15)
							if hrp and hrp.Parent then
								hrp.CFrame = CFrame.new(tpPos)
							end
						end
					end
				end
				task.wait(0.15)
			end
		end
	end)
end

-- Точный перехват цифры 20 в RenderStepped
local lastNum = 0
local precisionConn = RunService.RenderStepped:Connect(function()
	if isKilled or not autoFarmEnabled or isPostThrowing then
		lastNum = 0
		return
	end

	local seq = playerGui:FindFirstChild("ThrowSequence")
	local meter = seq and seq:FindFirstChild("Meter")
	if not meter or not meter.Visible then
		lastNum = 0
		return
	end

	local bar = meter:FindFirstChild("Bar")
	local marker = bar and bar:FindFirstChild("Marker")
	local txt = marker and marker:FindFirstChild("Text")
	if not txt or not txt:IsA("TextLabel") then return end

	local num = tonumber(txt.Text)
	if not num then return end

	if throwOffsetMs < 0 then
		if num == 19 and lastNum == 18 then
			executeThrowInput()
		end
	else
		if num == 20 then
			executeThrowInput()
		end
	end

	lastNum = num
end)

-- Основной цикл (Скорость, Прыжок и визуальный курсор)
local loopConnection
loopConnection = RunService.Heartbeat:Connect(function(dt)
	if isKilled then return end

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		if customWalkSpeed ~= 16 and hum.WalkSpeed ~= customWalkSpeed then
			hum.WalkSpeed = customWalkSpeed
		end
		if customJumpPower ~= 50 and hum.JumpPower ~= customJumpPower then
			hum.UseJumpPower = true
			hum.JumpPower = customJumpPower
		end
	end

	if not tapBonusEnabled and not autoFarmEnabled then return end

	local alpha = math.clamp(dt * 14, 0.08, 1)

	if tapBonusEnabled then
		local target = getActiveTapBonus()
		if target then
			botCursor.Visible = true
			local inset = GuiService:GetGuiInset()
			local targetPos = target.AbsolutePosition + (target.AbsoluteSize / 2) + inset

			virtualPos = virtualPos:Lerp(targetPos, alpha)
			botCursor.Position = UDim2.new(0, virtualPos.X, 0, virtualPos.Y)

			if (targetPos - virtualPos).Magnitude <= 10 and (tick() - lastClick >= 0.18) then
				lastClick = tick()
				collectedCount += 1
				farmLabel.Text = "Авто-фарм TapBonus (" .. collectedCount .. ")"
				virtualScreenClick(targetPos, target)
			end
			return
		end
	end

	if autoFarmEnabled then
		botCursor.Visible = true
		if isThrowMeterActive() or isPostThrowing then
			local clickPos = getThrowClickPosition()
			virtualPos = virtualPos:Lerp(clickPos, alpha)
			botCursor.Position = UDim2.new(0, virtualPos.X, 0, virtualPos.Y)
		else
			local idlePos = openCircleBtn.AbsolutePosition + Vector2.new(62, 27)
			virtualPos = virtualPos:Lerp(idlePos, alpha * 0.6)
			botCursor.Position = UDim2.new(0, virtualPos.X, 0, virtualPos.Y)
		end
	elseif tapBonusEnabled then
		local idlePos = openCircleBtn.AbsolutePosition + Vector2.new(62, 27)
		virtualPos = virtualPos:Lerp(idlePos, alpha * 0.6)
		botCursor.Position = UDim2.new(0, virtualPos.X, 0, virtualPos.Y)
	end
end)

killBtn.MouseButton1Click:Connect(function()
	isKilled = true
	tapBonusEnabled = false
	autoFarmEnabled = false
	isPostThrowing = false
	postClickThreadId += 1
	farmSessionId += 1
	activeTarget = nil
	cachedStarterPos = nil
	table.clear(tapBonusPool)
	if poolListener then
		poolListener:Disconnect()
		poolListener = nil
	end
	if precisionConn then
		precisionConn:Disconnect()
		precisionConn = nil
	end
	if loopConnection then
		loopConnection:Disconnect()
		loopConnection = nil
	end
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = 16
		hum.JumpPower = 50
	end
	if screenGui then
		screenGui:Destroy()
	end
end)
