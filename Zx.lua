local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- ========== الإعدادات ==========
local FOV = 500
local AIM_SMOOTH = 0.1
local settings = {Aimbot = true, SilentAim = true, ESP = true, Speed = true}
local aiming = false
local target = nil

-- ========== واجهة الجوال ==========
local ScreenGui = Instance.new("ScreenGui") ScreenGui.Name = "لمابيGUI" ScreenGui.ResetOnSpawn = false ScreenGui.Parent = game.CoreGui

local menuBtn = Instance.new("TextButton") menuBtn.Size = UDim2.new(0, 80, 0, 40) menuBtn.Position = UDim2.new(0, 10, 0, 10) menuBtn.Text = "MENU" menuBtn.TextColor3 = Color3.new(1,1,1) menuBtn.BackgroundColor3 = Color3.fromRGB(40,40,40) menuBtn.Parent = ScreenGui

local Frame = Instance.new("Frame") Frame.Size = UDim2.new(0, 230, 0, 220) Frame.Position = UDim2.new(0, 10, 0, 60) Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) Frame.Visible = false Frame.Parent = ScreenGui

local function createButton(name, yPos)
	local btn = Instance.new("TextButton") btn.Size = UDim2.new(1, -20, 0, 40) btn.Position = UDim2.new(0, 10, 0, yPos) btn.Text = name..": ON" btn.TextColor3 = Color3.new(0,1,0) btn.BackgroundColor3 = Color3.fromRGB(35,35,35) btn.Parent = Frame return btn
end

local aimBtn = createButton("Aimbot", 10)
local silentBtn = createButton("Silent Aim", 60)
local espBtn = createButton("ESP", 110)
local speedBtn = createButton("Speed", 160)

local aimButton = Instance.new("TextButton") aimButton.Size = UDim2.new(0, 130, 0, 130) aimButton.Position = UDim2.new(1, -150, 1, -150) aimButton.Text = "AIM" aimButton.TextSize = 24 aimButton.TextColor3 = Color3.new(1,1,1) aimButton.BackgroundColor3 = Color3.fromRGB(255,0,0) aimButton.BackgroundTransparency = 0.3 aimButton.Parent = ScreenGui

menuBtn.MouseButton1Click:Connect(function() Frame.Visible = not Frame.Visible end)
aimBtn.MouseButton1Click:Connect(function() settings.Aimbot = not settings.Aimbot aimBtn.Text = "Aimbot: "..(settings.Aimbot and "ON" or "OFF") end)
silentBtn.MouseButton1Click:Connect(function() settings.SilentAim = not settings.SilentAim silentBtn.Text = "Silent Aim: "..(settings.SilentAim and "ON" or "OFF") end)
espBtn.MouseButton1Click:Connect(function() settings.
