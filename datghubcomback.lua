--// Đạt G Hub - Anti Kick Fix + Spin + Auto Attack + Health ESP Người Khác + Aim Lock Mượt
-- Made by ChatGPT (tuỳ chỉnh)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")

-- GUI chính
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.ResetOnSpawn = false

-- Icon ☠
local IconButton = Instance.new("TextButton")
IconButton.Size = UDim2.new(0, 50, 0, 50)
IconButton.Position = UDim2.new(0, 10, 0, 10)
IconButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
IconButton.Text = "☠️"
IconButton.TextSize = 28
IconButton.TextColor3 = Color3.fromRGB(255, 255, 255)
IconButton.Font = Enum.Font.GothamBold
IconButton.Parent = ScreenGui
IconButton.BorderSizePixel = 0

-- Menu
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 220, 0, 320)
MainFrame.Position = UDim2.new(0, -230, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

-- Tiêu đề
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundTransparency = 1
Title.Text = "Đạt G Hub"
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Nút Auto Attack
local AutoAttackButton = Instance.new("TextButton", MainFrame)
AutoAttackButton.Size = UDim2.new(0, 200, 0, 30)
AutoAttackButton.Position = UDim2.new(0, 10, 0, 30)
AutoAttackButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
AutoAttackButton.Text = "⚔ Đánh Liên Tục: OFF"
AutoAttackButton.TextSize = 16
AutoAttackButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoAttackButton.Font = Enum.Font.Gotham

-- Nút Spin
local SpinButton = Instance.new("TextButton", MainFrame)
SpinButton.Size = UDim2.new(0, 200, 0, 30)
SpinButton.Position = UDim2.new(0, 10, 0, 70)
SpinButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SpinButton.Text = "🔄 Xoay Tròn: OFF"
SpinButton.TextSize = 16
SpinButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpinButton.Font = Enum.Font.Gotham

-- Nút Health ESP cho người khác (đặt trên Aim)
local HealthButton = Instance.new("TextButton", MainFrame)
HealthButton.Size = UDim2.new(0, 200, 0, 30)
HealthButton.Position = UDim2.new(0, 10, 0, 110)
HealthButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HealthButton.Text = "❤️ Hiện Máu Người Khác: OFF"
HealthButton.TextSize = 16
HealthButton.TextColor3 = Color3.fromRGB(255, 255, 255)
HealthButton.Font = Enum.Font.Gotham

-- Nút Aim
local AimButton = Instance.new("TextButton", MainFrame)
AimButton.Size = UDim2.new(0, 200, 0, 30)
AimButton.Position = UDim2.new(0, 10, 0, 150)
AimButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
AimButton.Text = "🎯 Aim: OFF"
AimButton.TextSize = 16
AimButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AimButton.Font = Enum.Font.Gotham

-- Dropdown chọn người
local DropDown = Instance.new("TextButton", MainFrame)
DropDown.Size = UDim2.new(0, 200, 0, 30)
DropDown.Position = UDim2.new(0, 10, 0, 190)
DropDown.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
DropDown.Text = "🎯 Target: None"
DropDown.TextSize = 16
DropDown.TextColor3 = Color3.fromRGB(255, 255, 255)
DropDown.Font = Enum.Font.Gotham

local ListFrame = Instance.new("ScrollingFrame", MainFrame)
ListFrame.Size = UDim2.new(0, 200, 0, 80)
ListFrame.Position = UDim2.new(0, 10, 0, 225)
ListFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ListFrame.Visible = false
ListFrame.CanvasSize = UDim2.new(0,0,0,0)
ListFrame.ScrollBarThickness = 0

local UIListLayout = Instance.new("UIListLayout", ListFrame)

-- Trạng thái
local autoAttack = false
local spinActive = false
local aimActive = false
local healthESPActive = false
local selectedTarget = nil
local attackDelay = 0.15
local spinSpeed = 200
local aimSmoothness = 0.15

-- Auto Attack
AutoAttackButton.MouseButton1Click:Connect(function()
    autoAttack = not autoAttack
    AutoAttackButton.Text = "⚔ Đánh Liên Tục: " .. (autoAttack and "ON" or "OFF")
end)

task.spawn(function()
    while true do
        if autoAttack then
            pcall(function()
                VirtualUser:ClickButton1(Vector2.new())
            end)
        end
        task.wait(attackDelay)
    end
end)

-- Spin
SpinButton.MouseButton1Click:Connect(function()
    spinActive = not spinActive
    SpinButton.Text = "🔄 Xoay Tròn: " .. (spinActive and "ON" or "OFF")
end)

RunService.Heartbeat:Connect(function(dt)
    if spinActive then
        pcall(function()
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = hrp.CFrame * CFrame.Angles(0, spinSpeed * dt, 0)
            end
        end)
    end
end)

-- Aim
AimButton.MouseButton1Click:Connect(function()
    aimActive = not aimActive
    AimButton.Text = "🎯 Aim: " .. (aimActive and "ON" or "OFF")
end)

RunService.RenderStepped:Connect(function()
    if aimActive and selectedTarget and selectedTarget.Character then
        local head = selectedTarget.Character:FindFirstChild("Head") or selectedTarget.Character:FindFirstChild("HumanoidRootPart")
        if head then
            local cam = workspace.CurrentCamera
            local targetCF = CFrame.new(cam.CFrame.Position, head.Position)
            cam.CFrame = cam.CFrame:Lerp(targetCF, aimSmoothness)
        else
            aimActive = false
            AimButton.Text = "🎯 Aim: OFF"
            DropDown.Text = "🎯 Target: None"
            selectedTarget = nil
        end
    end
end)

-- Dropdown chọn người
local function RefreshList()
    for _,child in ipairs(ListFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local btn = Instance.new("TextButton", ListFrame)
            btn.Size = UDim2.new(1,0,0,25)
            btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
            btn.Text = plr.Name
            btn.TextColor3 = Color3.new(1,1,1)
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 14
            btn.MouseButton1Click:Connect(function()
                selectedTarget = plr
                DropDown.Text = "🎯 Target: " .. plr.Name
                ListFrame.Visible = false
            end)
        end
    end
    ListFrame.CanvasSize = UDim2.new(0,0,0,#Players:GetPlayers()*25)
end

DropDown.MouseButton1Click:Connect(function()
    ListFrame.Visible = not ListFrame.Visible
    RefreshList()
end)

Players.PlayerAdded:Connect(RefreshList)
Players.PlayerRemoving:Connect(function(plr)
    if selectedTarget == plr then
        selectedTarget = nil
        DropDown.Text = "🎯 Target: None"
        aimActive = false
        AimButton.Text = "🎯 Aim: OFF"
    end
    RefreshList()
end)

-- Health ESP chỉ người khác
HealthButton.MouseButton1Click:Connect(function()
    healthESPActive = not healthESPActive
    HealthButton.Text = "❤️ Hiện Máu Người Khác: " .. (healthESPActive and "ON" or "OFF")
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                for _, gui in ipairs(head:GetChildren()) do
                    if gui:IsA("BillboardGui") then
                        gui.Enabled = healthESPActive
                    end
                end
            end
        end
    end
end)

local function CreateBillboard(player)
    if player == LocalPlayer then return end -- chỉ cho người khác
    local function addEsp(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        local head = char:FindFirstChild("Head")
        if not head then return end

        local bb = Instance.new("BillboardGui")
        bb.Adornee = head
        bb.Size = UDim2.new(4,0,0.5,0)
        bb.StudsOffset = Vector3.new(0,3,0)
        bb.AlwaysOnTop = true
        bb.Enabled = healthESPActive
        bb.Parent = head

        local bar = Instance.new("Frame", bb)
        bar.Size = UDim2.new(1,0,1,0)
        bar.BackgroundColor3 = Color3.fromRGB(0,255,0)

        hum.HealthChanged:Connect(function(hp)
            bar.Size = UDim2.new(hp/hum.MaxHealth,0,1,0)
            bar.BackgroundColor3 = Color3.fromRGB(255*(1-hp/hum.MaxHealth),255*(hp/hum.MaxHealth),0)
        end)
    end
    player.CharacterAdded:Connect(addEsp)
    if player.Character then addEsp(player.Character) end
end

for _, plr in ipairs(Players:GetPlayers()) do
    CreateBillboard(plr)
end
Players.PlayerAdded:Connect(CreateBillboard)

-- Hiệu ứng trượt menu
local menuVisible = false
IconButton.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    if menuVisible then
        MainFrame.Visible = true
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {
            Position = UDim2.new(0, 10, MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset)
        }):Play()
    else
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3), {
            Position = UDim2.new(0, -230, MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset)
        })
        tween:Play()
        tween.Completed:Connect(function()
            MainFrame.Visible = false
        end)
    end
end)
