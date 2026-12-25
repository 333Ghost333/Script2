-- BODYCAM: ESP / Chams / Aim Assist
-- Install as a LocalScript in StarterPlayer > StarterPlayerScripts.
-- Designed for your own Roblox experience (not an executor script).
-- Aim assist only rotates the local camera; your weapon/server should validate hits.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

--// Configuration
local CONFIG = {
    ESPEnabled = true,
    ChamsEnabled = true,
    ShowNames = true,
    AutoLifeColor = true,
    AliveColor = Color3.fromRGB(229, 57, 53),
    DeadColor = Color3.fromRGB(20, 20, 20),
    CustomColor = Color3.fromRGB(229, 57, 53),

    AimEnabled = false,
    AimSpeed = 65, -- 1..100; higher = faster
    AimFOV = 180,  -- screen pixels from screen centre
    AimKey = Enum.KeyCode.Q,
    AimHeadOnly = true,
}

local tracked = {} -- [Character] = {highlight, billboard, nameLabel, player}
local connections = {}
local aimTarget = nil
local aimScanClock = 0
local gui

local function isAlive(character)
    if not character then return false end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then return humanoid.Health > 0 end

    local health = character:GetAttribute("Health")
    if typeof(health) == "number" then return health > 0 end
    return true
end

local function isEnemy(player)
    if not player or player == LocalPlayer then return false end
    if LocalPlayer.Team ~= nil and player.Team ~= nil then
        return LocalPlayer.Team ~= player.Team
    end
    if LocalPlayer.Team == nil and player.Team == nil
        and LocalPlayer.TeamColor ~= nil and player.TeamColor == LocalPlayer.TeamColor then
        return false
    end
    return true
end

local function currentVisualColor(character)
    if CONFIG.AutoLifeColor then
        return isAlive(character) and CONFIG.AliveColor or CONFIG.DeadColor
    end
    return CONFIG.CustomColor
end

local function updateCharacterVisual(character)
    local data = tracked[character]
    if not data then return end

    local visible = CONFIG.ESPEnabled and character.Parent ~= nil
    local color = currentVisualColor(character)

    data.highlight.Enabled = visible and CONFIG.ChamsEnabled
    data.highlight.FillColor = color
    data.highlight.OutlineColor = color:Lerp(Color3.new(1, 1, 1), 0.35)
    data.billboard.Enabled = visible and CONFIG.ShowNames

    local player = data.player
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local stateText = isAlive(character) and "ALIVE" or "DEAD"
    if humanoid and humanoid:GetAttribute("Downed") == true then
        stateText = "DOWNED"
    elseif character:GetAttribute("Downed") == true
        or character:GetAttribute("IsDowned") == true then
        stateText = "DOWNED"
    end

    data.nameLabel.Text = (player and player.DisplayName or character.Name) .. "  [" .. stateText .. "]"
    data.nameLabel.TextColor3 = color
end

local function removeCharacter(character)
    local data = tracked[character]
    if not data then return end
    if data.highlight then data.highlight:Destroy() end
    if data.billboard then data.billboard:Destroy() end
    tracked[character] = nil
    if aimTarget and aimTarget:IsDescendantOf(character) then
        aimTarget = nil
    end
end

local function trackCharacter(player, character)
    if not character or tracked[character] then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "BODYCAM_ESP_Highlight"
    highlight.Adornee = character
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillTransparency = 0.45
    highlight.OutlineTransparency = 0
    highlight.Parent = character

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "BODYCAM_ESP_Label"
    billboard.Adornee = character:FindFirstChild("Head")
        or character:FindFirstChild("HumanoidRootPart")
    billboard.Size = UDim2.fromOffset(190, 28)
    billboard.StudsOffset = Vector3.new(0, 2.8, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = false
    billboard.Parent = PlayerGui

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.fromScale(1, 1)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.TextStrokeTransparency = 0.25
    label.Text = player.DisplayName
    label.Parent = billboard

    tracked[character] = {
        player = player,
        highlight = highlight,
        billboard = billboard,
        nameLabel = label,
    }

    character.AncestryChanged:Connect(function(_, parent)
        if parent == nil then removeCharacter(character) end
    end)

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.HealthChanged:Connect(function()
            updateCharacterVisual(character)
        end)
        humanoid.Died:Connect(function()
            updateCharacterVisual(character)
        end)
    end
    character:GetAttributeChangedSignal("Health"):Connect(function()
        updateCharacterVisual(character)
    end)
    character:GetAttributeChangedSignal("Downed"):Connect(function()
        updateCharacterVisual(character)
    end)
    character:GetAttributeChangedSignal("IsDowned"):Connect(function()
        updateCharacterVisual(character)
    end)

    updateCharacterVisual(character)
end

local function bindPlayer(player)
    if player.Character then trackCharacter(player, player.Character) end
    connections[player] = player.CharacterAdded:Connect(function(character)
        trackCharacter(player, character)
    end)
    player:GetPropertyChangedSignal("Team"):Connect(function()
        -- Team changes affect target eligibility, not ESP visibility.
        aimTarget = nil
    end)
end

for _, player in ipairs(Players:GetPlayers()) do
    bindPlayer(player)
end
Players.PlayerAdded:Connect(bindPlayer)
Players.PlayerRemoving:Connect(function(player)
    if connections[player] then
        connections[player]:Disconnect()
        connections[player] = nil
    end
    for character, data in pairs(tracked) do
        if data.player == player then removeCharacter(character) end
    end
end)

--// Small native settings panel
gui = Instance.new("ScreenGui")
gui.Name = "BODYCAM_ClientSettings"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.Parent = PlayerGui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(300, 470)
panel.Position = UDim2.new(0, 18, 0.5, -235)
panel.BackgroundColor3 = Color3.fromRGB(19, 21, 25)
panel.BorderSizePixel = 0
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(75, 80, 90)
stroke.Transparency = 0.25
stroke.Parent = panel

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 8)
title.Size = UDim2.new(1, -28, 0, 30)
title.Font = Enum.Font.GothamBold
title.Text = "BODYCAM  |  CLIENT"
title.TextColor3 = Color3.fromRGB(240, 240, 245)
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = panel

local content = Instance.new("Frame")
content.BackgroundTransparency = 1
content.Position = UDim2.fromOffset(12, 44)
content.Size = UDim2.new(1, -24, 1, -56)
content.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = content

local function makeButton(text, callback, height)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, height or 30)
    button.BackgroundColor3 = Color3.fromRGB(37, 41, 49)
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 12
    button.TextColor3 = Color3.fromRGB(235, 237, 242)
    button.Text = text
    button.Parent = content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)
    button.MouseButton1Click:Connect(callback)
    return button
end

local function refreshButtons()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("TextButton") and child:GetAttribute("ConfigKey") then
            local key = child:GetAttribute("ConfigKey")
            child.Text = key .. ": " .. (CONFIG[key] and "ON" or "OFF")
        end
    end
end

local espButton = makeButton("ESP: ON", function()
    CONFIG.ESPEnabled = not CONFIG.ESPEnabled
    refreshButtons()
    for character in pairs(tracked) do updateCharacterVisual(character) end
end)
espButton:SetAttribute("ConfigKey", "ESPEnabled")

local chamsButton = makeButton("Chams / Highlight: ON", function()
    CONFIG.ChamsEnabled = not CONFIG.ChamsEnabled
    chamsButton.Text = "Chams / Highlight: " .. (CONFIG.ChamsEnabled and "ON" or "OFF")
    for character in pairs(tracked) do updateCharacterVisual(character) end
end)

local namesButton = makeButton("Names: ON", function()
    CONFIG.ShowNames = not CONFIG.ShowNames
    namesButton.Text = "Names: " .. (CONFIG.ShowNames and "ON" or "OFF")
    for character in pairs(tracked) do updateCharacterVisual(character) end
end)

local autoColorButton = makeButton("Auto life colors: ON", function()
    CONFIG.AutoLifeColor = not CONFIG.AutoLifeColor
    autoColorButton.Text = "Auto life colors: " .. (CONFIG.AutoLifeColor and "ON" or "OFF")
    for character in pairs(tracked) do updateCharacterVisual(character) end
end)

local palette
local paletteToggle = makeButton("●  Chams color / open palette", function()
    paletteToggle:SetAttribute("Open", not paletteToggle:GetAttribute("Open"))
    palette.Visible = paletteToggle:GetAttribute("Open")
end)

palette = Instance.new("Frame")
palette.Name = "ColorPalette"
palette.Size = UDim2.new(1, 0, 0, 92)
palette.BackgroundColor3 = Color3.fromRGB(28, 31, 37)
palette.BorderSizePixel = 0
palette.Visible = false
palette.Parent = content
Instance.new("UICorner", palette).CornerRadius = UDim.new(0, 6)

local paletteTitle = Instance.new("TextLabel")
paletteTitle.BackgroundTransparency = 1
paletteTitle.Position = UDim2.fromOffset(8, 3)
paletteTitle.Size = UDim2.new(1, -16, 0, 20)
paletteTitle.Font = Enum.Font.Gotham
paletteTitle.Text = "RGB values (0–255)"
paletteTitle.TextColor3 = Color3.fromRGB(220, 222, 228)
paletteTitle.TextSize = 11
paletteTitle.TextXAlignment = Enum.TextXAlignment.Left
paletteTitle.Parent = palette

local rgbBoxes = {}
for index, channel in ipairs({"R", "G", "B"}) do
    local box = Instance.new("TextBox")
    box.Size = UDim2.fromOffset(52, 25)
    box.Position = UDim2.fromOffset(8 + (index - 1) * 59, 29)
    box.BackgroundColor3 = Color3.fromRGB(43, 47, 55)
    box.BorderSizePixel = 0
    box.Font = Enum.Font.Gotham
    box.TextSize = 12
    box.TextColor3 = Color3.new(1, 1, 1)
    box.PlaceholderText = channel
    box.Text = tostring(math.floor(CONFIG.CustomColor[channel] * 255 + 0.5))
    box.ClearTextOnFocus = false
    box.Parent = palette
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
    rgbBoxes[index] = box
end

local applyColor = Instance.new("TextButton")
applyColor.Size = UDim2.fromOffset(92, 25)
applyColor.Position = UDim2.fromOffset(190, 29)
applyColor.BackgroundColor3 = Color3.fromRGB(65, 90, 130)
applyColor.BorderSizePixel = 0
applyColor.Font = Enum.Font.GothamBold
applyColor.Text = "Apply"
applyColor.TextSize = 11
applyColor.TextColor3 = Color3.new(1, 1, 1)
applyColor.Parent = palette
Instance.new("UICorner", applyColor).CornerRadius = UDim.new(0, 4)
applyColor.MouseButton1Click:Connect(function()
    local values = {}
    for i, box in ipairs(rgbBoxes) do
        local number = tonumber(box.Text)
        if not number then return end
        values[i] = math.clamp(math.floor(number), 0, 255)
    end
    CONFIG.CustomColor = Color3.fromRGB(values[1], values[2], values[3])
    CONFIG.AutoLifeColor = false
    autoColorButton.Text = "Auto life colors: OFF"
    for character in pairs(tracked) do updateCharacterVisual(character) end
end)

local aimButton = makeButton("Aim Assist: OFF  (Q)", function()
    CONFIG.AimEnabled = not CONFIG.AimEnabled
    aimButton.Text = "Aim Assist: " .. (CONFIG.AimEnabled and "ON" or "OFF") .. "  (Q)"
    if not CONFIG.AimEnabled then aimTarget = nil end
end)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 20)
speedLabel.BackgroundTransparency = 1
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 11
speedLabel.TextColor3 = Color3.fromRGB(220, 222, 228)
speedLabel.Text = "Aim speed: 65 / 100"
speedLabel.Parent = content

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(1, 0, 0, 28)
speedBox.BackgroundColor3 = Color3.fromRGB(37, 41, 49)
speedBox.BorderSizePixel = 0
speedBox.Font = Enum.Font.Gotham
speedBox.TextSize = 12
speedBox.TextColor3 = Color3.new(1, 1, 1)
speedBox.Text = tostring(CONFIG.AimSpeed)
speedBox.ClearTextOnFocus = false
speedBox.Parent = content
Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 6)
speedBox.FocusLost:Connect(function()
    local value = tonumber(speedBox.Text)
    if value then
        CONFIG.AimSpeed = math.clamp(math.floor(value), 1, 100)
    end
    speedBox.Text = tostring(CONFIG.AimSpeed)
    speedLabel.Text = "Aim speed: " .. CONFIG.AimSpeed .. " / 100"
end)

local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, 0, 0, 30)
hint.BackgroundTransparency = 1
hint.Font = Enum.Font.Gotham
hint.TextSize = 10
hint.TextWrapped = true
hint.TextColor3 = Color3.fromRGB(155, 160, 170)
hint.Text = "Q — toggle aim assist. ESP shows everyone, aim excludes you and teammates."
hint.Parent = content

-- Toggle panel with RightShift.
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        panel.Visible = not panel.Visible
    elseif input.KeyCode == CONFIG.AimKey then
        CONFIG.AimEnabled = not CONFIG.AimEnabled
        aimButton.Text = "Aim Assist: " .. (CONFIG.AimEnabled and "ON" or "OFF") .. "  (Q)"
        if not CONFIG.AimEnabled then aimTarget = nil end
    end
end)

--// Aim target scan is throttled; camera interpolation runs every frame.
local function findNearestTarget()
    local camera = Workspace.CurrentCamera
    if not camera then return nil end

    local viewport = camera.ViewportSize
    local centre = Vector2.new(viewport.X * 0.5, viewport.Y * 0.5)
    local bestPart, bestDistance = nil, CONFIG.AimFOV

    for character, data in pairs(tracked) do
        local player = data.player
        if player and isEnemy(player) and character.Parent and isAlive(character) then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local part = CONFIG.AimHeadOnly and character:FindFirstChild("Head")
                or character:FindFirstChild("HumanoidRootPart")
            if part and (not humanoid or humanoid.Health > 0) then
                local point, onScreen = camera:WorldToViewportPoint(part.Position)
                if onScreen and point.Z > 0 then
                    local distance = (Vector2.new(point.X, point.Y) - centre).Magnitude
                    if distance < bestDistance then
                        bestDistance = distance
                        bestPart = part
                    end
                end
            end
        end
    end
    return bestPart
end

RunService.RenderStepped:Connect(function(dt)
    -- Visual state refresh at 8 Hz instead of scanning Workspace every frame.
    aimScanClock += dt
    if aimScanClock >= 0.125 then
        aimScanClock = 0
        for character in pairs(tracked) do
            updateCharacterVisual(character)
        end
        if CONFIG.AimEnabled then
            aimTarget = findNearestTarget()
        else
            aimTarget = nil
        end
    end

    if CONFIG.AimEnabled and aimTarget and aimTarget.Parent then
        local camera = Workspace.CurrentCamera
        if camera then
            local desired = CFrame.lookAt(camera.CFrame.Position, aimTarget.Position)
            local responsiveness = CONFIG.AimSpeed / 100
            local alpha = 1 - math.exp(-responsiveness * 18 * dt)
            camera.CFrame = camera.CFrame:Lerp(desired, math.clamp(alpha, 0, 1))
        end
    end
end)

script.Destroying:Connect(function()
    for character in pairs(tracked) do removeCharacter(character) end
    for player, connection in pairs(connections) do
        if connection then connection:Disconnect() end
        connections[player] = nil
    end
    if gui then gui:Destroy() end
end)
