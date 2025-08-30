local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local function createGUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "HitboxGUI"
    screenGui.Parent = game:GetService("CoreGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 200, 0, 150)
    frame.Position = UDim2.new(0.5, -100, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    frame.BorderSizePixel = 1
    frame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    title.Text = "Hitbox Settings"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 20
    title.Parent = frame

    local hitboxSlider = Instance.new("TextButton")
    hitboxSlider.Size = UDim2.new(1, 0, 0, 30)
    hitboxSlider.Position = UDim2.new(0, 0, 0.25, 0)
    hitboxSlider.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    hitboxSlider.Text = "Hitbox Size: 1.0"
    hitboxSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
    hitboxSlider.TextSize = 16
    hitboxSlider.Parent = frame

    local visibleToggle = Instance.new("TextButton")
    visibleToggle.Size = UDim2.new(1, 0, 0, 30)
    visibleToggle.Position = UDim2.new(0, 0, 0.5, 0)
    visibleToggle.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    visibleToggle.Text = "Visible: On"
    visibleToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    visibleToggle.TextSize = 16
    visibleToggle.Parent = frame

    return {frame, hitboxSlider, visibleToggle}
end

local guiElements = createGUI()

local hitboxSize = 1.0
local isVisible = true

guiElements[2].MouseButton1Click:Connect(function()
    hitboxSize = hitboxSize + 0.1
    guiElements[2].Text = "Hitbox Size: " .. tostring(hitboxSize)
end)

guiElements[3].MouseButton1Click:Connect(function()
    isVisible = not isVisible
    guiElements[3].Text = "Visible: " .. (isVisible and "On" or "Off")
end)

RunService.RenderStepped:Connect(function()
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local rootPart = player.Character.HumanoidRootPart
            local selectionBox = Instance.new("SelectionBox")
            selectionBox.Adornee = rootPart
            selectionBox.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
            selectionBox.Color3 = Color3.fromRGB(255, 0, 0)
            selectionBox.LineThickness = 0.05
            selectionBox.Parent = rootPart
            selectionBox.Visible = isVisible
        end
    end
end)
