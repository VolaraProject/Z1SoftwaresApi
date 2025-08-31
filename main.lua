local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()

local Window = OrionLib:MakeWindow({
    Name = "Z1 • Evoulution Menu!",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "Z1",
    IntroEnabled = true,
    IntroText = "Z1Softwares" -- dieser Parameter wird in der Original-Library ignoriert
})

local Tab = Window:MakeTab({
  Name = "Aimbot",
  Icon = "rbxassetid://4483345998",
  PremiumOnly = false
})

--[[
Name = <string> - The name of the tab.
Icon = <string> - The icon of the tab.
PremiumOnly = <bool> - Makes the tab accessible to Sirus Premium users only.
]]

local Section = Tab:AddSection({
  Name = "Pc/Mac aimbot!"
})

--[[
Name = <string> - The name of the section.
]]

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local lockOnEnabled = false
local currentTarget = nil

-- Dein Toggle
Tab:AddToggle({
  Name = "Auto-Lock Toggle",
  Default = false,
  Callback = function(Value)
    lockOnEnabled = Value
    print("Lock-On system: ", lockOnEnabled and "Aktiviert" or "Deaktiviert")
  end    
})

-- Funktion, um nächsten Gegner zu finden (Beispiel: anderer Spieler in der Nähe)
local function getClosestEnemy()
  local closest = nil
  local shortestDist = math.huge

  for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
      local dist = (plr.Character.HumanoidRootPart.Position - character.HumanoidRootPart.Position).Magnitude
      if dist < shortestDist then
        shortestDist = dist
        closest = plr
      end
    end
  end
  return closest
end

-- Input abfangen
UserInputService.InputBegan:Connect(function(input, gp)
  if gp then return end
  if input.KeyCode == Enum.KeyCode.E and lockOnEnabled then
    if currentTarget then
      -- Lock Off
      print("Lock-On deaktiviert")
      currentTarget = nil
    else
      -- Lock On
      currentTarget = getClosestEnemy()
      if currentTarget then
        print("Anvisiert:", currentTarget.Name)
      end
    end
  end
end)

-- Kamera verfolgen
game:GetService("RunService").RenderStepped:Connect(function()
  if currentTarget and currentTarget.Character and currentTarget.Character:FindFirstChild("HumanoidRootPart") then
    local camera = workspace.CurrentCamera
    camera.CFrame = CFrame.new(camera.CFrame.Position, currentTarget.Character.HumanoidRootPart.Position)
  end
end)



local Section = Tab:AddSection({
  Name = "Android/Ios aimbot!"
})

--[[
Name = <string> - The name of the section.
]]


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local aimbotEnabled = false
local currentTarget = nil
local screenGui -- speichern, damit man’s wieder zerstören kann

-- Funktion um nächsten Gegner zu holen
local function getClosestEnemy()
  local closest = nil
  local shortestDist = math.huge

  for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
      local dist = (plr.Character.HumanoidRootPart.Position - character.HumanoidRootPart.Position).Magnitude
      if dist < shortestDist then
        shortestDist = dist
        closest = plr
      end
    end
  end
  return closest
end

-- Kamera folgt Ziel
RunService.RenderStepped:Connect(function()
  if aimbotEnabled and currentTarget and currentTarget.Character and currentTarget.Character:FindFirstChild("HumanoidRootPart") then
    local camera = workspace.CurrentCamera
    camera.CFrame = CFrame.new(camera.CFrame.Position, currentTarget.Character.HumanoidRootPart.Position)
  end
end)

-- Toggle -> erstellt GUI
Tab:AddToggle({
  Name = "Aimbot GUI",
  Default = false,
  Callback = function(Value)
    if Value then
      -- GUI erstellen
      screenGui = Instance.new("ScreenGui")
      screenGui.Name = "AimbotGUI"
      screenGui.Parent = player:WaitForChild("PlayerGui")

      local frame = Instance.new("Frame")
      frame.Size = UDim2.new(0, 180, 0, 100)
      frame.Position = UDim2.new(0.4, 0, 0.4, 0)
      frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
      frame.Active = true
      frame.Draggable = true
      frame.Parent = screenGui

      local title = Instance.new("TextLabel")
      title.Size = UDim2.new(1, -30, 0, 30)
      title.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
      title.Text = "Aimbot"
      title.TextColor3 = Color3.fromRGB(255, 255, 255)
      title.TextXAlignment = Enum.TextXAlignment.Left
      title.Parent = frame

      -- X Button
      local closeButton = Instance.new("TextButton")
      closeButton.Size = UDim2.new(0, 30, 0, 30)
      closeButton.Position = UDim2.new(1, -30, 0, 0)
      closeButton.Text = "X"
      closeButton.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
      closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
      closeButton.Parent = frame

      closeButton.MouseButton1Click:Connect(function()
        if screenGui then
          screenGui:Destroy()
          screenGui = nil
          aimbotEnabled = false
          currentTarget = nil
        end
      end)

      local button = Instance.new("TextButton")
      button.Size = UDim2.new(1, -20, 0, 40)
      button.Position = UDim2.new(0, 10, 0, 40)
      button.Text = "Aimbot OFF"
      button.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
      button.TextColor3 = Color3.fromRGB(255, 255, 255)
      button.Parent = frame

      button.MouseButton1Click:Connect(function()
        aimbotEnabled = not aimbotEnabled
        if aimbotEnabled then
          currentTarget = getClosestEnemy()
          button.Text = "Aimbot ON"
        else
          currentTarget = nil
          button.Text = "Aimbot OFF"
        end
      end)

    else
      -- GUI wieder entfernen wenn Toggle aus
      if screenGui then
        screenGui:Destroy()
        screenGui = nil
      end
      aimbotEnabled = false
      currentTarget = nil
    end
  end    
})


local Section = Tab:AddSection({
  Name = "Fov Circle!"
})

--[[
Name = <string> - The name of the section.
]]


Tab:AddToggle({
  Name = "FOV Kreis",
  Default = false,
  Callback = function(Value)
    if Value then
      local gui = Instance.new("ScreenGui")
      gui.Name = "FOVCircle"
      gui.Parent = player:WaitForChild("PlayerGui")

      fovCircle = Instance.new("Frame")
      fovCircle.Size = UDim2.new(0, 250, 0, 250) -- Durchmesser
      fovCircle.Position = UDim2.new(0.5, -125, 0.5, -125) -- Mitte Bildschirm
      fovCircle.AnchorPoint = Vector2.new(0,0)
      fovCircle.BackgroundTransparency = 1
      fovCircle.BorderSizePixel = 0
      fovCircle.Parent = gui

      local circle = Instance.new("UICorner")
      circle.CornerRadius = UDim.new(1,0)
      circle.Parent = fovCircle

      -- roter Rand
      local stroke = Instance.new("UIStroke")
      stroke.Thickness = 2
      stroke.Color = Color3.fromRGB(255,0,0)
      stroke.Parent = fovCircle
    else
      if player.PlayerGui:FindFirstChild("FOVCircle") then
        player.PlayerGui.FOVCircle:Destroy()
      end
      fovCircle = nil
    end
  end
})



local Tab = Window:MakeTab({
  Name = "Esp",
  Icon = "rbxassetid://4483345998",
  PremiumOnly = false
})

--[[
Name = <string> - The name of the tab.
Icon = <string> - The icon of the tab.
PremiumOnly = <bool> - Makes the tab accessible to Sirus Premium users only.
]]


local Section = Tab:AddSection({
  Name = "Working on all platforms!"
})

--[[
Name = <string> - The name of the section.
]]


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local espEnabled = false
local espColor = Color3.fromRGB(0, 0, 255) -- default blau
local espObjects = {}

-- Funktion zum Erstellen von ESP für Spieler
local function createESP(player)
  if player == LocalPlayer then return end
  if espObjects[player] then return end

  local billboard = Instance.new("BillboardGui")
  billboard.Name = "ESP_" .. player.Name
  billboard.AlwaysOnTop = true
  billboard.Size = UDim2.new(0, 200, 0, 200)
  billboard.Adornee = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
  billboard.Parent = LocalPlayer:WaitForChild("PlayerGui")

  -- Box
  local frame = Instance.new("Frame")
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  frame.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame.Size = UDim2.new(1, 0, 1, 0)
  frame.BackgroundTransparency = 1
  frame.BorderSizePixel = 0
  frame.Parent = billboard

  local stroke = Instance.new("UIStroke")
  stroke.Color = espColor
  stroke.Thickness = 2
  stroke.Parent = frame

  -- Entfernung Label
  local distanceLabel = Instance.new("TextLabel")
  distanceLabel.AnchorPoint = Vector2.new(0.5, 0)
  distanceLabel.Position = UDim2.new(0.5, 0, 1, 0)
  distanceLabel.Size = UDim2.new(0, 200, 0, 20)
  distanceLabel.BackgroundTransparency = 1
  distanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
  distanceLabel.TextScaled = true
  distanceLabel.Parent = billboard

  espObjects[player] = {billboard = billboard, frame = frame, stroke = stroke, label = distanceLabel}
end

-- Entferne ESP
local function removeESP(player)
  if espObjects[player] then
    espObjects[player].billboard:Destroy()
    espObjects[player] = nil
  end
end

-- Update Loop
RunService.RenderStepped:Connect(function()
  if not espEnabled then return end
  for player, esp in pairs(espObjects) do
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
      local hrp = player.Character.HumanoidRootPart
      local dist = (hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
      esp.billboard.Adornee = hrp
      esp.label.Text = string.format("%s | %.0f studs", player.Name, dist)
      esp.stroke.Color = espColor
    else
      removeESP(player)
    end
  end
end)

-- Spieler joinen
Players.PlayerAdded:Connect(function(plr)
  plr.CharacterAdded:Connect(function()
    if espEnabled then
      task.wait(1) -- warten bis Charakter geladen
      createESP(plr)
    end
  end)
end)

-- Spieler verlassen
Players.PlayerRemoving:Connect(removeESP)

-- Checkbox für ESP
Tab:AddToggle({
  Name = "ESP",
  Default = false,
  Callback = function(Value)
    espEnabled = Value
    if espEnabled then
      for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
          createESP(plr)
        end
      end
    else
      for _, esp in pairs(espObjects) do
        esp.billboard:Destroy()
      end
      espObjects = {}
    end
  end    
})


