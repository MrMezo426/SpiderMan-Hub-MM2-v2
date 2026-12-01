local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("SpiderManHub_MM2") then
	PlayerGui.SpiderManHub_MM2:Destroy()
end
if PlayerGui:FindFirstChild("SpiderManHub_KeyGate") then
	PlayerGui.SpiderManHub_KeyGate:Destroy()
end

local REQUIRED_KEY = "TSK_TEAM"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SpiderManHub_MM2"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = false
ScreenGui.Parent = PlayerGui

local THEME = {
	Bg = Color3.fromRGB(10, 10, 14),
	Panel = Color3.fromRGB(18, 18, 25),
	Card = Color3.fromRGB(27, 20, 27),
	NeonRed = Color3.fromRGB(239, 35, 60),
	NeonGlow = Color3.fromRGB(255, 70, 95),
	Text = Color3.fromRGB(248, 250, 252),
	Muted = Color3.fromRGB(161, 161, 170),
	Border = Color3.fromRGB(125, 22, 38),
	On = Color3.fromRGB(220, 38, 38),
	Off = Color3.fromRGB(40, 40, 50),
	Track = Color3.fromRGB(50, 35, 42)
}

local function addCorner(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 10)
	c.Parent = inst
	return c
end

local function addStroke(inst, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or THEME.Border
	s.Thickness = thickness or 1.2
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "SpiderManHub_KeyGate"
KeyGui.ResetOnSpawn = false
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KeyGui.Parent = PlayerGui

local KeyBackdrop = Instance.new("Frame")
KeyBackdrop.Size = UDim2.new(1, 0, 1, 0)
KeyBackdrop.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
KeyBackdrop.BackgroundTransparency = 0.25
KeyBackdrop.BorderSizePixel = 0
KeyBackdrop.Parent = KeyGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 320, 0, 236)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -118)
KeyFrame.BackgroundColor3 = THEME.Bg
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Parent = KeyBackdrop
addCorner(KeyFrame, 14)
addStroke(KeyFrame, THEME.NeonRed, 1.8)

local KeyHeader = Instance.new("Frame")
KeyHeader.Size = UDim2.new(1, 0, 0, 36)
KeyHeader.Position = UDim2.new(0, 0, 0, 0)
KeyHeader.BackgroundColor3 = THEME.Panel
KeyHeader.BorderSizePixel = 0
KeyHeader.Parent = KeyFrame
addCorner(KeyHeader, 14)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, -48, 1, 0)
KeyTitle.Position = UDim2.new(0, 12, 0, 0)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "SPIDER-MAN HUB  |  KEY SYSTEM"
KeyTitle.TextColor3 = THEME.NeonGlow
KeyTitle.TextSize = 12
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextXAlignment = Enum.TextXAlignment.Left
KeyTitle.Parent = KeyHeader

local KeyCloseBtn = Instance.new("TextButton")
KeyCloseBtn.Size = UDim2.new(0, 26, 0, 22)
KeyCloseBtn.Position = UDim2.new(1, -34, 0.5, -11)
KeyCloseBtn.BackgroundColor3 = THEME.NeonRed
KeyCloseBtn.Text = "X"
KeyCloseBtn.TextColor3 = THEME.Text
KeyCloseBtn.TextSize = 12
KeyCloseBtn.Font = Enum.Font.GothamBold
KeyCloseBtn.Parent = KeyHeader
addCorner(KeyCloseBtn, 6)

do
	local dragging, dragInput, dragStart, startPos
	KeyHeader.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = KeyFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	KeyHeader.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			KeyFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local KeySub = Instance.new("TextLabel")
KeySub.Size = UDim2.new(1, -24, 0, 18)
KeySub.Position = UDim2.new(0, 12, 0, 44)
KeySub.BackgroundTransparency = 1
KeySub.Text = "Enter Access Key to Unlock Hub"
KeySub.TextColor3 = THEME.Muted
KeySub.TextSize = 11
KeySub.Font = Enum.Font.Gotham
KeySub.TextXAlignment = Enum.TextXAlignment.Left
KeySub.TextTruncate = Enum.TextTruncate.AtEnd
KeySub.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(1, -24, 0, 36)
KeyInput.Position = UDim2.new(0, 12, 0, 68)
KeyInput.BackgroundColor3 = THEME.Card
KeyInput.BorderSizePixel = 0
KeyInput.ClearTextOnFocus = false
KeyInput.Text = ""
KeyInput.PlaceholderText = "Type Key Here..."
KeyInput.TextColor3 = THEME.Text
KeyInput.PlaceholderColor3 = THEME.Muted
KeyInput.TextSize = 12
KeyInput.Font = Enum.Font.GothamBold
KeyInput.Parent = KeyFrame
addCorner(KeyInput, 8)
addStroke(KeyInput, THEME.Border, 1.2)

local KeyStatus = Instance.new("TextLabel")
KeyStatus.Size = UDim2.new(1, -24, 0, 18)
KeyStatus.Position = UDim2.new(0, 12, 0, 112)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = "Status: Waiting for Key"
KeyStatus.TextColor3 = THEME.Muted
KeyStatus.TextSize = 11
KeyStatus.Font = Enum.Font.GothamBold
KeyStatus.TextXAlignment = Enum.TextXAlignment.Left
KeyStatus.TextTruncate = Enum.TextTruncate.AtEnd
KeyStatus.Parent = KeyFrame

local VerifyBtn = Instance.new("TextButton")
VerifyBtn.Size = UDim2.new(1, -24, 0, 36)
VerifyBtn.Position = UDim2.new(0, 12, 0, 138)
VerifyBtn.BackgroundColor3 = THEME.NeonRed
VerifyBtn.Text = "Unlock Hub"
VerifyBtn.TextColor3 = THEME.Text
VerifyBtn.TextSize = 12
VerifyBtn.Font = Enum.Font.GothamBold
VerifyBtn.Parent = KeyFrame
addCorner(VerifyBtn, 8)
addStroke(VerifyBtn, THEME.NeonGlow, 1)

local KeyHint = Instance.new("TextLabel")
KeyHint.Size = UDim2.new(1, -24, 0, 18)
KeyHint.Position = UDim2.new(0, 12, 0, 186)
KeyHint.BackgroundTransparency = 1
KeyHint.Text = "Contact: @ibokingpro  •  Devs: TSK_TEAM"
KeyHint.TextColor3 = THEME.Muted
KeyHint.TextSize = 10
KeyHint.Font = Enum.Font.Gotham
KeyHint.TextXAlignment = Enum.TextXAlignment.Left
KeyHint.TextTruncate = Enum.TextTruncate.AtEnd
KeyHint.Parent = KeyFrame

local function unlockHub()
	ScreenGui.Enabled = true
	KeyGui:Destroy()
end

local function checkKeyValue(raw)
	local clean = string.match(tostring(raw or ""), "^%s*(.-)%s*$")
	if clean == REQUIRED_KEY then
		KeyStatus.Text = "Status: Key Verified! Opening Hub..."
		KeyStatus.TextColor3 = Color3.fromRGB(74, 222, 128)
		task.delay(0.2, function()
			if KeyGui and KeyGui.Parent then
				unlockHub()
			end
		end)
	else
		KeyStatus.Text = "Status: Invalid Key! Try Again"
		KeyStatus.TextColor3 = THEME.NeonGlow
	end
end

VerifyBtn.MouseButton1Click:Connect(function()
	checkKeyValue(KeyInput.Text)
end)

KeyInput.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		checkKeyValue(KeyInput.Text)
	end
end)

KeyCloseBtn.MouseButton1Click:Connect(function()
	KeyGui:Destroy()
	ScreenGui:Destroy()
end)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 480, 0, 300)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -150)
MainFrame.BackgroundColor3 = THEME.Bg
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
addCorner(MainFrame, 14)
addStroke(MainFrame, THEME.NeonRed, 1.6)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = THEME.Panel
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame
addCorner(TopBar, 14)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -110, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "SPIDER-MAN HUB  |  MM2 v0.4.0"
TitleLabel.TextColor3 = THEME.NeonGlow
TitleLabel.TextSize = 13
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TopBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 24)
MinBtn.Position = UDim2.new(1, -66, 0.5, -12)
MinBtn.BackgroundColor3 = THEME.Card
MinBtn.Text = "-"
MinBtn.TextColor3 = THEME.Text
MinBtn.TextSize = 16
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = TopBar
addCorner(MinBtn, 6)
addStroke(MinBtn, THEME.Border, 1)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 24)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -12)
CloseBtn.BackgroundColor3 = THEME.NeonRed
CloseBtn.Text = "X"
CloseBtn.TextColor3 = THEME.Text
CloseBtn.TextSize = 13
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TopBar
addCorner(CloseBtn, 6)

do
	local dragging, dragInput, dragStart, startPos
	TopBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = MainFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	TopBar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			MainFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local BodyFrame = Instance.new("Frame")
BodyFrame.Size = UDim2.new(1, 0, 1, -38)
BodyFrame.Position = UDim2.new(0, 0, 0, 38)
BodyFrame.BackgroundTransparency = 1
BodyFrame.Parent = MainFrame

local TabList = Instance.new("ScrollingFrame")
TabList.Size = UDim2.new(0, 120, 1, -10)
TabList.Position = UDim2.new(0, 8, 0, 5)
TabList.BackgroundColor3 = THEME.Panel
TabList.BorderSizePixel = 0
TabList.ScrollBarThickness = 2
TabList.CanvasSize = UDim2.new(0, 0, 0, 0)
TabList.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabList.Parent = BodyFrame
addCorner(TabList, 10)
addStroke(TabList, THEME.Border, 1)

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0, 5)
TabLayout.Parent = TabList

local TabPad = Instance.new("UIPadding")
TabPad.PaddingTop = UDim.new(0, 6)
TabPad.PaddingBottom = UDim.new(0, 6)
TabPad.PaddingLeft = UDim.new(0, 6)
TabPad.PaddingRight = UDim.new(0, 6)
TabPad.Parent = TabList

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -140, 1, -10)
ContentArea.Position = UDim2.new(0, 134, 0, 5)
ContentArea.BackgroundColor3 = THEME.Panel
ContentArea.BorderSizePixel = 0
ContentArea.Parent = BodyFrame
addCorner(ContentArea, 10)
addStroke(ContentArea, THEME.Border, 1)

local Tabs = {}
local Pages = {}
local activeTabName = nil

local function selectTab(name)
	activeTabName = name
	for tabName, page in pairs(Pages) do
		page.Visible = (tabName == name)
	end
	for tabName, btn in pairs(Tabs) do
		local isSelected = (tabName == name)
		btn.BackgroundColor3 = isSelected and THEME.NeonRed or THEME.Card
		btn.TextColor3 = isSelected and THEME.Text or THEME.Muted
	end
end

local function createTab(name)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 30)
	btn.BackgroundColor3 = THEME.Card
	btn.Text = name
	btn.TextColor3 = THEME.Muted
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.Parent = TabList
	addCorner(btn, 7)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1, 0, 1, 0)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.Visible = false
	page.Parent = ContentArea

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 7)
	layout.Parent = page

	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 8)
	pad.PaddingBottom = UDim.new(0, 8)
	pad.PaddingLeft = UDim.new(0, 8)
	pad.PaddingRight = UDim.new(0, 8)
	pad.Parent = page

	btn.MouseButton1Click:Connect(function()
		selectTab(name)
	end)

	Tabs[name] = btn
	Pages[name] = page
	if not activeTabName then
		selectTab(name)
	end
	return page
end

local ConfirmOverlay = Instance.new("Frame")
ConfirmOverlay.Size = UDim2.new(1, 0, 1, 0)
ConfirmOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ConfirmOverlay.BackgroundTransparency = 0.45
ConfirmOverlay.Visible = false
ConfirmOverlay.ZIndex = 10
ConfirmOverlay.Parent = MainFrame
addCorner(ConfirmOverlay, 14)

local ConfirmBox = Instance.new("Frame")
ConfirmBox.Size = UDim2.new(0, 260, 0, 120)
ConfirmBox.Position = UDim2.new(0.5, -130, 0.5, -60)
ConfirmBox.BackgroundColor3 = THEME.Panel
ConfirmBox.ZIndex = 11
ConfirmBox.Parent = ConfirmOverlay
addCorner(ConfirmBox, 12)
addStroke(ConfirmBox, THEME.NeonRed, 1.5)

local ConfirmText = Instance.new("TextLabel")
ConfirmText.Size = UDim2.new(1, -20, 0, 54)
ConfirmText.Position = UDim2.new(0, 10, 0, 10)
ConfirmText.BackgroundTransparency = 1
ConfirmText.Text = "Close Spider-Man Hub?"
ConfirmText.TextColor3 = THEME.Text
ConfirmText.TextSize = 13
ConfirmText.Font = Enum.Font.GothamBold
ConfirmText.ZIndex = 11
ConfirmText.Parent = ConfirmBox

local YesBtn = Instance.new("TextButton")
YesBtn.Size = UDim2.new(0, 105, 0, 32)
YesBtn.Position = UDim2.new(0, 16, 1, -44)
YesBtn.BackgroundColor3 = THEME.NeonRed
YesBtn.Text = "Yes, Close"
YesBtn.TextColor3 = THEME.Text
YesBtn.TextSize = 12
YesBtn.Font = Enum.Font.GothamBold
YesBtn.ZIndex = 11
YesBtn.Parent = ConfirmBox
addCorner(YesBtn, 8)

local NoBtn = Instance.new("TextButton")
NoBtn.Size = UDim2.new(0, 105, 0, 32)
NoBtn.Position = UDim2.new(1, -121, 1, -44)
NoBtn.BackgroundColor3 = THEME.Card
NoBtn.Text = "Cancel"
NoBtn.TextColor3 = THEME.Text
NoBtn.TextSize = 12
NoBtn.Font = Enum.Font.GothamBold
NoBtn.ZIndex = 11
NoBtn.Parent = ConfirmBox
addCorner(NoBtn, 8)
addStroke(NoBtn, THEME.Border, 1)

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	BodyFrame.Visible = not isMinimized
	MainFrame.Size = isMinimized and UDim2.new(0, 250, 0, 38) or UDim2.new(0, 480, 0, 300)
	MinBtn.Text = isMinimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
	ConfirmOverlay.Visible = true
end)

NoBtn.MouseButton1Click:Connect(function()
	ConfirmOverlay.Visible = false
end)

YesBtn.MouseButton1Click:Connect(function()
	Lighting.Brightness = 2
	Lighting.GlobalShadows = true
	if Workspace.CurrentCamera then
		Workspace.CurrentCamera.FieldOfView = 70
	end
	ScreenGui:Destroy()
end)

local function makeSlider(parent, labelText, minVal, maxVal, defaultVal, onChanged, formatter)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 48)
	holder.BackgroundColor3 = THEME.Card
	holder.BorderSizePixel = 0
	holder.Parent = parent
	addCorner(holder, 8)
	addStroke(holder, THEME.Border, 1)

	local function formatVal(v)
		if formatter then
			return formatter(v)
		end
		return labelText .. ": " .. tostring(v)
	end

	local topRow = Instance.new("TextLabel")
	topRow.Size = UDim2.new(1, -16, 0, 18)
	topRow.Position = UDim2.new(0, 8, 0, 4)
	topRow.BackgroundTransparency = 1
	topRow.Text = formatVal(defaultVal)
	topRow.TextColor3 = THEME.Text
	topRow.TextSize = 12
	topRow.Font = Enum.Font.GothamBold
	topRow.TextXAlignment = Enum.TextXAlignment.Left
	topRow.Parent = holder

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(1, -16, 0, 12)
	bar.Position = UDim2.new(0, 8, 0, 27)
	bar.BackgroundColor3 = THEME.Track
	bar.BorderSizePixel = 0
	bar.Active = true
	bar.Parent = holder
	addCorner(bar, 6)

	local fill = Instance.new("Frame")
	local initRatio = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
	fill.Size = UDim2.new(initRatio, 0, 1, 0)
	fill.BackgroundColor3 = THEME.NeonRed
	fill.BorderSizePixel = 0
	fill.Parent = bar
	addCorner(fill, 6)

	local sliding = false

	local function updateFromX(posX)
		local ratio = math.clamp((posX - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local val = math.floor((minVal + (maxVal - minVal) * ratio) + 0.5)
		local finalRatio = (val - minVal) / (maxVal - minVal)
		fill.Size = UDim2.new(finalRatio, 0, 1, 0)
		topRow.Text = formatVal(val)
		if onChanged then
			task.spawn(onChanged, val)
		end
	end

	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			sliding = true
			updateFromX(input.Position.X)
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					sliding = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromX(input.Position.X)
		end
	end)
end

local function makeTextBox(parent, labelText, placeholderText, defaultText, onChanged)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 52)
	holder.BackgroundColor3 = THEME.Card
	holder.BorderSizePixel = 0
	holder.Parent = parent
	addCorner(holder, 8)
	addStroke(holder, THEME.Border, 1)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -16, 0, 16)
	lbl.Position = UDim2.new(0, 8, 0, 4)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = THEME.Text
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = holder

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -16, 0, 24)
	box.Position = UDim2.new(0, 8, 0, 22)
	box.BackgroundColor3 = THEME.Panel
	box.BorderSizePixel = 0
	box.ClearTextOnFocus = false
	box.Text = defaultText or ""
	box.PlaceholderText = placeholderText or ""
	box.TextColor3 = THEME.Text
	box.PlaceholderColor3 = THEME.Muted
	box.TextSize = 12
	box.Font = Enum.Font.GothamBold
	box.Parent = holder
	addCorner(box, 6)
	addStroke(box, THEME.Border, 1)

	box.FocusLost:Connect(function()
		if onChanged then
			task.spawn(onChanged, box.Text)
		end
	end)

	return box
end

local function makeButtonRow(parent, buttons)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 34)
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.Parent = parent

	local count = math.max(#buttons, 1)
	local gap = 6
	local totalGap = gap * (count - 1)

	for i, spec in ipairs(buttons) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1 / count, -totalGap / count, 1, 0)
		btn.Position = UDim2.new((i - 1) / count, ((i - 1) * gap) - ((i - 1) * totalGap / count), 0, 0)
		btn.BackgroundColor3 = spec.bgColor or THEME.Card
		btn.Text = spec.text or "Button"
		btn.TextColor3 = THEME.Text
		btn.TextSize = 11
		btn.Font = Enum.Font.GothamBold
		btn.Parent = row
		addCorner(btn, 8)
		addStroke(btn, spec.strokeColor or THEME.NeonRed, 1)

		btn.MouseButton1Click:Connect(function()
			if spec.onClick then
				task.spawn(spec.onClick, btn)
			end
		end)
	end

	return row
end

LocalPlayer.Idled:Connect(function()
	VirtualUser:CaptureController()
	VirtualUser:ClickButton2(Vector2.new())
end)

_G.SMH_UI = {
	ScreenGui = ScreenGui,
	THEME = THEME,
	addCorner = addCorner,
	addStroke = addStroke,
	createTab = createTab,
	selectTab = selectTab,
	makeSlider = makeSlider,
	makeTextBox = makeTextBox,
	makeButtonRow = makeButtonRow
}
do
	local UI = _G.SMH_UI
	if not UI then return end

	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")
	local Workspace = game:GetService("Workspace")
	local LocalPlayer = Players.LocalPlayer

	local hasDrawingApi = (type(Drawing) == "table" and type(Drawing.new) == "function")

	local function makeSection(parent, text)
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 0, 20)
		lbl.BackgroundTransparency = 1
		lbl.Text = string.upper(text)
		lbl.TextColor3 = UI.THEME.NeonGlow
		lbl.TextSize = 11
		lbl.Font = Enum.Font.GothamBold
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = parent
		return lbl
	end

	local function makeInfoCard(parent, titleText, bodyText)
		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = UI.THEME.Card
		card.BorderSizePixel = 0
		card.Parent = parent
		UI.addCorner(card, 8)
		UI.addStroke(card, UI.THEME.Border, 1)

		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 8)
		pad.PaddingBottom = UDim.new(0, 8)
		pad.PaddingLeft = UDim.new(0, 10)
		pad.PaddingRight = UDim.new(0, 10)
		pad.Parent = card

		local layout = Instance.new("UIListLayout")
		layout.Padding = UDim.new(0, 3)
		layout.Parent = card

		local t = Instance.new("TextLabel")
		t.Size = UDim2.new(1, 0, 0, 16)
		t.BackgroundTransparency = 1
		t.Text = titleText
		t.TextColor3 = UI.THEME.Text
		t.TextSize = 12
		t.Font = Enum.Font.GothamBold
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.Parent = card

		local b = Instance.new("TextLabel")
		b.Size = UDim2.new(1, 0, 0, 0)
		b.AutomaticSize = Enum.AutomaticSize.Y
		b.TextWrapped = true
		b.BackgroundTransparency = 1
		b.Text = bodyText
		b.TextColor3 = UI.THEME.Muted
		b.TextSize = 11
		b.Font = Enum.Font.Gotham
		b.TextXAlignment = Enum.TextXAlignment.Left
		b.Parent = card
	end

	local function makeToggle(parent, labelText, defaultState, onChanged)
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, 0, 0, 34)
		row.BackgroundColor3 = UI.THEME.Card
		row.BorderSizePixel = 0
		row.Parent = parent
		UI.addCorner(row, 8)
		UI.addStroke(row, UI.THEME.Border, 1)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -68, 1, 0)
		lbl.Position = UDim2.new(0, 10, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = labelText
		lbl.TextColor3 = UI.THEME.Text
		lbl.TextSize = 12
		lbl.Font = Enum.Font.GothamBold
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = row

		local state = defaultState and true or false
		local pill = Instance.new("TextButton")
		pill.Size = UDim2.new(0, 48, 0, 22)
		pill.Position = UDim2.new(1, -56, 0.5, -11)
		pill.BackgroundColor3 = state and UI.THEME.On or UI.THEME.Off
		pill.Text = state and "ON" or "OFF"
		pill.TextColor3 = UI.THEME.Text
		pill.TextSize = 10
		pill.Font = Enum.Font.GothamBold
		pill.Parent = row
		UI.addCorner(pill, 6)

		local function setState(newVal)
			state = newVal
			pill.BackgroundColor3 = state and UI.THEME.On or UI.THEME.Off
			pill.Text = state and "ON" or "OFF"
			if onChanged then
				task.spawn(onChanged, state)
			end
		end

		pill.MouseButton1Click:Connect(function()
			setState(not state)
		end)

		if state and onChanged then
			task.spawn(onChanged, true)
		end

		return setState
	end

	local function makeActionButton(parent, labelText, onClick)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 0, 32)
		btn.BackgroundColor3 = UI.THEME.Card
		btn.Text = labelText
		btn.TextColor3 = UI.THEME.Text
		btn.TextSize = 12
		btn.Font = Enum.Font.GothamBold
		btn.Parent = parent
		UI.addCorner(btn, 8)
		UI.addStroke(btn, UI.THEME.NeonRed, 1)

		btn.MouseButton1Click:Connect(function()
			if onClick then
				task.spawn(onClick)
			end
		end)
		return btn
	end

	local function hasToolNamed(plr, keyword)
		keyword = string.lower(keyword)
		local containers = { plr:FindFirstChild("Backpack"), plr.Character }
		for _, bag in ipairs(containers) do
			if bag then
				for _, item in ipairs(bag:GetChildren()) do
					if item:IsA("Tool") and string.find(string.lower(item.Name), keyword, 1, true) then
						return true
					end
				end
			end
		end
		return false
	end

	local function getRoleInfo(plr)
		if hasToolNamed(plr, "knife") then
			return "Murderer", Color3.fromRGB(239, 35, 60)
		elseif hasToolNamed(plr, "gun") or hasToolNamed(plr, "revolver") then
			return "Sheriff", Color3.fromRGB(59, 130, 246)
		end
		return "Innocent", Color3.fromRGB(34, 197, 94)
	end

	local function getMyRoot()
		local c = LocalPlayer.Character
		return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso"))
	end

	local OverlayLayer = Instance.new("Frame")
	OverlayLayer.Name = "SMH_EspOverlay"
	OverlayLayer.Size = UDim2.new(1, 0, 1, 0)
	OverlayLayer.BackgroundTransparency = 1
	OverlayLayer.ZIndex = 1
	OverlayLayer.Parent = UI.ScreenGui

	local Box3DFolder = Instance.new("Folder")
	Box3DFolder.Name = "SMH_3DBoxes"
	Box3DFolder.Parent = Workspace

	local tracerObjects = {}
	local boxAdornments = {}

	local function getOrCreateTracer(plr)
		if tracerObjects[plr] then
			return tracerObjects[plr]
		end
		if hasDrawingApi then
			local ok, line = pcall(function()
				local l = Drawing.new("Line")
				l.Thickness = 3.5
				l.Transparency = 0.92
				l.Visible = false
				return l
			end)
			if ok and line then
				tracerObjects[plr] = { kind = "drawing", obj = line }
				return tracerObjects[plr]
			end
		end

		local frame = Instance.new("Frame")
		frame.Name = "SMH_TopLine_" .. plr.Name
		frame.AnchorPoint = Vector2.new(0.5, 0)
		frame.BorderSizePixel = 0
		frame.ZIndex = 1
		frame.Visible = false
		frame.Parent = OverlayLayer
		tracerObjects[plr] = { kind = "frame", obj = frame }
		return tracerObjects[plr]
	end

	local function hideTracer(plr)
		local tr = tracerObjects[plr]
		if not tr then return end
		if tr.kind == "drawing" then
			pcall(function()
				tr.obj.Visible = false
			end)
		elseif tr.kind == "frame" then
			tr.obj.Visible = false
		end
	end

	local function destroyTracer(plr)
		local tr = tracerObjects[plr]
		if not tr then return end
		if tr.kind == "drawing" then
			pcall(function()
				tr.obj:Remove()
			end)
		elseif tr.kind == "frame" then
			pcall(function()
				tr.obj:Destroy()
			end)
		end
		tracerObjects[plr] = nil
	end

	local function clearEspVisuals()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr.Character then
				local h = plr.Character:FindFirstChild("SMH_RoleHighlight")
				if h then h:Destroy() end
				local head = plr.Character:FindFirstChild("Head")
				if head then
					local bb = head:FindFirstChild("SMH_TagGui")
					if bb then bb:Destroy() end
				end
			end
			destroyTracer(plr)
			if boxAdornments[plr] then
				boxAdornments[plr]:Destroy()
				boxAdornments[plr] = nil
			end
		end
	end

	local function clearGunVisuals()
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj.Name == "SMH_GunHighlight" then
				obj:Destroy()
			end
		end
	end

	local function findDroppedGunPart()
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				local lowerName = string.lower(obj.Name)
				if lowerName == "gun" or lowerName == "gundrop" or string.find(lowerName, "revolver", 1, true) then
					local parent = obj.Parent
					local ownerPlr = parent and (Players:GetPlayerFromCharacter(parent) or Players:GetPlayerFromCharacter(parent.Parent))
					if not ownerPlr then
						return obj
					end
				end
			end
		end
		return nil
	end

	local infoPage = UI.createTab("Info")
	makeSection(infoPage, "Hub Status")
	makeInfoCard(infoPage, "Spider-Man Hub MM2 v0.4.0", "Key Protected • 6-Part Modular Build • Murderer Kill All & Hitbox • Sheriff Auto Shoot • MM2 Fling/TP/Emotes")
	makeInfoCard(infoPage, "Team & Contact", "Devs: TSK_JK1 - TSK_JK7\nDiscord Contact: @ibokingpro (Support & Scam Reports)")

	local visPage = UI.createTab("Visuals")
	makeSection(visPage, "ESP Overlays")

	local roleEspOn = false
	local lineEspOn = false
	local box3dEspOn = false
	local distEspOn = false
	local gunEspOn = false

	makeToggle(visPage, "Role ESP (Red / Blue / Green)", false, function(active)
		roleEspOn = active
		if not active then
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr.Character then
					local h = plr.Character:FindFirstChild("SMH_RoleHighlight")
					if h then h:Destroy() end
				end
			end
		end
	end)

	makeToggle(visPage, "Line ESP (Top Thick Tracer)", false, function(active)
		lineEspOn = active
		if not active then
			for plr in pairs(tracerObjects) do
				hideTracer(plr)
			end
		end
	end)

	makeToggle(visPage, "3D Box ESP", false, function(active)
		box3dEspOn = active
		if not active then
			for plr, bx in pairs(boxAdornments) do
				if bx then bx:Destroy() end
				boxAdornments[plr] = nil
			end
		end
	end)

	makeToggle(visPage, "Distance ESP", false, function(active)
		distEspOn = active
		if not active then
			for _, plr in ipairs(Players:GetPlayers()) do
				local head = plr.Character and plr.Character:FindFirstChild("Head")
				local bb = head and head:FindFirstChild("SMH_TagGui")
				if bb then bb:Destroy() end
			end
		end
	end)

	makeSection(visPage, "World & Gun Visuals")

	makeToggle(visPage, "Gun Drop Highlight", false, function(active)
		gunEspOn = active
		if not active then
			clearGunVisuals()
		end
	end)

	makeToggle(visPage, "Fullbright & Clear View", false, function(active)
		if active then
			Lighting.Brightness = 3
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 100000
		else
			Lighting.Brightness = 2
			Lighting.GlobalShadows = true
			Lighting.FogEnd = 1000
		end
	end)

	Players.PlayerRemoving:Connect(function(plr)
		destroyTracer(plr)
		if boxAdornments[plr] then
			boxAdornments[plr]:Destroy()
			boxAdornments[plr] = nil
		end
	end)

	RunService.RenderStepped:Connect(function()
		local cam = Workspace.CurrentCamera
		if not cam then return end

		local vpSize = cam.ViewportSize
		local topOrigin = Vector2.new(vpSize.X * 0.5, 6)

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character then
				local targetPart = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Torso") or plr.Character:FindFirstChild("Head")
				local _, roleCol = getRoleInfo(plr)

				if lineEspOn and targetPart then
					local screenPos, onScreen = cam:WorldToViewportPoint(targetPart.Position)
					local tr = getOrCreateTracer(plr)
					local targetPt = Vector2.new(screenPos.X, screenPos.Y)

					if tr.kind == "drawing" then
						pcall(function()
							if onScreen and screenPos.Z > 0 then
								tr.obj.From = topOrigin
								tr.obj.To = targetPt
								tr.obj.Color = roleCol
								tr.obj.Thickness = 3.5
								tr.obj.Visible = true
							else
								tr.obj.Visible = false
							end
						end)
					else
						if onScreen and screenPos.Z > 0 then
							local delta = targetPt - topOrigin
							local length = math.max(delta.Magnitude, 2)
							local angleDeg = math.deg(math.atan2(delta.Y, delta.X)) - 90
							tr.obj.Visible = true
							tr.obj.BackgroundColor3 = roleCol
							tr.obj.Size = UDim2.new(0, 4, 0, length)
							tr.obj.Position = UDim2.new(0, (topOrigin.X + targetPt.X) * 0.5, 0, (topOrigin.Y + targetPt.Y) * 0.5)
							tr.obj.Rotation = angleDeg
						else
							tr.obj.Visible = false
						end
					end
				else
					hideTracer(plr)
				end
			else
				hideTracer(plr)
			end
		end
	end)

	task.spawn(function()
		while UI.ScreenGui and UI.ScreenGui.Parent do
			local myRoot = getMyRoot()

			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LocalPlayer and plr.Character then
					local roleName, roleCol = getRoleInfo(plr)
					local charRoot = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Torso")

					if roleEspOn then
						local h = plr.Character:FindFirstChild("SMH_RoleHighlight")
						if not h then
							h = Instance.new("Highlight")
							h.Name = "SMH_RoleHighlight"
							h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							h.FillTransparency = 0.65
							h.OutlineTransparency = 0
							h.Parent = plr.Character
						end
						h.FillColor = roleCol
						h.OutlineColor = roleCol
					end

					if box3dEspOn and charRoot then
						local bx = boxAdornments[plr]
						if not bx then
							bx = Instance.new("BoxHandleAdornment")
							bx.Name = "SMH_3DBox_" .. plr.Name
							bx.AlwaysOnTop = true
							bx.ZIndex = 5
							bx.Transparency = 0.68
							bx.Parent = Box3DFolder
							boxAdornments[plr] = bx
						end
						bx.Adornee = plr.Character
						bx.Size = Vector3.new(4.2, 5.8, 3.2)
						bx.Color3 = roleCol
					elseif boxAdornments[plr] then
						boxAdornments[plr]:Destroy()
						boxAdornments[plr] = nil
					end

					local head = plr.Character:FindFirstChild("Head")
					if distEspOn and head then
						local bb = head:FindFirstChild("SMH_TagGui")
						if not bb then
							bb = Instance.new("BillboardGui")
							bb.Name = "SMH_TagGui"
							bb.Size = UDim2.new(0, 150, 0, 26)
							bb.StudsOffset = Vector3.new(0, 2.3, 0)
							bb.AlwaysOnTop = true
							bb.Parent = head

							local txt = Instance.new("TextLabel")
							txt.Name = "TagText"
							txt.Size = UDim2.new(1, 0, 1, 0)
							txt.BackgroundTransparency = 1
							txt.TextStrokeTransparency = 0.2
							txt.TextSize = 11
							txt.Font = Enum.Font.GothamBold
							txt.Parent = bb
						end
						local distStr = "? studs"
						if myRoot and charRoot then
							distStr = tostring(math.floor((myRoot.Position - charRoot.Position).Magnitude)) .. " studs"
						end
						local lbl = bb:FindFirstChild("TagText")
						if lbl then
							lbl.Text = string.format("%s [%s]\n%s", plr.Name, roleName, distStr)
							lbl.TextColor3 = roleCol
						end
					elseif head then
						local oldBb = head:FindFirstChild("SMH_TagGui")
						if oldBb then oldBb:Destroy() end
					end
				end
			end

			if gunEspOn then
				clearGunVisuals()
				local gunPart = findDroppedGunPart()
				if gunPart then
					local gh = Instance.new("Highlight")
					gh.Name = "SMH_GunHighlight"
					gh.Adornee = gunPart.Parent:IsA("Model") and gunPart.Parent or gunPart
					gh.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					gh.FillColor = Color3.fromRGB(250, 204, 21)
					gh.OutlineColor = Color3.fromRGB(250, 204, 21)
					gh.FillTransparency = 0.55
					gh.Parent = gunPart
				end
			end

			task.wait(0.35)
		end
		clearEspVisuals()
		clearGunVisuals()
		Box3DFolder:Destroy()
	end)

	_G.SMH_Helpers = {
		makeSection = makeSection,
		makeInfoCard = makeInfoCard,
		makeToggle = makeToggle,
		makeActionButton = makeActionButton,
		hasToolNamed = hasToolNamed,
		getMyRoot = getMyRoot,
		findDroppedGunPart = findDroppedGunPart
	}
end
do
	local UI = _G.SMH_UI
	local H = _G.SMH_Helpers
	if not UI or not H then return end

	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local Workspace = game:GetService("Workspace")
	local LocalPlayer = Players.LocalPlayer

	local function getRoot(plr)
		plr = plr or LocalPlayer
		local char = plr.Character
		return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
	end

	local function getAimPart(plr)
		local char = plr and plr.Character
		if not char then return nil end
		return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	end

	local function isCharacterAlive(char)
		if not char or not char.Parent then return false end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
		return hum ~= nil and root ~= nil and hum.Health > 0 and hum:GetState() ~= Enum.HumanoidStateType.Dead
	end

	local function isLocalMurderer()
		return H.hasToolNamed(LocalPlayer, "knife")
	end

	local function isLocalSheriff()
		return H.hasToolNamed(LocalPlayer, "gun") or H.hasToolNamed(LocalPlayer, "revolver")
	end

	local function findMurderer()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and H.hasToolNamed(plr, "knife") and isCharacterAlive(plr.Character) then
				return plr
			end
		end
		return nil
	end

	local function findSheriff()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and (H.hasToolNamed(plr, "gun") or H.hasToolNamed(plr, "revolver")) and isCharacterAlive(plr.Character) then
				return plr
			end
		end
		return nil
	end

	local function hasSheriffGunEquipped()
		local char = LocalPlayer.Character
		if not char then return false end
		for _, item in ipairs(char:GetChildren()) do
			if item:IsA("Tool") then
				local n = string.lower(item.Name)
				if string.find(n, "gun", 1, true) or string.find(n, "revolver", 1, true) then
					return true
				end
			end
		end
		return false
	end

	local function hasGunInInventory()
		return H.hasToolNamed(LocalPlayer, "gun") or H.hasToolNamed(LocalPlayer, "revolver")
	end

	local function getFullHierarchyPathLower(inst)
		local parts = {}
		local cur = inst
		while cur and cur ~= Workspace do
			table.insert(parts, string.lower(cur.Name))
			cur = cur.Parent
		end
		return table.concat(parts, "/")
	end

	local function isRealDroppedGunPart(obj)
		if not obj or not obj:IsA("BasePart") then
			return false
		end
		local lowerName = string.lower(obj.Name)
		local parentName = obj.Parent and string.lower(obj.Parent.Name) or ""
		local isGunName = (
			lowerName == "gun"
			or lowerName == "gundrop"
			or lowerName == "droppedgun"
			or parentName == "gundrop"
			or string.find(lowerName, "revolver", 1, true)
			or string.find(lowerName, "gundrop", 1, true)
		)
		if not isGunName then
			return false
		end
		local pathLower = getFullHierarchyPathLower(obj)
		local blockedKeywords = {
			"wall", "display", "showcase", "rack", "mount", "hanger",
			"decor", "decoration", "lobby", "shop", "crate", "case", "sign"
		}
		for _, word in ipairs(blockedKeywords) do
			if string.find(pathLower, word, 1, true) then
				return false
			end
		end
		local parent = obj.Parent
		local ownerPlr = parent and (Players:GetPlayerFromCharacter(parent) or (parent.Parent and Players:GetPlayerFromCharacter(parent.Parent)))
		if ownerPlr then
			return false
		end
		if parent and parent:IsA("Tool") and Players:GetPlayerFromCharacter(parent.Parent) then
			return false
		end
		return true
	end

	local function findRealDroppedGun()
		local myRoot = getRoot()
		local bestPart, bestScore = nil, math.huge
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if isRealDroppedGunPart(obj) and obj.Parent then
				local score = 0
				local pathLower = getFullHierarchyPathLower(obj)
				if string.find(pathLower, "drop", 1, true) or string.find(pathLower, "gun", 1, true) then
					score = score - 50
				end
				if myRoot then
					score = score + (obj.Position - myRoot.Position).Magnitude
				end
				if score < bestScore then
					bestScore = score
					bestPart = obj
				end
			end
		end
		return bestPart
	end

	local function keepFacingCFrame(root, goalPos)
		local _, yRot, _ = root.CFrame:ToEulerAnglesYXZ()
		return CFrame.new(goalPos) * CFrame.Angles(0, yRot, 0)
	end

	local grabInProgress = false
	local function teleportAndGrabGun(returnBack)
		if grabInProgress or not isCharacterAlive(LocalPlayer.Character) or hasGunInInventory() then
			return false
		end
		local gun = findRealDroppedGun()
		local myRoot = getRoot()
		if not (gun and myRoot) then
			return false
		end

		grabInProgress = true
		local savedCf = myRoot.CFrame
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.CFrame = CFrame.new(gun.Position + Vector3.new(0, 1.2, 0))

		if firetouchinterest then
			pcall(function()
				firetouchinterest(myRoot, gun, 0)
				task.wait(0.03)
				firetouchinterest(myRoot, gun, 1)
			end)
		end

		local t0 = os.clock()
		while os.clock() - t0 < 0.35 do
			if hasGunInInventory() or not gun.Parent then
				break
			end
			if getRoot() then
				getRoot().CFrame = CFrame.new(gun.Position + Vector3.new(0, 0.8, 0))
			end
			task.wait(0.03)
		end

		if returnBack and getRoot() then
			getRoot().AssemblyLinearVelocity = Vector3.zero
			getRoot().CFrame = savedCf
		end
		grabInProgress = false
		return hasGunInInventory()
	end

	local function getTargetInFov(maxFovPixels, prioritizeMurderer)
		local cam = Workspace.CurrentCamera
		local myRoot = getRoot()
		if not cam or not myRoot then return nil, nil end

		if prioritizeMurderer then
			local murd = findMurderer()
			if murd then
				local part = getAimPart(murd)
				if part then
					return murd, part
				end
			end
		end

		local vpCenter = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
		local bestPlr, bestPart, bestScore = nil, nil, math.huge

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and isCharacterAlive(plr.Character) then
				local part = getAimPart(plr)
				if part then
					local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
					local dist3D = (part.Position - myRoot.Position).Magnitude
					local screenDist = onScreen and (Vector2.new(screenPos.X, screenPos.Y) - vpCenter).Magnitude or (maxFovPixels * 2)
					if screenDist <= maxFovPixels then
						local score = screenDist + (dist3D * 0.15)
						if score < bestScore then
							bestScore = score
							bestPlr = plr
							bestPart = part
						end
					end
				end
			end
		end
		return bestPlr, bestPart
	end

	-- PLAYER SEKME (Değişmeden korundu)
	local playerPage = UI.createTab("Player")
	H.makeSection(playerPage, "Spin Control (1 Slow • 2 Normal • 3 Extreme)")

	local spinOn = false
	local spinLevel = 2

	local function formatSpinLabel(v)
		local desc = "Normal"
		if v == 1 then desc = "Very Slow" elseif v == 3 then desc = "Extreme Fast" end
		return "Spin Speed: " .. tostring(v) .. " (" .. desc .. ")"
	end

	UI.makeSlider(playerPage, "Spin Speed", 1, 3, spinLevel, function(val)
		spinLevel = val
	end, formatSpinLabel)

	H.makeToggle(playerPage, "Spin Character", false, function(active)
		spinOn = active
	end)

	H.makeSection(playerPage, "Movement, FOV & AFK")

	local speedOn, jumpOn, infJumpOn, noclipOn, fovOn = false, false, false, false, false
	local targetSpeed, targetJump, targetFov = 24, 60, 85

	local function getHumanoid()
		local c = LocalPlayer.Character
		return c and c:FindFirstChildOfClass("Humanoid")
	end

	UI.makeSlider(playerPage, "WalkSpeed", 16, 60, targetSpeed, function(val)
		targetSpeed = val
		if speedOn then
			local hum = getHumanoid()
			if hum then hum.WalkSpeed = targetSpeed end
		end
	end)

	H.makeToggle(playerPage, "Enable WalkSpeed Slider", false, function(active)
		speedOn = active
		local hum = getHumanoid()
		if hum then hum.WalkSpeed = active and targetSpeed or 16 end
	end)

	UI.makeSlider(playerPage, "JumpPower", 50, 120, targetJump, function(val)
		targetJump = val
		if jumpOn then
			local hum = getHumanoid()
			if hum then
				hum.UseJumpPower = true
				hum.JumpPower = targetJump
			end
		end
	end)

	H.makeToggle(playerPage, "Enable JumpPower Slider", false, function(active)
		jumpOn = active
		local hum = getHumanoid()
		if hum then
			hum.UseJumpPower = true
			hum.JumpPower = active and targetJump or 50
		end
	end)

	H.makeToggle(playerPage, "Infinite Jump", false, function(active)
		infJumpOn = active
	end)

	UserInputService.JumpRequest:Connect(function()
		if infJumpOn then
			local hum = getHumanoid()
			if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
		end
	end)

	UI.makeSlider(playerPage, "FOV (Camera Angle)", 60, 115, targetFov, function(val)
		targetFov = val
		if fovOn and Workspace.CurrentCamera then
			Workspace.CurrentCamera.FieldOfView = targetFov
		end
	end)

	H.makeToggle(playerPage, "Enable Custom FOV", false, function(active)
		fovOn = active
		if Workspace.CurrentCamera then
			Workspace.CurrentCamera.FieldOfView = active and targetFov or 70
		end
	end)

	H.makeToggle(playerPage, "Anti-AFK Protection", true, function() end)
	H.makeToggle(playerPage, "Noclip", false, function(active)
		noclipOn = active
	end)

	H.makeActionButton(playerPage, "Reset Player Defaults", function()
		spinOn, spinLevel, speedOn, jumpOn, infJumpOn, noclipOn, fovOn = false, 2, false, false, false, false, false
		if Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = 70 end
		local hum = getHumanoid()
		if hum then
			hum.WalkSpeed = 16
			hum.UseJumpPower = true
			hum.JumpPower = 50
		end
	end)

	local function getSpinRatePerSec()
		if spinLevel == 1 then return math.rad(45) elseif spinLevel == 3 then return math.rad(1900) end
		return math.rad(360)
	end

	RunService.Heartbeat:Connect(function(dt)
		local c = LocalPlayer.Character
		if not c then return end
		if spinOn then
			local root = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
			if root then root.CFrame = root.CFrame * CFrame.Angles(0, getSpinRatePerSec() * dt, 0) end
		end
	end)

	RunService.Stepped:Connect(function()
		local c = LocalPlayer.Character
		if not c then return end
		local hum = c:FindFirstChildOfClass("Humanoid")
		if hum then
			if speedOn and hum.WalkSpeed ~= targetSpeed then hum.WalkSpeed = targetSpeed end
			if jumpOn then
				hum.UseJumpPower = true
				if hum.JumpPower ~= targetJump then hum.JumpPower = targetJump end
			end
		end
		if noclipOn then
			for _, part in ipairs(c:GetDescendants()) do
				if part:IsA("BasePart") then part.CanCollide = false end
			end
		end
	end)

	_G.SMH_CombatHelpers = {
		getRoot = getRoot,
		getAimPart = getAimPart,
		isCharacterAlive = isCharacterAlive,
		isLocalMurderer = isLocalMurderer,
		isLocalSheriff = isLocalSheriff,
		findMurderer = findMurderer,
		findSheriff = findSheriff,
		hasSheriffGunEquipped = hasSheriffGunEquipped,
		getTargetInFov = getTargetInFov,
		keepFacingCFrame = keepFacingCFrame,
		teleportAndGrabGun = teleportAndGrabGun,
		findRealDroppedGun = findRealDroppedGun,
		hasGunInInventory = hasGunInInventory
	}
end
do
	local UI = _G.SMH_UI
	local H = _G.SMH_Helpers
	local C = _G.SMH_CombatHelpers
	if not UI or not H or not C then return end

	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local Workspace = game:GetService("Workspace")
	local LocalPlayer = Players.LocalPlayer

	-- SHERIFF SEKME (Auto Shoot dahil)
	local sheriffPage = UI.createTab("Sheriff")
	H.makeSection(sheriffPage, "Auto Gun Drop & Grab (Fixed)")

	local autoGunDropOn = false

	H.makeActionButton(sheriffPage, "TP to Dropped Gun", function()
		C.teleportAndGrabGun(false)
	end)

	H.makeActionButton(sheriffPage, "Grab Gun & Return Back", function()
		C.teleportAndGrabGun(true)
	end)

	H.makeToggle(sheriffPage, "Auto Gun Drop (Pull & Grab)", false, function(active)
		autoGunDropOn = active
	end)

	task.spawn(function()
		while UI.ScreenGui and UI.ScreenGui.Parent do
			if autoGunDropOn and C.isCharacterAlive(LocalPlayer.Character) and not C.hasGunInInventory() then
				if C.findRealDroppedGun() then
					pcall(function()
						C.teleportAndGrabGun(true)
					end)
				end
			end
			task.wait(0.25)
		end
	end)

	H.makeSection(sheriffPage, "Auto Shoot, Aimbot & Silent Aim")

	local autoShootOn = false
	local aimbotOn = false
	local aimbotSmoothness = 0.22
	local silentAimOn = false
	local onlyWithGunOn = true
	local aimFov = 180
	local silentAimBusy = false
	local lastShotTick = 0

	local function canUseCombatAssist()
		if not C.isCharacterAlive(LocalPlayer.Character) then return false end
		if onlyWithGunOn then return C.hasSheriffGunEquipped() end
		return true
	end

	local function alignCharacterToTarget(targetPart)
		local myRoot = C.getRoot()
		if not myRoot or not targetPart then return end
		local flatTarget = Vector3.new(targetPart.Position.X, myRoot.Position.Y, targetPart.Position.Z)
		if (flatTarget - myRoot.Position).Magnitude > 0.05 then
			myRoot.CFrame = C.keepFacingCFrame(myRoot, flatTarget)
		end
	end

	local function equipGunIfAvailable()
		local char = LocalPlayer.Character
		local bp = LocalPlayer:FindFirstChild("Backpack")
		if not char then return nil end
		for _, item in ipairs(char:GetChildren()) do
			if item:IsA("Tool") then
				local n = string.lower(item.Name)
				if string.find(n, "gun", 1, true) or string.find(n, "revolver", 1, true) then
					return item
				end
			end
		end
		if bp then
			for _, item in ipairs(bp:GetChildren()) do
				if item:IsA("Tool") then
					local n = string.lower(item.Name)
					if string.find(n, "gun", 1, true) or string.find(n, "revolver", 1, true) then
						item.Parent = char
						return item
					end
				end
			end
		end
		return nil
	end

	local function fireAtMurderer()
		if os.clock() - lastShotTick < 0.2 then return end
		local murd = C.findMurderer()
		if not murd or murd == LocalPlayer then return end
		local part = C.getAimPart(murd)
		local cam = Workspace.CurrentCamera
		if not (part and cam) then return end

		local gun = equipGunIfAvailable()
		if not gun then return end

		lastShotTick = os.clock()
		local predicted = part.Position + (part.AssemblyLinearVelocity * 0.08)
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, predicted)
		alignCharacterToTarget(part)
		pcall(function()
			gun:Activate()
		end)
	end

	UI.makeSlider(sheriffPage, "Aim FOV", 40, 400, aimFov, function(val)
		aimFov = val
	end)

	H.makeToggle(sheriffPage, "Only When Gun Equipped", true, function(active)
		onlyWithGunOn = active
	end)

	H.makeToggle(sheriffPage, "Auto Shoot Murderer", false, function(active)
		autoShootOn = active
	end)

	H.makeToggle(sheriffPage, "Aimbot (Auto Aim)", false, function(active)
		aimbotOn = active
	end)

	H.makeToggle(sheriffPage, "Silent Aim (Safe Mode)", false, function(active)
		silentAimOn = active
	end)

	RunService.RenderStepped:Connect(function()
		if autoShootOn and C.isCharacterAlive(LocalPlayer.Character) then
			pcall(fireAtMurderer)
		end

		if aimbotOn and canUseCombatAssist() then
			local cam = Workspace.CurrentCamera
			local _, targetPart = C.getTargetInFov(aimFov, true)
			if cam and targetPart then
				local desiredCf = CFrame.lookAt(cam.CFrame.Position, targetPart.Position)
				cam.CFrame = cam.CFrame:Lerp(desiredCf, aimbotSmoothness)
				alignCharacterToTarget(targetPart)
			end
		end
	end)

	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed or silentAimBusy then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if silentAimOn and canUseCombatAssist() then
				silentAimBusy = true
				local ok = pcall(function()
					local _, targetPart = C.getTargetInFov(aimFov, true)
					if targetPart then alignCharacterToTarget(targetPart) end
				end)
				if not ok then silentAimOn = false end
				task.delay(0.08, function() silentAimBusy = false end)
			end
		end
	end)

	-- MURDERER SEKME (Eski Combat Sekmesi + Kill All + Hitbox & Boyut Çubuğu)
	local murdererPage = UI.createTab("Murderer")
	H.makeSection(murdererPage, "Murderer Actions & Kill All")

	local killAllBusy = false
	H.makeActionButton(murdererPage, "Kill All (Pull All & Stab)", function()
		if killAllBusy or not C.isCharacterAlive(LocalPlayer.Character) then return end
		if not C.isLocalMurderer() then return end

		killAllBusy = true
		task.spawn(function()
			local char = LocalPlayer.Character
			local bp = LocalPlayer:FindFirstChild("Backpack")
			local knife = nil

			if char then
				for _, item in ipairs(char:GetChildren()) do
					if item:IsA("Tool") and string.find(string.lower(item.Name), "knife", 1, true) then
						knife = item
						break
					end
				end
			end
			if not knife and bp then
				for _, item in ipairs(bp:GetChildren()) do
					if item:IsA("Tool") and string.find(string.lower(item.Name), "knife", 1, true) then
						item.Parent = char
						knife = item
						break
					end
				end
			end

			local myRoot = C.getRoot()
			if myRoot then
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr ~= LocalPlayer and C.isCharacterAlive(plr.Character) then
						local tRoot = C.getRoot(plr)
						local tHum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
						if tRoot and tHum then
							local tries = 0
							while tHum.Health > 0 and tRoot.Parent and myRoot.Parent and tries < 28 do
								tries += 1
								tRoot.CanCollide = false
								tRoot.CFrame = myRoot.CFrame * CFrame.new(0, 0, -2.3)
								if knife and knife.Parent == char then
									pcall(function()
										knife:Activate()
									end)
								end
								task.wait(0.04)
							end
						end
					end
				end
			end
			killAllBusy = false
		end)
	end)

	H.makeActionButton(murdererPage, "TP Behind Murderer", function()
		local murd = C.findMurderer()
		local mRoot = murd and C.getRoot(murd)
		local myRoot = C.getRoot()
		if mRoot and myRoot then
			local backPos = mRoot.Position - (mRoot.CFrame.LookVector * 4.2)
			myRoot.CFrame = C.keepFacingCFrame(myRoot, backPos)
		end
	end)

	H.makeActionButton(murdererPage, "TP Above Murderer (+7)", function()
		local murd = C.findMurderer()
		local mRoot = murd and C.getRoot(murd)
		local myRoot = C.getRoot()
		if mRoot and myRoot then
			myRoot.CFrame = C.keepFacingCFrame(myRoot, mRoot.Position + Vector3.new(0, 7, 0))
		end
	end)

	local spectateMurd = false
	H.makeToggle(murdererPage, "Spectate Murderer", false, function(active)
		spectateMurd = active
		if not active then
			local cam = Workspace.CurrentCamera
			local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if cam and hum then cam.CameraSubject = hum end
		end
	end)

	task.spawn(function()
		while UI.ScreenGui and UI.ScreenGui.Parent do
			if spectateMurd then
				local murd = C.findMurderer()
				local hum = murd and murd.Character and murd.Character:FindFirstChildOfClass("Humanoid")
				local cam = Workspace.CurrentCamera
				if cam and hum then cam.CameraSubject = hum end
			end
			task.wait(0.25)
		end
	end)

	H.makeSection(murdererPage, "Hitbox Expander & Size Slider")

	local hitboxOn = false
	local hitboxSize = 8
	local defaultSizes = {}

	local function applyHitbox(plr)
		if plr == LocalPlayer then return end
		local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
		if not root then return end

		if hitboxOn then
			if not defaultSizes[root] then
				defaultSizes[root] = root.Size
			end
			root.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
			root.Transparency = 0.7
			root.CanCollide = false
		else
			if defaultSizes[root] then
				root.Size = defaultSizes[root]
			end
			root.Transparency = 1
			root.CanCollide = false
		end
	end

	RunService.RenderStepped:Connect(function()
		if hitboxOn then
			for _, plr in ipairs(Players:GetPlayers()) do
				applyHitbox(plr)
			end
		end
	end)

	H.makeToggle(murdererPage, "Hitbox Expander", false, function(active)
		hitboxOn = active
		for _, plr in ipairs(Players:GetPlayers()) do
			applyHitbox(plr)
		end
	end)

	UI.makeSlider(murdererPage, "Hitbox Size", 2, 25, hitboxSize, function(val)
		hitboxSize = val
		if hitboxOn then
			for _, plr in ipairs(Players:GetPlayers()) do
				applyHitbox(plr)
			end
		end
	end)
end
do
	local UI = _G.SMH_UI
	local H = _G.SMH_Helpers
	local C = _G.SMH_CombatHelpers
	if not UI or not H or not C then return end

	local Players = game:GetService("Players")
	local LocalPlayer = Players.LocalPlayer
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local SoundService = game:GetService("SoundService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace = game:GetService("Workspace")

	local function getMurdererDistance()
		local murd = C.findMurderer()
		local mRoot = murd and C.getRoot(murd)
		local myRoot = C.getRoot()
		if mRoot and myRoot then
			return (mRoot.Position - myRoot.Position).Magnitude, mRoot
		end
		return math.huge, nil
	end

	local function isCoinCandidate(inst)
		if not inst:IsA("BasePart") and not inst:IsA("MeshPart") then
			return false
		end
		if inst.Transparency >= 0.95 then
			return false
		end
		local lower = string.lower(inst.Name)
		if lower == "coin" or lower == "coinserver" or string.find(lower, "coin", 1, true) or string.find(lower, "candy", 1, true) or string.find(lower, "token", 1, true) then
			return true
		end
		if inst:FindFirstChildOfClass("TouchTransmitter") then
			local pName = inst.Parent and string.lower(inst.Parent.Name) or ""
			if string.find(pName, "coin", 1, true) or string.find(pName, "coincontainer", 1, true) then
				return true
			end
		end
		return false
	end

	local function findNearestCoin()
		local myRoot = C.getRoot()
		if not myRoot then return nil end

		local bestObj, bestScore = nil, math.huge
		local _, mRoot = getMurdererDistance()

		for _, obj in ipairs(Workspace:GetDescendants()) do
			if isCoinCandidate(obj) and obj.Parent then
				local dist = (obj.Position - myRoot.Position).Magnitude
				local score = dist
				if mRoot then
					local mDist = (obj.Position - mRoot.Position).Magnitude
					if mDist < 24 then
						score = score + 220
					end
				end
				if score < bestScore then
					bestScore = score
					bestObj = obj
				end
			end
		end
		return bestObj
	end

	local function setFarmGhostCollision(enabled)
		local char = LocalPlayer.Character
		if not char then return end
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = not enabled
			end
		end
	end

	-- FLING MOTORU (Biz ilgili roldeysek kendimizi asla fırlatmaz)
	local flingBusy = false
	local function flingTargetPlayer(targetPlr)
		if flingBusy or not targetPlr or targetPlr == LocalPlayer then
			return
		end
		if not C.isCharacterAlive(LocalPlayer.Character) or not C.isCharacterAlive(targetPlr.Character) then
			return
		end
		local myRoot = C.getRoot()
		local tRoot = C.getRoot(targetPlr)
		if not (myRoot and tRoot) then return end

		flingBusy = true
		local savedCf = myRoot.CFrame

		local bv = Instance.new("BodyVelocity")
		bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
		bv.Velocity = Vector3.new(650, 950, 650)
		bv.Parent = myRoot

		local bav = Instance.new("BodyAngularVelocity")
		bav.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		bav.AngularVelocity = Vector3.new(0, 12000, 0)
		bav.Parent = myRoot

		local myChar = LocalPlayer.Character
		for _, part in ipairs(myChar:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end

		for _ = 1, 20 do
			if not (C.isCharacterAlive(LocalPlayer.Character) and C.isCharacterAlive(targetPlr.Character) and tRoot.Parent) then
				break
			end
			myRoot.CFrame = tRoot.CFrame * CFrame.new(0, 0, 0.4)
			tRoot.AssemblyLinearVelocity = Vector3.new(700, 1100, 700)
			task.wait(0.025)
		end

		bv:Destroy()
		bav:Destroy()

		if C.getRoot() then
			C.getRoot().AssemblyLinearVelocity = Vector3.zero
			C.getRoot().AssemblyAngularVelocity = Vector3.zero
			C.getRoot().CFrame = savedCf
		end
		for _, part in ipairs(myChar:GetDescendants()) do
			if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
				part.CanCollide = true
			end
		end
		flingBusy = false
	end

	-- FARM SEKME
	local farmPage = UI.createTab("Farm")
	H.makeSection(farmPage, "Smooth Coin Farm")

	local smartFarmOn = false
	local fullResetOn = false
	local stopOnDeathOn = true
	local dangerThreshold = 25
	local farmSpeed = 14
	local collectedCount = 0
	local fullResetLimit = 40
	local activeTween = nil
	local recentCoinLogs = {}
	local setFarmToggleFn = nil
	local roundStartBagCoins = nil

	local function stopActiveTween()
		if activeTween then
			activeTween:Cancel()
			activeTween = nil
		end
	end

	local function readHudCoinBag()
		local pGui = LocalPlayer:FindFirstChild("PlayerGui")
		if not pGui then return nil end

		for _, gui in ipairs(pGui:GetChildren()) do
			if gui ~= UI.ScreenGui and gui:IsA("ScreenGui") then
				for _, desc in ipairs(gui:GetDescendants()) do
					if desc:IsA("TextLabel") and desc.Visible then
						local parentName = desc.Parent and string.lower(desc.Parent.Name) or ""
						local selfName = string.lower(desc.Name)
						if string.find(parentName, "coin", 1, true) or string.find(selfName, "coin", 1, true) or string.find(parentName, "bag", 1, true) then
							local txt = desc.Text
							local numStr = string.match(txt, "^%s*(%d+)%s*/%s*40%s*$") or string.match(txt, "^%s*(%d+)%s*$")
							if numStr then
								local n = tonumber(numStr)
								if n and n >= 0 and n <= 40 then
									return n
								end
							end
						end
					end
				end
			end
		end
		return nil
	end

	local function getCurrentCoinProgress()
		local hudCoins = readHudCoinBag()
		if hudCoins ~= nil then
			if roundStartBagCoins == nil then
				roundStartBagCoins = hudCoins
			end
			if hudCoins < roundStartBagCoins then
				roundStartBagCoins = hudCoins
			end
			local delta = hudCoins - roundStartBagCoins
			if delta > collectedCount then
				collectedCount = delta
			end
			return math.max(collectedCount, hudCoins)
		end
		return collectedCount
	end

	local function haltFarmForDeath(disableToggle)
		stopActiveTween()
		setFarmGhostCollision(false)
		table.clear(recentCoinLogs)
		if disableToggle then
			smartFarmOn = false
			if setFarmToggleFn then
				setFarmToggleFn(false)
			end
		end
	end

	local function triggerCharacterReset()
		stopActiveTween()
		setFarmGhostCollision(false)
		collectedCount = 0
		roundStartBagCoins = nil
		table.clear(recentCoinLogs)
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.Health = 0
		end
		if char then
			char:BreakJoints()
		end
	end

	local function bindDeathWatch(char)
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.Died:Connect(function()
				haltFarmForDeath(stopOnDeathOn)
			end)
		end
	end

	if LocalPlayer.Character then
		bindDeathWatch(LocalPlayer.Character)
	end

	LocalPlayer.CharacterAdded:Connect(function(newChar)
		stopActiveTween()
		collectedCount = 0
		roundStartBagCoins = nil
		table.clear(recentCoinLogs)
		task.wait(0.25)
		setFarmGhostCollision(false)
		bindDeathWatch(newChar)
	end)

	local function canCountCoin(coinInst, coinPos)
		local now = os.clock()
		for i = #recentCoinLogs, 1, -1 do
			local entry = recentCoinLogs[i]
			if now - entry.time > 2.4 then
				table.remove(recentCoinLogs, i)
			elseif entry.inst == coinInst or (entry.pos - coinPos).Magnitude < 2.2 then
				return false
			end
		end
		table.insert(recentCoinLogs, { inst = coinInst, pos = coinPos, time = now })
		return true
	end

	UI.makeSlider(farmPage, "Farm Speed", 10, 22, farmSpeed, function(val)
		farmSpeed = val
	end)

	UI.makeSlider(farmPage, "Danger Distance", 12, 55, dangerThreshold, function(val)
		dangerThreshold = val
	end)

	H.makeToggle(farmPage, "Stop Farm on Death", true, function(active)
		stopOnDeathOn = active
	end)

	H.makeToggle(farmPage, "Full Reset (40 Coins)", false, function(active)
		fullResetOn = active
		if active and smartFarmOn and C.isCharacterAlive(LocalPlayer.Character) and getCurrentCoinProgress() >= fullResetLimit then
			triggerCharacterReset()
		end
	end)

	setFarmToggleFn = H.makeToggle(farmPage, "Start Coin Farm", false, function(active)
		smartFarmOn = active
		if active then
			roundStartBagCoins = readHudCoinBag()
		else
			stopActiveTween()
			setFarmGhostCollision(false)
		end
	end)

	H.makeInfoCard(
		farmPage,
		"Speed & Ban Note",
		"Farm speed maxmun 16 Fazla yaparsanız Ban yeme ihtimaliniz yüksek"
	)

	task.spawn(function()
		while UI.ScreenGui and UI.ScreenGui.Parent do
			if smartFarmOn then
				local char = LocalPlayer.Character
				if not C.isCharacterAlive(char) then
					haltFarmForDeath(stopOnDeathOn)
					task.wait(0.4)
					continue
				end

				if fullResetOn and getCurrentCoinProgress() >= fullResetLimit then
					triggerCharacterReset()
					task.wait(1.2)
					continue
				end

				local myRoot = C.getRoot()
				if myRoot then
					myRoot.Anchored = false
					setFarmGhostCollision(true)

					local distMurd, mRoot = getMurdererDistance()
					if mRoot and distMurd < dangerThreshold then
						stopActiveTween()
						local away = myRoot.Position - mRoot.Position
						away = Vector3.new(away.X, 0, away.Z)
						if away.Magnitude < 0.1 then
							away = Vector3.new(1, 0, 0)
						end
						local escapeGoal = myRoot.Position + (away.Unit * 12)
						local escapeCf = C.keepFacingCFrame(myRoot, escapeGoal)
						activeTween = TweenService:Create(
							myRoot,
							TweenInfo.new(0.5, Enum.EasingStyle.Linear),
							{ CFrame = escapeCf }
						)
						activeTween:Play()
						activeTween.Completed:Wait()
						activeTween = nil
					else
						local coin = findNearestCoin()
						if coin and coin.Parent then
							local coinWorldPos = coin.Position
							local goalPos = coinWorldPos + Vector3.new(0, 0.35, 0)
							local dist = (goalPos - myRoot.Position).Magnitude
							local safeSpeed = math.clamp(farmSpeed, 8, 22)
							local duration = math.max(dist / safeSpeed, 0.2)
							local targetCf = C.keepFacingCFrame(myRoot, goalPos)

							stopActiveTween()
							activeTween = TweenService:Create(
								myRoot,
								TweenInfo.new(duration, Enum.EasingStyle.Linear),
								{ CFrame = targetCf }
							)
							activeTween:Play()

							local coinCollected = false
							local elapsed = 0
							while smartFarmOn and C.isCharacterAlive(LocalPlayer.Character) and activeTween and activeTween.PlaybackState == Enum.PlaybackState.Playing and elapsed < duration do
								if not coin.Parent or coin.Transparency >= 0.95 then
									coinCollected = true
									stopActiveTween()
									break
								end
								local curMurdDist = getMurdererDistance()
								if curMurdDist < dangerThreshold then
									stopActiveTween()
									break
								end
								local stepDt = RunService.Heartbeat:Wait()
								elapsed += stepDt
							end

							if not C.isCharacterAlive(LocalPlayer.Character) then
								haltFarmForDeath(stopOnDeathOn)
								task.wait(0.4)
								continue
							end

							if not coinCollected and smartFarmOn and myRoot and coin and coin.Parent then
								if (myRoot.Position - goalPos).Magnitude <= 3.5 or coin.Transparency >= 0.95 then
									coinCollected = true
								end
							end

							if coinCollected and canCountCoin(coin, coinWorldPos) then
								collectedCount += 1
								if fullResetOn and getCurrentCoinProgress() >= fullResetLimit then
									triggerCharacterReset()
									task.wait(1.2)
									continue
								end
							end

							activeTween = nil
						else
							task.wait(0.35)
						end
					end
				else
					stopActiveTween()
					task.wait(0.35)
				end
			else
				stopActiveTween()
				task.wait(0.3)
			end
		end
		stopActiveTween()
		setFarmGhostCollision(false)
	end)

	-- MM2 SEKME (Fling Sheriff/Murderer/All + TP + Emotes + Music Player)
	local mm2Page = UI.createTab("MM2")
	H.makeSection(mm2Page, "Target Fling (Self-Protected)")

	local flingSheriffAuto = false
	local flingMurdererAuto = false

	H.makeToggle(mm2Page, "Fling Sheriff (Auto Kill)", false, function(active)
		flingSheriffAuto = active
	end)

	H.makeToggle(mm2Page, "Fling Murderer (Auto Kill)", false, function(active)
		flingMurdererAuto = active
	end)

	UI.makeButtonRow(mm2Page, {
		{
			text = "Fling Sheriff Now",
			bgColor = UI.THEME.Card,
			strokeColor = Color3.fromRGB(59, 130, 246),
			onClick = function()
				if C.isLocalSheriff() then return end
				local sheriff = C.findSheriff()
				if sheriff then
					flingTargetPlayer(sheriff)
				end
			end
		},
		{
			text = "Fling Murderer Now",
			bgColor = UI.THEME.NeonRed,
			strokeColor = UI.THEME.NeonGlow,
			onClick = function()
				if C.isLocalMurderer() then return end
				local murd = C.findMurderer()
				if murd then
					flingTargetPlayer(murd)
				end
			end
		}
	})

	H.makeActionButton(mm2Page, "Fling All Players", function()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and C.isCharacterAlive(plr.Character) then
				flingTargetPlayer(plr)
				task.wait(0.06)
			end
		end
	end)

	task.spawn(function()
		while UI.ScreenGui and UI.ScreenGui.Parent do
			if flingSheriffAuto and not C.isLocalSheriff() then
				local sheriff = C.findSheriff()
				if sheriff then
					pcall(function()
						flingTargetPlayer(sheriff)
					end)
				end
			end
			if flingMurdererAuto and not C.isLocalMurderer() then
				local murd = C.findMurderer()
				if murd then
					pcall(function()
						flingTargetPlayer(murd)
					end)
				end
			end
			task.wait(0.4)
		end
	end)

	H.makeSection(mm2Page, "MM2 Teleport & TP Player")

	H.makeActionButton(mm2Page, "TP Murderer to Sheriff", function()
		local murd = C.findMurderer()
		local sheriff = C.findSheriff()
		local mRoot = murd and C.getRoot(murd)
		local sRoot = sheriff and C.getRoot(sheriff)
		if mRoot and sRoot then
			pcall(function()
				mRoot.CFrame = sRoot.CFrame * CFrame.new(0, 0, -2.5)
			end)
		end
	end)

	local tpTargetName = ""
	local tpPlayerBox = UI.makeTextBox(mm2Page, "TP Player Name", "Enter player name...", "", function(text)
		tpTargetName = text or ""
	end)

	H.makeActionButton(mm2Page, "TP Player", function()
		local query = string.lower(string.match(tpPlayerBox.Text or tpTargetName, "^%s*(.-)%s*$") or "")
		if query == "" then return end
		local myRoot = C.getRoot()
		if not myRoot then return end

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer then
				local nameMatch = string.find(string.lower(plr.Name), query, 1, true)
				local dispMatch = string.find(string.lower(plr.DisplayName), query, 1, true)
				if nameMatch or dispMatch then
					local tRoot = C.getRoot(plr)
					if tRoot then
						myRoot.CFrame = C.keepFacingCFrame(myRoot, tRoot.Position + Vector3.new(0, 3, 0))
					end
					break
				end
			end
		end
	end)

	H.makeActionButton(mm2Page, "TP to Nearest Player", function()
		local myRoot = C.getRoot()
		if not myRoot then return end
		local nearestRoot, bestDist = nil, math.huge
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer then
				local r = C.getRoot(plr)
				if r then
					local d = (r.Position - myRoot.Position).Magnitude
					if d < bestDist then
						bestDist = d
						nearestRoot = r
					end
				end
			end
		end
		if nearestRoot then
			myRoot.CFrame = C.keepFacingCFrame(myRoot, nearestRoot.Position + Vector3.new(0, 3, 0))
		end
	end)

	H.makeSection(mm2Page, "MM2 Emotes (Zen & All)")

	local function playEmote(emoteName)
		local fired = false
		for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
			local lname = string.lower(obj.Name)
			if string.find(lname, "emote", 1, true) or string.find(lname, "playanim", 1, true) then
				if obj:IsA("RemoteEvent") then
					pcall(function()
						obj:FireServer(emoteName)
						fired = true
					end)
				elseif obj:IsA("RemoteFunction") then
					task.spawn(function()
						pcall(function()
							obj:InvokeServer(emoteName)
						end)
					end)
					fired = true
				end
			end
		end

		local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if hum then
			for _, anim in ipairs(ReplicatedStorage:GetDescendants()) do
				if anim:IsA("Animation") and string.lower(anim.Name) == string.lower(emoteName) then
					pcall(function()
						local tr = hum:LoadAnimation(anim)
						tr:Play()
						fired = true
					end)
					break
				end
			end
		end

		if not fired then
			pcall(function()
				Players:Chat("/e " .. string.lower(emoteName))
			end)
		end
	end

	local emoteNames = {
		"Zen", "Sit", "Ninja", "Floss", "Dab", "Wave",
		"Cheer", "Laugh", "Dance", "Dance2", "Dance3", "Zombie", "Headless"
	}

	for _, emName in ipairs(emoteNames) do
		H.makeActionButton(mm2Page, "Emote: " .. emName, function()
			playEmote(emName)
		end)
	end

	H.makeSection(mm2Page, "Music Player (ID / Load+ / Start / Stop)")

	local musicSound = Instance.new("Sound")
	musicSound.Name = "SMH_MM2_Music"
	musicSound.Looped = true
	musicSound.Volume = 0.7
	musicSound.Parent = SoundService

	local currentMusicId = ""
	local musicVolume = 0.7
	local loadPlusLoop = true

	local function parseAssetId(raw)
		if not raw then return nil end
		return string.match(tostring(raw), "(%d+)")
	end

	local function applySoundIdAndPlay(idStr, loopEnabled, shouldPlay)
		if not idStr or idStr == "" then return false end
		currentMusicId = idStr
		musicSound.Looped = loopEnabled and true or false
		musicSound.SoundId = "rbxassetid://" .. idStr
		musicSound.TimePosition = 0
		if shouldPlay then
			pcall(function()
				musicSound:Play()
			end)
		end
		return true
	end

	local idBox = UI.makeTextBox(mm2Page, "Sound ID", "Enter Roblox Audio ID...", "", function(text)
		local parsed = parseAssetId(text)
		if parsed then
			applySoundIdAndPlay(parsed, loadPlusLoop, true)
		end
	end)

	UI.makeSlider(mm2Page, "Music Volume", 0, 100, 70, function(val)
		musicVolume = val / 100
		musicSound.Volume = musicVolume
	end, function(v)
		return "Music Volume: %" .. tostring(v)
	end)

	UI.makeButtonRow(mm2Page, {
		{
			text = "Load+",
			bgColor = UI.THEME.NeonRed,
			strokeColor = UI.THEME.NeonGlow,
			onClick = function()
				local parsed = parseAssetId(idBox.Text) or currentMusicId
				if parsed and parsed ~= "" then
					idBox.Text = parsed
					loadPlusLoop = true
					applySoundIdAndPlay(parsed, true, true)
				end
			end
		},
		{
			text = "Start",
			bgColor = UI.THEME.Card,
			strokeColor = UI.THEME.NeonRed,
			onClick = function()
				local parsed = parseAssetId(idBox.Text) or currentMusicId
				if parsed and parsed ~= "" then
					if musicSound.SoundId ~= ("rbxassetid://" .. parsed) then
						applySoundIdAndPlay(parsed, loadPlusLoop, true)
					else
						musicSound.Looped = loadPlusLoop
						pcall(function()
							musicSound:Resume()
							if not musicSound.IsPlaying then
								musicSound:Play()
							end
						end)
					end
				end
			end
		},
		{
			text = "Stop",
			bgColor = UI.THEME.Off,
			strokeColor = UI.THEME.Border,
			onClick = function()
				pcall(function()
					musicSound:Stop()
				end)
			end
		}
	})

	UI.ScreenGui.Destroying:Connect(function()
		pcall(function()
			musicSound:Stop()
			musicSound:Destroy()
		end)
	end)

	UI.selectTab("Info")
end
