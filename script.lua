-- SHOWCH1K Hub (Полный рестайлинг в золотой стиль GoldStudio)

local SpaceGui = Instance.new("ScreenGui")
SpaceGui.Name = "SpaceGui"
SpaceGui.ResetOnSpawn = false
SpaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SpaceGui.IgnoreGuiInset = true

-- Инициализация CoreGui / PlayerGui
local success, coreGui = pcall(function() return game:GetService("CoreGui") end)
if success and coreGui then
	SpaceGui.Parent = coreGui
else
	SpaceGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end

-- Кнопка открытия/закрытия в золотом стиле
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0, 20, 0.4, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(35, 30, 15)
ToggleButton.BackgroundTransparency = 0.1
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "GOLD"
ToggleButton.TextColor3 = Color3.fromRGB(255, 200, 50) -- Золотой текст
ToggleButton.TextSize = 14
ToggleButton.Parent = SpaceGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleButton

local ToggleUIStroke = Instance.new("UIStroke")
ToggleUIStroke.Color = Color3.fromRGB(212, 175, 55) -- Золотая обводка
ToggleUIStroke.Thickness = 1.5
ToggleUIStroke.Parent = ToggleButton

-- Основное меню (Премиальный темный фон с золотыми акцентами)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 280, 0, 330) -- Высота уменьшена, так как удален блок ESP
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -165)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 20, 17) -- Глубокий темно-коричневый/черный
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = SpaceGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local MainUIStroke = Instance.new("UIStroke")
MainUIStroke.Color = Color3.fromRGB(212, 175, 55) -- Роскошная золотая рамка
MainUIStroke.Thickness = 2
MainUIStroke.Parent = MainFrame

-- Контейнер для названия (Заголовок GoldStudio)
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, 0, 0, 45)
HeaderFrame.BackgroundTransparency = 1
HeaderFrame.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "✨ GoldStudio Hub ✨"
Title.TextColor3 = Color3.fromRGB(255, 215, 0) -- Чистое золото
Title.TextSize = 18
Title.TextYAlignment = Enum.TextYAlignment.Center
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.Parent = HeaderFrame

-- Вкладки (Осталась только Main, растянутая на всю ширину)
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.new(1, -20, 0, 30)
TabsFrame.Position = UDim2.new(0, 10, 0, 45)
TabsFrame.BackgroundTransparency = 1
TabsFrame.Parent = MainFrame

local mainTab = Instance.new("TextButton")
mainTab.Size = UDim2.new(1, 0, 1, 0)
mainTab.Position = UDim2.new(0, 0, 0, 0)
mainTab.BackgroundColor3 = Color3.fromRGB(50, 40, 15) -- Активная золотистая вкладка
mainTab.Font = Enum.Font.GothamBold
mainTab.Text = "MAIN FUNCTIONS"
mainTab.TextColor3 = Color3.fromRGB(255, 230, 150)
mainTab.TextSize = 12
mainTab.Parent = TabsFrame

local tabCorner = Instance.new("UICorner")
tabCorner.CornerRadius = UDim.new(0, 6)
tabCorner.Parent = mainTab

local tabStroke = Instance.new("UIStroke")
tabStroke.Color = Color3.fromRGB(180, 140, 40)
tabStroke.Thickness = 1
tabStroke.Parent = mainTab

-- Функция стилизации элементов под золотой стиль
local function styleElement(element)
	element.BackgroundColor3 = Color3.fromRGB(33, 29, 24)
	element.Font = Enum.Font.GothamMedium
	element.TextColor3 = Color3.fromRGB(255, 245, 220)
	element.BorderSizePixel = 0
	
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = element

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(130, 100, 35) -- Спокойная золотая обводка для полей
	stroke.Thickness = 1
	stroke.Parent = element
end

-- Кнопка Noclip
local NoclipButton = Instance.new("TextButton")
NoclipButton.Size = UDim2.new(1, -20, 0, 35)
NoclipButton.Position = UDim2.new(0, 10, 0, 90)
NoclipButton.Text = "  ⚡ Noclip: OFF"
NoclipButton.TextXAlignment = Enum.TextXAlignment.Left
NoclipButton.TextSize = 14
NoclipButton.Parent = MainFrame
styleElement(NoclipButton)

-- Поле для ввода Ника
local PlayerTextBox = Instance.new("TextBox")
PlayerTextBox.Size = UDim2.new(0, 155, 0, 35)
PlayerTextBox.Position = UDim2.new(0, 10, 0, 135)
PlayerTextBox.PlaceholderText = " Ник игрока..."
PlayerTextBox.PlaceholderColor3 = Color3.fromRGB(150, 130, 100)
PlayerTextBox.Text = ""
PlayerTextBox.TextXAlignment = Enum.TextXAlignment.Left
PlayerTextBox.TextSize = 13
PlayerTextBox.Parent = MainFrame
styleElement(PlayerTextBox)

-- Кнопка Телепорта
local TeleportButton = Instance.new("TextButton")
TeleportButton.Size = UDim2.new(0, 100, 0, 35)
TeleportButton.Position = UDim2.new(0, 170, 0, 135)
TeleportButton.Text = "🔱 Телепорт"
TeleportButton.TextSize = 13
TeleportButton.Parent = MainFrame
styleElement(TeleportButton)

-- Поле для ввода оружия
local WeaponTextBox = Instance.new("TextBox")
WeaponTextBox.Size = UDim2.new(0, 155, 0, 35)
WeaponTextBox.Position = UDim2.new(0, 10, 0, 180)
WeaponTextBox.PlaceholderText = " Имя оружия..."
WeaponTextBox.PlaceholderColor3 = Color3.fromRGB(150, 130, 100)
WeaponTextBox.Text = ""
WeaponTextBox.TextXAlignment = Enum.TextXAlignment.Left
WeaponTextBox.TextSize = 13
WeaponTextBox.Parent = MainFrame
styleElement(WeaponTextBox)

-- Кнопка Телепорта к оружию
local WeaponTpButton = Instance.new("TextButton")
WeaponTpButton.Size = UDim2.new(0, 100, 0, 35)
WeaponTpButton.Position = UDim2.new(0, 170, 0, 180)
WeaponTpButton.Text = "👑 К орудию"
WeaponTpButton.TextSize = 13
WeaponTpButton.Parent = MainFrame
styleElement(WeaponTpButton)

-- Поле скорости
local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(1, -20, 0, 35)
SpeedBox.Position = UDim2.new(0, 10, 0, 225)
SpeedBox.PlaceholderText = " 🏃 Скорость (например, 50)"
SpeedBox.PlaceholderColor3 = Color3.fromRGB(150, 130, 100)
SpeedBox.Text = ""
SpeedBox.TextXAlignment = Enum.TextXAlignment.Left
SpeedBox.TextSize = 13
SpeedBox.Parent = MainFrame
styleElement(SpeedBox)

-- Кнопка закрытия
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(1, -20, 0, 35)
CloseBtn.Position = UDim2.new(0, 10, 0, 280)
CloseBtn.Text = "Свернуть меню"
CloseBtn.TextSize = 14
CloseBtn.Parent = MainFrame
styleElement(CloseBtn)
CloseBtn.BackgroundColor3 = Color3.fromRGB(50, 25, 25) -- Выделяющийся красновато-золотой оттенок для выхода
CloseBtn:FindFirstChildOfClass("UIStroke").Color = Color3.fromRGB(150, 50, 50)

-- Перетаскивание меню
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

MainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)

MainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Логика функционала
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

local MenuVisible = true
local function ToggleMenu()
	MenuVisible = not MenuVisible
	MainFrame.Visible = MenuVisible
end

ToggleButton.MouseButton1Click:Connect(ToggleMenu)
CloseBtn.MouseButton1Click:Connect(ToggleMenu)

-- Логика Noclip
local NoclipActive = false
local NoclipConnection

local function ToggleNoclip()
	NoclipActive = not NoclipActive
	if NoclipActive then
		NoclipButton.Text = "  🔱 Noclip: ON"
		NoclipButton.BackgroundColor3 = Color3.fromRGB(75, 60, 25) -- Яркий золотой статус активации
		NoclipButton:FindFirstChildOfClass("UIStroke").Color = Color3.fromRGB(255, 215, 0)
	else
		NoclipButton.Text = "  ⚡ Noclip: OFF"
		NoclipButton.BackgroundColor3 = Color3.fromRGB(33, 29, 24)
		NoclipButton:FindFirstChildOfClass("UIStroke").Color = Color3.fromRGB(130, 100, 35)
		if NoclipConnection then
			NoclipConnection:Disconnect()
			NoclipConnection = nil
		end
	end
end
NoclipButton.MouseButton1Click:Connect(ToggleNoclip)

RunService.Stepped:Connect(function()
	if NoclipActive and LocalPlayer.Character then
		for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				part.CanCollide = false
			end
		end
	end
end)

-- Телепорт к игроку
TeleportButton.MouseButton1Click:Connect(function()
	local targetName = PlayerTextBox.Text:lower()
	if targetName == "" then return end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Name:lower():sub(1, #targetName) == targetName then
			if p.Character and p.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				LocalPlayer.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 3, 0)
				break
			end
		end
	end
end)

-- Телепорт к оружию
WeaponTpButton.MouseButton1Click:Connect(function()
	local weaponName = WeaponTextBox.Text:lower()
	if weaponName == "" then return end
	for _, object in ipairs(game.Workspace:GetDescendants()) do
		if object.Name:lower():sub(1, #weaponName) == weaponName and (object:IsA("Model") or object:IsA("Tool") or object:IsA("BasePart")) then
			local myHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if myHrp then
				local targetCFrame = object:IsA("BasePart") and object.CFrame or object:GetPivot()
				myHrp.CFrame = targetCFrame + Vector3.new(0, 3, 0)
				break
			end
		end
	end
end)

-- Изменение скорости
SpeedBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		local speed = tonumber(SpeedBox.Text)
		if speed and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
			LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = speed
		end
	end
end)

