local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local Settings = {
    AutoEscapePass = false,
    AutoFollow = false,
    HitboxEnabled = false,
    HitboxSize = 14,
    HitboxRange = 25,
    SpeedEnabled = false,
    SpeedValue = 32,
    ESP = false
}

local GuiParent = (gethui and gethui()) or game:GetService("CoreGui")

if GuiParent:FindFirstChild("TimebombWinterGui") then
    GuiParent:FindFirstChild("TimebombWinterGui"):Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TimebombWinterGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = GuiParent

local ToggleGuiBtn = Instance.new("TextButton")
ToggleGuiBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleGuiBtn.Position = UDim2.new(0.02, 0, 0.2, 0)
ToggleGuiBtn.BackgroundColor3 = Color3.fromRGB(20, 45, 75)
ToggleGuiBtn.Text = "❄️"
ToggleGuiBtn.TextSize = 24
ToggleGuiBtn.Font = Enum.Font.GothamBold
ToggleGuiBtn.TextColor3 = Color3.fromRGB(220, 245, 255)
ToggleGuiBtn.Active = true
ToggleGuiBtn.Draggable = true
ToggleGuiBtn.Parent = ScreenGui

local ToggleBtnCorner = Instance.new("UICorner", ToggleGuiBtn)
ToggleBtnCorner.CornerRadius = UDim.new(1, 0)

local ToggleBtnStroke = Instance.new("UIStroke", ToggleGuiBtn)
ToggleBtnStroke.Color = Color3.fromRGB(130, 215, 255)
ToggleBtnStroke.Thickness = 2
ToggleBtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 275, 0, 392)
MainFrame.Position = UDim2.new(0.08, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 30, 48)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(120, 210, 255)
MainStroke.Thickness = 2

local MainGradient = Instance.new("UIGradient", MainFrame)
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 46, 74)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 22, 36))
})
MainGradient.Rotation = 45

local TitleBar = Instance.new("Frame", MainFrame)
TitleBar.Size = UDim2.new(1, 0, 0, 42)
TitleBar.BackgroundColor3 = Color3.fromRGB(28, 65, 105)
TitleBar.BorderSizePixel = 0

local TitleCorner = Instance.new("UICorner", TitleBar)
TitleCorner.CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(1, -45, 1, 0)
Title.Position = UDim2.new(0, 38, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "❄️ هاك القنبلة - الشتاء V3"
Title.TextColor3 = Color3.fromRGB(230, 248, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Right

local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(0, 8, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 90, 140)
CloseBtn.Text = "–"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18

local CloseCorner = Instance.new("UICorner", CloseBtn)
CloseCorner.CornerRadius = UDim.new(0, 8)

local isOpen = true
local function ToggleUI()
    isOpen = not isOpen
    MainFrame.Visible = isOpen
end

ToggleGuiBtn.MouseButton1Click:Connect(ToggleUI)
CloseBtn.MouseButton1Click:Connect(ToggleUI)

local function CreateToggle(text, yPos, callback)
    local Row = Instance.new("Frame", MainFrame)
    Row.Size = UDim2.new(0.9, 0, 0, 38)
    Row.Position = UDim2.new(0.05, 0, 0, yPos)
    Row.BackgroundColor3 = Color3.fromRGB(24, 46, 72)
    Row.BorderSizePixel = 0

    local RowCorner = Instance.new("UICorner", Row)
    RowCorner.CornerRadius = UDim.new(0, 10)

    local RowStroke = Instance.new("UIStroke", Row)
    RowStroke.Color = Color3.fromRGB(65, 130, 180)
    RowStroke.Thickness = 1

    local Label = Instance.new("TextLabel", Row)
    Label.Size = UDim2.new(0.72, 0, 1, 0)
    Label.Position = UDim2.new(0.24, 0, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(225, 245, 255)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 12.5
    Label.TextXAlignment = Enum.TextXAlignment.Right

    local SwitchBg = Instance.new("TextButton", Row)
    SwitchBg.Size = UDim2.new(0, 44, 0, 22)
    SwitchBg.Position = UDim2.new(0, 10, 0.5, -11)
    SwitchBg.BackgroundColor3 = Color3.fromRGB(45, 70, 95)
    SwitchBg.Text = ""
    SwitchBg.AutoButtonColor = false

    local SwitchCorner = Instance.new("UICorner", SwitchBg)
    SwitchCorner.CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame", SwitchBg)
    Knob.Size = UDim2.new(0, 16, 0, 16)
    Knob.Position = UDim2.new(0, 3, 0.5, -8)
    Knob.BackgroundColor3 = Color3.fromRGB(200, 230, 255)

    local KnobCorner = Instance.new("UICorner", Knob)
    KnobCorner.CornerRadius = UDim.new(1, 0)

    local toggled = false
    SwitchBg.MouseButton1Click:Connect(function()
        toggled = not toggled
        local targetPos = toggled and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        local targetBg = toggled and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(45, 70, 95)
        local targetKnob = toggled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 230, 255)

        TweenService:Create(Knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Position = targetPos, BackgroundColor3 = targetKnob}):Play()
        TweenService:Create(SwitchBg, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {BackgroundColor3 = targetBg}):Play()
        callback(toggled)
    end)
end

local function CreateSpeedControl(yPos)
    local Row = Instance.new("Frame", MainFrame)
    Row.Size = UDim2.new(0.9, 0, 0, 40)
    Row.Position = UDim2.new(0.05, 0, 0, yPos)
    Row.BackgroundColor3 = Color3.fromRGB(20, 40, 65)
    Row.BorderSizePixel = 0

    local RowCorner = Instance.new("UICorner", Row)
    RowCorner.CornerRadius = UDim.new(0, 10)

    local RowStroke = Instance.new("UIStroke", Row)
    RowStroke.Color = Color3.fromRGB(90, 175, 235)
    RowStroke.Thickness = 1

    local MinusBtn = Instance.new("TextButton", Row)
    MinusBtn.Size = UDim2.new(0, 32, 0, 28)
    MinusBtn.Position = UDim2.new(0, 10, 0.5, -14)
    MinusBtn.BackgroundColor3 = Color3.fromRGB(35, 85, 130)
    MinusBtn.Text = "-"
    MinusBtn.TextColor3 = Color3.new(1, 1, 1)
    MinusBtn.Font = Enum.Font.GothamBold
    MinusBtn.TextSize = 18
    Instance.new("UICorner", MinusBtn).CornerRadius = UDim.new(0, 8)

    local SpeedNum = Instance.new("TextLabel", Row)
    SpeedNum.Size = UDim2.new(0, 48, 0, 28)
    SpeedNum.Position = UDim2.new(0, 46, 0.5, -14)
    SpeedNum.BackgroundColor3 = Color3.fromRGB(14, 28, 46)
    SpeedNum.Text = tostring(Settings.SpeedValue)
    SpeedNum.TextColor3 = Color3.fromRGB(100, 220, 255)
    SpeedNum.Font = Enum.Font.GothamBold
    SpeedNum.TextSize = 14
    Instance.new("UICorner", SpeedNum).CornerRadius = UDim.new(0, 8)

    local PlusBtn = Instance.new("TextButton", Row)
    PlusBtn.Size = UDim2.new(0, 32, 0, 28)
    PlusBtn.Position = UDim2.new(0, 98, 0.5, -14)
    PlusBtn.BackgroundColor3 = Color3.fromRGB(35, 85, 130)
    PlusBtn.Text = "+"
    PlusBtn.TextColor3 = Color3.new(1, 1, 1)
    PlusBtn.Font = Enum.Font.GothamBold
    PlusBtn.TextSize = 18
    Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 8)

    local TitleLbl = Instance.new("TextLabel", Row)
    TitleLbl.Size = UDim2.new(0.45, 0, 1, 0)
    TitleLbl.Position = UDim2.new(0.51, 0, 0, 0)
    TitleLbl.BackgroundTransparency = 1
    TitleLbl.Text = "رقم السرعة"
    TitleLbl.TextColor3 = Color3.fromRGB(225, 245, 255)
    TitleLbl.Font = Enum.Font.GothamSemibold
    TitleLbl.TextSize = 12.5
    TitleLbl.TextXAlignment = Enum.TextXAlignment.Right

    MinusBtn.MouseButton1Click:Connect(function()
        Settings.SpeedValue = math.max(16, Settings.SpeedValue - 4)
        SpeedNum.Text = tostring(Settings.SpeedValue)
    end)

    PlusBtn.MouseButton1Click:Connect(function()
        Settings.SpeedValue = math.min(120, Settings.SpeedValue + 4)
        SpeedNum.Text = tostring(Settings.SpeedValue)
    end)
end

local function CreateActionButton(text, yPos, callback)
    local Btn = Instance.new("TextButton", MainFrame)
    Btn.Size = UDim2.new(0.9, 0, 0, 38)
    Btn.Position = UDim2.new(0.05, 0, 0, yPos)
    Btn.BackgroundColor3 = Color3.fromRGB(35, 115, 175)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 13

    local BtnCorner = Instance.new("UICorner", Btn)
    BtnCorner.CornerRadius = UDim.new(0, 10)

    local BtnStroke = Instance.new("UIStroke", Btn)
    BtnStroke.Color = Color3.fromRGB(140, 220, 255)
    BtnStroke.Thickness = 1.2
    BtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    Btn.MouseButton1Click:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(80, 180, 245)}):Play()
        task.wait(0.1)
        TweenService:Create(Btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(35, 115, 175)}):Play()
        callback()
    end)
end

local function HasBomb(character, backpack)
    if not character then return false end
    for _, item in ipairs(character:GetChildren()) do
        if string.find(string.lower(item.Name), "bomb") then
            return true
        end
    end
    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if string.find(string.lower(item.Name), "bomb") then
                return true
            end
        end
    end
    return false
end

local function GetNearestPlayer()
    local nearest, dist = nil, math.huge
    local myChar = LocalPlayer.Character
if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil, math.huge end
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
local hum = plr.Character:FindFirstChild("Humanoid")
if hum and hum.Health > 0 then
local d = (plr.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
if d < dist then
dist = d
nearest = plr
end
end
end
end
return nearest, dist
end
local function GetSafeArenaEscapeSpot(myChar, myHRP, enemyHRP)
local params = RaycastParams.new()
params.FilterDescendantsInstances = {myChar}
params.FilterType = Enum.RaycastFilterType.Exclude
local bestPos = nil
local maxEnemyDist = -1
for angle = 0, 345, 15 do
local rad = math.rad(angle)
local dir = Vector3.new(math.cos(rad), 0, math.sin(rad))
for step = 30, 14, -4 do
local wallCheck = workspace:Raycast(myHRP.Position, dir * (step + 3), params)
if not wallCheck then
local testPos = myHRP.Position + (dir * step)
local floorCheck = workspace:Raycast(testPos + Vector3.new(0, 6, 0), Vector3.new(0, -16, 0), params)
if floorCheck and floorCheck.Instance and floorCheck.Instance.CanCollide then
local safeSpot = floorCheck.Position + Vector3.new(0, 3.2, 0)
local dEnemy = (safeSpot - enemyHRP.Position).Magnitude
if dEnemy > maxEnemyDist then
maxEnemyDist = dEnemy
bestPos = safeSpot
end
break
end
end
end
end
return bestPos
end
local lastEscapeTime = 0
CreateToggle("هروب (انتقال) + تمرير تلقائي", 52, function(state)
Settings.AutoEscapePass = state
end)
CreateToggle("ملاحقة ذكية (تفادي الحواجز)", 98, function(state)
Settings.AutoFollow = state
end)
CreateToggle("توسيع الهيت بوكس الذكي", 144, function(state)
Settings.HitboxEnabled = state
end)
CreateToggle("تفعيل السرعة", 190, function(state)
Settings.SpeedEnabled = state
end)
CreateSpeedControl(236)
CreateToggle("كشف اللاعبين والقنبلة (ESP)", 284, function(state)
Settings.ESP = state
end)
CreateActionButton("❄️ انتقال فوري خلف أقرب خصم", 336, function()
local target = GetNearestPlayer()
local myChar = LocalPlayer.Character
if target and target.Character and myChar and myChar:FindFirstChild("HumanoidRootPart") then
local targetHRP = target.Character.HumanoidRootPart
myChar.HumanoidRootPart.CFrame = targetHRP.CFrame * CFrame.new(0, 0, 2)
end
end)
RunService.Heartbeat:Connect(function(dt)
local myChar = LocalPlayer.Character
local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
local myHum = myChar and myChar:FindFirstChild("Humanoid")
local iHaveBomb = HasBomb(myChar, LocalPlayer.Backpack)
if myHum and myHRP then
if Settings.SpeedEnabled then
myHum.WalkSpeed = Settings.SpeedValue
if myHum.MoveDirection.Magnitude > 0 then
local extraSpeed = math.max(0, Settings.SpeedValue - 16)
myHRP.CFrame = myHRP.CFrame + (myHum.MoveDirection * extraSpeed * dt)
end
else
myHum.WalkSpeed = 16
end
end
if Settings.AutoEscapePass and myHRP and myHum then
local target, dist = GetNearestPlayer()
if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
local targetHRP = target.Character.HumanoidRootPart
if iHaveBomb then
myHRP.CFrame = targetHRP.CFrame * CFrame.new(0, 0, 1.2)
else
local enemyHasBomb = HasBomb(target.Character, target:FindFirstChild("Backpack"))
if enemyHasBomb and dist < 22 and (tick() - lastEscapeTime) > 0.35 then
local safePos = GetSafeArenaEscapeSpot(myChar, myHRP, targetHRP)
if safePos then
lastEscapeTime = tick()
myHRP.CFrame = CFrame.new(safePos, Vector3.new(targetHRP.Position.X, safePos.Y, targetHRP.Position.Z))
end
end
end
end
end
if Settings.AutoFollow and iHaveBomb and myHRP and myHum then
local target = GetNearestPlayer()
if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
local targetPos = target.Character.HumanoidRootPart.Position
local flatDir = Vector3.new(targetPos.X - myHRP.Position.X, 0, targetPos.Z - myHRP.Position.Z)
if flatDir.Magnitude > 0.5 then
local moveDir = flatDir.Unit
local rayParams = RaycastParams.new()
rayParams.FilterDescendantsInstances = {myChar, target.Character}
rayParams.FilterType = Enum.RaycastFilterType.Exclude
local lowObstacle = workspace:Raycast(myHRP.Position - Vector3.new(0, 1.5, 0), moveDir * 4.5, rayParams)
local highWall = workspace:Raycast(myHRP.Position + Vector3.new(0, 2.5, 0), moveDir * 4.5, rayParams)
if lowObstacle and not highWall then
myHum.Jump = true
myHum:MoveTo(targetPos)
elseif lowObstacle and highWall then
local sideDir = Vector3.new(-moveDir.Z, 0, moveDir.X)
myHum:MoveTo(myHRP.Position + (sideDir * 8))
else
myHum:MoveTo(targetPos)
end
end
end
end
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
local hrp = plr.Character.HumanoidRootPart
local distance = myHRP and (hrp.Position - myHRP.Position).Magnitude or math.huge
if Settings.HitboxEnabled and distance <= Settings.HitboxRange then
hrp.Size = Vector3.new(Settings.HitboxSize, Settings.HitboxSize, Settings.HitboxSize)
hrp.Transparency = 0.7
hrp.CanCollide = false
else
hrp.Size = Vector3.new(2, 2, 1)
hrp.Transparency = 1
end
local hl = plr.Character:FindFirstChild("BombESP")
if Settings.ESP then
if not hl then
hl = Instance.new("Highlight", plr.Character)
hl.Name = "BombESP"
end
local targetHasBomb = HasBomb(plr.Character, nil)
hl.FillColor = targetHasBomb and Color3.fromRGB(255, 60, 80) or Color3.fromRGB(80, 210, 255)
elseif hl then
hl:Destroy()
end
end
end
end)
