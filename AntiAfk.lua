-- Ultra Anti-AFK for Roblox Mobile
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

-- GUI
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")
local Status = Instance.new("TextLabel")

ScreenGui.Name = "AntiAFKGui"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

Frame.Name = "MainFrame"
Frame.Size = UDim2.new(0, 200, 0, 120)
Frame.Position = UDim2.new(0.5, -100, 0.1, 0)
Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Frame.BorderSizePixel = 2
Frame.BorderColor3 = Color3.fromRGB(255, 0, 0)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Text = "Anti AFK"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = Frame

ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0.6, 0, 0, 40)
ToggleButton.Position = UDim2.new(0.2, 0, 0.4, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Text = "OFF"
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 14
ToggleButton.Parent = Frame

Status.Name = "Status"
Status.Size = UDim2.new(1, 0, 0, 20)
Status.Position = UDim2.new(0, 0, 0.8, 0)
Status.BackgroundTransparency = 1
Status.TextColor3 = Color3.fromRGB(255, 255, 255)
Status.Text = "Status: Disabled"
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.Parent = Frame

-- Anti-AFK System
local AntiAFKEnabled = false
local Connection
local LastAction = tick()

local function AdvancedAntiAFK()
    if AntiAFKEnabled and Player.Character then
        local currentTime = tick()
        
        if currentTime - LastAction > 30 then
            LastAction = currentTime
            
            local action = math.random(1, 6)
            
            if action == 1 then
                VirtualInputManager:SendMouseMoveEvent(math.random(10, 100), math.random(10, 100), game:GetService("Workspace"))
            elseif action == 2 then
                local keys = {Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D}
                local key = keys[math.random(1, 4)]
                VirtualInputManager:SendKeyEvent(true, key, false, game)
                wait(0.2)
                VirtualInputManager:SendKeyEvent(false, key, false, game)
            elseif action == 3 then
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                wait(0.1)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
            elseif action == 4 then
                local Camera = workspace.CurrentCamera
                if Camera then
                    Camera.CFrame = Camera.CFrame * CFrame.Angles(0, math.rad(math.random(-10, 10)), 0)
                end
            elseif action == 5 then
                local Camera = workspace.CurrentCamera
                if Camera then
                    Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(math.random(-5, 5)), 0, 0)
                end
            elseif action == 6 then
                VirtualInputManager:SendMouseMoveEvent(math.random(50, 200), math.random(50, 200), game:GetService("Workspace"))
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
                wait(0.15)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
            end
            
            VirtualInputManager:SendMouseMoveEvent(1, 1, game:GetService("Workspace"))
        end
    end
end

local function ToggleAntiAFK()
    AntiAFKEnabled = not AntiAFKEnabled
    
    if AntiAFKEnabled then
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        ToggleButton.Text = "ON"
        Status.Text = "Status: Enabled"
        Connection = RunService.Heartbeat:Connect(AdvancedAntiAFK)
        print("✅ Anti-AFK включен!")
    else
        ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        ToggleButton.Text = "OFF"
        Status.Text = "Status: Disabled"
        if Connection then
            Connection:Disconnect()
            Connection = nil
        end
        print("❌ Anti-AFK выключен")
    end
end

ToggleButton.MouseButton1Click:Connect(ToggleAntiAFK)

-- Mobile Optimization
if game:GetService("UserInputService").TouchEnabled then
    ToggleButton.Size = UDim2.new(0.7, 0, 0, 50)
    Frame.Size = UDim2.new(0, 220, 0, 140)
    Frame.Position = UDim2.new(0.5, -110, 0.1, 0)
    ToggleButton.TextSize = 16
end

-- Auto cleanup
Player:GetPropertyChangedSignal("Parent"):Connect(function()
    if not Player.Parent then
        if Connection then
            Connection:Disconnect()
        end
        ScreenGui:Destroy()
    end
end)

print("🚀 Anti-AFK загружен! Нажми ON для включения")
