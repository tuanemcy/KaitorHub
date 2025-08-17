-- KaitorHub 👹 UI Base
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- Main ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KaitorHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- Draggable Logo 🐉
local Logo = Instance.new("ImageButton")
Logo.Name = "DragonLogo"
Logo.Size = UDim2.new(0, 60, 0, 60)
Logo.Position = UDim2.new(0, 20, 0, 200)
Logo.Image = "rbxassetid://98241112854593" -- 🐉 đổi ID logo rồng ở đây
Logo.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Logo.AutoButtonColor = true
Logo.Parent = ScreenGui

-- Main Menu Frame
local Menu = Instance.new("Frame")
Menu.Name = "MainMenu"
Menu.Size = UDim2.new(0, 180, 0, 260)
Menu.Position = UDim2.new(0, 100, 0, 200)
Menu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Menu.BorderSizePixel = 0
Menu.Visible = false
Menu.Parent = ScreenGui

-- Rainbow border effect 🌈
local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 2
UIStroke.Parent = Menu

-- Rainbow loop
task.spawn(function()
	while true do
		for hue = 0, 1, 0.01 do
			UIStroke.Color = Color3.fromHSV(hue, 1, 1)
			task.wait(0.05)
		end
	end
end)

-- Title KaitorHub 👹
local Title = Instance.new("TextLabel")
Title.Parent = Menu
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundTransparency = 1
Title.Text = "KaitorHub 👹"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold

-- Function to create toggle buttons
local function CreateToggle(name, order)
	local Button = Instance.new("TextButton")
	Button.Name = name
	Button.Size = UDim2.new(1, -20, 0, 30)
	Button.Position = UDim2.new(0, 10, 0, 40 + (order * 40))
	Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	Button.Text = name.." [OFF]"
	Button.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button.Font = Enum.Font.Gotham
	Button.TextScaled = true
	Button.Parent = Menu

	local state = false
	Button.MouseButton1Click:Connect(function()
		state = not state
		if state then
			Button.Text = name.." [ON]"
			Button.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
		else
			Button.Text = name.." [OFF]"
			Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		end
	end)

	return Button
end

-- Example toggles (sẽ gắn chức năng ở phần 2,3)
local t1 = CreateToggle("Kill Aura", 0)
local t2 = CreateToggle("Chop Aura", 1)
local t3 = CreateToggle("ESP", 2)

-- Toggle menu visibility khi bấm logo
Logo.MouseButton1Click:Connect(function()
	Menu.Visible = not Menu.Visible
end)

-- Dragging function cho Logo & Menu
local function MakeDraggable(obj)
	local dragging = false
	local dragInput, dragStart, startPos
	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = obj.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	obj.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

MakeDraggable(Logo)
MakeDraggable(Menu) -- 📌 Phần 2 – Combat Features (Kill Aura) v2
local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local killAuraEnabled = false
local radius = 50
local targetType = "Player"

-- Frame Kill Aura
local KillAuraFrame = Instance.new("Frame")
KillAuraFrame.Size = UDim2.new(1, -20, 0, 120)
KillAuraFrame.Position = UDim2.new(0, 10, 0, 160)
KillAuraFrame.BackgroundTransparency = 1
KillAuraFrame.Parent = Menu

local KA_Title = Instance.new("TextLabel")
KA_Title.Size = UDim2.new(1, 0, 0, 20)
KA_Title.BackgroundTransparency = 1
KA_Title.Text = "⚔️ Kill Aura"
KA_Title.TextColor3 = Color3.fromRGB(255, 255, 255)
KA_Title.Font = Enum.Font.GothamBold
KA_Title.TextScaled = true
KA_Title.Parent = KillAuraFrame

-- Toggle ON/OFF
local KA_Toggle = Instance.new("TextButton")
KA_Toggle.Size = UDim2.new(1, 0, 0, 30)
KA_Toggle.Position = UDim2.new(0, 0, 0, 25)
KA_Toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
KA_Toggle.Text = "Kill Aura [OFF]"
KA_Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
KA_Toggle.Font = Enum.Font.Gotham
KA_Toggle.TextScaled = true
KA_Toggle.Parent = KillAuraFrame

KA_Toggle.MouseButton1Click:Connect(function()
	killAuraEnabled = not killAuraEnabled
	if killAuraEnabled then
		KA_Toggle.Text = "Kill Aura [ON]"
		KA_Toggle.BackgroundColor3 = Color3.fromRGB(0,200,0)
	else
		KA_Toggle.Text = "Kill Aura [OFF]"
		KA_Toggle.BackgroundColor3 = Color3.fromRGB(40,40,40)
	end
end)

-- Slider bán kính
local Slider = Instance.new("TextButton")
Slider.Size = UDim2.new(1, 0, 0, 30)
Slider.Position = UDim2.new(0, 0, 0, 60)
Slider.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Slider.Text = "Radius: 50"
Slider.TextColor3 = Color3.fromRGB(255, 255, 255)
Slider.Font = Enum.Font.Gotham
Slider.TextScaled = true
Slider.Parent = KillAuraFrame

Slider.MouseButton1Click:Connect(function()
	radius = radius + 50
	if radius > 500 then radius = 50 end
	Slider.Text = "Radius: "..radius
end)

-- Dropdown chọn target
local Dropdown = Instance.new("TextButton")
Dropdown.Size = UDim2.new(1, 0, 0, 30)
Dropdown.Position = UDim2.new(0, 0, 0, 95)
Dropdown.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Dropdown.Text = "Target: Player"
Dropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
Dropdown.Font = Enum.Font.Gotham
Dropdown.TextScaled = true
Dropdown.Parent = KillAuraFrame

local targets = {"Player","Monster","Rabit","Wolf","Bear","Enemy"}
local tIndex = 1

Dropdown.MouseButton1Click:Connect(function()
	tIndex = tIndex + 1
	if tIndex > #targets then tIndex = 1 end
	targetType = targets[tIndex]
	Dropdown.Text = "Target: "..targetType
end)

-- Kill Aura loop
RunService.Heartbeat:Connect(function()
	if killAuraEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		local myPos = player.Character.HumanoidRootPart.Position
		for _,v in pairs(workspace:GetDescendants()) do
			if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
				local dist = (v.HumanoidRootPart.Position - myPos).Magnitude
				if dist <= radius then
					-- Kiểm tra target đúng loại
					if targetType == "Player" and game.Players:FindFirstChild(v.Name) then
						firetouchinterest(player.Character.HumanoidRootPart, v.HumanoidRootPart, 0)
						firetouchinterest(player.Character.HumanoidRootPart, v.HumanoidRootPart, 1)
					elseif targetType ~= "Player" and string.find(string.lower(v.Name), string.lower(targetType)) then
						firetouchinterest(player.Character.HumanoidRootPart, v.HumanoidRootPart, 0)
						firetouchinterest(player.Character.HumanoidRootPart, v.HumanoidRootPart, 1)
					end
				end
			end
		end
	end
end) -- KaitorHub 👹🐉 Phần 3 - Chop Aura + ESP
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- UI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 160, 0, 120)
Frame.Position = UDim2.new(0.05, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.Active = true
Frame.Draggable = true

local function makeButton(name, y)
    local btn = Instance.new("TextButton", Frame)
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.Position = UDim2.new(0, 5, 0, y)
    btn.Text = name.." [OFF]"
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    return btn
end

-- Chop Aura
local chopEnabled = false
local chopBtn = makeButton("Chop Aura", 5)

chopBtn.MouseButton1Click:Connect(function()
    chopEnabled = not chopEnabled
    chopBtn.Text = "Chop Aura ["..(chopEnabled and "ON" or "OFF").."]"
end)

-- ESP
local espEnabled = false
local espBtn = makeButton("ESP", 50)

espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espBtn.Text = "ESP ["..(espEnabled and "ON" or "OFF").."]"
end)

-- Chop Aura Logic
task.spawn(function()
    while task.wait(0.1) do
        if chopEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            local closest, dist = nil, 200
            for _, obj in pairs(workspace:GetChildren()) do
                if obj.Name == "Trees" and obj:FindFirstChild("HumanoidRootPart") then
                    local d = (hrp.Position - obj.HumanoidRootPart.Position).Magnitude
                    if d < dist then
                        closest, dist = obj, d
                    end
                end
            end
            if closest then
                hrp.CFrame = CFrame.new(closest.HumanoidRootPart.Position + Vector3.new(0,5,0))
                for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
                    if tool:IsA("Tool") then
                        tool.Parent = LocalPlayer.Character
                        tool:Activate()
                    end
                end
            end
        end
    end
end)

-- ESP Logic
local function createESP(obj, color)
    local billboard = Instance.new("BillboardGui", obj)
    billboard.Size = UDim2.new(0,200,0,50)
    billboard.AlwaysOnTop = true
    billboard.Name = "KaitorESP"
    local label = Instance.new("TextLabel", billboard)
    label.Size = UDim2.new(1,0,1,0)
    label.BackgroundTransparency = 1
    label.TextColor3 = color
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 14
    label.Text = obj.Name
end

task.spawn(function()
    while task.wait(1) do
        if espEnabled then
            for _, obj in pairs(workspace:GetChildren()) do
                if table.find({"Player","Monster","Rabit","Wolf","Bear","Child"}, obj.Name) then
                    if not obj:FindFirstChild("KaitorESP") then
                        createESP(obj, Color3.fromRGB(255,0,0))
                    end
                end
            end
        else
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("BillboardGui") and obj.Name == "KaitorESP" then
                    obj:Destroy()
                end
            end
        end
    end
end)
