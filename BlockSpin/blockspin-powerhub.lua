-- Block Spin Power Hub v1
-- Features: AutoFarm, ESP, Aimbot, AutoRespawn
-- Made by ChatGPT

-- // Variables
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

local AutoFarm = false
local ESPEnabled = false
local AimbotEnabled = false

-- // GUI Setup
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 220, 0, 180)
Frame.Position = UDim2.new(0.05, 0, 0.25, 0)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Frame.Active = true
Frame.Draggable = true
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", Frame)
title.Text = "Block Spin Power Hub"
title.Size = UDim2.new(1, 0, 0, 25)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextScaled = true

-- Buttons
local function makeBtn(text, yPos)
    local btn = Instance.new("TextButton", Frame)
    btn.Text = text
    btn.Size = UDim2.new(1, -20, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextScaled = true
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local farmBtn = makeBtn("AutoFarm: OFF", 40)
local espBtn = makeBtn("ESP: OFF", 80)
local aimBtn = makeBtn("Aimbot: OFF", 120)

-- // ESP Function
function highlight(obj)
    if obj and not obj:FindFirstChild("Highlight") then
        local esp = Instance.new("Highlight")
        esp.FillColor = Color3.fromRGB(0, 255, 0)
        esp.OutlineColor = Color3.fromRGB(255, 255, 255)
        esp.FillTransparency = 0.5
        esp.OutlineTransparency = 0
        esp.Adornee = obj
        esp.Parent = obj
    end
end

-- // AutoFarm Loop
task.spawn(function()
    while task.wait(1) do
        if AutoFarm then
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("TouchTransmitter") and obj.Parent.Name == "Cash" then
                    local cash = obj.Parent

                    if ESPEnabled then
                        highlight(cash)
                    end

                    hrp.CFrame = cash.CFrame + Vector3.new(0, 3, 0)
                    task.wait(0.2)

                    firetouchinterest(hrp, cash, 0)
                    task.wait(0.05)
                    firetouchinterest(hrp, cash, 1)
                end
            end
        end
    end
end)

-- // Aimbot
local camera = game.Workspace.CurrentCamera
task.spawn(function()
    while task.wait() do
        if AimbotEnabled then
            local closest = nil
            local dist = math.huge
            for _, plr in pairs(game.Players:GetPlayers()) do
                if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local pos = camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position)
                    local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(mouse.X, mouse.Y)).magnitude
                    if mag < dist then
                        dist = mag
                        closest = plr
                    end
                end
            end
            if closest and closest.Character:FindFirstChild("HumanoidRootPart") then
                camera.CFrame = CFrame.new(camera.CFrame.Position, closest.Character.HumanoidRootPart.Position)
            end
        end
    end
end)

-- // Auto Respawn
player.CharacterAdded:Connect(function(newChar)
    char = newChar
    hrp = newChar:WaitForChild("HumanoidRootPart")
    print("✅ Respawned and script reloaded")
end)

-- // Button Actions
farmBtn.MouseButton1Click:Connect(function()
    AutoFarm = not AutoFarm
    farmBtn.Text = "AutoFarm: " .. (AutoFarm and "ON" or "OFF")
    farmBtn.BackgroundColor3 = AutoFarm and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(50, 50, 50)
end)

espBtn.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled
    espBtn.Text = "ESP: " .. (ESPEnabled and "ON" or "OFF")
    espBtn.BackgroundColor3 = ESPEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(50, 50, 50)
end)

aimBtn.MouseButton1Click:Connect(function()
    AimbotEnabled = not AimbotEnabled
    aimBtn.Text = "Aimbot: " .. (AimbotEnabled and "ON" or "OFF")
    aimBtn.BackgroundColor3 = AimbotEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(50, 50, 50)
end)

print("✅ Block Spin Power Hub Loaded!")
