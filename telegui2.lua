local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "TeleportHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local openBtn = Instance.new("TextButton")
openBtn.Parent = gui
openBtn.Size = UDim2.new(0,70,0,70)
openBtn.Position = UDim2.new(0,15,0.7,0)
openBtn.BackgroundColor3 = Color3.fromRGB(20,20,25)
openBtn.Text = "🚀"
openBtn.TextSize = 28
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.BorderSizePixel = 0

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1,0)
openCorner.Parent = openBtn

local openStroke = Instance.new("UIStroke")
openStroke.Color = Color3.fromRGB(80,140,255)
openStroke.Thickness = 2
openStroke.Parent = openBtn

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,280,0,150)
frame.Position = UDim2.new(0,-300,0.5,-75)
frame.BackgroundColor3 = Color3.fromRGB(18,18,22)
frame.BorderSizePixel = 0

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0,20)
frameCorner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(80,140,255)
frameStroke.Thickness = 2
frameStroke.Parent = frame

local frameGradient = Instance.new("UIGradient")
frameGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(25,25,30)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(15,15,18))
}
frameGradient.Parent = frame

local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "Teleport Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextColor3 = Color3.fromRGB(255,255,255)

local credit = Instance.new("TextLabel")
credit.Parent = frame
credit.Size = UDim2.new(1,0,0,20)
credit.Position = UDim2.new(0,0,0,35)
credit.BackgroundTransparency = 1
credit.Text = "Script by DTex"
credit.Font = Enum.Font.Gotham
credit.TextSize = 14
credit.TextColor3 = Color3.fromRGB(180,180,180)

local tpButton = Instance.new("TextButton")
tpButton.Parent = frame
tpButton.Size = UDim2.new(0,220,0,55)
tpButton.Position = UDim2.new(0.5,-110,0,75)
tpButton.BackgroundColor3 = Color3.fromRGB(255,70,70)
tpButton.TextColor3 = Color3.new(1,1,1)
tpButton.Font = Enum.Font.GothamBold
tpButton.TextSize = 18
tpButton.Text = "TELEPORT OFF"
tpButton.BorderSizePixel = 0

local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0,16)
tpCorner.Parent = tpButton

local guiOpen = false

openBtn.MouseButton1Click:Connect(function()
	guiOpen = not guiOpen

	local goal = {}

	if guiOpen then
		goal.Position = UDim2.new(0,95,0.5,-75)
	else
		goal.Position = UDim2.new(0,-300,0.5,-75)
	end

	TweenService:Create(
		frame,
		TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		goal
	):Play()
end)

local savedCFrame = nil
local enabled = false

tpButton.MouseButton1Click:Connect(function()

	local character = player.Character
	if not character then return end

	local hrp = character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	if not enabled then

		savedCFrame = hrp.CFrame
		enabled = true

		tpButton.Text = "TELEPORT ON"
		tpButton.BackgroundColor3 = Color3.fromRGB(70,255,120)

	else

		if savedCFrame then
			hrp.CFrame = savedCFrame
		end

		enabled = false

		tpButton.Text = "TELEPORT OFF"
		tpButton.BackgroundColor3 = Color3.fromRGB(255,70,70)

	end
end)
