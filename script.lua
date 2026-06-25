repeat task.wait() until game:IsLoaded()

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

if CoreGui:FindFirstChild("RobloxAnimationHubUI") then
    CoreGui.RobloxAnimationHubUI:Destroy()
end

local MainGui = Instance.new("ScreenGui")
MainGui.Name = "RobloxAnimationHubUI"
MainGui.Parent = CoreGui
MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local BubbleButton = Instance.new("TextButton")
local BubbleCorner = Instance.new("UICorner")
BubbleButton.Name = "BubbleButton"
BubbleButton.Parent = MainGui
BubbleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
BubbleButton.Position = UDim2.new(0.1, 0, 0.4, 0)
BubbleButton.Size = UDim2.new(0, 55, 0, 55)
BubbleButton.Font = Enum.Font.SourceSansBold
BubbleButton.Text = "DANCE"
BubbleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BubbleButton.TextSize = 14
BubbleCorner.CornerRadius = UDim.new(1, 0)
BubbleCorner.Parent = BubbleButton

local MainFrame = Instance.new("Frame")
local FrameCorner = Instance.new("UICorner")
local FrameTitle = Instance.new("TextLabel")
local ScrollFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

MainFrame.Name = "MainFrame"
MainFrame.Parent = MainGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25 stirred, 25, 30)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 300, 0, 380)
MainFrame.Visible = false
FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = MainFrame

FrameTitle.Size = UDim2.new(1, 0, 0, 45)
FrameTitle.BackgroundTransparency = 1
FrameTitle.Font = Enum.Font.SourceSansBold
FrameTitle.Text = "ANIMATION HUB (R6 & R15) 🕺"
FrameTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
FrameTitle.TextSize = 16
FrameTitle.Parent = MainFrame

ScrollFrame.Size = UDim2.new(1, -20, 1, -60)
ScrollFrame.Position = UDim2.new(0, 10, 0, 50)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 450)
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.Parent = MainFrame

UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)

local currentTrack = nil

local function stopCurrentAnimation()
    if currentTrack then
        currentTrack:Stop()
        currentTrack = nil
    end
end

local function playAnimation(animId)
    stopCurrentAnimation()
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        local animation = Instance.new("Animation")
        animation.AnimationId = "rbxassetid://" .. tostring(animId)
        
        local success, track = pcall(function()
            return humanoid:LoadAnimation(animation)
        end)
        
        if success and track then
            currentTrack = track
            currentTrack:Play()
        end
    end
end

local function createAnimBtn(name, id)
    local btn = Instance.new("TextButton")
    local corner = Instance.new("UICorner")
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    btn.Font = Enum.Font.SourceSansSemibold
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(240, 240, 240)
    btn.TextSize = 14
    btn.Parent = ScrollFrame
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        playAnimation(id)
    end)
end

createAnimBtn("Stop Animation 🛑", 0)
createAnimBtn("R15 - Old School Dance 🕺", 507311193)
createAnimBtn("R15 - Hype Dance 🔥", 507324151)
createAnimBtn("R15 - Popstar Dance ✨", 507330554)
createAnimBtn("R15 - Monkey Dance 🐵", 15263158066)
createAnimBtn("R15 - Floss Dance 💃", 15263148421)
createAnimBtn("R6 & R15 - Dance 1 🎵", 182435965)
createAnimBtn("R6 & R15 - Dance 2 🎶", 182436156)
createAnimBtn("R6 & R15 - Dance 3 🎤", 182436277)
createAnimBtn("R6 & R15 - Wave 👋", 128508835)
createAnimBtn("R6 & R15 - Cheer 🎉", 128507720)

ScrollFrame.ChildAdded:Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 20)
end)

local dragging, dragInput, dragStart, startPos
BubbleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = BubbleButton.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
BubbleButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        BubbleButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

BubbleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

ScrollFrame.TextButton.MouseButton1Click:Connect(function()
    stopCurrentAnimation()
end)

