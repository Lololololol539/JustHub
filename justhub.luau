--[[
    JustHub v3 - Absurd Edition
]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "JustHub",
    LoadingTitle = "JustHub",
    LoadingSubtitle = "Absurd Mode",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "JustHub",
        FileName = "Config"
    },
    KeySystem = false
})

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local localPlayer = Players.LocalPlayer
local camera = workspace.CurrentCamera
local mouse = localPlayer:GetMouse()

-- Settings
local Settings = {
    Aimbot = false,
    AimbotFOV = 120,
    AimbotSmooth = 0.2,
    SilentAim = false,
    SilentFOV = 150,
    TriggerBot = false,
    TriggerDelay = 0.04,
    HitboxExpander = false,
    HitboxSize = 10,

    ESP = false,
    BoxESP = false,
    Tracers = false,
    WallHack = false,

    Flight = false,
    FlySpeed = 60,
    SpeedHack = false,
    WalkSpeed = 16,
    SpinHack = false,
    SpinSpeed = 20,

    TPClick = false,
    FPSBoost = false,
}

-- Tabs
local CombatTab = Window:CreateTab("Violence Department", 4483362458)
local VisualsTab = Window:CreateTab("Eye of Sauron", 4483362458)
local MovementTab = Window:CreateTab("Physics Denial", 4483362458)
local MiscTab = Window:CreateTab("Chaos Settings", 4483362458)

--==================== COMBAT ====================--
CombatTab:CreateToggle({
    Name = "Laser Eyes of Eternal Suffering",
    CurrentValue = false,
    Flag = "Aimbot",
    Callback = function(Value) Settings.Aimbot = Value end
})

CombatTab:CreateSlider({
    Name = "How Angry The Laser Is",
    Range = {50, 400},
    Increment = 5,
    CurrentValue = 120,
    Flag = "AimbotFOV",
    Callback = function(Value) Settings.AimbotFOV = Value end
})

CombatTab:CreateSlider({
    Name = "Smoothness of Pure Hatred",
    Range = {0.05, 1},
    Increment = 0.05,
    CurrentValue = 0.2,
    Flag = "AimbotSmooth",
    Callback = function(Value) Settings.AimbotSmooth = Value end
})

CombatTab:CreateToggle({
    Name = "Invisible Death Whisper",
    CurrentValue = false,
    Flag = "SilentAim",
    Callback = function(Value) Settings.SilentAim = Value end
})

CombatTab:CreateSlider({
    Name = "Whisper Range",
    Range = {50, 400},
    Increment = 5,
    CurrentValue = 150,
    Flag = "SilentFOV",
    Callback = function(Value) Settings.SilentFOV = Value end
})

CombatTab:CreateToggle({
    Name = "Auto Click of Doom",
    CurrentValue = false,
    Flag = "TriggerBot",
    Callback = function(Value) Settings.TriggerBot = Value end
})

CombatTab:CreateSlider({
    Name = "How Fast You Click Like a Maniac",
    Range = {0.01, 0.2},
    Increment = 0.01,
    CurrentValue = 0.04,
    Flag = "TriggerDelay",
    Callback = function(Value) Settings.TriggerDelay = Value end
})

CombatTab:CreateToggle({
    Name = "Big Chungus Hitbox",
    CurrentValue = false,
    Flag = "HitboxExpander",
    Callback = function(Value) Settings.HitboxExpander = Value end
})

CombatTab:CreateSlider({
    Name = "Chungus Size",
    Range = {2, 30},
    Increment = 1,
    CurrentValue = 10,
    Flag = "HitboxSize",
    Callback = function(Value) Settings.HitboxSize = Value end
})

--==================== VISUALS ====================--
VisualsTab:CreateToggle({
    Name = "Name Tags of the Gods",
    CurrentValue = false,
    Flag = "ESP",
    Callback = function(Value) Settings.ESP = Value end
})

VisualsTab:CreateToggle({
    Name = "Minecraft Hitbox Overlay",
    CurrentValue = false,
    Flag = "BoxESP",
    Callback = function(Value) Settings.BoxESP = Value end
})

VisualsTab:CreateToggle({
    Name = "Spaghetti Lines to Enemies",
    CurrentValue = false,
    Flag = "Tracers",
    Callback = function(Value) Settings.Tracers = Value end
})

VisualsTab:CreateToggle({
    Name = "X-Ray Specs (Illegal)",
    CurrentValue = false,
    Flag = "WallHack",
    Callback = function(Value) Settings.WallHack = Value end
})

--==================== MOVEMENT ====================--

local bodyVelocity, bodyGyro
local flyConnection

local function startFly()
    local char = localPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    hum.PlatformStand = true

    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVelocity.Velocity = Vector3.zero
    bodyVelocity.Parent = root

    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bodyGyro.P = 3000
    bodyGyro.D = 500
    bodyGyro.Parent = root

    flyConnection = RunService.RenderStepped:Connect(function()
        if not Settings.Flight or not bodyVelocity or not bodyGyro then return end
        local camCF = camera.CFrame
        local move = Vector3.zero

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + camCF.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - camCF.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - camCF.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + camCF.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move = move - Vector3.new(0, 1, 0) end

        if move.Magnitude > 0 then
            bodyVelocity.Velocity = move.Unit * Settings.FlySpeed
        else
            bodyVelocity.Velocity = Vector3.zero
        end

        bodyGyro.CFrame = camCF
    end)
end

local function stopFly()
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end
    if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
    if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end

    local char = localPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
end

MovementTab:CreateToggle({
    Name = "Anti-Gravity Chicken Mode",
    CurrentValue = false,
    Flag = "Flight",
    Callback = function(Value)
        Settings.Flight = Value
        if Value then
            startFly()
        else
            stopFly()
        end
    end
})

MovementTab:CreateInput({
    Name = "Chicken Flight Power",
    PlaceholderText = "60",
    CurrentValue = "60",
    Flag = "FlySpeed",
    Callback = function(Text)
        local num = tonumber(Text)
        if num then
            Settings.FlySpeed = num
        end
    end
})

MovementTab:CreateToggle({
    Name = "Sonic the Hedgehog Injection",
    CurrentValue = false,
    Flag = "SpeedHack",
    Callback = function(Value)
        Settings.SpeedHack = Value
        local char = localPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = Value and Settings.WalkSpeed or 16
            end
        end
    end
})

MovementTab:CreateInput({
    Name = "How Fast Is Sonic Today",
    PlaceholderText = "16",
    CurrentValue = "16",
    Flag = "WalkSpeed",
    Callback = function(Text)
        local num = tonumber(Text)
        if num then
            Settings.WalkSpeed = num
            if Settings.SpeedHack then
                local char = localPlayer.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then hum.WalkSpeed = num end
                end
            end
        end
    end
})

local spinConnection
MovementTab:CreateToggle({
    Name = "Human Beyblade",
    CurrentValue = false,
    Flag = "SpinHack",
    Callback = function(Value)
        Settings.SpinHack = Value
        if Value then
            spinConnection = RunService.RenderStepped:Connect(function()
                if not Settings.SpinHack then return end
                local root = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(Settings.SpinSpeed), 0)
                end
            end)
        else
            if spinConnection then
                spinConnection:Disconnect()
                spinConnection = nil
            end
        end
    end
})

MovementTab:CreateInput({
    Name = "Beyblade RPM",
    PlaceholderText = "20",
    CurrentValue = "20",
    Flag = "SpinSpeed",
    Callback = function(Text)
        local num = tonumber(Text)
        if num then
            Settings.SpinSpeed = num
        end
    end
})

MovementTab:CreateToggle({
    Name = "Click = Teleport (God Mode)",
    CurrentValue = false,
    Flag = "TPClick",
    Callback = function(Value) Settings.TPClick = Value end
})

-- Keep character speed after respawn
localPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    local hum = char:WaitForChild("Humanoid")
    if Settings.SpeedHack then
        hum.WalkSpeed = Settings.WalkSpeed
    end
    if Settings.Flight then
        stopFly()
        task.wait(0.3)
        startFly()
    end
end)

--==================== MISC ====================--
MiscTab:CreateToggle({
    Name = "Potato Mode (FPS Go Brr)",
    CurrentValue = false,
    Flag = "FPSBoost",
    Callback = function(Value)
        Settings.FPSBoost = Value
        if Value then
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            settings().Rendering.QualityLevel = 1
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and v.Material ~= Enum.Material.ForceField then
                    v.Material = Enum.Material.SmoothPlastic
                    v.Reflectance = 0
                elseif v:IsA("Decal") or v:IsA("Texture") then
                    v.Transparency = 1
                end
            end
        end
    end
})

MiscTab:CreateButton({
    Name = "Yeet Me To Another Server",
    Callback = function()
        local placeId = game.PlaceId
        local success, data = pcall(function()
            return HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"))
        end)
        if success and data and data.data then
            for _, server in pairs(data.data) do
                if server.playing < server.maxPlayers and server.id ~= game.JobId then
                    TeleportService:TeleportToPlaceInstance(placeId, server.id)
                    break
                end
            end
        end
    end
})

MiscTab:CreateButton({
    Name = "Rejoin Because I Hate Myself",
    Callback = function()
        TeleportService:Teleport(game.PlaceId, localPlayer)
    end
})

MiscTab:CreateButton({
    Name = "Spy On The Game's Secrets",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))()
    end
})

--==================== LOGIC ====================--

RunService.RenderStepped:Connect(function()
    if not (Settings.Aimbot or Settings.TriggerBot) then return end
    
    local closest, shortest = nil, Settings.AimbotFOV
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= localPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local pos, onScreen = camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position)
                if onScreen then
                    local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(mouse.X, mouse.Y)).Magnitude
                    if dist < shortest then
                        shortest = dist
                        closest = plr
                    end
                end
            end
        end
    end
    
    if closest and closest.Character and closest.Character:FindFirstChild("HumanoidRootPart") then
        local target = closest.Character.HumanoidRootPart.Position
        
        if Settings.Aimbot then
            camera.CFrame = camera.CFrame:Lerp(CFrame.new(camera.CFrame.Position, target), Settings.AimbotSmooth)
        end
        
        if Settings.TriggerBot then
            mouse1press()
            task.wait(Settings.TriggerDelay)
            mouse1release()
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if not Settings.HitboxExpander then return end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= localPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local part = plr.Character.HumanoidRootPart
            part.Size = Vector3.new(Settings.HitboxSize, Settings.HitboxSize, Settings.HitboxSize)
            part.Transparency = 0.6
            part.CanCollide = false
            part.Color = Color3.fromRGB(255, 0, 0)
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if Settings.TPClick and input.UserInputType == Enum.UserInputType.MouseButton1 then
        local root = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end
end)

local espFolder = Instance.new("Folder")
espFolder.Name = "JustHub_ESP"
espFolder.Parent = CoreGui

RunService.RenderStepped:Connect(function()
    espFolder:ClearAllChildren()
    if not (Settings.ESP or Settings.BoxESP) then return end
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= localPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local root = plr.Character.HumanoidRootPart
                
                if Settings.ESP then
                    local bill = Instance.new("BillboardGui")
                    bill.Size = UDim2.new(0, 200, 0, 40)
                    bill.AlwaysOnTop = true
                    bill.StudsOffset = Vector3.new(0, 3.5, 0)
                    bill.Adornee = root
                    bill.Parent = espFolder
                    
                    local label = Instance.new("TextLabel", bill)
                    label.Size = UDim2.new(1, 0, 1, 0)
                    label.BackgroundTransparency = 1
                    label.Text = plr.Name
                    label.TextColor3 = Color3.fromRGB(255, 255, 255)
                    label.TextStrokeTransparency = 0.4
                    label.Font = Enum.Font.GothamBold
                    label.TextSize = 14
                end
                
                if Settings.BoxESP then
                    local box = Instance.new("BoxHandleAdornment")
                    box.Size = Vector3.new(4, 6, 2)
                    box.Adornee = root
                    box.AlwaysOnTop = true
                    box.ZIndex = 5
                    box.Transparency = 0.35
                    box.Color3 = Color3.fromRGB(0, 255, 128)
                    box.Parent = espFolder
                end
            end
        end
    end
end)

Rayfield:Notify({
    Title = "JustHub",
    Content = "Absurd Mode Activated",
    Duration = 4,
    Image = 4483362458
})

print("[JustHub] Absurd Edition Loaded")
