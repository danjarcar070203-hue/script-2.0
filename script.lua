-- CLIENTE - GUI COMPLETO
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local MovementEvent = RS:WaitForChild("MovementDetectorToggle")
local ResetEvent = RS:WaitForChild("ResetEffects")

-- GUI PRINCIPAL
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 250, 0, 300)
Main.Position = UDim2.new(0.7, 0, 0.3, 0)
Main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

-- Botón Cerrar
local Close = Instance.new("TextButton")
Close.Text = "X"
Close.Size = UDim2.new(0, 25, 0, 25)
Close.Position = UDim2.new(1, -30, 0, 5)
Close.TextScaled = true
Close.Parent = Main

-- Botón Minimizar
local Min = Instance.new("TextButton")
Min.Text = "_"
Min.Size = UDim2.new(0, 25, 0, 25)
Min.Position = UDim2.new(1, -60, 0, 5)
Min.TextScaled = true
Min.Parent = Main

-- Título
local Title = Instance.new("TextLabel")
Title.Text = "MENU HABILIDADES"
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 30)
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.BackgroundTransparency = 1
Title.TextScaled = true
Title.Parent = Main

-- Función crear botón
local function AddButton(txt, y, callback)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.8, 0, 0, 35)
	b.Position = UDim2.new(0.1, 0, 0, y)
	b.Text = txt
	b.TextScaled = true
	b.Parent = Main
	b.MouseButton1Click:Connect(callback)
	return b
end

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

-- BOTONES
AddButton("Velocidad", 70, function()
	hum.WalkSpeed = 60
end)

AddButton("Salto Alto", 115, function()
	hum.JumpPower = 200
end)

local invisible = false
AddButton("Invisible", 160, function()
	invisible = not invisible
	for _,v in pairs(char:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Transparency = invisible and 1 or 0
		end
	end
end)

local noclip = false
AddButton("Noclip", 205, function()
	noclip = not noclip
end)

AddButton("Reset", 250, function()
	ResetEvent:FireServer()
end)

-- DETECTOR LUZ ROJA / VERDE
local detectorOn = false
AddButton("Detector", 295, function()
	detectorOn = not detectorOn
	MovementEvent:FireServer(detectorOn)
end)

-- Sistema Noclip
game:GetService("RunService").Stepped:Connect(function()
	if noclip and char then
		for _,p in pairs(char:GetDescendants()) do
			if p:IsA("BasePart") then
				p.CanCollide = false
			end
		end
	else
		for _,p in pairs(char:GetDescendants()) do
			if p:IsA("BasePart") then
				p.CanCollide = true
			end
		end
	end
end)

-- Círculo flotante
local Circle = Instance.new("TextButton")
Circle.Size = UDim2.new(0, 60, 0, 60)
Circle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Circle.Text = "MENU"
Circle.TextScaled = true
Circle.Active = true
Circle.Draggable = true
Circle.Visible = false
Circle.Parent = ScreenGui

Circle.MouseButton1Click:Connect(function()
	Main.Visible = true
	Circle.Visible = false
end)

Close.MouseButton1Click:Connect(function()
	Main.Visible = false
end)

Min.MouseButton1Click:Connect(function()
	Main.Visible = false
	Circle.Visible = true
end)

-- Tecla para abrir/cerrar (CTRL DERECHO)
UIS.InputBegan:Connect(function(key)
	if key.KeyCode == Enum.KeyCode.RightControl then
		Main.Visible = not Main.Visible
	end
end)
