-- Ninja Hub UI (Delta) - janela retangular, abas 1-5, minimizar em bola flutuante

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- ======= CONFIG =======
-- Coloque aqui o ID do ninjadeltateach.png depois de enviar ao Roblox (ex: "rbxassetid://123456789")
local ICON_ID = ""
local YOUTUBE = "https://youtube.com/@xxtheinfinityxx"
local COPY_LOADSTRING = 'loadstring(game:HttpGet(""))()'

local SCRIPTS = {
	{"Delta Teach", "https://gist.githubusercontent.com/ab0967284121-png/bf114699ffec0d5bca14a037afe51859/raw/14b01997b7e247852e2371bfafb17581180c76e1/gistfile1.txt"},
	{'NicolasHub\n<font size="9">Key: FREE</font>', "https://pastefy.app/zwbY7fpw/raw"},
	{"Aimbot", "https://raw.githubusercontent.com/DanielHubll/DanielHubll/refs/heads/main/Aimbot%20Mobile"},
	{"Aimbot 2", "https://scriptblox.com/raw/Universal-Script-Hans-Mobile-Aimbot-64537"},
	{"Turbo Lite", "https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua"},
	{"Build a Boat", "https://raw.githubusercontent.com/kode-sec/Butter/refs/heads/main/main.lua"},
	{"Nameless Admin", "https://scriptblox.com/raw/Universal-Script-nameless-admin-NEWESTWORKINGBEST-232306"},
	{"InfYield", "https://scriptblox.com/raw/Universal-Script-Infinite-Yield-95978"},
	{"Side Dash", "https://scriptblox.com/raw/The-Strongest-Battlegrounds-SIDE-DASH-*IST-CRAZY-OP-TSB-77642"},
	{"Hitbox Expander 1", "https://raw.githubusercontent.com/Cyborg883/HitboxExpander/refs/heads/main/Release"},
	{"Combat GUI", "https://raw.githubusercontent.com/Cyborg883/CombatGUI/refs/heads/main/TSBCombatGUI"},
	{"Candy Farm", "https://scriptblox.com/raw/HALLOWEEN-The-Strongest-Battlegrounds-candy-farm-KEYLESS-open-src-234768"},
	{"Cryptic", "https://scriptblox.com/raw/Universal-Script-Cryptic-204798"},
	{"Doors 1", "https://raw.githubusercontent.com/bocaj111004/Abysall/refs/heads/main/Loader.luau"},
	{"Blox Fruits 1", "https://raw.githubusercontent.com/bloxfruitsnokey/Redz-Hub/refs/heads/main/Ravz/v3.luau"},
	{"RTX Shader 1", "https://scriptblox.com/raw/Universal-Script-RTX-High-46489"},
	{"TrollingGUI", "https://scriptblox.com/raw/Universal-Script-ULTIMATE-TROLLING-GUI-BY-FANCYKID-91109"},
	{"Toolbox", "https://scriptblox.com/raw/Universal-Script-Toolboxs-Godmod-save-spot-Noclip-Fullbright-Etc-56399"},
	{"Meme Sea", "https://rawscripts.net/raw/UPDATE-4-Meme-Sea-Auto-Farm-Open-Source-16107"},
	{"MinhNhat", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/MinhNhat-HUB-V5/refs/heads/main/MinhNhatDZ.lua.txt"},
	{"Gumball Hub", "https://raw.githubusercontent.com/JaozinScripts/Gumball-Hub/refs/heads/main/GumballHubRetorn2.1.1.1.lua"},
	{"Ghost Hub 1", "https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub"},
	{"Dark Hub", "https://rawscripts.net/raw/Brookhaven-RP-Dark-Hub-214104"},
	{"Mod Menu 1", "https://rawscripts.net/raw/Universal-Script-Mod-menu-23236"},
	{"Ultra Mod Menu", "https://scriptblox.com/raw/Universal-Script-All-47779"},
}
-- ======================

local BG = Color3.fromRGB(28, 28, 38)
local TOP = Color3.fromRGB(20, 20, 28)
local BTN = Color3.fromRGB(52, 52, 72)
local ACCENT = Color3.fromRGB(95, 95, 105)

local parent = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function()
	local old = parent:FindFirstChild("NinjaHubUI")
	if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "NinjaHubUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = parent

local function toast(text)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Ninja Hub", Text = text, Duration = 2})
	end)
end

local function copy(text)
	if setclipboard then
		setclipboard(text)
		toast("Copiado!")
	else
		toast("Seu executor nao suporta copiar")
	end
end

local locked = false
local resizing = false

local function round(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = obj
end

local function makeDraggable(handle, target)
	local dragging, startPos, startInput
	handle.InputBegan:Connect(function(input)
		if locked or resizing then return end
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			startInput = input.Position
			startPos = target.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = input.Position - startInput
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

-- Janela principal (retangulo vertical, bordas retas)
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 230, 0, 330)
main.Position = UDim2.new(0.5, -86, 0.5, -124)
main.BackgroundColor3 = BG
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
round(main, 12)

-- UI pequenininha (mude o numero para ajustar o tamanho: 0.6 = menor, 1 = normal)
local uiScale = Instance.new("UIScale")
uiScale.Scale = 0.75
uiScale.Parent = main

-- Topbar
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 32)
top.BackgroundTransparency = 1
top.BorderSizePixel = 0
top.Active = true
top.Parent = main
makeDraggable(top, main)

local function topButton(text, color, xOffset)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 28, 0, 24)
	b.Position = UDim2.new(1, xOffset, 0, 4)
	b.BackgroundColor3 = color
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 14
	b.Parent = top
	round(b, 8)
	return b
end
local closeBtn = topButton("X", Color3.fromRGB(200, 55, 55), -32)
local minBtn = topButton("-", ACCENT, -64)

-- Cadeado: trava/destrava o arrasto da janela
local lockBtn = topButton("🔓", BTN, -96)
lockBtn.TextSize = 13
lockBtn.MouseButton1Click:Connect(function()
	locked = not locked
	lockBtn.Text = locked and "🔒" or "🔓"
	lockBtn.BackgroundColor3 = locked and ACCENT or BTN
	toast(locked and "Janela travada" or "Janela destravada")
end)

-- Abas (arrastaveis para os lados)
local tabBar = Instance.new("ScrollingFrame")
tabBar.Size = UDim2.new(1, -104, 0, 24)
tabBar.Position = UDim2.new(0, 4, 0, 4)
tabBar.BackgroundTransparency = 1
tabBar.BorderSizePixel = 0
tabBar.ScrollBarThickness = 0
tabBar.ScrollingDirection = Enum.ScrollingDirection.X
tabBar.CanvasSize = UDim2.new(0, 6 * 30 + 3 * 62, 0, 0)
tabBar.Parent = top

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 2)
tabLayout.Parent = tabBar

local pages, tabButtons = {}, {}

local function selectTab(i)
	for n, p in pairs(pages) do p.Visible = (n == i) end
	for n, b in pairs(tabButtons) do b.BackgroundColor3 = (n == i) and ACCENT or BTN end
end

local NH_REG = {}
local function newButton(parentFrame, text, callback)
	NH_REG[parentFrame] = NH_REG[parentFrame] or {}
	table.insert(NH_REG[parentFrame], { text = text, cb = callback })
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -8, 0, 34)
	b.BackgroundColor3 = BTN
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 13
	b.Parent = parentFrame
	round(b, 8)
	b.MouseButton1Click:Connect(callback)
	return b
end

local TAB_LABELS = { "1", "2", "3", "4", "5", "6", "NOVOS", "UTIL", "BUSCA" }
for i = 1, 9 do
	local tb = Instance.new("TextButton")
	tb.Size = UDim2.new(0, i >= 7 and 56 or 28, 0, 24)
	tb.BackgroundColor3 = BTN
	tb.BorderSizePixel = 0
	tb.Text = TAB_LABELS[i]
	tb.TextColor3 = Color3.new(1, 1, 1)
	tb.Font = Enum.Font.GothamBold
	tb.TextSize = 13
	tb.Parent = tabBar
	round(tb, 8)
	tabButtons[i] = tb

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1, -8, 1, -40)
	page.Position = UDim2.new(0, 4, 0, 36)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.Visible = false
	page.Parent = main
	local l = Instance.new("UIListLayout")
	l.Padding = UDim.new(0, 5)
	l.Parent = page
	pages[i] = page

	tb.MouseButton1Click:Connect(function() selectTab(i) end)
end

-- Aba 1
newButton(pages[1], "Copy Loadstring", function() copy(COPY_LOADSTRING) end)
newButton(pages[1], "Copiar link do YouTube", function() copy(YOUTUBE) end)
newButton(pages[1], "Delta Executor", function() copy("https://deltaexploits.gg/delta-executor-android") end)
newButton(pages[1], "Arceus X", function() copy("https://spdmteam.com/index") end)
newButton(pages[1], "GitHub", function() copy("https://github.com/?locale=pt-br") end)
newButton(pages[1], "ScriptBlox", function() copy("https://scriptblox.com/") end)
newButton(pages[1], "RScripts", function() copy("https://rscripts.net") end)
newButton(pages[1], "Pastefy", function() copy("https://pastefy.app") end)
newButton(pages[1], "Pastebin", function() copy("https://pastebin.com") end)
newButton(pages[1], "BYPASS KEY", function() copy("https://izen.lol/") end)

-- Aba 2
for _, s in ipairs(SCRIPTS) do
	local sb = newButton(pages[2], s[1], function()
		local ok, err = pcall(function()
			loadstring(game:HttpGet(s[2]))()
		end)
		if not ok then toast("Erro: " .. tostring(err):sub(1, 60)) end
	end)
	if s[1]:find("<font", 1, true) then
		sb.RichText = true
		sb.TextSize = 12
	end
end

-- Car Boost (codigo embutido)
local CAR_BOOST_CODE = [==[
--[[ Universal Car Boost Script made by R_MP6
     Editado: TextBox sem limite de valor
]]

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "CarBoost loaded!",
    Text = "Made by R_MP6",
    Button1 = "Thanks",
    Duration = 5
})

local DEFAULTS = {
    MAX_BOOST_FORCE = 150,
    BOOST_INCREMENT = 3,
    BOOST_INTERVAL = 0.05,
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local boosting = false
local currentForce = 0
local boostConnection = nil
local currentSeat = nil

local boostConfig = table.clone(DEFAULTS)

local function getVehicleMainPart(seat)
    local model = seat:FindFirstAncestorOfClass("Model")
    if model and model.PrimaryPart then return model.PrimaryPart end
    for _, p in ipairs(model:GetDescendants()) do
        if p:IsA("BasePart") and p.Name:lower():find("chassis") then return p end
    end
    return seat
end

local function startBoost(seat)
    if boosting then return end
    boosting = true
    local part = getVehicleMainPart(seat)
    if not part then return end

    local trail = Instance.new("ParticleEmitter")
    trail.Texture = "rbxassetid://242830270"
    trail.Color = ColorSequence.new(Color3.new(1, 1, 1))
    trail.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0)})
    trail.Rate = 50
    trail.Speed = NumberRange.new(5, 10)
    trail.Lifetime = NumberRange.new(0.3)
    trail.Transparency = NumberSequence.new(0.2, 1)
    trail.VelocitySpread = 30
    trail.Name = "BoostTrail"
    trail.Parent = part

    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://72642478827550"
    sound.Looped = true
    sound.Volume = 0.4
    sound.Name = "BoostSound"
    sound.Parent = part
    sound:Play()

    boostConnection = RunService.Heartbeat:Connect(function()
        if not boosting then return end
        local speed = part.AssemblyLinearVelocity.Magnitude
        local label = player.PlayerGui:WaitForChild("BoostGui"):FindFirstChild("SpeedLabel")
        if label then
            label.Text = "Speed: " .. math.floor(speed + 0.5)
            label.Visible = true
        end

        local currentVelocity = part.AssemblyLinearVelocity
        local forwardDir = seat.CFrame.LookVector
        local forwardSpeed = currentVelocity:Dot(forwardDir)
        local additionalSpeed = math.min(boostConfig.BOOST_INCREMENT, boostConfig.MAX_BOOST_FORCE - forwardSpeed)
        local newVelocity = currentVelocity + (forwardDir * additionalSpeed)

        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(newVelocity.X, currentVelocity.Y, newVelocity.Z)
        bv.MaxForce = Vector3.new(1e6, 0, 1e6)
        bv.P = 10000
        bv.Parent = part
        Debris:AddItem(bv, boostConfig.BOOST_INTERVAL)
    end)
end

local function stopBoost()
    boosting = false
    if boostConnection then boostConnection:Disconnect() end
    boostConnection = nil

    if currentSeat then
        local part = getVehicleMainPart(currentSeat)
        if part then
            local trail = part:FindFirstChild("BoostTrail")
            if trail then trail:Destroy() end
            local sound = part:FindFirstChild("BoostSound")
            if sound then sound:Stop() sound:Destroy() end
        end
    end

    local label = player.PlayerGui:FindFirstChild("BoostGui") and player.PlayerGui.BoostGui:FindFirstChild("SpeedLabel")
    if label then label.Visible = false end
end

local function createTextBox(name, default, onChanged)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, 55)
    container.BackgroundTransparency = 1

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.55, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Font = Enum.Font.Gotham
    label.TextScaled = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0.4, 0, 1, 0)
    box.Position = UDim2.new(0.6, 0, 0, 0)
    box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    box.TextColor3 = Color3.new(1, 1, 1)
    box.PlaceholderText = tostring(default)
    box.Text = tostring(default)
    box.Font = Enum.Font.Gotham
    box.TextScaled = true
    box.ClearTextOnFocus = false
    box.Parent = container

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0.2, 0)
    boxCorner.Parent = box

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Color = Color3.fromRGB(100, 100, 100)
    boxStroke.Thickness = 1
    boxStroke.Parent = box

    box.Focused:Connect(function()
        boxStroke.Color = Color3.fromRGB(255, 255, 255)
    end)
    box.FocusLost:Connect(function()
        boxStroke.Color = Color3.fromRGB(100, 100, 100)
        local num = tonumber(box.Text)
        if not num then
            box.Text = tostring(default)
            return
        end
        box.Text = tostring(num)
        onChanged(num)
    end)

    return container
end

local function createBoostGui()
    local gui = Instance.new("ScreenGui")
    gui.Name = "BoostGui"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.Parent = player:WaitForChild("PlayerGui")

    local boostBtn = Instance.new("TextButton")
    boostBtn.Name = "BoostButton"
    boostBtn.Size = UDim2.new(0, 90, 0, 90)
    boostBtn.Position = UDim2.new(0.5, -100, 1, -120)
    boostBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    boostBtn.Text = "B"
    boostBtn.TextColor3 = Color3.new(1, 1, 1)
    boostBtn.TextScaled = true
    boostBtn.Font = Enum.Font.GothamBold
    boostBtn.Visible = false
    boostBtn.Parent = gui
    local boostCorner = Instance.new("UICorner", boostBtn)
    boostCorner.CornerRadius = UDim.new(1, 0)

    local settingsBtn = boostBtn:Clone()
    settingsBtn.Name = "SettingsButton"
    settingsBtn.Position = UDim2.new(0.5, 10, 1, -120)
    settingsBtn.Text = "S"
    settingsBtn.Parent = gui

    local speedLabel = Instance.new("TextLabel")
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(0, 120, 0, 40)
    speedLabel.Position = UDim2.new(0.5, -60, 1, -170)
    speedLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    speedLabel.TextColor3 = Color3.new(1, 1, 1)
    speedLabel.BackgroundTransparency = 0.3
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.GothamBold
    speedLabel.Text = "Speed: 0"
    speedLabel.Visible = false
    speedLabel.Parent = gui
    local corner2 = Instance.new("UICorner", speedLabel)
    corner2.CornerRadius = UDim.new(0.2, 0)

    local settingsPanel = Instance.new("Frame")
    settingsPanel.Name = "SettingsPanel"
    settingsPanel.Size = UDim2.new(0, 260, 0, 250)
    settingsPanel.Position = UDim2.new(0.5, -130, 0.5, -150)
    settingsPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    settingsPanel.Visible = false
    settingsPanel.Parent = gui
    local panelCorner = Instance.new("UICorner", settingsPanel)
    panelCorner.CornerRadius = UDim.new(0.1, 0)

    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 5)
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = settingsPanel

    local resetBtn = Instance.new("TextButton")
    resetBtn.Name = "ResetButton"
    resetBtn.Size = UDim2.new(1, -20, 0, 40)
    resetBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    resetBtn.Text = "Reset to Defaults"
    resetBtn.TextColor3 = Color3.new(1, 1, 1)
    resetBtn.TextScaled = true
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.LayoutOrder = 0
    resetBtn.Parent = settingsPanel
    local resetCorner = Instance.new("UICorner", resetBtn)
    resetCorner.CornerRadius = UDim.new(1, 0)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -20, 0, 30)
    title.BackgroundTransparency = 1
    title.Text = "SETTINGS"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextScaled = true
    title.LayoutOrder = 1
    title.Parent = settingsPanel

    local dragToggle, dragStart, startPos = nil, nil, nil
    local dragSpeed = 0.25

    local function updateInput(input)
        local delta = input.Position - dragStart
        local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        TweenService:Create(settingsPanel, TweenInfo.new(dragSpeed), {Position = position}):Play()
    end

    settingsPanel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragToggle = true
            dragStart = input.Position
            startPos = settingsPanel.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragToggle = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragToggle then
                updateInput(input)
            end
        end
    end)

    local boxes = {
        createTextBox("Max Force", boostConfig.MAX_BOOST_FORCE, function(v) boostConfig.MAX_BOOST_FORCE = v end),
        createTextBox("Increment", boostConfig.BOOST_INCREMENT, function(v) boostConfig.BOOST_INCREMENT = v end),
        createTextBox("Interval", boostConfig.BOOST_INTERVAL, function(v) boostConfig.BOOST_INTERVAL = v end),
    }

    for i, box in ipairs(boxes) do
        box.LayoutOrder = i + 1
        box.Parent = settingsPanel
    end

    resetBtn.MouseButton1Click:Connect(function()
        boostConfig = table.clone(DEFAULTS)
        for _, box in ipairs(boxes) do
            box:Destroy()
        end
        boxes = {
            createTextBox("Max Force", boostConfig.MAX_BOOST_FORCE, function(v) boostConfig.MAX_BOOST_FORCE = v end),
            createTextBox("Increment", boostConfig.BOOST_INCREMENT, function(v) boostConfig.BOOST_INCREMENT = v end),
            createTextBox("Interval", boostConfig.BOOST_INTERVAL, function(v) boostConfig.BOOST_INTERVAL = v end),
        }
        for i, box in ipairs(boxes) do
            box.LayoutOrder = i + 1
            box.Parent = settingsPanel
        end
    end)

    settingsBtn.MouseButton1Click:Connect(function()
        settingsPanel.Visible = not settingsPanel.Visible
    end)

    return gui, boostBtn, settingsBtn
end

local function setupBoost(character)
    local playerGui = player:WaitForChild("PlayerGui")
    if playerGui:FindFirstChild("BoostGui") then
        playerGui.BoostGui:Destroy()
    end

    local gui, boostBtn, settingsBtn = createBoostGui()

    local function monitorSeat(seat)
        if not seat:IsA("VehicleSeat") then return end
        seat:GetPropertyChangedSignal("Occupant"):Connect(function()
            local occupant = seat.Occupant
            if occupant and occupant.Parent == character then
                currentSeat = seat
                boostBtn.Visible = true
                settingsBtn.Visible = true
            elseif currentSeat == seat then
                currentSeat = nil
                boostBtn.Visible = false
                settingsBtn.Visible = false
                stopBoost()
            end
        end)
    end

    for _, s in ipairs(workspace:GetDescendants()) do monitorSeat(s) end
    workspace.DescendantAdded:Connect(monitorSeat)

    boostBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            if currentSeat then startBoost(currentSeat) end
        end
    end)
    boostBtn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            stopBoost()
        end
    end)
end

repeat wait() until player.Character
setupBoost(player.Character)

player.CharacterAdded:Connect(function(char)
    repeat wait() until char:FindFirstChild("Humanoid")
    setupBoost(char)
end)
]==]

newButton(pages[2], "Car Boost", function()
	local ok, err = pcall(function()
		loadstring(CAR_BOOST_CODE)()
	end)
	if not ok then toast("Erro: " .. tostring(err):sub(1, 60)) end
end)

-- Auto Clicker (codigo embutido)
local AUTO_CLICKER_CODE = [==[
--[[
    AUTO CLICKER — WINDUI (Tema Verde)
    BY NICOLAS0Q0197
]]

local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
))()

local CoreGui   = game:GetService("CoreGui")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local UIS       = game:GetService("UserInputService")
local VIM       = game:GetService("VirtualInputManager")
local Camera    = workspace.CurrentCamera

local parent = PlayerGui
pcall(function() if CoreGui then parent = CoreGui end end)

local state = {
    clicking = false,
    cps      = 10,
}

local markers = {}

WindUI:AddTheme({
    Name        = "GreenClicker",
    Accent      = Color3.fromHex("#00C060"),
    Background  = Color3.fromHex("#101010"),
    Outline     = Color3.fromHex("#00C060"),
    Text        = Color3.fromHex("#00FF7F"),
    Placeholder = Color3.fromHex("#018141"),
    Button      = Color3.fromHex("#00C060"),
    Icon        = Color3.fromHex("#00FF7F"),
})
WindUI:SetTheme("GreenClicker")

for _, p in pairs({CoreGui, PlayerGui}) do
    for _, c in pairs(p:GetChildren()) do
        if c.Name == "AutoClickerMarkerGui" then
            pcall(function() c:Destroy() end)
        end
    end
end

local markerGui = Instance.new("ScreenGui")
markerGui.Name = "AutoClickerMarkerGui"
markerGui.ResetOnSpawn = false
markerGui.IgnoreGuiInset = true
markerGui.DisplayOrder = 2147483647
markerGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
markerGui.Parent = parent

local function spawnMarker(pos)
    local gui = Instance.new("TextButton")
    gui.Name = "Marker"
    gui.Size = UDim2.fromOffset(64, 64)
    gui.AnchorPoint = Vector2.new(0.5, 0.5)
    gui.BackgroundTransparency = 1
    gui.Text = "🎯"
    gui.TextScaled = true
    gui.Visible = true
    gui.ZIndex = 100
    gui.AutoButtonColor = false
    gui.Position = UDim2.fromOffset(pos.X, pos.Y)
    gui.Parent = markerGui

    local stroke = Instance.new("UIStroke", gui)
    stroke.Color = Color3.fromRGB(0, 0, 0)
    stroke.Thickness = 1
    stroke.Transparency = 0.3

    local entry = { gui = gui, pos = pos }
    table.insert(markers, entry)

    local dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.Touch
           and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
        dragStart = Vector2.new(input.Position.X, input.Position.Y)
        startPos  = entry.pos
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragStart then return end
        if input.UserInputType ~= Enum.UserInputType.Touch
           and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
        entry.pos = startPos + delta
        gui.Position = UDim2.fromOffset(entry.pos.X, entry.pos.Y)
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
           or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragStart = nil
        end
    end)

    return entry
end

local Window = WindUI:CreateWindow({
    Title   = "Auto Clicker",
    Icon    = "crosshair",
    Author  = "BY NICOLAS0Q0197",
    Folder  = "AutoClicker",
    Size    = UDim2.fromOffset(480, 560),
    Theme   = "GreenClicker",
    Transparent  = true,
    SideBarWidth = 150,
})

local Tab = Window:Tab({ Title = "Principal", Icon = "home" })

Tab:Section({ Title = "Velocidade" })
Tab:Input({
    Title       = "CPS",
    Desc        = "Cliques por segundo POR ALVO",
    Value       = "10",
    Placeholder = "Ex: 10, 50, 100...",
    Callback    = function(text)
        local n = tonumber(text)
        if n and n > 0 then state.cps = n end
    end,
})

Tab:Section({ Title = "Alvo 🎯" })

Tab:Button({
    Title    = "Spawn Alvo 🎯",
    Desc     = "Cria um alvo no centro — arraste pra mover",
    Icon     = "crosshair",
    Callback = function()
        local vp = Camera.ViewportSize
        spawnMarker(Vector2.new(vp.X / 2, vp.Y / 2))
    end,
})

Tab:Button({
    Title    = "Spalnar Mais Alvos 🎯",
    Desc     = "Cada clique adiciona mais um alvo",
    Icon     = "plus",
    Callback = function()
        local vp = Camera.ViewportSize
        local n = #markers
        local angle  = n * 0.9
        local radius = 40 + n * 30
        local pos = Vector2.new(
            vp.X / 2 + math.cos(angle) * radius,
            vp.Y / 2 + math.sin(angle) * radius
        )
        pos = Vector2.new(
            math.clamp(pos.X, 40, vp.X - 40),
            math.clamp(pos.Y, 40, vp.Y - 40)
        )
        spawnMarker(pos)
    end,
})

Tab:Button({
    Title    = "Esconder Alvos",
    Desc     = "Esconde todos mas continua clicando",
    Icon     = "eye-off",
    Callback = function()
        for _, m in ipairs(markers) do m.gui.Visible = false end
    end,
})

Tab:Button({
    Title    = "Mostrar Alvos",
    Icon     = "eye",
    Callback = function()
        for _, m in ipairs(markers) do m.gui.Visible = true end
    end,
})

Tab:Button({
    Title    = "Remover Último Alvo",
    Desc     = "Remove só o último alvo criado",
    Icon     = "minus",
    Callback = function()
        local m = table.remove(markers)
        if m and m.gui then m.gui:Destroy() end
    end,
})

Tab:Button({
    Title    = "Remover Todos os Alvos",
    Desc     = "Remove todos e para de clicar",
    Icon     = "trash",
    Callback = function()
        for _, m in ipairs(markers) do
            if m.gui then m.gui:Destroy() end
        end
        markers = {}
    end,
})

Tab:Section({ Title = "Controle" })

Tab:Toggle({
    Title    = "Auto Clicker",
    Desc     = "Liga/desliga os cliques em todos os alvos",
    Value    = false,
    Callback = function(on)
        state.clicking = on
        if on then
            WindUI:Notify({
                Title    = "Ativado",
                Content  = #markers > 0
                    and ("Clicando em " .. #markers .. " alvo(s) 🎯")
                    or  "Spawne um alvo 🎯 primeiro!",
                Duration = 3,
            })
            task.spawn(function()
                local touchId = 4242
                while state.clicking do
                    if #markers > 0 then
                        local snapshot = {}
                        for i, m in ipairs(markers) do snapshot[i] = m end

                        for _, m in ipairs(snapshot) do
                            if not state.clicking then break end
                            if m.gui then
                                VIM:SendTouchEvent(touchId, 0, m.pos.X, m.pos.Y)
                                VIM:SendTouchEvent(touchId, 2, m.pos.X, m.pos.Y)
                                task.wait(0.01)
                            end
                        end

                        task.wait(1 / math.max(1, state.cps))
                    else
                        task.wait(0.1)
                    end
                end
            end)
        end
    end,
})

local CreditsTab = Window:Tab({ Title = "Credits", Icon = "info" })

CreditsTab:Section({ Title = "Créditos" })

CreditsTab:Paragraph({
    Title = "AUTO CLICKER FEITO POR NICOLAS0Q0197",
    Desc  = "BY NICOLAS0Q0197",
})

print("[Auto Clicker] WindUI carregado — BY NICOLAS0Q0197")
]==]

-- Primeira Pessoa (codigo embutido)
local PRIMEIRA_PESSOA_CODE = [==[
--[[
    Script: Primeira Pessoa — Só Mãos (sem cabelo)
    Plataforma: Delta Mobile
    Versão: 8.0 FINAL
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local Cam = Workspace.CurrentCamera

local ativo = false
local conexao = nil
local DEBUG = false

local NOMES_MAOS = {
    ["Left Arm"] = true, ["Right Arm"] = true,
    ["Left Hand"] = true, ["Right Hand"] = true,
    ["LeftUpperArm"] = true, ["RightUpperArm"] = true,
    ["LeftLowerArm"] = true, ["RightLowerArm"] = true,
    ["LeftHand"] = true, ["RightHand"] = true,
}

local NOMES_CABELO = {
    ["Hair"] = true, ["HairAccessory"] = true,
    ["HairAttachment"] = true, ["HairMesh"] = true,
    ["HairPart"] = true, ["Cabelo"] = true,
    ["Hat"] = true, ["HatAccessory"] = true,
    ["Face"] = true, ["FaceAccessory"] = true,
    ["Head"] = true, ["HeadMesh"] = true,
    ["Cabeça"] = true, ["Cabeca"] = true,
    ["HeadAccessory"] = true,
}

local function ehMao(o)
    if NOMES_MAOS[o.Name] then return true end
    local n = o.Name:lower()
    if n:find("head") or n:find("hair") or n:find("cabeca") 
       or n:find("cabelo") or n:find("face") then
        return false
    end
    return n:find("arm") ~= nil or n:find("hand") ~= nil
end

local function ehCabelo(o)
    if NOMES_CABELO[o.Name] then return true end
    local n = o.Name:lower()
    return n:find("hair") ~= nil or n:find("cabelo") ~= nil
        or n:find("hat") ~= nil or n:find("head") ~= nil
        or n:find("cabeca") ~= nil or n:find("face") ~= nil
end

local function aplicarFP()
    local c = LP.Character
    if not c then return end

    for _, o in ipairs(c:GetDescendants()) do
        if o:IsA("BasePart") or o:IsA("MeshPart") or o:IsA("Decal") then
            if ehMao(o) and not ehCabelo(o) then
                o.LocalTransparencyModifier = 0
            else
                o.LocalTransparencyModifier = 1
            end
        end
    end

    for _, acc in ipairs(c:GetChildren()) do
        if acc:IsA("Accessory") then
            local handle = acc:FindFirstChild("Handle")
            if handle then
                if ehCabelo(acc) or ehCabelo(handle) then
                    handle.LocalTransparencyModifier = 1
                end
            end
        end
    end

    if DEBUG then
        print("=== FP APLICADO ===")
        for _, o in ipairs(c:GetDescendants()) do
            if o:IsA("BasePart") or o:IsA("MeshPart") then
                local visivel = o.LocalTransparencyModifier == 0
                print(o.Name, "| visível:", visivel)
            end
        end
    end
end

local function parar()
    if conexao then conexao:Disconnect(); conexao = nil end
end

local function ativar()
    parar()
    pcall(function() LP.CameraMode = Enum.CameraMode.LockFirstPerson end)
    local c = LP.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then
        Cam.CameraType = Enum.CameraType.Custom
        Cam.CameraSubject = h
    end
    conexao = RunService.RenderStepped:Connect(function()
        if ativo then aplicarFP() end
    end)
end

local function desativar()
    parar()
    ativo = false
    pcall(function() LP.CameraMode = Enum.CameraMode.Classic end)
    if Cam then
        Cam.CameraType = Enum.CameraType.Custom
        local c = LP.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if h then Cam.CameraSubject = h end
    end
    local c = LP.Character
    if c then
        for _, o in ipairs(c:GetDescendants()) do
            if o:IsA("BasePart") or o:IsA("MeshPart") or o:IsA("Decal") then
                o.LocalTransparencyModifier = 0
            end
        end
    end
end

pcall(function()
    local cg = game:GetService("CoreGui")
    if cg:FindFirstChild("FPGui") then cg.FPGui:Destroy() end
end)

local sg = Instance.new("ScreenGui")
sg.Name = "FPGui"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 250, 0, 160)
main.Position = UDim2.new(0.5, -125, 0, 40)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = sg
local uc = Instance.new("UICorner")
uc.CornerRadius = UDim.new(0, 12)
uc.Parent = main

local t = Instance.new("TextLabel")
t.Size = UDim2.new(1, 0, 0, 35)
t.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
t.BorderSizePixel = 0
t.Text = "👁️ Primeira Pessoa (só mãos)"
t.TextColor3 = Color3.fromRGB(255, 255, 255)
t.TextSize = 13
t.Font = Enum.Font.GothamBold
t.Parent = main
local uct = Instance.new("UICorner")
uct.CornerRadius = UDim.new(0, 12)
uct.Parent = t

local f = Instance.new("Frame")
f.Size = UDim2.new(1, -20, 0, 45)
f.Position = UDim2.new(0, 10, 0, 45)
f.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
f.BorderSizePixel = 0
f.Parent = main
local u1 = Instance.new("UICorner")
u1.CornerRadius = UDim.new(0, 8)
u1.Parent = f

local l = Instance.new("TextLabel")
l.Size = UDim2.new(0.68, 0, 1, 0)
l.Position = UDim2.new(0, 10, 0, 0)
l.BackgroundTransparency = 1
l.Text = "Ativar FP"
l.TextColor3 = Color3.fromRGB(230, 230, 230)
l.TextSize = 13
l.Font = Enum.Font.GothamSemibold
l.TextXAlignment = Enum.TextXAlignment.Left
l.Parent = f

local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 50, 0, 26)
b.Position = UDim2.new(1, -60, 0.5, -13)
b.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
b.BorderSizePixel = 0
b.Text = ""
b.AutoButtonColor = false
b.Parent = f
local u2 = Instance.new("UICorner")
u2.CornerRadius = UDim.new(1, 0)
u2.Parent = b

local ci = Instance.new("Frame")
ci.Size = UDim2.new(0, 22, 0, 22)
ci.Position = UDim2.new(0, 2, 0.5, -11)
ci.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
ci.BorderSizePixel = 0
ci.Parent = b
local u3 = Instance.new("UICorner")
u3.CornerRadius = UDim.new(1, 0)
u3.Parent = ci

local function vis()
    if ativo then
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 180, 100)}):Play()
        TweenService:Create(ci, TweenInfo.new(0.2), {Position = UDim2.new(1, -24, 0.5, -11), BackgroundColor3 = Color3.fromRGB(255,255,255)}):Play()
    else
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 80)}):Play()
        TweenService:Create(ci, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -11), BackgroundColor3 = Color3.fromRGB(200,200,200)}):Play()
    end
end

b.MouseButton1Click:Connect(function()
    ativo = not ativo
    vis()
    if ativo then ativar() else desativar() end
end)

local dbg = Instance.new("TextButton")
dbg.Size = UDim2.new(1, -20, 0, 28)
dbg.Position = UDim2.new(0, 10, 1, -36)
dbg.BackgroundColor3 = Color3.fromRGB(80, 80, 120)
dbg.BorderSizePixel = 0
dbg.Text = "🔍 Debug (printar nomes)"
dbg.TextColor3 = Color3.fromRGB(255, 255, 255)
dbg.TextSize = 12
dbg.Font = Enum.Font.GothamBold
dbg.Parent = main
local ucd = Instance.new("UICorner")
ucd.CornerRadius = UDim.new(0, 8)
ucd.Parent = dbg

dbg.MouseButton1Click:Connect(function()
    DEBUG = not DEBUG
    print("=== DEBUG:", DEBUG and "ON" or "OFF", "===")
    local c = LP.Character
    if c then
        print("--- PARTES DO PERSONAGEM ---")
        for _, o in ipairs(c:GetDescendants()) do
            if o:IsA("BasePart") or o:IsA("MeshPart") then
                print(o.ClassName, "| Nome:", o.Name, "| Pai:", o.Parent and o.Parent.Name)
            end
        end
        print("--- ACESSÓRIOS ---")
        for _, o in ipairs(c:GetChildren()) do
            if o:IsA("Accessory") then
                print("Accessory | Nome:", o.Name)
                local h = o:FindFirstChild("Handle")
                if h then print("  Handle:", h.Name, "| Transp:", h.LocalTransparencyModifier) end
            end
        end
    end
end)

LP.CharacterAdded:Connect(function()
    task.wait(1)
    if ativo then ativar() end
end)

print("✅ Script FP v8.0 carregado")
]==]

local function runCode(code)
	local ok, err = pcall(function()
		loadstring(code)()
	end)
	if not ok then toast("Erro: " .. tostring(err):sub(1, 60)) end
end

newButton(pages[2], "Auto Clicker", function() runCode(AUTO_CLICKER_CODE) end)
newButton(pages[2], "Primeira Pessoa", function() runCode(PRIMEIRA_PESSOA_CODE) end)

-- Lanterna (codigo embutido)
local LANTERNA_CODE = [==[
-- Executor / Delta Mobile — Lanterna FORTE + Anti-Escuridão (restaura escuridão ao desligar)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer
local TOOL_NAME = "Lanterna"

-- ========= LIMPEZA =========
local bpOld = player:FindFirstChildOfClass("Backpack")
if bpOld then local o = bpOld:FindFirstChild(TOOL_NAME) if o then o:Destroy() end end
local chOld = player.Character
if chOld then local o = chOld:FindFirstChild(TOOL_NAME) if o then o:Destroy() end end
local pgOld = player:FindFirstChildOfClass("PlayerGui")
if pgOld then local g = pgOld:FindFirstChild("FlashlightUI") if g then g:Destroy() end end

-- Se um rerun anterior deixou a Lighting alterada, restaura
if _G.__FlashlightSavedLighting then
    local s = _G.__FlashlightSavedLighting
    Lighting.Brightness = s.Brightness
    Lighting.Ambient = s.Ambient
    Lighting.OutdoorAmbient = s.OutdoorAmbient
    Lighting.GlobalShadows = s.GlobalShadows
    Lighting.FogEnd = s.FogEnd
    _G.__FlashlightSavedLighting = nil
end

-- ========= CONFIG =========
local DEFAULT_RANGE = 60
local MIN_RANGE, MAX_RANGE = 5, 200
local currentRange = DEFAULT_RANGE
local isOn = false
local antiDark = false
local savedLighting = nil   -- snapshot tirado AO LIGAR o anti-escuro

-- ========= TOOL =========
local tool = Instance.new("Tool")
tool.Name = TOOL_NAME
tool.RequiresHandle = true
tool.CanBeDropped = false

local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(0.6, 0.6, 1.4)
handle.Color = Color3.fromRGB(30, 30, 30)
handle.Material = Enum.Material.Metal
handle.TopSurface = Enum.SurfaceType.Smooth
handle.BottomSurface = Enum.SurfaceType.Smooth
handle.Parent = tool

-- ========= LENTE =========
local lens = Instance.new("Part")
lens.Name = "Lens"
lens.Size = Vector3.new(1, 1, 0.15)
lens.Material = Enum.Material.SmoothPlastic
lens.Color = Color3.fromRGB(255, 240, 180)
lens.Transparency = 0.6
lens.CanCollide = false
lens.CanTouch = false
lens.Massless = true
lens.Parent = handle

local lensWeld = Instance.new("Weld")
lensWeld.Part0 = handle
lensWeld.Part1 = lens
lensWeld.C0 = CFrame.new(0, 0, -handle.Size.Z/2 - 0.1)
lensWeld.Parent = handle

-- ========= FEIXE =========
local beam = Instance.new("Part")
beam.Name = "Beam"
beam.Size = Vector3.new(1, 1, currentRange)
beam.Material = Enum.Material.Neon
beam.Color = Color3.fromRGB(255, 255, 200)
beam.Transparency = 1
beam.CanCollide = false
beam.CanTouch = false
beam.CanQuery = false
beam.CastShadow = false
beam.Massless = true
beam.Parent = handle

local beamWeld = Instance.new("Weld")
beamWeld.Part0 = handle
beamWeld.Part1 = beam
beamWeld.C0 = CFrame.new(0, 0, -handle.Size.Z/2 - 0.15 - currentRange/2)
beamWeld.Parent = handle

-- ========= LUZ =========
local light = Instance.new("SurfaceLight")
light.Face = Enum.NormalId.Front
light.Range = currentRange
light.Brightness = 4
light.Shadows = true
light.Angle = 90
light.Enabled = false
light.Parent = lens

-- ========= UI =========
local gui = Instance.new("ScreenGui")
gui.Name = "FlashlightUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 180)
frame.Position = UDim2.new(0.5, -120, 0, 20)
frame.BackgroundColor3 = Color3.fromRGB(110, 110, 110)
frame.BorderSizePixel = 0
frame.Visible = false
frame.Active = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

local nameLabel = Instance.new("TextLabel", frame)
nameLabel.Size = UDim2.new(1, -12, 0, 26)
nameLabel.Position = UDim2.new(0, 6, 0, 6)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = tool.Name
nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
nameLabel.Font = Enum.Font.GothamBold
nameLabel.TextSize = 17
nameLabel.TextXAlignment = Enum.TextXAlignment.Left

local inputBox = Instance.new("TextBox", frame)
inputBox.Size = UDim2.new(1, -20, 0, 44)
inputBox.Position = UDim2.new(0, 10, 0, 36)
inputBox.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.Text = tostring(currentRange)
inputBox.PlaceholderText = "Forca (5-200)"
inputBox.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
inputBox.Font = Enum.Font.GothamBold
inputBox.TextSize = 20
inputBox.BorderSizePixel = 0
inputBox.ClearTextOnFocus = false
Instance.new("UICorner", inputBox).CornerRadius = UDim.new(0, 6)

local toggle = Instance.new("TextButton", frame)
toggle.Size = UDim2.new(1, -20, 0, 34)
toggle.Position = UDim2.new(0, 10, 0, 92)
toggle.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
toggle.Text = "Lanterna: OFF"
toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 16
toggle.BorderSizePixel = 0
toggle.AutoButtonColor = false
Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 6)

local antiBtn = Instance.new("TextButton", frame)
antiBtn.Size = UDim2.new(1, -20, 0, 34)
antiBtn.Position = UDim2.new(0, 10, 0, 134)
antiBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
antiBtn.Text = "Anti-Escuridao: OFF"
antiBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
antiBtn.Font = Enum.Font.GothamBold
antiBtn.TextSize = 16
antiBtn.BorderSizePixel = 0
antiBtn.AutoButtonColor = false
Instance.new("UICorner", antiBtn).CornerRadius = UDim.new(0, 6)

-- Arrastar
local dragging, dragStart, startPos
frame.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = i.Position; startPos = frame.Position
    end
end)
UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ========= SNAPSHOT / RESTORE =========
local function snapshotLighting()
    if savedLighting then return end
    savedLighting = {
        Brightness = Lighting.Brightness,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        GlobalShadows = Lighting.GlobalShadows,
        FogEnd = Lighting.FogEnd,
    }
    _G.__FlashlightSavedLighting = savedLighting
end

local function restoreLighting()
    if not savedLighting then return end
    Lighting.Brightness = savedLighting.Brightness
    Lighting.Ambient = savedLighting.Ambient
    Lighting.OutdoorAmbient = savedLighting.OutdoorAmbient
    Lighting.GlobalShadows = savedLighting.GlobalShadows
    Lighting.FogEnd = savedLighting.FogEnd
    savedLighting = nil
    _G.__FlashlightSavedLighting = nil
end

local function applyAntiDark()
    snapshotLighting()
    Lighting.Brightness = savedLighting.Brightness + 2
    Lighting.Ambient = Color3.fromRGB(150, 150, 150)
    Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
    Lighting.GlobalShadows = false
    if savedLighting.FogEnd > 0 then
        Lighting.FogEnd = 1e5
    end
end

-- ========= REFRESH =========
local function refresh()
    local active = isOn and antiDark
    local effectiveRange = active and math.max(currentRange, 150) or currentRange

    -- Luz da lanterna
    light.Enabled = isOn
    light.Range = effectiveRange
    light.Brightness = active and 10 or 4
    light.Angle = active and 120 or 90
    light.Shadows = not active

    -- Ambiente: se ativo aplica, senão restaura (escuridão volta)
    if active then
        applyAntiDark()
    else
        restoreLighting()
    end

    -- Feixe visual
    beam.Size = Vector3.new(1, 1, effectiveRange)
    beamWeld.C0 = CFrame.new(0, 0, -handle.Size.Z/2 - 0.15 - effectiveRange/2)
    beam.Transparency = isOn and 0.9 or 1
    lens.Transparency = isOn and 0.35 or 0.6
    lens.Material = isOn and Enum.Material.Neon or Enum.Material.SmoothPlastic

    -- Botões
    toggle.Text = isOn and "Lanterna: ON" or "Lanterna: OFF"
    toggle.BackgroundColor3 = isOn and Color3.fromRGB(0, 170, 80) or Color3.fromRGB(255, 60, 60)
    antiBtn.Text = antiDark and "Anti-Escuridao: ON" or "Anti-Escuridao: OFF"
    antiBtn.BackgroundColor3 = antiDark and Color3.fromRGB(0, 170, 80) or Color3.fromRGB(255, 60, 60)
end

inputBox.FocusLost:Connect(function()
    local n = tonumber(inputBox.Text)
    if n and n >= MIN_RANGE and n <= MAX_RANGE then
        currentRange = n
        inputBox.Text = tostring(n)
        refresh()
    else
        inputBox.Text = tostring(currentRange)
    end
end)

toggle.MouseButton1Click:Connect(function()
    isOn = not isOn
    refresh()
end)

antiBtn.MouseButton1Click:Connect(function()
    antiDark = not antiDark
    refresh()
end)

tool.Equipped:Connect(function()
    frame.Visible = true
end)

tool.Unequipped:Connect(function()
    frame.Visible = false
    isOn = false
    antiDark = false
    refresh()   -- restaura a escuridão
end)

-- ========= ENTREGA (sem auto-equip) =========
local bp = player:FindFirstChildOfClass("Backpack") or player:WaitForChild("Backpack", 5)
if bp then tool.Parent = bp end
]==]

newButton(pages[2], "Lanterna", function() runCode(LANTERNA_CODE) end)

-- ===== Aba 2: novos scripts =====
local EXTRA2 = {
{"UNIVERSAL SCRIPT", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-universal-script-238475"))()'},
{"TERROR HUB", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Terror-hub-100012"))()'},
{"SUPER SHADERS", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Vida-Real-238593"))()'},
{"Rochips", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Rochips-emote-animation-panel-remake-33810"))()'},
{"MODDED INFYIELD", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Infinite-Yield-Remake-BETA-232155"))()'},
{"TIGER X 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Tiger-X-78475"))()'},
{"EXECUTOR HUB 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Executor-Hub-V25-154383"))()'},
{"30 VELOCIDADE TOGGLE", [==[
local player = game.Players.LocalPlayer
if game.CoreGui:FindFirstChild("SpeedGUI") then
    game.CoreGui.SpeedGUI:Destroy()
end
local speedGui = Instance.new("ScreenGui")
speedGui.Name = "SpeedGUI"
speedGui.Parent = game.CoreGui
local velocidadeAtiva = false
local botaoVelocidade = Instance.new("TextButton")
botaoVelocidade.Parent = speedGui
botaoVelocidade.Size = UDim2.new(0, 180, 0, 50)
botaoVelocidade.Position = UDim2.new(0.5, -90, 0.85, 0)
botaoVelocidade.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
botaoVelocidade.Text = "⚡ VELOCIDADE ⚡"
botaoVelocidade.TextScaled = true
botaoVelocidade.TextColor3 = Color3.fromRGB(255, 255, 255)
botaoVelocidade.BorderSizePixel = 0
local velCorner = Instance.new("UICorner")
velCorner.CornerRadius = UDim.new(0, 25)
velCorner.Parent = botaoVelocidade
local function pegarHumanoid()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        return char.Humanoid
    end
    return nil
end
botaoVelocidade.MouseButton1Click:Connect(function()
    velocidadeAtiva = not velocidadeAtiva
    local humano = pegarHumanoid()
    if humano then
        if velocidadeAtiva then
            humano.WalkSpeed = 30
            botaoVelocidade.Text = "🔴 30 ATIVADO 🔴"
        else
            humano.WalkSpeed = 16
            botaoVelocidade.Text = "⚡ VELOCIDADE ⚡"
        end
    end
end)
game:GetService("RunService").Heartbeat:Connect(function()
    if velocidadeAtiva then
        local humano = pegarHumanoid()
        if humano and humano.WalkSpeed ~= 30 then
            humano.WalkSpeed = 30
        end
    end
end)
]==]},
{"ABCQ EXECUTOR", [==[
local Players = game:GetService("Players")
local playerLocal = Players.LocalPlayer
local password = "112233"
local userInputService = game:GetService("UserInputService")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ABCQ_Executor"
ScreenGui.Parent = playerLocal:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(30, 33, 45)
Frame.BorderSizePixel = 0
Frame.Size = UDim2.new(0, 350, 0, 400)
Frame.Position = UDim2.new(0.5, -175, 0.3, 0)
local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = Frame
local TitleBar = Instance.new("Frame")
TitleBar.Parent = Frame
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
TitleBar.BorderSizePixel = 0
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = TitleBar
local Title = Instance.new("TextLabel")
Title.Parent = TitleBar
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "ABCQ EXECUTOR"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleBar
CloseBtn.Size = UDim2.new(0, 40, 1, 0)
CloseBtn.Position = UDim2.new(1, -40, 0, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 70)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
local closeCornerBtn = Instance.new("UICorner")
closeCornerBtn.CornerRadius = UDim.new(0, 12)
closeCornerBtn.Parent = CloseBtn
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
local PasswordBox = Instance.new("TextBox")
PasswordBox.Parent = Frame
PasswordBox.Size = UDim2.new(0.8, 0, 0, 40)
PasswordBox.Position = UDim2.new(0.1, 0, 0.15, 0)
PasswordBox.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
PasswordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PasswordBox.TextSize = 14
PasswordBox.PlaceholderText = "Digite a senha"
PasswordBox.PlaceholderColor3 = Color3.fromRGB(180, 200, 230)
PasswordBox.ClearTextOnFocus = true
local passCorner = Instance.new("UICorner")
passCorner.CornerRadius = UDim.new(0, 8)
passCorner.Parent = PasswordBox
local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Parent = Frame
SubmitBtn.Size = UDim2.new(0.4, 0, 0, 40)
SubmitBtn.Position = UDim2.new(0.3, 0, 0.3, 0)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
SubmitBtn.Text = "ENTRAR"
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.TextSize = 14
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.BorderSizePixel = 0
local submitCorner = Instance.new("UICorner")
submitCorner.CornerRadius = UDim.new(0, 8)
submitCorner.Parent = SubmitBtn
local ScriptBox = Instance.new("TextBox")
ScriptBox.Parent = Frame
ScriptBox.Size = UDim2.new(0.9, 0, 0.4, 0)
ScriptBox.Position = UDim2.new(0.05, 0, 0.45, 0)
ScriptBox.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
ScriptBox.TextColor3 = Color3.fromRGB(255, 255, 255)
ScriptBox.TextSize = 12
ScriptBox.ClearTextOnFocus = false
ScriptBox.MultiLine = true
ScriptBox.TextWrapped = true
ScriptBox.TextXAlignment = Enum.TextXAlignment.Left
ScriptBox.TextYAlignment = Enum.TextYAlignment.Top
ScriptBox.Text = ""
ScriptBox.PlaceholderText = "Cole seu script aqui..."
ScriptBox.Visible = false
local scriptCorner = Instance.new("UICorner")
scriptCorner.CornerRadius = UDim.new(0, 8)
scriptCorner.Parent = ScriptBox
local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Parent = Frame
ExecuteBtn.Size = UDim2.new(0.4, 0, 0, 35)
ExecuteBtn.Position = UDim2.new(0.05, 0, 0.88, 0)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
ExecuteBtn.Text = "🚀 EXECUTAR"
ExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecuteBtn.TextSize = 13
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.BorderSizePixel = 0
ExecuteBtn.Visible = false
local execCorner = Instance.new("UICorner")
execCorner.CornerRadius = UDim.new(0, 8)
execCorner.Parent = ExecuteBtn
local ClearBtn = Instance.new("TextButton")
ClearBtn.Parent = Frame
ClearBtn.Size = UDim2.new(0.4, 0, 0, 35)
ClearBtn.Position = UDim2.new(0.55, 0, 0.88, 0)
ClearBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
ClearBtn.Text = "🧹 LIMPAR"
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.TextSize = 13
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.BorderSizePixel = 0
ClearBtn.Visible = false
local clearCorner = Instance.new("UICorner")
clearCorner.CornerRadius = UDim.new(0, 8)
clearCorner.Parent = ClearBtn
ClearBtn.MouseButton1Click:Connect(function()
    ScriptBox.Text = ""
end)
ExecuteBtn.MouseButton1Click:Connect(function()
    local code = ScriptBox.Text
    if code ~= "" then
        local success, err = pcall(function()
            loadstring(code)()
        end)
        if not success then
            warn("Erro: " .. err)
        end
    end
end)
SubmitBtn.MouseButton1Click:Connect(function()
    if PasswordBox.Text == password then
        PasswordBox.Visible = false
        SubmitBtn.Visible = false
        ScriptBox.Visible = true
        ExecuteBtn.Visible = true
        ClearBtn.Visible = true
    else
        PasswordBox.Text = ""
        PasswordBox.PlaceholderText = "SENHA ERRADA! Tente: 112233"
    end
end)
local dragging = false
local dragStart = nil
local startPos = nil
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = Vector2.new(input.Position.X, input.Position.Y)
        startPos = Frame.Position
    end
end)
userInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
userInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
]==]},
{"TELEKINESIS", 'loadstring(game:HttpGet("https://pastebin.com/raw/VVWcfs9t"))()'},
{"MUSCLE LEGENDS", 'loadstring(game:HttpGet("https://pastebin.com/raw/NT72NtGd"))()'},
{"DUCKS HUB", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Majinbuu69420/Work/refs/heads/main/decoded%20ducks%20hub%20ml"))()'},
{"ANTI AFK", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/evxncodes/mainroblox/main/anti-afk"))()'},
{"SKY HUB", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/SkyHub.txt"))()'},
{"MOLAS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Gravity-and-speed-coils-14249"))()'},
{"AVTOR HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universall-Avtor-Hub-12564"))()'},
{"PILOTS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Pilots-universal-hub-v2-53834"))()'},
{"XVC HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-XVC-Hub-202396"))()'},
{"CAPY HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-CapyHub-24906"))()'},
{"MOD MENU V2", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/scp103/skript-/main/mode%20menu%20v2.lua"))()'},
{"SALVAR SCRIPT", 'loadstring(game:HttpGet("https://pastebin.com/raw/tfY3Vwif"))()'},
{"SOLARA HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-SOLARA-HUB-30910"))()'},
{"TOCHA", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Torch-V3-29823"))()'},
{"GAMEPASS TOOL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fake-Gamepass-V2-35162"))()'},
{"MUSCLE LEGENDS HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Muscle-Legends-PROTON-HUB-140378"))()'},
{"SPEED CHANGER", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-Speed-GUI-22083"))()'},
{"ARCEUS X", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Arceus-X-Executor-22878"))()'},
{"FLY GUI", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FlyGUI-76262"))()'},
{"DROPKICK", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-dropkick-script-202669"))()'},
{"SCRIPT SEARCHER", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-script-searcher-open-source-138660"))()'},
{"ANDAR NA PAREDE", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fe-walk-on-wall-11929"))()'},
{"QUANTUM ONYX", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Quantum-Onyx-Project-32118"))()'},
{"BLOX FRUITS 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-zen-hub-blox-fruits-212446"))()'},
{"SUPER TOOLS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fake-Gamepass-V6-135144"))()'},
{"COMBAT GUI PLUS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-Combat-GUI-Plus-194100"))()'},
{"LOLLYPOP", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-LOLLYPOP-HUB-17638"))()'},
{"INFINITE YIELD", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-infinite-yield-script-122746"))()'},
{"RTX SHADER 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Premium-RTX-Shader-59847"))()'},
{"SIMPLE SHADER", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Simple-Shader-37434"))()'},
{"SIMPLE GUI", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Simple-GUI-130213"))()'},
{"SUPER TOOLS 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fake-Gamepass-V55-139344"))()'},
{"BTOOLS GUI", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fe-tools-Script-classic-25423"))()'},
{"FAKE TOOLS", 'loadstring(game:HttpGet("https://pastefy.app/VYIAk3o1/raw"))()'},
{"VITAMINAS RADIOATIVAS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/DOORS-Radioactive-Vitamins-31759"))()'},
{"GOOD TECH", 'loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-GOOD-TECH-SCRIPT-102534"))()'},
{"FREECAM", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FREECAM-script-80365"))()'},
{"ROCHIPS PANEL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-rochips-panel-34286"))()'},
{"DOORS 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/DOORS-BATTLE-MODE-QUEUE-Modes-Hub-V24-114495"))()'},
{"ZESCRIPT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/DOORS-ZeScript-67246"))()'},
{"SCRIPT HUB V3", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Script-hub-v3-21124"))()'},
{"DOORS LOLHAX", 'loadstring(game:HttpGet("https://rawscripts.net/raw/DOORS-LOLHAX-V3-31961"))()'},
{"REENTRAR", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-rejoin-script-45321"))()'},
{"SUKUNA MOD MENU", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Sukuna-Hub-201537"))()'},
{"ADMIN PANEL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-OP-admin-Fe-script-152581"))()'},
{"NAMELESS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Nameless-admin-reworked-75477"))()'},
{"VIRAR UM VEÍCULO", 'loadstring(game:HttpGet("https://pastefy.app/by73P12M/raw"))()'},
{"EMOTES", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-TIKTOK-Emote-Gui-Script-48411"))()'},
{"TROLLING GUI V5", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ULTIMATE-TROLLING-GUI-V5-39695"))()'},
{"MUSICA", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Music-Player-CLIENT-SIDED-16151"))()'},
{"HITBOX EXPANDER 2", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Vcsk/RobloxScripts/main/HitboxExpander.lua"))()'},
{"SHARK HUB V2", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/kachanDev5678/brutal-hub/refs/heads/main/shark%20v2"))()'},
{"TROMBOLL HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-Tromboll-hub-brookhaven-38872"))()'},
{"ECCS EXECUTE", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ECCS-execute-33273"))()'},
{"ECCS SEARCHER V21", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ECCS-Searcher-V21-11441"))()'},
{"ECCS SEARCHER V23", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ECCS-Searcher-V23-15031"))()'},
{"ECCS SEARCHER V24", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ECCS-Searcher-V24-17481"))()'},
{"ECCS SEARCHER V25", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ECCS-Searcher-V25-18089"))()'},
{"SP HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-SP-HUB-134369"))()'},
{"LEGENDS OF SPEED", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-sim-hub-9619"))()'},
{"LEGENDS OF SPEED 2", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/9menta/Archives/refs/heads/main/ElixirClient.lua"))()'},
{"KEY TOOL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Key-tool-31075"))()'},
{"COOL MENU", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-anti-detect-op-unpatched-keyless-215135"))()'},
{"SEAL PANEL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Seal-panel-213664"))()'},
{"GUI V1", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-multi-tool-keyless-125960"))()'},
{"COQUETTE HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-Coquette-Hub-Remake-133562"))()'},
{"CUSTOMIZAR KICK", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-kick-gui-216012"))()'},
{"AVATAR", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Roube-um-Brainrot-Avatar-hub-125799"))()'},
{"PROJECTZEUS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ProjectZeuss-Keyless-53364"))()'},
{"UI DO ROBLOX ANTIGO", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Legacy-UI-Changer-2012-to-2016-216443"))()'},
{"PRINCE MOD MENU V1", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Prince-V1-Menu-79781"))()'},
{"LIGHTLY MOD MENU", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Lightly-80806"))()'},
{"SIMPLE SCRIPT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Gravity-speed-jump-Hub-Open-source-52536"))()'},
{"SPEED UP TOOL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Murder-VS-Baby-Speed-Up-Tool-11577"))()'},
{"FLASHBACK", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Rewind-Flashback-GUI-x-Better-UI-28049"))()'},
{"POTIONS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-speed-potion-jump-potion-26046"))()'},
{"POTION", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Speedy-potion-tool-script-25937"))()'},
{"TRIGON EXECUTOR", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Trigon-Executor-10320"))()'},
{"BLACK FIGURE", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Black-Figure-2025-43848"))()'},
{"KEYLESS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Muscle-Legends-Keyless-127712"))()'},
{"ASN HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Muscle-Legends-ASN-HUB-216645"))()'},
{"YARHM ELITE", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-YARHM-Elite-14708"))()'},
{"KG PANEL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-KG-PANEL-193749"))()'},
{"PETAPETA SCHOOL", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/petaschoolscr/Petapetaschool/refs/heads/main/obf_Ci1HEvK8VD8f3DfeoPJQ028d50KcIUyx5tbRl030TU5GTs0YaITUDxm45pJa2rX7.txt"))()'},
{"PETAPETA HUB", 'loadstring(game:HttpGet("https://rawscripts.net/raw/PETAPETALevel6-Op-Semi-Auto-Farm-43561"))()'},
{"MUSCLE LEGENDS 3", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Muscle-Legends-FELIPEHUB-no-key-credits-Tokattk-41194"))()'},
{"AUTO TRAIN", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Muscle-Legends-Auto-Train-Any-Executor-Muscle-Legend-57782"))()'},
{"HYPER TOOL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Hypers-Imaginary-Coil-193898"))()'},
{"AURA SCRIPT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-Aura-Script-126818"))()'},
{"AURA SCRIPT V2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-aura-script-147772"))()'},
{"ADIDAS ANIMATION V1", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Animation-Pack-FE-88221"))()'},
{"ADIDAS V2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-ADIDAS-ANIMATION-PANEL-127701"))()'},
{"ADIDAS V3", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-adidas-community-animation-pack-script-PLS-READ-THE-DESC-95812"))()'},
{"SHADERS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-UniversHub-l-Graphics-Script-Shader-and-Fps-86717"))()'},
{"!?EXECUTOR", 'loadstring(game:HttpGet("https://pastebin.com/raw/KSvbtcPE"))()'},
{"EMOTES AFEM", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-AFEM-Max-Open-Alpha-50210"))()'},
{"CONSOLE", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-ExperienceSettings-203656"))()'},
{"DROPKICK V2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fe-DropKick-Script-165813"))()'},
{"SWIM SCRIPT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Simple-Swim-Toggle-76799"))()'},
{"TSB", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/ATrainz/Phantasm/refs/heads/main/Games/TSB.lua"))()'},
{"TSB 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-NS-Expression-Best-TSB-Script-16732"))()'},
{"TSB 3", 'loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-TSB-best-Tech-Hub-225382"))()'},
{"FAKE LAG", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fake-Lag-177761"))()'},
{"PETAPETA V2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/PETAPETALevel6-NEW-SCRIPT-FIX-ESP-ALL-RENREN-HUB-42645"))()'},
{"DASH V1", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Dash-Script-217884"))()'},
{"DASH V2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Dash-78825"))()'},
{"DASH V3", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-dash-script-roblox-110997"))()'},
{"ANTILAG", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Performance-Overhaul-I-Universal-Anti-Lagger-128625"))()'},
{"ADMIN SCRIPT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-Admin-Script-136207"))()'},
{"FUN SCRIPT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fun-Gui-Script-36640"))()'},
{"TOPBAR", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-TopBar-MenuPanel-and-TopBar-HoppingServer-68369"))()'},
{"SIEXXTHER", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Siexther-205491"))()'},
{"VISUALS", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Celestial-Visuals-216608"))()'},
{"PRIMAVERA", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Primavera-178174"))()'},
{"POLARIA", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Polaria-56385"))()'},
{"VR7", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-VR7-45290"))()'},
{"FLUENT", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fluent-modded-208845"))()'},
{"VHUB", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/SourceScript5315/sauce/main/VH-Launcher.lua"))()'},
{"GHOST HUB 2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Original-ghosthub-59815"))()'},
{"TELEPORT TOOL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Teleport-tool-131546"))()'},
{"COMPRESSOR", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Simple-Script-Compressor-Open-Source-214058"))()'},
{"EDIT TOOL", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-dark-mango-tool-lua-229437"))()'},
{"MOBILE DRIVER", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Mobile-Driver-Universal-215085"))()'},
{"OVERDRIVE H", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/ControllaArM/Mm2scripthubX/refs/heads/main/Mm2hub"))()'},
{"FLY (PC)", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/396abc/Script/refs/heads/main/FlyR15.lua"))()'},
{"FLY (MOBILE)", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/396abc/Script/refs/heads/main/MobileFly.lua"))()'},
{"MEIO GOLPE KEY: suavley", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Half-Punch-punch-aura-and-more-236281"))()'},
{"Airplane and Helicopter", [==[
-- ============================================================
-- JET MOBILE: 2 ANALÓGICOS (VOO + STOP) + PITCH INVERTIDO + RESET
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer

local enabled = false
local jetSpeed = 100
local turnSpeed = 90
local isReverse = false
local isStopped = false

local alignOrient, attach, bodyVel = nil, nil, nil
local unanchoredParts = {}
local planeRot = nil

-- Vetor normalizado do analógico principal (-1 a 1 em X e Y)
local analogVector = Vector2.zero
-- Vetor normalizado do analógico do STOP (-1 a 1 em X e Y)
local stopAnalogVector = Vector2.zero

-- ============================================================
-- INTERFACE GRÁFICA (UI)
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "JetMobileGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999999

local ok = pcall(function()
	gui.Parent = CoreGui
end)
if not ok or not gui.Parent then
	gui.Parent = LP:WaitForChild("PlayerGui")
end

-- ============================================================
-- SWITCH (ESTILO PÍLULA COM FUNDO, SEM TOPBAR)
-- ============================================================
local switchContainer = Instance.new("Frame")
switchContainer.Size = UDim2.fromOffset(170, 56)
switchContainer.Position = UDim2.new(0, 20, 0.5, -28)
switchContainer.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
switchContainer.BorderSizePixel = 0
switchContainer.ZIndex = 10
switchContainer.Parent = gui
Instance.new("UICorner", switchContainer).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", switchContainer)
stroke.Color = Color3.new(1, 1, 1)
stroke.Thickness = 1
stroke.Transparency = 0.7

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "JET"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = switchContainer

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.fromOffset(60, 32)
toggleBtn.Position = UDim2.new(1, -70, 0.5, -16)
toggleBtn.BackgroundColor3 = Color3.fromRGB(210, 55, 55)
toggleBtn.Text = ""
toggleBtn.AutoButtonColor = false
toggleBtn.ZIndex = 11
toggleBtn.Parent = switchContainer
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

local knob = Instance.new("Frame")
knob.Size = UDim2.fromOffset(26, 26)
knob.Position = UDim2.new(0, 3, 0.5, -13)
knob.BackgroundColor3 = Color3.new(1, 1, 1)
knob.ZIndex = 12
knob.Parent = toggleBtn
Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

local KNOB_OFF = UDim2.new(0, 3, 0.5, -13)
local KNOB_ON = UDim2.new(1, -29, 0.5, -13)

-- ============================================================
-- PAINEL DE CONTROLES
-- ============================================================
local controlsFrame = Instance.new("Frame")
controlsFrame.Size = UDim2.new(1, 0, 1, 0)
controlsFrame.BackgroundTransparency = 1
controlsFrame.Visible = false
controlsFrame.ZIndex = 5
controlsFrame.Parent = gui

-- ============================================================
-- PAINEL DE VELOCIDADE: FRENTE
-- ============================================================
local panelFrente = Instance.new("Frame")
panelFrente.Size = UDim2.new(0, 300, 0, 40)
panelFrente.Position = UDim2.new(0.5, -150, 0, 15)
panelFrente.BackgroundTransparency = 1
panelFrente.Parent = controlsFrame

local btnFrenteDown = Instance.new("TextButton")
btnFrenteDown.Size = UDim2.new(0, 40, 1, 0)
btnFrenteDown.Position = UDim2.new(0, 0, 0, 0)
btnFrenteDown.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
btnFrenteDown.Text = "⏬"
btnFrenteDown.TextColor3 = Color3.new(1, 1, 1)
btnFrenteDown.Font = Enum.Font.GothamBold
btnFrenteDown.TextSize = 20
btnFrenteDown.ZIndex = 10
btnFrenteDown.Parent = panelFrente
Instance.new("UICorner", btnFrenteDown).CornerRadius = UDim.new(0, 8)

local txtFrente = Instance.new("TextBox")
txtFrente.Size = UDim2.new(0, 140, 1, 0)
txtFrente.Position = UDim2.new(0, 50, 0, 0)
txtFrente.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
txtFrente.Text = tostring(jetSpeed)
txtFrente.TextColor3 = Color3.fromRGB(0, 255, 0)
txtFrente.Font = Enum.Font.GothamBold
txtFrente.TextSize = 16
txtFrente.ClearTextOnFocus = false
txtFrente.ZIndex = 10
txtFrente.Parent = panelFrente
Instance.new("UICorner", txtFrente).CornerRadius = UDim.new(0, 8)

local btnFrenteUp = Instance.new("TextButton")
btnFrenteUp.Size = UDim2.new(0, 40, 1, 0)
btnFrenteUp.Position = UDim2.new(0, 200, 0, 0)
btnFrenteUp.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
btnFrenteUp.Text = "⏫"
btnFrenteUp.TextColor3 = Color3.new(1, 1, 1)
btnFrenteUp.Font = Enum.Font.GothamBold
btnFrenteUp.TextSize = 20
btnFrenteUp.ZIndex = 10
btnFrenteUp.Parent = panelFrente
Instance.new("UICorner", btnFrenteUp).CornerRadius = UDim.new(0, 8)

local btnResetSpeed = Instance.new("TextButton")
btnResetSpeed.Size = UDim2.new(0, 40, 1, 0)
btnResetSpeed.Position = UDim2.new(0, 250, 0, 0)
btnResetSpeed.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
btnResetSpeed.Text = "↺"
btnResetSpeed.TextColor3 = Color3.new(1, 1, 1)
btnResetSpeed.Font = Enum.Font.GothamBold
btnResetSpeed.TextSize = 24
btnResetSpeed.ZIndex = 10
btnResetSpeed.Parent = panelFrente
Instance.new("UICorner", btnResetSpeed).CornerRadius = UDim.new(0, 8)

txtFrente.Focused:Connect(function()
	txtFrente.Text = tostring(jetSpeed)
end)
txtFrente.FocusLost:Connect(function()
	local num = tonumber(txtFrente.Text)
	if num and num > 0 then
		jetSpeed = num
	end
	txtFrente.Text = tostring(jetSpeed)
end)

btnResetSpeed.MouseButton1Click:Connect(function()
	jetSpeed = 100
	txtFrente.Text = tostring(jetSpeed)
end)

-- ============================================================
-- PAINEL DE VELOCIDADE: GIRO
-- ============================================================
local panelGiro = Instance.new("Frame")
panelGiro.Size = UDim2.new(0, 300, 0, 40)
panelGiro.Position = UDim2.new(0.5, -150, 0, 65)
panelGiro.BackgroundTransparency = 1
panelGiro.Parent = controlsFrame

local btnGiroDown = Instance.new("TextButton")
btnGiroDown.Size = UDim2.new(0, 40, 1, 0)
btnGiroDown.Position = UDim2.new(0, 0, 0, 0)
btnGiroDown.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
btnGiroDown.Text = "⏬"
btnGiroDown.TextColor3 = Color3.new(1, 1, 1)
btnGiroDown.Font = Enum.Font.GothamBold
btnGiroDown.TextSize = 20
btnGiroDown.ZIndex = 10
btnGiroDown.Parent = panelGiro
Instance.new("UICorner", btnGiroDown).CornerRadius = UDim.new(0, 8)

local lblGiro = Instance.new("TextLabel")
lblGiro.Size = UDim2.new(0, 140, 1, 0)
lblGiro.Position = UDim2.new(0, 50, 0, 0)
lblGiro.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
lblGiro.Text = "Giro: " .. tostring(turnSpeed)
lblGiro.TextColor3 = Color3.fromRGB(255, 165, 0)
lblGiro.Font = Enum.Font.GothamBold
lblGiro.TextSize = 14
lblGiro.ZIndex = 10
lblGiro.Parent = panelGiro
Instance.new("UICorner", lblGiro).CornerRadius = UDim.new(0, 8)

local btnGiroUp = Instance.new("TextButton")
btnGiroUp.Size = UDim2.new(0, 40, 1, 0)
btnGiroUp.Position = UDim2.new(0, 200, 0, 0)
btnGiroUp.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
btnGiroUp.Text = "⏫"
btnGiroUp.TextColor3 = Color3.new(1, 1, 1)
btnGiroUp.Font = Enum.Font.GothamBold
btnGiroUp.TextSize = 20
btnGiroUp.ZIndex = 10
btnGiroUp.Parent = panelGiro
Instance.new("UICorner", btnGiroUp).CornerRadius = UDim.new(0, 8)

local btnResetGiro = Instance.new("TextButton")
btnResetGiro.Size = UDim2.new(0, 40, 1, 0)
btnResetGiro.Position = UDim2.new(0, 250, 0, 0)
btnResetGiro.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
btnResetGiro.Text = "↺"
btnResetGiro.TextColor3 = Color3.new(1, 1, 1)
btnResetGiro.Font = Enum.Font.GothamBold
btnResetGiro.TextSize = 24
btnResetGiro.ZIndex = 10
btnResetGiro.Parent = panelGiro
Instance.new("UICorner", btnResetGiro).CornerRadius = UDim.new(0, 8)

btnResetGiro.MouseButton1Click:Connect(function()
	turnSpeed = 90
	lblGiro.Text = "Giro: " .. tostring(turnSpeed)
end)

-- ============================================================
-- BOTÕES RÉ E STOP
-- ============================================================
local btnReverse = Instance.new("TextButton")
btnReverse.Size = UDim2.new(0, 100, 0, 45)
btnReverse.Position = UDim2.new(0, 20, 1, -115)
btnReverse.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
btnReverse.Text = "RÉ: OFF"
btnReverse.TextColor3 = Color3.new(1, 1, 1)
btnReverse.Font = Enum.Font.GothamBold
btnReverse.TextSize = 16
btnReverse.ZIndex = 10
btnReverse.Parent = controlsFrame
Instance.new("UICorner", btnReverse).CornerRadius = UDim.new(0, 8)

local btnStop = Instance.new("TextButton")
btnStop.Size = UDim2.new(0, 100, 0, 45)
btnStop.Position = UDim2.new(0, 20, 1, -60)
btnStop.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
btnStop.Text = "STOP: OFF"
btnStop.TextColor3 = Color3.new(1, 1, 1)
btnStop.Font = Enum.Font.GothamBold
btnStop.TextSize = 16
btnStop.ZIndex = 10
btnStop.Parent = controlsFrame
Instance.new("UICorner", btnStop).CornerRadius = UDim.new(0, 8)

-- ============================================================
-- FUNÇÃO AUXILIAR PARA CRIAR ANALÓGICOS REUTILIZÁVEIS
-- ============================================================
local function createAnalogStick(opts)
	local base = Instance.new("Frame")
	base.Name = opts.name or "AnalogBase"
	base.Size = UDim2.fromOffset(opts.size or 156, opts.size or 156)
	base.Position = opts.position
	base.BackgroundColor3 = opts.baseColor or Color3.fromRGB(20, 20, 28)
	base.BackgroundTransparency = 0.35
	base.Visible = opts.visible ~= false
	base.ZIndex = opts.zIndex or 8
	base.Parent = controlsFrame
	Instance.new("UICorner", base).CornerRadius = UDim.new(1, 0)

	local baseStroke = Instance.new("UIStroke", base)
	baseStroke.Color = Color3.fromRGB(255, 255, 255)
	baseStroke.Thickness = 1.5
	baseStroke.Transparency = 0.65

	local knobSize = opts.knobSize or 62
	local knobBtn = Instance.new("TextButton")
	knobBtn.Name = "Knob"
	knobBtn.Size = UDim2.fromOffset(knobSize, knobSize)
	knobBtn.Position = UDim2.new(0.5, -knobSize * 0.5, 0.5, -knobSize * 0.5)
	knobBtn.BackgroundColor3 = opts.knobColor or Color3.fromRGB(75, 85, 115)
	knobBtn.BackgroundTransparency = 0.1
	knobBtn.Text = ""
	knobBtn.AutoButtonColor = false
	knobBtn.ZIndex = (opts.zIndex or 8) + 2
	knobBtn.Parent = base
	Instance.new("UICorner", knobBtn).CornerRadius = UDim.new(1, 0)

	local kStroke = Instance.new("UIStroke", knobBtn)
	kStroke.Color = Color3.new(1, 1, 1)
	kStroke.Thickness = 1.5
	kStroke.Transparency = 0.4

	local activeInput = nil
	local maxTravel = opts.maxTravel or 44
	local deadzone = opts.deadzone or 0.12

	local function reset()
		activeInput = nil
		opts.onVector(Vector2.zero)
		TweenService:Create(knobBtn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Position = UDim2.new(0.5, -knobSize * 0.5, 0.5, -knobSize * 0.5),
		}):Play()
	end

	local function updateFromPos(screenPos)
		local center = base.AbsolutePosition + (base.AbsoluteSize * 0.5)
		local offset = Vector2.new(screenPos.X - center.X, screenPos.Y - center.Y)
		local dist = offset.Magnitude

		local clamped = offset
		if dist > maxTravel and dist > 0 then
			clamped = offset.Unit * maxTravel
		end

		knobBtn.Position = UDim2.fromOffset(
			(base.AbsoluteSize.X * 0.5) + clamped.X - (knobSize * 0.5),
			(base.AbsoluteSize.Y * 0.5) + clamped.Y - (knobSize * 0.5)
		)

		local norm = clamped / maxTravel
		local xVal = math.abs(norm.X) < deadzone and 0 or norm.X
		local yVal = math.abs(norm.Y) < deadzone and 0 or -norm.Y
		opts.onVector(Vector2.new(math.clamp(xVal, -1, 1), math.clamp(yVal, -1, 1)))
	end

	local function beginDrag(input)
		if activeInput ~= nil then return end
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			activeInput = input
			updateFromPos(input.Position)
		end
	end

	base.InputBegan:Connect(beginDrag)
	knobBtn.InputBegan:Connect(beginDrag)

	UserInputService.InputChanged:Connect(function(input)
		if activeInput and input == activeInput then
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
				updateFromPos(input.Position)
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if activeInput and input == activeInput then
			reset()
		end
	end)

	return {
		base = base,
		knob = knobBtn,
		reset = reset,
	}
end

-- ============================================================
-- ANALÓGICO DO MODO STOP (SUBSTITUI OS BOTÕES DE MOVIMENTAR PARADO)
-- ============================================================
local stopAnalog = createAnalogStick({
	name = "StopAnalogBase",
	size = 144,
	knobSize = 56,
	maxTravel = 40,
	position = UDim2.new(0, 130, 1, -164),
	baseColor = Color3.fromRGB(35, 22, 26),
	knobColor = Color3.fromRGB(200, 75, 75),
	visible = false,
	zIndex = 10,
	onVector = function(vec)
		stopAnalogVector = vec
	end,
})

-- ============================================================
-- ANALÓGICO PRINCIPAL + BOTÃO RESET FORA DO ANALÓGICO
-- ============================================================
local mainAnalog = createAnalogStick({
	name = "AnalogBase",
	size = 156,
	knobSize = 62,
	maxTravel = 44,
	position = UDim2.new(1, -176, 1, -176),
	baseColor = Color3.fromRGB(20, 20, 28),
	knobColor = Color3.fromRGB(75, 85, 115),
	visible = true,
	zIndex = 8,
	onVector = function(vec)
		analogVector = vec
	end,
})

local btnReset = Instance.new("TextButton")
btnReset.Name = "ResetOrientation"
btnReset.Size = UDim2.fromOffset(42, 42)
btnReset.Position = UDim2.new(1, -119, 1, -224)
btnReset.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
btnReset.BackgroundTransparency = 0.1
btnReset.Text = "🔄"
btnReset.TextColor3 = Color3.fromRGB(255, 255, 255)
btnReset.Font = Enum.Font.GothamBold
btnReset.TextSize = 20
btnReset.ZIndex = 10
btnReset.Parent = controlsFrame
Instance.new("UICorner", btnReset).CornerRadius = UDim.new(0, 10)

-- ============================================================
-- CONFIGURAÇÃO DOS BOTÕES
-- ============================================================
btnFrenteUp.MouseButton1Click:Connect(function()
	jetSpeed = jetSpeed + 10
	txtFrente.Text = tostring(jetSpeed)
end)
btnFrenteDown.MouseButton1Click:Connect(function()
	jetSpeed = math.max(10, jetSpeed - 10)
	txtFrente.Text = tostring(jetSpeed)
end)
btnGiroUp.MouseButton1Click:Connect(function()
	turnSpeed = turnSpeed + 10
	lblGiro.Text = "Giro: " .. tostring(turnSpeed)
end)
btnGiroDown.MouseButton1Click:Connect(function()
	turnSpeed = math.max(10, turnSpeed - 10)
	lblGiro.Text = "Giro: " .. tostring(turnSpeed)
end)

btnReverse.MouseButton1Click:Connect(function()
	isReverse = not isReverse
	if isReverse then
		btnReverse.Text = "RÉ: ON"
		btnReverse.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
	else
		btnReverse.Text = "RÉ: OFF"
		btnReverse.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	end
end)

btnStop.MouseButton1Click:Connect(function()
	isStopped = not isStopped
	if isStopped then
		btnStop.Text = "STOP: ON"
		btnStop.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
		stopAnalog.base.Visible = true
	else
		btnStop.Text = "STOP: OFF"
		btnStop.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
		stopAnalog.base.Visible = false
		stopAnalog.reset()
	end
end)

btnReset.MouseButton1Click:Connect(function()
	if planeRot then
		local look = planeRot.LookVector
		local flatLook = Vector3.new(look.X, 0, look.Z)
		if flatLook.Magnitude > 0.001 then
			planeRot = CFrame.lookAt(Vector3.new(0, 0, 0), flatLook.Unit)
		else
			planeRot = CFrame.new()
		end
	end
end)

-- ============================================================
-- LÓGICA DO JET
-- ============================================================
local function unanchorVehicle(model)
	for _, p in ipairs(model:GetDescendants()) do
		if p:IsA("BasePart") and p.Anchored then
			table.insert(unanchoredParts, p)
			p.Anchored = false
		end
	end
end

local function cleanup()
	if alignOrient then
		alignOrient:Destroy()
		alignOrient = nil
	end
	if attach then
		attach:Destroy()
		attach = nil
	end
	if bodyVel then
		bodyVel:Destroy()
		bodyVel = nil
	end

	mainAnalog.reset()
	stopAnalog.reset()
	planeRot = nil

	local char = LP.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.AutoRotate = true
		end
	end
end

local function setState(on)
	enabled = on

	TweenService:Create(toggleBtn, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
		BackgroundColor3 = on and Color3.fromRGB(55, 195, 95) or Color3.fromRGB(210, 55, 55),
	}):Play()

	TweenService:Create(knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = on and KNOB_ON or KNOB_OFF,
	}):Play()

	if on then
		controlsFrame.Visible = true
		txtFrente.Text = tostring(jetSpeed)
		lblGiro.Text = "Giro: " .. tostring(turnSpeed)

		if isReverse then
			btnReverse.Text = "RÉ: ON"
			btnReverse.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
		else
			btnReverse.Text = "RÉ: OFF"
			btnReverse.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
		end

		if isStopped then
			btnStop.Text = "STOP: ON"
			btnStop.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
			stopAnalog.base.Visible = true
		else
			btnStop.Text = "STOP: OFF"
			btnStop.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
			stopAnalog.base.Visible = false
			stopAnalog.reset()
		end
	else
		controlsFrame.Visible = false
		cleanup()
	end
end

-- ============================================================
-- ARRASTO E TOQUE DO SWITCH (SEM COOLDOWN)
-- ============================================================
local draggingSwitch, hasMovedSwitch = false, false
local dragStartSwitch, frameStartSwitch
local DragThreshold = 10

switchContainer.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		draggingSwitch = true
		hasMovedSwitch = false
		dragStartSwitch = input.Position
		frameStartSwitch = switchContainer.Position
	end
end)

toggleBtn.MouseButton1Click:Connect(function()
	if not draggingSwitch and not hasMovedSwitch then
		setState(not enabled)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not draggingSwitch then return end
	if input.UserInputType ~= Enum.UserInputType.MouseMovement
		and input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end
	if not dragStartSwitch or not frameStartSwitch then return end

	local delta = input.Position - dragStartSwitch
	if not hasMovedSwitch
		and (math.abs(delta.X) > DragThreshold or math.abs(delta.Y) > DragThreshold) then
		hasMovedSwitch = true
	end

	if hasMovedSwitch then
		switchContainer.Position = UDim2.new(
			frameStartSwitch.X.Scale,
			frameStartSwitch.X.Offset + delta.X,
			frameStartSwitch.Y.Scale,
			frameStartSwitch.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if not draggingSwitch then return end
	if input.UserInputType ~= Enum.UserInputType.MouseButton1
		and input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end

	draggingSwitch, hasMovedSwitch = false, false
	dragStartSwitch, frameStartSwitch = nil, nil
end)

-- ============================================================
-- LOOP: Movimento
-- ============================================================
RunService.RenderStepped:Connect(function(dt)
	if not enabled then return end

	local char = LP.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end

	hum.AutoRotate = false

	local seat = hum.SeatPart
	local targetPart

	if seat and (seat:IsA("VehicleSeat") or seat:IsA("Seat")) then
		targetPart = seat
		if seat.Anchored then seat.Anchored = false end
		local model = seat:FindFirstAncestorOfClass("Model")
		if model and #unanchoredParts == 0 then
			unanchorVehicle(model)
		end
	else
		targetPart = hrp
	end

	if not planeRot then
		planeRot = targetPart.CFrame - targetPart.CFrame.Position
	end

	if not alignOrient or alignOrient.Parent ~= targetPart then
		if alignOrient then alignOrient:Destroy() end
		if attach then attach:Destroy() end

		attach = Instance.new("Attachment")
		attach.Parent = targetPart

		alignOrient = Instance.new("AlignOrientation")
		alignOrient.Mode = Enum.OrientationAlignmentMode.OneAttachment
		alignOrient.Attachment0 = attach
		alignOrient.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
		alignOrient.Responsiveness = 200
		alignOrient.RigidityEnabled = true
		alignOrient.Parent = targetPart
	end

	if not bodyVel or bodyVel.Parent ~= targetPart then
		if bodyVel then bodyVel:Destroy() end
		bodyVel = Instance.new("BodyVelocity")
		bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bodyVel.Parent = targetPart
	end

	local radTurn = math.rad(turnSpeed)

	if isStopped then
		-- Analógico do STOP: X gira (yaw), Y move frente/trás
		local stopYaw = -stopAnalogVector.X * radTurn * dt
		if stopYaw ~= 0 then
			planeRot = planeRot * CFrame.Angles(0, stopYaw, 0)
		end

		local moveDir = Vector3.zero
		if math.abs(stopAnalogVector.Y) > 0 then
			moveDir = moveDir + (planeRot.LookVector * stopAnalogVector.Y)
		end

		-- Analógico principal no modo STOP: Y sobe/desce, X strafe lateral
		if math.abs(analogVector.Y) > 0 then
			moveDir = moveDir + (planeRot.UpVector * analogVector.Y)
		end
		if math.abs(analogVector.X) > 0 then
			moveDir = moveDir + (planeRot.RightVector * analogVector.X)
		end

		if moveDir.Magnitude > 1 then
			moveDir = moveDir.Unit
		end

		bodyVel.Velocity = moveDir * (jetSpeed * 0.5)
	else
		-- Analógico para baixo (analogVector.Y < 0) sobe o nariz (pitch positivo)
		-- Analógico para cima (analogVector.Y > 0) desce o nariz (pitch negativo)
		local pitch = -analogVector.Y * radTurn * dt
		local yaw = -analogVector.X * radTurn * dt

		if pitch ~= 0 or yaw ~= 0 then
			planeRot = planeRot * CFrame.Angles(pitch, yaw, 0)
		end

		local currentMoveSpeed = isReverse and -jetSpeed or jetSpeed
		bodyVel.Velocity = planeRot.LookVector * currentMoveSpeed
	end

	alignOrient.CFrame = CFrame.new(targetPart.Position) * planeRot
end)
]==]},
{"MENU", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-HEXAGUI-V6-V7-Hotfix-Keyless-v1-lite-version-Universal-245274"))()'},
{"NORMAL MENU", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Simple-Cheat-Menu-V1-244120"))()'},
{"FLY SUPER", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Homelander-script-242112"))()'},
{"TOXIC FLY GUI", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-TOXIC-FLY-GUI-universal-235340"))()'},
{"FLY GUI V1", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Fly-gui-VH-47434"))()'},
{"FLY", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-HD-Admin-Fly-60269"))()'},
{"FLY REMASTER", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Mobile-Fly-V1-45764"))()'},
{"FLY OUTRO", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-fly-v3-by-hibatzzz-243731"))()'},
{"OLD DELTA", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Old-Delta-Modified-86733"))()'},
{"DELTA X", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-New-Delta-X-Ui-135368"))()'},
{"DELTA RAINBOW", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Delta-X-Rainbow-Icon-66658"))()'},
{"RED DELTA", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Delta-X-Change-Icon-Color-72505"))()'},
{"DELTA NEW UI", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-New-Delta-Ui-vibecoded-235673"))()'},
{"DELTA REMASTER", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Universal-Delta-remaster-script-232813"))()'},
{"BUILD A PLANE", 'loadstring(game:HttpGet("https://scriptblox.com/raw/UPD-Build-A-Plane-Build-a-Plane-BEST-SCRIPT-48810"))()'},
{"VEHICLE SPEED 1", 'loadstring(game:HttpGet("https://pastefy.app/omfCDc5G/raw"))()'},
{"SPEED CAR CHANGER", 'loadstring(game:HttpGet("https://pastebin.com/raw/VpD0HN5S"))()'},
{"EXAGERED HUB", [==[
-- EXAGERED HUB|PAID v21 (Elerium v2 UI) - United Muscles - Arceus X Neo Mobile
local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/memejames/elerium-v2-ui-library//main/Library", true))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local lp = Players.LocalPlayer

-- ===== CONFIG =====
local TITLE = "EXAGERED HUB|PAID"
local OLD_TITLES = {"EXAGERED HUB|PAID", "United Muscles Hub | Auto Farm"}
local WINDOW_W, WINDOW_H = 0.80, 0.85
local TRAIN_SPEED = 20
local REBIRTH_SPEED = 3
local REBIRTH_TARGET = math.huge   -- alvo de rebirths (usado só pelo Auto Rebirth Target)
local BURST_CAP = 100
local RATE = {punch = 1/TRAIN_SPEED, weight = 1/TRAIN_SPEED, pushup = 1/TRAIN_SPEED,
              all = 1/TRAIN_SPEED, rock = 1/TRAIN_SPEED, rebirth = 1/REBIRTH_SPEED}
local SPEED_VALUE = 200
local TAP_ENABLED = true
local TAP_INTERVAL = 0.12
local REC_SECONDS = 8
local ROCK_KEYWORD = "rock"
local ONLY_AFFORDABLE = true
local ROCK_RESCAN = 4

local KEYWORDS = {
    punch = {"punch", "soco", "punho", "fist", "attack", "hit"},
    weight = {"weight", "dumbbell", "barbell", "halter", "haltere", "peso", "lift", "train", "workout"},
    pushup = {"pushup", "push up", "push-up", "flex", "flexao", "flexão"},
    rebirth = {"rebirth", "renasc"},
}
local TOOL_WORDS = {
    punch = {"punch", "soco", "punho", "fist"},
    weight = {"weight", "dumbbell", "barbell", "halter", "haltere", "peso"},
    pushup = {"pushup", "push up", "flex"},
}
local STATION_WORDS = {"train", "bench", "supino", "weight", "dumbbell", "barbell", "press", "pushup", "push up",
    "pull", "chin", "bar", "barra", "squat", "agach", "treadmill", "esteira", "punching", "saco", "bag",
    "lift", "workout", "flex", "muscle", "gym", "ginasio", "ginásio"}
local BLACKLIST = {"shop", "loja", "buy", "compra", "rebirth", "renasc", "trade", "troca", "gem", "code",
    "codigo", "teleport", "portal", "egg", "pack", "pacote", "fight", "luta", "claim", "reward",
    "elevator", "elevador", "rei dos"}
local NOISE = {"camera", "ping", "heartbeat", "mouse", "analytic", "chat", "walk", "jump"}

local state = {punch = false, weight = false, pushup = false, all = false,
               rebirth = false, rebirthTarget = false, rock = false,
               loop = false, speed = false, afk = false, kick = false}
local captured = {}
local ACTIONS = {"punch", "weight", "pushup"}
local recordedTrain, recordedRebirth = {}, {}
local recBuffer, recSeen, recTarget = nil, {}, nil
local replaying = false
local hookMethod, hookCalls = "nenhum", 0

-- Remove janelas antigas
pcall(function()
    for _, root in ipairs({gethui and gethui(), game:GetService("CoreGui"), lp:FindFirstChild("PlayerGui")}) do
        if root then
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("TextLabel") then
                    for _, t in ipairs(OLD_TITLES) do
                        if d.Text == t then
                            local sg = d:FindFirstAncestorOfClass("ScreenGui")
                            if sg then sg:Destroy() end
                        end
                    end
                end
            end
        end
    end
end)

-- ===== UI (Elerium v2, vermelha e grande) =====
local cam0 = workspace.CurrentCamera
local vp = cam0 and cam0.ViewportSize or Vector2.new(800, 400)
local window = library:AddWindow(TITLE, {
    main_color = Color3.fromRGB(190, 30, 20),
    min_size = Vector2.new(math.floor(vp.X * WINDOW_W), math.floor(vp.Y * WINDOW_H)),
    can_resize = false,
})

local tabTreino = window:AddTab("Treino")
local tabRebirth = window:AddTab("Rebirth")
local tabRock = window:AddTab("Rock")
local tabJogador = window:AddTab("Jogador")
local tabGravar = window:AddTab("Gravar")

local statusLabels = {}
local function setStatus(text)
    for _, l in ipairs(statusLabels) do
        pcall(function() l.Text = text end)
    end
end
local function addStatus(tab)
    local l = tab:AddLabel("Status: pronto")
    table.insert(statusLabels, l)
end

-- ===== Barra vermelha: título no meio + "C" no lugar da seta (só na barra) =====
local function customizeUI()
    task.wait(0.8)
    local roots = {}
    pcall(function() if gethui then table.insert(roots, gethui()) end end)
    pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
    local pg = lp:FindFirstChild("PlayerGui")
    if pg then table.insert(roots, pg) end

    for _, root in ipairs(roots) do
        for _, d in ipairs(root:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text == TITLE then
                pcall(function()
                    d.TextXAlignment = Enum.TextXAlignment.Center
                    d.AnchorPoint = Vector2.new(0.5, d.AnchorPoint.Y)
                    d.Position = UDim2.new(0.5, 0, d.Position.Y.Scale, d.Position.Y.Offset)
                end)
                local top = d.AbsolutePosition.Y
                local bottom = top + d.AbsoluteSize.Y
                local win = d:FindFirstAncestorOfClass("ScreenGui") or d.Parent
                for _, b in ipairs(win:GetDescendants()) do
                    if (b:IsA("ImageButton") or b:IsA("TextButton")) and b ~= d then
                        local cy = b.AbsolutePosition.Y + b.AbsoluteSize.Y / 2
                        local inBar = cy >= top - 4 and cy <= bottom + 4
                        if inBar and b.AbsoluteSize.X <= 70 and b.AbsoluteSize.Y <= 70
                        and not b:FindFirstChild("UM_C") then
                            if b:IsA("ImageButton") then pcall(function() b.ImageTransparency = 1 end) end
                            for _, c in ipairs(b:GetChildren()) do
                                if c:IsA("ImageLabel") or c:IsA("ImageButton") then
                                    pcall(function() c.ImageTransparency = 1 end)
                                end
                            end
                            if b:IsA("TextButton") then
                                pcall(function()
                                    b.Text = "C"
                                    b.TextColor3 = Color3.new(1, 1, 1)
                                    b.Font = Enum.Font.GothamBold
                                    b.TextSize = 20
                                end)
                            else
                                local t = Instance.new("TextLabel")
                                t.Name = "UM_C"
                                t.Size = UDim2.new(1, 0, 1, 0)
                                t.BackgroundTransparency = 1
                                t.Text = "C"
                                t.TextColor3 = Color3.new(1, 1, 1)
                                t.Font = Enum.Font.GothamBold
                                t.TextSize = 20
                                t.ZIndex = (b.ZIndex or 1) + 1
                                t.Parent = b
                            end
                        end
                    end
                end
                return
            end
        end
    end
end

-- ===== Parser dos textboxes (ilimitado, max, inf, 1k, 1m...) =====
local MULT = {k = 1e3, m = 1e6, b = 1e9, t = 1e12}
local INF_WORDS = {max = true, maximo = true, ["máximo"] = true, inf = true, infinito = true, infinity = true}

local function parseNum(s)
    s = (tostring(s):lower():gsub("%s", ""):gsub(",", "."))
    if INF_WORDS[s] then return math.huge end
    local num, suf = s:match("^([%d%.e%+%-]+)([kmbt]?)$")
    if not num then return nil end
    local n = tonumber(num)
    if not n then return nil end
    if suf ~= "" then n = n * MULT[suf] end
    if n <= 0 then return nil end
    return n
end
local function fmt(n)
    if n == math.huge then return "INF" end
    if n >= 1e6 then return string.format("%.3g", n) end
    if n == math.floor(n) then return tostring(math.floor(n)) end
    return string.format("%.2f", n)
end

-- ===== Loop Position (posição + postura) =====
local lockCF, lockAnims, myTracks = nil, {}, {}

local function capturePose()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) then return false end
    lockCF = hrp.CFrame
    lockAnims = {}
    local animator = hum:FindFirstChildOfClass("Animator")
    if animator then
        for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
            if tr.Animation and tr.Animation.AnimationId ~= "" then
                table.insert(lockAnims, {id = tr.Animation.AnimationId, t = tr.TimePosition, prio = tr.Priority})
            end
        end
    end
    return true
end
local function clearTracks()
    for _, tr in ipairs(myTracks) do pcall(function() tr:Stop(0) tr:Destroy() end) end
    myTracks = {}
end
local function applyPose(char)
    local hum = char:WaitForChild("Humanoid", 10)
    local hrp = char:WaitForChild("HumanoidRootPart", 10)
    if not (hum and hrp) then return end
    local animator = hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 5)
    if not animator then return end
    local animate = char:FindFirstChild("Animate")
    if animate then pcall(function() animate.Disabled = true end) end
    hum.AutoRotate = false
    clearTracks()
    for _, a in ipairs(lockAnims) do
        local obj = Instance.new("Animation")
        obj.AnimationId = a.id
        local ok, tr = pcall(function() return animator:LoadAnimation(obj) end)
        if ok and tr then
            pcall(function() tr.Priority = a.prio end)
            tr:Play(0, 1, 0)
            tr.TimePosition = a.t
            tr:AdjustSpeed(0)
            table.insert(myTracks, tr)
        end
    end
end
local function releasePose()
    clearTracks()
    local char = lp.Character
    if char then
        local animate = char:FindFirstChild("Animate")
        if animate then pcall(function() animate.Disabled = false end) end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
    end
end

-- ===== Contador de rebirths (lê leaderstats / valores do jogador) =====
local rbObj, rbLastSearch = nil, 0
local function getRebirths()
    if rbObj and rbObj.Parent then
        local ok, v = pcall(function() return rbObj.Value end)
        if ok and type(v) == "number" then return v end
    end
    if os.clock() - rbLastSearch < 3 then return nil end
    rbLastSearch = os.clock()
    for _, root in ipairs({lp:FindFirstChild("leaderstats"), lp}) do
        if root then
            for _, v in ipairs(root:GetDescendants()) do
                if v:IsA("ValueBase") then
                    local n = string.lower(v.Name)
                    if string.find(n, "rebirth", 1, true) or string.find(n, "renasc", 1, true) then
                        local ok, val = pcall(function() return v.Value end)
                        if ok and type(val) == "number" then rbObj = v return val end
                    end
                end
            end
        end
    end
    return nil
end

-- ===== Durabilidade (para saber quais rochas você aguenta) =====
local durObj, durLastSearch = nil, 0
local function getMyDurability()
    if durObj and durObj.Parent then
        local ok, v = pcall(function() return durObj.Value end)
        if ok and type(v) == "number" then return v end
    end
    if os.clock() - durLastSearch < 3 then return nil end
    durLastSearch = os.clock()
    for _, root in ipairs({lp:FindFirstChild("leaderstats"), lp}) do
        if root then
            for _, v in ipairs(root:GetDescendants()) do
                if v:IsA("ValueBase") and string.find(string.lower(v.Name), "durab", 1, true) then
                    local ok, val = pcall(function() return v.Value end)
                    if ok and type(val) == "number" then durObj = v return val end
                end
            end
        end
    end
    return nil
end

-- ===== ABA TREINO =====
tabTreino:AddTextBox("Velocidade treino /s (max, inf, 1k)", function(text)
    local n = parseNum(text)
    if not n then setStatus("Valor inválido. Use número, 1k, 1m, 1e9, max ou inf.") return end
    TRAIN_SPEED = n
    local i = (n == math.huge) and 0 or (1 / n)
    RATE.punch, RATE.weight, RATE.pushup, RATE.all, RATE.rock = i, i, i, i, i
    setStatus(n == math.huge and ("Treino: MÁXIMO (" .. BURST_CAP .. "/frame)") or ("Treino: " .. fmt(n) .. " por segundo"))
end)

tabTreino:AddSwitch("Auto Punch Fast", function(b) state.punch = b end)
tabTreino:AddSwitch("Auto Weight Fast", function(b) state.weight = b end)
tabTreino:AddSwitch("Auto Flexões", function(b) state.pushup = b end)
tabTreino:AddSwitch("Auto Treinar Tudo", function(b) state.all = b end)
addStatus(tabTreino)

-- ===== ABA REBIRTH =====
tabRebirth:AddTextBox("Velocidade rebirth /s (max, inf, 1k)", function(text)
    local n = parseNum(text)
    if not n then setStatus("Valor inválido. Use número, 1k, 1m, 1e9, max ou inf.") return end
    REBIRTH_SPEED = n
    RATE.rebirth = (n == math.huge) and 0 or (1 / n)
    setStatus(n == math.huge and ("Rebirth: MÁXIMO (" .. BURST_CAP .. "/frame)") or ("Rebirth: " .. fmt(n) .. " por segundo"))
end)

tabRebirth:AddTextBox("Rebirth alvo (número total onde parar)", function(text)
    local n = parseNum(text)
    if not n then setStatus("Valor inválido. Use número, 1k, 1m, max ou inf.") return end
    REBIRTH_TARGET = n
    local cur = getRebirths()
    if n == math.huge then
        setStatus("Alvo infinito: o Auto Rebirth Target não vai disparar. Digite um número.")
    elseif cur then
        setStatus(("Rebirth alvo: %s (você tem %s)"):format(fmt(n), fmt(cur)))
    else
        setStatus("Alvo " .. fmt(n) .. " salvo, mas não achei o contador de rebirths do jogo.")
    end
end)

tabRebirth:AddButton("Ver rebirths atuais", function()
    local cur = getRebirths()
    setStatus(cur and ("Rebirths atuais: " .. fmt(cur)) or "Não achei o contador de rebirths do jogo.")
end)

local rebirthTargetSwitch = tabRebirth:AddSwitch("Auto Rebirth Target (para no alvo)", function(b)
    state.rebirthTarget = b
    if b then
        local cur = getRebirths()
        if REBIRTH_TARGET == math.huge then
            setStatus("Defina o Rebirth alvo (um número) antes de usar.")
        elseif cur then
            setStatus(("Indo de %s até %s rebirths"):format(fmt(cur), fmt(REBIRTH_TARGET)))
        end
    end
end)

local rebirthSwitch = tabRebirth:AddSwitch("Auto Max Rebirth (sem parar)", function(b) state.rebirth = b end)
addStatus(tabRebirth)

-- ===== ABA ROCK (sempre a rocha mais perto que dá pra bater) =====
local rockList, rockTarget, rockLastScan = {}, nil, 0
local needCache = {}

local function rockPartOf(o)
    if o:IsA("BasePart") then return o end
    if o:IsA("Model") then return o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true) end
end
local function isPlayerStuff(o)
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character and o:IsDescendantOf(p.Character) then return true end
    end
    return false
end

local function rockNeed(o)
    local c = needCache[o]
    if c ~= nil then return c or nil end
    local found = false
    for _, v in ipairs(o:GetDescendants()) do
        if v:IsA("ValueBase") then
            local n = string.lower(v.Name)
            if string.find(n, "durab", 1, true) or string.find(n, "need", 1, true) or string.find(n, "requir", 1, true) then
                local ok, val = pcall(function() return v.Value end)
                if ok and type(val) == "number" then found = val break end
            end
        end
    end
    if not found then
        for name, val in pairs(o:GetAttributes()) do
            local n = string.lower(name)
            if type(val) == "number" and (string.find(n, "durab", 1, true) or string.find(n, "need", 1, true) or string.find(n, "requir", 1, true)) then
                found = val break
            end
        end
    end
    needCache[o] = found
    return found or nil
end

local function canPunch(o)
    if not ONLY_AFFORDABLE then return true end
    local need = rockNeed(o)
    local mine = getMyDurability()
    if need and mine then return mine >= need end
    return true
end

local function scanRocks()
    local kw = string.lower(ROCK_KEYWORD)
    local list, n = {}, 0
    for _, o in ipairs(workspace:GetDescendants()) do
        n += 1
        if n % 2000 == 0 then task.wait() end
        if (o:IsA("Model") or o:IsA("BasePart")) and string.find(string.lower(o.Name), kw, 1, true) then
            local par = o.Parent
            local parentMatches = par and par ~= workspace and string.find(string.lower(par.Name), kw, 1, true)
            if not parentMatches and not isPlayerStuff(o) and rockPartOf(o) then
                table.insert(list, o)
            end
        end
    end
    rockList = list
    rockLastScan = os.clock()
end

local function pickNearestRock()
    local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local best, bd
    for _, o in ipairs(rockList) do
        if o.Parent then
            local p = rockPartOf(o)
            if p and canPunch(o) then
                local d = (p.Position - hrp.Position).Magnitude
                if not bd or d < bd then best, bd = o, d end
            end
        end
    end
    rockTarget = best
    return best, bd
end

local function teleportToRock()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (hrp and rockTarget and rockTarget.Parent) then return false end
    local p = rockPartOf(rockTarget)
    if not p then return false end
    local pos = p.Position
    local dist = (pos - hrp.Position).Magnitude
    if dist > 14 then
        local from = pos + Vector3.new(0, 2, 5)
        hrp.CFrame = CFrame.lookAt(from, Vector3.new(pos.X, from.Y, pos.Z))
    end
    return true
end

tabRock:AddTextBox("Filtro do nome da rocha (padrão: rock)", function(text)
    text = tostring(text):gsub("^%s+", ""):gsub("%s+$", "")
    if text == "" then setStatus("Digite uma palavra do nome da rocha.") return end
    ROCK_KEYWORD = text
    rockTarget = nil
    task.spawn(function()
        scanRocks()
        local r = pickNearestRock()
        setStatus(r and ("Rocha mais perto: " .. r.Name .. " (" .. #rockList .. " achadas)") or ("Nenhuma rocha batível com '" .. text .. "'."))
    end)
end)

local affordSwitch = tabRock:AddSwitch("Ignorar rochas fortes demais", function(b)
    ONLY_AFFORDABLE = b
    needCache = {}
end)
pcall(function() affordSwitch:Set(true) end)

tabRock:AddButton("Achar rocha mais perto", function()
    task.spawn(function()
        scanRocks()
        local r = pickNearestRock()
        setStatus(r and ("Rocha mais perto: %s (%d achadas)"):format(r.Name, #rockList) or "Nenhuma rocha batível achada.")
    end)
end)

tabRock:AddButton("Teleportar pra rocha mais perto", function()
    task.spawn(function()
        scanRocks()
        local r = pickNearestRock()
        setStatus((r and teleportToRock()) and ("Teleportado: " .. r.Name) or "Nenhuma rocha batível achada.")
    end)
end)

tabRock:AddSwitch("Auto Punch Rock (sempre a mais perto)", function(b)
    state.rock = b
    if b then
        task.spawn(function()
            scanRocks()
            local r = pickNearestRock()
            setStatus(r and ("Auto Punch Rock: " .. r.Name .. " (" .. #rockList .. " achadas)") or "Nenhuma rocha batível achada.")
        end)
    end
end)
addStatus(tabRock)

-- ===== ABA JOGADOR =====
tabJogador:AddSwitch("Loop Position (trava posição e pose)", function(b)
    if b then
        if not capturePose() then setStatus("Personagem não encontrado.") return end
        state.loop = true
        applyPose(lp.Character)
    else
        state.loop = false
        releasePose()
    end
end)

local defaultSpeed = 16
tabJogador:AddSwitch("Loop Speed " .. SPEED_VALUE, function(b)
    state.speed = b
    local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if b then
        if hum and hum.WalkSpeed ~= SPEED_VALUE then defaultSpeed = hum.WalkSpeed end
    elseif hum then
        hum.WalkSpeed = defaultSpeed
    end
end)
tabJogador:AddSwitch("Anti AFK", function(b) state.afk = b end)
tabJogador:AddSwitch("Anti Kick", function(b) state.kick = b end)
addStatus(tabJogador)

-- ===== ABA GRAVAR =====
local function namesOf(list)
    local names = {}
    for _, r in ipairs(list) do
        local ok, n = pcall(function() return r.remote.Name end)
        if ok then table.insert(names, n) end
    end
    return #names > 0 and table.concat(names, ", ") or "nenhum"
end
local function updateStatus()
    setStatus(("Hook: %s | Treino: %s | Rebirth: %s"):format(hookMethod, namesOf(recordedTrain), namesOf(recordedRebirth)))
end

local function startRecording(target, msg)
    if recTarget then return end
    recBuffer, recSeen, recTarget = {}, {}, target
    local startCalls = hookCalls
    setStatus(msg)
    task.spawn(function()
        while recTarget == target do
            setStatus(("%s | Capturado: %d | chamadas: %d"):format(msg, #recBuffer, hookCalls - startCalls))
            task.wait(0.4)
        end
    end)
    task.delay(REC_SECONDS, function()
        if target == "train" then recordedTrain = recBuffer else recordedRebirth = recBuffer end
        local got = #recBuffer
        recTarget, recBuffer = nil, nil
        if got > 0 then
            updateStatus()
        elseif hookMethod == "nenhum" then
            setStatus("Seu executor não aceitou nenhum hook. Use só Treinar Tudo (estação/toque).")
        elseif hookCalls - startCalls == 0 then
            setStatus("Hook ativo (" .. hookMethod .. ") mas 0 chamadas: o treino pode usar toque/ProximityPrompt.")
        else
            setStatus("Houve chamadas, mas só de remotes ignorados. Me mande o nome dos remotes.")
        end
    end)
end

tabGravar:AddButton("Gravar treino (" .. REC_SECONDS .. "s)", function()
    startRecording("train", "Treine manualmente agora (barra, supino...)")
end)
tabGravar:AddButton("Gravar rebirth (" .. REC_SECONDS .. "s)", function()
    startRecording("rebirth", "Abra RENASCIMENTO, escolha MÁXIMO e confirme.")
end)
addStatus(tabGravar)

-- ===== Hook: grava remotes + anti kick (3 métodos) =====
local function isNoise(name)
    local n = string.lower(name)
    for _, w in ipairs(NOISE) do
        if string.find(n, w, 1, true) then return true end
    end
    return false
end

local nameCache = {}
local function classify(name)
    local v = nameCache[name]
    if v ~= nil then return v end
    local n = string.lower(name)
    for key, list in pairs(KEYWORDS) do
        for _, k in ipairs(list) do
            if string.find(n, k, 1, true) then nameCache[name] = key return key end
        end
    end
    nameCache[name] = false
    return false
end

local function handle(self, method, ...)
    if replaying then return end
    if method ~= "FireServer" and method ~= "InvokeServer" then return end
    hookCalls += 1
    local ok, name = pcall(function() return self.Name end)
    if not ok or type(name) ~= "string" then return end
    if recTarget and recBuffer and not recSeen[self] and not isNoise(name) and #recBuffer < 12 then
        recSeen[self] = true
        table.insert(recBuffer, {remote = self, args = {...}})
    end
    local key = classify(name)
    if key then captured[key] = {remote = self, args = {...}} end
end

local function installHooks()
    if hookmetamethod and getnamecallmethod then
        local ok = pcall(function()
            local old
            old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local method = getnamecallmethod()
                if state.kick and self == lp and string.lower(method) == "kick" then return end
                handle(self, method, ...)
                if setnamecallmethod then setnamecallmethod(method) end
                return old(self, ...)
            end))
        end)
        if ok then return "hookmetamethod" end
    end
    if hookfunction then
        local ok = pcall(function()
            local re = Instance.new("RemoteEvent")
            local rf = Instance.new("RemoteFunction")
            local oldFS, oldIS
            oldFS = hookfunction(re.FireServer, newcclosure(function(self, ...)
                handle(self, "FireServer", ...)
                return oldFS(self, ...)
            end))
            oldIS = hookfunction(rf.InvokeServer, newcclosure(function(self, ...)
                handle(self, "InvokeServer", ...)
                return oldIS(self, ...)
            end))
        end)
        if ok then return "hookfunction" end
    end
    if getrawmetatable and getnamecallmethod then
        local ok = pcall(function()
            local mt = getrawmetatable(game)
            local old = mt.__namecall
            if setreadonly then setreadonly(mt, false) end
            mt.__namecall = newcclosure(function(self, ...)
                local method = getnamecallmethod()
                if state.kick and self == lp and string.lower(method) == "kick" then return end
                handle(self, method, ...)
                if setnamecallmethod then setnamecallmethod(method) end
                return old(self, ...)
            end)
            if setreadonly then setreadonly(mt, true) end
        end)
        if ok then return "getrawmetatable" end
    end
    return "nenhum"
end

hookMethod = installHooks()
setStatus("Hook: " .. hookMethod .. (hookMethod == "nenhum" and " (gravação indisponível)" or " (OK)"))

-- ===== Helpers =====
local function fire(remote, args)
    pcall(function()
        if remote:IsA("RemoteEvent") then remote:FireServer(unpack(args))
        else remote:InvokeServer(unpack(args)) end
    end)
end

local fallback, lastSearch = {}, {}
local function findRemote(key)
    local f = fallback[key]
    if f and f.Parent then return f end
    if lastSearch[key] and os.clock() - lastSearch[key] < 5 then return nil end
    lastSearch[key] = os.clock()
    for _, v in ipairs(game:GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            if classify(v.Name) == key then fallback[key] = v return v end
        end
    end
end

local function replay(key, times)
    local c = captured[key]
    local remote, args = nil, {}
    if c and c.remote.Parent then remote, args = c.remote, c.args
    else remote = findRemote(key) end
    if not remote then return false end
    replaying = true
    for _ = 1, times do fire(remote, args) end
    replaying = false
    return true
end

local function replayList(list)
    if #list == 0 then return false end
    local fired = false
    replaying = true
    for _, r in ipairs(list) do
        if r.remote.Parent then fire(r.remote, r.args) fired = true end
    end
    replaying = false
    return fired
end

local toolCache = {}
local function getTool(key)
    local t = toolCache[key]
    if t and t.Parent and (t.Parent == lp.Character or t.Parent == lp:FindFirstChild("Backpack")) then return t end
    for _, c in ipairs({lp.Character, lp:FindFirstChild("Backpack")}) do
        if c then
            for _, x in ipairs(c:GetChildren()) do
                if x:IsA("Tool") then
                    local n = x.Name:lower()
                    for _, k in ipairs(TOOL_WORDS[key]) do
                        if n:find(k, 1, true) then toolCache[key] = x return x end
                    end
                end
            end
        end
    end
end

local function equip(key)
    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local t = getTool(key)
    if hum and t and t.Parent ~= char then pcall(function() hum:EquipTool(t) end) end
    if t and t.Parent == char then pcall(function() t:Activate() end) end
end

local function clickRebirthUI()
    local pg = lp:FindFirstChild("PlayerGui")
    if not pg then return end
    for _, v in ipairs(pg:GetDescendants()) do
        if (v:IsA("TextButton") or v:IsA("ImageButton")) and v.Visible then
            local txt = (v.Name .. " " .. (v:IsA("TextButton") and v.Text or "")):lower()
            if txt:find("rebirth", 1, true) or txt:find("renasc", 1, true) then
                pcall(function()
                    for _, c in ipairs(getconnections(v.MouseButton1Click)) do c:Fire() end
                    for _, c in ipairs(getconnections(v.Activated)) do c:Fire() end
                end)
            end
        end
    end
end

-- ===== Loop principal =====
local acc = {punch = 0, weight = 0, pushup = 0, all = 0, rock = 0, rebirth = 0}
local equipKeys, equipIdx, equipTimer = {}, 1, 0
local lastWarn = 0

local function takeShots(key, dt)
    local iv = RATE[key]
    if iv <= 0 then acc[key] = 0 return BURST_CAP end
    acc[key] += dt
    local s = math.floor(acc[key] / iv)
    if s <= 0 then return 0 end
    if s > BURST_CAP then
        s = BURST_CAP
        acc[key] = 0
    else
        acc[key] -= s * iv
    end
    return s
end

local function warn(text)
    if os.clock() - lastWarn > 4 then
        lastWarn = os.clock()
        setStatus(text)
    end
end

RunService.Heartbeat:Connect(function(dt)
    equipTimer += dt
    if equipTimer >= 0.4 then
        equipTimer = 0
        equipKeys = {}
        for _, k in ipairs(ACTIONS) do if state[k] then table.insert(equipKeys, k) end end
        if #equipKeys > 0 then equipIdx = (equipIdx % #equipKeys) + 1 end
    end

    for _, k in ipairs(ACTIONS) do
        if state[k] then
            local shots = takeShots(k, dt)
            if shots > 0 then
                if equipKeys[equipIdx] == k then equip(k) end
                replay(k, shots)
            end
        end
    end

    if state.rock then
        local shots = takeShots("rock", dt)
        if shots > 0 then
            equip("punch")
            replay("punch", shots)
        end
    end

    if state.all then
        local shots = takeShots("all", dt)
        if shots > 0 then
            local char = lp.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool then pcall(function() tool:Activate() end) end
            for _ = 1, shots do
                replayList(recordedTrain)
                for _, k in ipairs(ACTIONS) do
                    if captured[k] then replay(k, 1) end
                end
            end
        end
    end

    -- Rebirth: "target" para ao chegar no alvo, "max" não para
    local rbMode = state.rebirthTarget and "target" or (state.rebirth and "max" or nil)
    if rbMode then
        local stop, hold = false, false
        if rbMode == "target" then
            if REBIRTH_TARGET == math.huge then
                hold = true
                warn("Auto Rebirth Target: digite um número no Rebirth alvo.")
            else
                local cur = getRebirths()
                if not cur then
                    hold = true
                    warn("Auto Rebirth Target: não achei o contador de rebirths do jogo.")
                elseif cur >= REBIRTH_TARGET then
                    stop = true
                    state.rebirthTarget = false
                    pcall(function() rebirthTargetSwitch:Set(false) end)
                    setStatus(("Rebirth alvo atingido: %s (alvo %s)"):format(fmt(cur), fmt(REBIRTH_TARGET)))
                end
            end
        end

        if not stop and not hold then
            local shots = takeShots("rebirth", dt)
            if shots > 0 then
                local fired = false
                for _ = 1, shots do
                    if replayList(recordedRebirth) then fired = true else break end
                end
                if not fired then
                    for _ = 1, shots do
                        if replay("rebirth", 1) then fired = true else break end
                    end
                end
                if not fired then clickRebirthUI() end
            end
        end
    end

    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if state.speed and hum and hrp and not state.loop then
        local current = hum.WalkSpeed
        if current ~= SPEED_VALUE then
            hum.WalkSpeed = SPEED_VALUE
            if hum.MoveDirection.Magnitude > 0 then
                hrp.CFrame = hrp.CFrame + hum.MoveDirection * (SPEED_VALUE - current) * dt
            end
        end
    end

    if state.loop and lockCF and hrp then
        hrp.CFrame = lockCF
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        if animator and #myTracks > 0 then
            local mine = {}
            for _, tr in ipairs(myTracks) do mine[tr] = true end
            for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                if not mine[tr] then pcall(function() tr:Stop(0) end) end
            end
        end
    end
end)

lp.CharacterAdded:Connect(function(char)
    if state.loop and lockCF then
        task.wait(0.2)
        applyPose(char)
    end
end)

-- ===== Loop da rocha: re-escaneia, escolhe a mais perto, teleporta e toca =====
task.spawn(function()
    local lastName = nil
    while task.wait(0.2) do
        if state.rock and not state.loop then
            if os.clock() - rockLastScan > ROCK_RESCAN or #rockList == 0 then
                scanRocks()
            end
            local r = pickNearestRock()
            if r then
                if r.Name ~= lastName then
                    lastName = r.Name
                    setStatus("Rocha atual: " .. r.Name)
                end
                teleportToRock()
                local char = lp.Character
                local rp = rockPartOf(r)
                if char and rp and firetouchinterest then
                    for _, hn in ipairs({"RightHand", "LeftHand", "Right Arm", "Left Arm"}) do
                        local hand = char:FindFirstChild(hn)
                        if hand then
                            pcall(function()
                                firetouchinterest(hand, rp, 0)
                                firetouchinterest(hand, rp, 1)
                            end)
                        end
                    end
                end
            end
        end
    end
end)

-- Toque na tela (tap-to-train)
task.spawn(function()
    while task.wait(TAP_INTERVAL) do
        if state.all and TAP_ENABLED then
            local cam = workspace.CurrentCamera
            if cam then
                local v = cam.ViewportSize
                pcall(function() VirtualUser:ClickButton1(Vector2.new(v.X * 0.5, v.Y * 0.6), cam.CFrame) end)
            end
        end
    end
end)

-- ===== Estação mais próxima =====
local stations = {}
local function addStation(v)
    if v:IsA("ProximityPrompt") or v:IsA("ClickDetector") then stations[v] = true end
end
task.spawn(function()
    local n = 0
    for _, v in ipairs(workspace:GetDescendants()) do
        n += 1
        if n % 1500 == 0 then task.wait() end
        addStation(v)
    end
end)
workspace.DescendantAdded:Connect(addStation)
workspace.DescendantRemoving:Connect(function(v) stations[v] = nil end)

local function stationPos(s)
    local par = s.Parent
    if not par then return nil end
    if par:IsA("BasePart") then return par.Position end
    if par:IsA("Attachment") then return par.WorldPosition end
    if par:IsA("Model") then return par:GetPivot().Position end
end
local function stationText(s)
    local par = s.Parent
    local gp = par and par.Parent
    local t = (par and par.Name or "") .. " " .. (gp and gp.Name or "")
    if s:IsA("ProximityPrompt") then t = s.ActionText .. " " .. s.ObjectText .. " " .. t end
    return t:lower()
end
local function hasWord(txt, list)
    for _, w in ipairs(list) do if txt:find(w, 1, true) then return true end end
    return false
end
local function nearestStation(hrp)
    local best, bd
    for s in pairs(stations) do
        if s.Parent and (not s:IsA("ProximityPrompt") or s.Enabled) then
            local pos = stationPos(s)
            if pos then
                local txt = stationText(s)
                if not hasWord(txt, BLACKLIST) and hasWord(txt, STATION_WORDS) then
                    local d = (pos - hrp.Position).Magnitude
                    if not bd or d < bd then best, bd = s, d end
                end
            end
        end
    end
    return best, bd
end

task.spawn(function()
    while task.wait(3) do
        if state.all and not state.loop and not state.rock then
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and not hum.Sit and #recordedTrain == 0 then
                local s, dist = nearestStation(hrp)
                if s then
                    local pos = stationPos(s)
                    local reach = s:IsA("ProximityPrompt") and math.max((s.MaxActivationDistance or 10) - 3, 3) or 8
                    if dist > reach and dist < 300 then
                        hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 3))
                        task.wait(0.25)
                    end
                    if s:IsA("ProximityPrompt") then
                        pcall(function() s.HoldDuration = 0 end)
                        pcall(function() fireproximityprompt(s) end)
                    else
                        pcall(function() fireclickdetector(s) end)
                    end
                end
            end
        end
    end
end)

-- ===== Anti AFK =====
lp.Idled:Connect(function()
    if state.afk then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

-- ===== Mostrar a janela e personalizar =====
tabTreino:Show()
library:FormatWindows()
task.spawn(customizeUI)
]==]},
{"Toxic Hub", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/ToxicHubV2/Toxic-Hub-Renewed/refs/heads/main/Main.lua"))()'},
{"Vehicle V2", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-Vehicle-Script-V2-88610"))()'},
{"Vehicle Fly", 'loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Roblox-fe-vehicle-fly-v3-32801"))()'},
{"TIGER X", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Tiger-x-34229"))()'},
{"TIGER X V4", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Tiger-hub-x-v4-42180"))()'},
{"EXECUTOR HUB", 'loadstring(game:HttpGet("https://pastebin.com/raw/kiYNE0sp"))()'},
{"FLY GUI V3", 'loadstring(game:HttpGet("https://luau.pro/storage/FLY-GUI.lua"))()'},
{"STEAL AN EGG", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/lennonxscripts/lennonfarmv2/refs/heads/main/stealanegg"))()'},
{"99 Nights", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/NightsInTheForest.lua", true))()'},
{"CALCULADORA DE REBIRTH", [==[
-- Calculadora Glitch Rebirth
local TITULO = "Glitch Rebirth"
local NIVEL_MAX = 20
local MAX_CARTOES = 20

-- xp = XP por nivel (pra subir do nivel L precisa de xp * L) | bonus = stats por nivel
local PETS = {
    { nome = "ÚNICO", xp = 1250, bonus = 5 },
    { nome = "ÉPICO", xp = 1000, bonus = 4 },
    { nome = "RARO", xp = 750, bonus = 3 },
    { nome = "AVANÇADO", xp = 500, bonus = 2 },
    { nome = "COMUM", xp = 250, bonus = 1 },
}
local petAtual = 1

-- XP por soco = (rebirths + 20) * valor
local ROCHAS = {
    { nome = "MUSCLE KING ROCK", curto = "KING ROCK", botao = "KING", valor = 12.5 },
    { nome = "LEGENDS ROCK", curto = "LEGENDS ROCK", botao = "LEGENDS", valor = 2.5 },
}
local rochaAtual = 1

local hudLigado = false
local ultimaLista = {}

local Players = game:GetService("Players")

local function fmt(n)
    local s = tostring(math.floor(n))
    local r = s:reverse():gsub("(%d%d%d)", "%1.")
    r = r:reverse()
    if r:sub(1, 1) == "." then r = r:sub(2) end
    return r
end

-- posicao do pet em XP acumulado desde o nivel 1 com 0 XP
local function posicao(xpn, L, x)
    return xpn * (L - 1) * L / 2 + x
end

local function calcular(rebirth, pet, r)
    local lista = {}
    local pedra = (rebirth + 20) * r.valor
    if pedra == math.floor(pedra) then
        for L = 1, NIVEL_MAX - 1 do
            local soma = 0
            for M = L + 1, NIVEL_MAX do
                soma = soma + (M - 1)
                local xp = pet.xp * soma - pedra
                if xp >= 0 and xp < pet.xp * L then
                    table.insert(lista, {
                        rocha = r, nivel = L, xp = xp, destino = M,
                        pedra = pedra, xpn = pet.xp,
                        bonus = (M - L) * pet.bonus,
                    })
                end
                if xp >= pet.xp * L then break end
            end
        end
    end
    table.sort(lista, function(a, b)
        if a.bonus ~= b.bonus then return a.bonus > b.bonus end
        return a.nivel < b.nivel
    end)
    return lista
end

local function proximos(rebirth, pet, r)
    local lista = {}
    for n = 1, NIVEL_MAX - 1 do
        local T = n * (n + 1) / 2
        local rb = pet.xp * T / r.valor - 20
        if rb > rebirth and rb == math.floor(rb) then
            table.insert(lista, {
                rocha = r, nivel = 1, xp = 0, destino = n + 1,
                pedra = pet.xp * T, xpn = pet.xp,
                bonus = n * pet.bonus, rebirth = rb,
            })
        end
    end
    table.sort(lista, function(a, b) return a.rebirth < b.rebirth end)
    return lista
end

local function novo(classe, props, pai)
    local o = Instance.new(classe)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = pai
    return o
end

local function destino()
    local ok, p = pcall(function() return gethui() end)
    if ok and p then return p end
    ok, p = pcall(function() return game:GetService("CoreGui") end)
    if ok and p then return p end
    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function numero(c)
    return tonumber((c.Text:gsub("[^%d]", "")))
end

local alvo = destino()
local antigo = alvo:FindFirstChild("GlitchRebirthCalc")
if antigo then antigo:Destroy() end

local gui = novo("ScreenGui", { Name = "GlitchRebirthCalc", ResetOnSpawn = false }, nil)
local okp = pcall(function() gui.Parent = alvo end)
if not okp then gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui") end

local main = novo("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0.5, 0, 0.8, 0),
    BackgroundColor3 = Color3.fromRGB(8, 8, 8),
    BorderSizePixel = 0,
    Active = true,
    Draggable = true,
}, gui)
novo("UICorner", { CornerRadius = UDim.new(0, 10) }, main)
novo("UIStroke", { Color = Color3.fromRGB(45, 45, 60), Thickness = 1 }, main)

-- barra de cima
novo("TextLabel", {
    Text = TITULO, Font = Enum.Font.Gotham, TextSize = 15,
    TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 0),
    Size = UDim2.new(0.26, 0, 0, 40),
}, main)

local botaoRocha = novo("TextButton", {
    Text = "ROCHA: " .. ROCHAS[rochaAtual].botao, Font = Enum.Font.GothamBold, TextSize = 12,
    TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(147, 51, 234),
    BorderSizePixel = 0, Position = UDim2.new(0.29, 0, 0, 5), Size = UDim2.new(0.3, 0, 0, 30),
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 6) }, botaoRocha)

local botaoHud = novo("TextButton", {
    Text = "HUD: OFF", Font = Enum.Font.GothamBold, TextSize = 12,
    TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(55, 55, 65),
    BorderSizePixel = 0, Position = UDim2.new(0.61, 0, 0, 5), Size = UDim2.new(0.25, 0, 0, 30),
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 6) }, botaoHud)

local fechar = novo("TextButton", {
    Text = "X", Font = Enum.Font.GothamBold, TextSize = 18,
    TextColor3 = Color3.fromRGB(239, 68, 68),
    BackgroundColor3 = Color3.fromRGB(20, 20, 20), BorderSizePixel = 0,
    Position = UDim2.new(1, -46, 0, 5), Size = UDim2.new(0, 38, 0, 30),
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 6) }, fechar)

-- linha 1: rebirths + calcular
local caixa = novo("TextBox", {
    Text = "", PlaceholderText = "DIGITE SEUS REBIRTHS (EX: 60300)", ClearTextOnFocus = false,
    Font = Enum.Font.Gotham, TextSize = 15, TextColor3 = Color3.new(1, 1, 1),
    PlaceholderColor3 = Color3.fromRGB(90, 90, 90),
    TextXAlignment = Enum.TextXAlignment.Left,
    BackgroundColor3 = Color3.fromRGB(16, 16, 16), BorderSizePixel = 0,
    Position = UDim2.new(0, 16, 0, 46), Size = UDim2.new(1, -170, 0, 38),
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 6) }, caixa)
novo("UIPadding", { PaddingLeft = UDim.new(0, 10) }, caixa)

local botao = novo("TextButton", {
    Text = "CALCULAR", Font = Enum.Font.Gotham, TextSize = 15,
    TextColor3 = Color3.new(0, 0, 0), BackgroundColor3 = Color3.new(1, 1, 1),
    BorderSizePixel = 0, Position = UDim2.new(1, -146, 0, 46),
    Size = UDim2.new(0, 130, 0, 38),
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 6) }, botao)

-- linha 2: objetivo (nivel, xp) e pet
local function campo(placeholder, pos, tam, pai, tamTexto)
    local c = novo("TextBox", {
        Text = "", PlaceholderText = placeholder, ClearTextOnFocus = false,
        Font = Enum.Font.Gotham, TextSize = tamTexto or 12, TextColor3 = Color3.new(1, 1, 1),
        PlaceholderColor3 = Color3.fromRGB(90, 90, 90),
        TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundColor3 = Color3.fromRGB(16, 16, 16), BorderSizePixel = 0,
        Position = pos, Size = tam,
    }, pai)
    novo("UICorner", { CornerRadius = UDim.new(0, 6) }, c)
    novo("UIPadding", { PaddingLeft = UDim.new(0, 8) }, c)
    return c
end

local caixaLvl = campo("LVL OBJETIVO", UDim2.new(0, 16, 0, 92), UDim2.new(0.24, 0, 0, 30), main)
local caixaXp = campo("XP OBJETIVO", UDim2.new(0.24, 24, 0, 92), UDim2.new(0.26, 0, 0, 30), main)

local botaoPet = novo("TextButton", {
    Text = "PET: " .. PETS[petAtual].nome, Font = Enum.Font.GothamBold, TextSize = 13,
    TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(37, 99, 235),
    BorderSizePixel = 0, Position = UDim2.new(0.5, 32, 0, 92),
    Size = UDim2.new(0.5, -48, 0, 30),
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 6) }, botaoPet)

local status = novo("TextLabel", {
    Text = "COLOQUE UM VALOR PARA CALCULAR", Font = Enum.Font.Code, TextSize = 13,
    TextColor3 = Color3.fromRGB(180, 180, 180), TextXAlignment = Enum.TextXAlignment.Left,
    BackgroundTransparency = 1, Position = UDim2.new(0, 16, 0, 126),
    Size = UDim2.new(1, -32, 0, 22),
}, main)

local scroll = novo("ScrollingFrame", {
    BackgroundColor3 = Color3.fromRGB(5, 5, 5), BorderSizePixel = 0,
    Position = UDim2.new(0, 16, 0, 152), Size = UDim2.new(1, -32, 1, -166),
    CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollBarThickness = 4,
}, main)
novo("UICorner", { CornerRadius = UDim.new(0, 8) }, scroll)
novo("UIListLayout", { Padding = UDim.new(0, 6) }, scroll)
novo("UIPadding", {
    PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 10),
}, scroll)

-- HUD na tela
local hud = novo("Frame", {
    Position = UDim2.new(0, 20, 0.18, 0), Size = UDim2.new(0, 260, 0, 152),
    BackgroundColor3 = Color3.fromRGB(8, 8, 8), BackgroundTransparency = 0.1,
    BorderSizePixel = 0, Active = true, Draggable = true, Visible = false,
}, gui)
novo("UICorner", { CornerRadius = UDim.new(0, 8) }, hud)
novo("UIStroke", { Color = Color3.fromRGB(34, 197, 94), Thickness = 1.5 }, hud)

local function linhaHud(y, h, tam, cor, fonte)
    return novo("TextLabel", {
        Text = "", Font = fonte, TextSize = tam, TextColor3 = cor,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, y), Size = UDim2.new(1, -20, 0, h),
    }, hud)
end

local hudTitulo = linhaHud(4, 18, 11, Color3.fromRGB(150, 150, 150), Enum.Font.GothamBold)
hudTitulo.Text = "OBJETIVO DO PET"
hudTitulo.Size = UDim2.new(1, -70, 0, 18)
local hudL1 = linhaHud(24, 20, 14, Color3.fromRGB(74, 222, 128), Enum.Font.GothamBold)
local hudL2 = linhaHud(46, 18, 12, Color3.new(1, 1, 1), Enum.Font.Gotham)
local hudL3 = linhaHud(66, 18, 12, Color3.fromRGB(150, 150, 150), Enum.Font.Gotham)
local hudL4 = linhaHud(88, 22, 15, Color3.fromRGB(150, 150, 150), Enum.Font.GothamBold)

local agoraLvl = campo("LVL AGORA", UDim2.new(0, 10, 0, 118), UDim2.new(0, 105, 0, 26), hud, 12)
local agoraXp = campo("XP AGORA", UDim2.new(0, 125, 0, 118), UDim2.new(0, 125, 0, 26), hud, 12)

local botaoCalc = novo("TextButton", {
    Text = "CALC", Font = Enum.Font.GothamBold, TextSize = 11,
    TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(37, 99, 235),
    BorderSizePixel = 0, Position = UDim2.new(1, -56, 0, 4), Size = UDim2.new(0, 48, 0, 20),
}, hud)
novo("UICorner", { CornerRadius = UDim.new(0, 5) }, botaoCalc)

local function atualizarHud()
    hud.Visible = hudLigado
    if not hudLigado then return end
    local pet = PETS[petAtual]
    local rocha = ROCHAS[rochaAtual]
    local cinza = Color3.fromRGB(150, 150, 150)
    local verde = Color3.fromRGB(74, 222, 128)
    local amarelo = Color3.fromRGB(250, 204, 21)
    local vermelho = Color3.fromRGB(239, 68, 68)

    hudL3.Text = ""
    hudL4.Text = ""

    local lvl = numero(caixaLvl)
    if not lvl or lvl < 1 or lvl >= NIVEL_MAX then
        hudL1.Text = "SEM OBJETIVO"
        hudL2.Text = "DIGITE LVL E XP OBJETIVO"
        return
    end
    local x = numero(caixaXp) or 0
    if x >= pet.xp * lvl then
        hudL1.Text = "XP INVALIDO PARA O LVL " .. lvl
        hudL2.Text = "MAXIMO: " .. fmt(pet.xp * lvl - 1)
        return
    end

    hudL1.Text = "LVL " .. lvl .. " | XP " .. fmt(x) .. "/" .. fmt(pet.xp * lvl)
    local n = numero(caixa)
    if n then
        hudL2.Text = rocha.curto .. " | PEDRA " .. fmt((n + 20) * rocha.valor) .. " XP"
    else
        hudL2.Text = rocha.curto
    end

    for _, d in ipairs(ultimaLista) do
        if d.nivel == lvl and d.xp == x and d.rocha == rocha then
            hudL3.Text = "SALTO " .. d.nivel .. " > " .. d.destino .. " | +" .. d.bonus
            break
        end
    end
    if hudL3.Text == "" and n and #ultimaLista > 0 then
        hudL3.Text = "PONTO NAO BUGA NESSE REBIRTH"
    end

    -- quanto falta
    local la = numero(agoraLvl)
    if not la or la < 1 or la >= NIVEL_MAX then
        hudL4.Text = "DIGITE SEU LVL E XP ATUAL"
        hudL4.TextColor3 = cinza
        return
    end
    local xa = numero(agoraXp) or 0
    if xa >= pet.xp * la then
        hudL4.Text = "XP ATUAL INVALIDO"
        hudL4.TextColor3 = vermelho
        return
    end
    local falta = posicao(pet.xp, lvl, x) - posicao(pet.xp, la, xa)
    if falta > 0 then
        hudL4.Text = "FALTA: " .. fmt(falta) .. " XP"
        hudL4.TextColor3 = amarelo
    elseif falta == 0 then
        hudL4.Text = "PRONTO"
        hudL4.TextColor3 = verde
    else
        hudL4.Text = "JA PASSOU"
        hudL4.TextColor3 = vermelho
    end
end

local function cartao(i, d)
    local melhor = (i == 1 and d.rebirth == nil)
    local verde = Color3.fromRGB(74, 222, 128)
    local f = novo("Frame", {
        Size = UDim2.new(1, 0, 0, 96),
        BackgroundColor3 = melhor and Color3.fromRGB(10, 28, 16) or Color3.fromRGB(12, 12, 12),
        BorderSizePixel = 0,
    }, scroll)
    novo("UICorner", { CornerRadius = UDim.new(0, 8) }, f)
    novo("UIStroke", {
        Color = melhor and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(40, 40, 40),
        Thickness = melhor and 2 or 1,
    }, f)

    local selo = novo("TextLabel", {
        Text = melhor and "MELHOR" or ("#" .. i), Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = Color3.new(1, 1, 1),
        BackgroundColor3 = melhor and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(30, 30, 30),
        BorderSizePixel = 0, Position = UDim2.new(0, 10, 0, 8), Size = UDim2.new(0, 80, 0, 26),
    }, f)
    novo("UICorner", { CornerRadius = UDim.new(0, 5) }, selo)

    novo("TextLabel", {
        Text = d.rocha.nome, Font = Enum.Font.GothamBold, TextSize = 14,
        TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        BackgroundTransparency = 1, Position = UDim2.new(0, 100, 0, 8), Size = UDim2.new(1, -210, 0, 26),
    }, f)

    if not d.rebirth then
        local b = novo("TextButton", {
            Text = "OBJETIVO", Font = Enum.Font.GothamBold, TextSize = 11,
            TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(22, 101, 52),
            BorderSizePixel = 0, Position = UDim2.new(1, -102, 0, 8), Size = UDim2.new(0, 92, 0, 26),
        }, f)
        novo("UICorner", { CornerRadius = UDim.new(0, 5) }, b)
        b.MouseButton1Click:Connect(function()
            caixaLvl.Text = tostring(d.nivel)
            caixaXp.Text = tostring(d.xp)
            atualizarHud()
        end)
    end

    novo("TextLabel", {
        Text = "+" .. d.bonus .. " | LVL " .. d.nivel .. " | XP " .. fmt(d.xp) .. "/"
            .. fmt(d.xpn * d.nivel) .. " | PEDRA DA " .. fmt(d.pedra) .. " XP",
        Font = Enum.Font.GothamBold, TextSize = 13,
        TextColor3 = melhor and verde or Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 40), Size = UDim2.new(1, -20, 0, 20),
    }, f)

    local linha = "SALTO: NIVEL " .. d.nivel .. " PARA NIVEL " .. d.destino
    if d.rebirth then
        linha = "NO REBIRTH " .. fmt(d.rebirth) .. " | " .. linha
    end
    novo("TextLabel", {
        Text = linha,
        Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Color3.fromRGB(150, 150, 150),
        TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 62), Size = UDim2.new(1, -20, 0, 30),
    }, f)
end

local function renderizar()
    for _, c in ipairs(scroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    ultimaLista = {}
    local n = numero(caixa)
    if not n then
        status.Text = "DIGITE UM NUMERO VALIDO"
        status.TextColor3 = Color3.fromRGB(239, 68, 68)
        return
    end
    local pet = PETS[petAtual]
    local rocha = ROCHAS[rochaAtual]

    local lista = calcular(n, pet, rocha)
    ultimaLista = lista
    if #lista == 0 then
        status.Text = fmt(n) .. " REBIRTHS | SEM BUG NA " .. rocha.curto .. ". PROXIMOS:"
        status.TextColor3 = Color3.fromRGB(250, 204, 21)
        local prox = proximos(n, pet, rocha)
        for i = 1, math.min(#prox, 8) do
            cartao(i, prox[i])
        end
        return
    end
    local melhor = lista[1]
    status.Text = fmt(n) .. " REBIRTHS | MELHOR: +" .. melhor.bonus .. " NA " .. rocha.curto
    status.TextColor3 = Color3.fromRGB(74, 222, 128)
    for i = 1, math.min(#lista, MAX_CARTOES) do
        cartao(i, lista[i])
    end
end

local function atualizar()
    renderizar()
    atualizarHud()
end

botao.MouseButton1Click:Connect(atualizar)

botaoPet.MouseButton1Click:Connect(function()
    petAtual = petAtual % #PETS + 1
    botaoPet.Text = "PET: " .. PETS[petAtual].nome
    if numero(caixa) then atualizar() else atualizarHud() end
end)

botaoRocha.MouseButton1Click:Connect(function()
    rochaAtual = rochaAtual % #ROCHAS + 1
    botaoRocha.Text = "ROCHA: " .. ROCHAS[rochaAtual].botao
    if numero(caixa) then atualizar() else atualizarHud() end
end)

botaoHud.MouseButton1Click:Connect(function()
    hudLigado = not hudLigado
    botaoHud.Text = "HUD: " .. (hudLigado and "ON" or "OFF")
    botaoHud.BackgroundColor3 = hudLigado and Color3.fromRGB(22, 163, 74) or Color3.fromRGB(55, 55, 65)
    atualizarHud()
end)

-- atualiza o HUD na hora enquanto digita
for _, c in ipairs({ caixaLvl, caixaXp, agoraLvl, agoraXp }) do
    c:GetPropertyChangedSignal("Text"):Connect(atualizarHud)
end

fechar.MouseButton1Click:Connect(function()
    if hudLigado then
        main.Visible = false
    else
        gui:Destroy()
    end
end)

botaoCalc.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)
]==]},
{"Jumpscare", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-SUS-194040"))()'},
{"Backrooms", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-backrooms-127679"))()'},
{"Muscle Legends Script 1", 'loadstring(game:HttpGet("https://pastefy.app/mKvqkQo3/raw"))()'},
{"Muscle Legends Script 2", 'loadstring(game:HttpGet("https://pastefy.app/Su68oPz1/raw"))()'},
{"Jet Script", [==[
-- ============================================================
-- JET + MIRA + VELOCIDADE — funciona SENTADO e EM PÉ
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer

local enabled = false
local jetSpeed = 100
local lastToggle = 0

local alignOrient, attach, bodyVel = nil, nil, nil
local unanchoredParts = {}

-- ============================================================
-- MIRA VERMELHA
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "JetGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = LP:WaitForChild("PlayerGui")

local crosshair = Instance.new("Frame")
crosshair.Size = UDim2.new(0, 60, 0, 60)
crosshair.Position = UDim2.new(0.5, -30, 0.5, -30)
crosshair.BackgroundTransparency = 1
crosshair.Active = false
crosshair.Visible = false
crosshair.Parent = gui

local hLine = Instance.new("Frame")
hLine.Size = UDim2.new(1, 0, 0, 2)
hLine.Position = UDim2.new(0, 0, 0.5, -1)
hLine.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
hLine.BorderSizePixel = 0
hLine.Parent = crosshair

local vLine = Instance.new("Frame")
vLine.Size = UDim2.new(0, 2, 1, 0)
vLine.Position = UDim2.new(0.5, -1, 0, 0)
vLine.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
vLine.BorderSizePixel = 0
vLine.Parent = crosshair

local dot = Instance.new("Frame")
dot.Size = UDim2.new(0, 4, 0, 4)
dot.Position = UDim2.new(0.5, -2, 0.5, -2)
dot.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
dot.BorderSizePixel = 0
dot.Parent = crosshair

local dc = Instance.new("UICorner")
dc.CornerRadius = UDim.new(1, 0)
dc.Parent = dot

-- ============================================================
-- UI ARRASTÁVEL
-- ============================================================
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 210, 0, 130)
frame.Position = UDim2.new(0, 20, 0, 20)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local fc = Instance.new("UICorner")
fc.CornerRadius = UDim.new(0, 8)
fc.Parent = frame

local handle = Instance.new("TextButton")
handle.Size = UDim2.new(1, 0, 0, 22)
handle.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
handle.BorderSizePixel = 0
handle.Text = " ⋮⋮ arrastar"
handle.TextColor3 = Color3.fromRGB(180, 180, 200)
handle.Font = Enum.Font.Gotham
handle.TextSize = 12
handle.TextXAlignment = Enum.TextXAlignment.Left
handle.AutoButtonColor = false
handle.Parent = frame

local hc = Instance.new("UICorner")
hc.CornerRadius = UDim.new(0, 8)
hc.Parent = handle

local dragging, dragStart, startPos
handle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -20, 0, 45)
btn.Position = UDim2.new(0, 10, 0, 28)
btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
btn.Text = "LIGAR JET"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 16
btn.Parent = frame

local bc = Instance.new("UICorner")
bc.CornerRadius = UDim.new(0, 6)
bc.Parent = btn

local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0.4, 0, 0, 35)
lbl.Position = UDim2.new(0, 10, 0, 82)
lbl.BackgroundTransparency = 1
lbl.Text = "Velocidade:"
lbl.TextColor3 = Color3.new(1, 1, 1)
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.Font = Enum.Font.Gotham
lbl.TextSize = 13
lbl.Parent = frame

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0.55, -15, 0, 35)
speedBox.Position = UDim2.new(0.45, 0, 0, 82)
speedBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
speedBox.TextColor3 = Color3.new(1, 1, 1)
speedBox.Text = tostring(jetSpeed)
speedBox.Font = Enum.Font.Gotham
speedBox.TextSize = 13
speedBox.ClearTextOnFocus = false
speedBox.Parent = frame

local sc = Instance.new("UICorner")
sc.CornerRadius = UDim.new(0, 4)
sc.Parent = speedBox

speedBox.FocusLost:Connect(function()
    local num = tonumber(speedBox.Text)
    if num and num > 0 then jetSpeed = num end
    speedBox.Text = tostring(jetSpeed)
end)

-- ============================================================
-- HELPERS
-- ============================================================
local function unanchorVehicle(model)
    for _, p in ipairs(model:GetDescendants()) do
        if p:IsA("BasePart") and p.Anchored then
            table.insert(unanchoredParts, p)
            p.Anchored = false
        end
    end
end

local function cleanup()
    if alignOrient then alignOrient:Destroy() alignOrient = nil end
    if attach then attach:Destroy() attach = nil end
    if bodyVel then bodyVel:Destroy() bodyVel = nil end
    crosshair.Visible = false
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
    end
end

local function updateUI()
    if enabled then
        btn.Text = "DESLIGAR JET"
        btn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
        crosshair.Visible = true
    else
        btn.Text = "LIGAR JET"
        btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
        crosshair.Visible = false
    end
end

local function toggle()
    local now = tick()
    if now - lastToggle < 0.2 then return end
    lastToggle = now
    enabled = not enabled
    updateUI()
    if not enabled then cleanup() end
end

btn.Activated:Connect(toggle)
btn.MouseButton1Click:Connect(toggle)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.J then toggle() end
end)

-- ============================================================
-- LOOP
-- ============================================================
RunService.RenderStepped:Connect(function()
    if not enabled then return end

    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local cam = Workspace.CurrentCamera
    if not cam then return end

    hum.AutoRotate = false

    local seat = hum.SeatPart
    local targetPart

    if seat and (seat:IsA("VehicleSeat") or seat:IsA("Seat")) then
        -- ===== SENTADO: controla o ASSENTO (o veículo inteiro junto) =====
        targetPart = seat

        -- Desancora o veículo se estiver ancorado
        if seat.Anchored then seat.Anchored = false end
        local model = seat:FindFirstAncestorOfClass("Model")
        if model and #unanchoredParts == 0 then
            unanchorVehicle(model)
        end
    else
        -- ===== EM PÉ: controla o HumanoidRootPart =====
        targetPart = hrp
    end

    -- Recria AlignOrientation se o alvo mudou (sentou/levantou)
    if not alignOrient or alignOrient.Parent ~= targetPart then
        if alignOrient then alignOrient:Destroy() end
        if attach then attach:Destroy() end

        attach = Instance.new("Attachment")
        attach.Parent = targetPart

        alignOrient = Instance.new("AlignOrientation")
        alignOrient.Mode = Enum.OrientationAlignmentMode.OneAttachment
        alignOrient.Attachment0 = attach
        alignOrient.MaxTorque = 1e9
        alignOrient.Responsiveness = 200
        alignOrient.RigidityEnabled = true
        alignOrient.Parent = targetPart
    end

    -- Personagem/veículo olha pro centro da câmera (yaw + pitch)
    local camRot = cam.CFrame - cam.CFrame.Position
    alignOrient.CFrame = CFrame.new(targetPart.Position) * camRot

    -- BodyVelocity no alvo certo: voa SEMPRE pra frente
    if not bodyVel or bodyVel.Parent ~= targetPart then
        if bodyVel then bodyVel:Destroy() end
        bodyVel = Instance.new("BodyVelocity")
        bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVel.Parent = targetPart
    end
    bodyVel.Velocity = cam.CFrame.LookVector * jetSpeed
end)
]==]},
{"Muscle Legends King Hub", 'loadstring(game:HttpGet("https://leghhh-kinghub.onrender.com/"))()'},
}
for _, e in ipairs(EXTRA2) do
	newButton(pages[2], e[1], function() runCode(e[2]) end)
end


-- ================= ABA 3 (codigos embutidos) =================
local TAB3 = {
{"ESP Picker", [==[
--[[ ═══════════════════════════════════════════════
     ESP PICKER — Botão ⚙️ Arrastável (sem fundo)
═══════════════════════════════════════════════ ]]

local Players     = game:GetService("Players")
local RunService  = game:GetService("RunService")
local Workspace   = game:GetService("Workspace")
local UIS         = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- ═══════ CONFIG ═══════
local CONFIG = {
    ScanRadius      = 500,
    MaxDistance     = 5000,
    LabelHz         = 10,
    UIHz            = 5,
    RescanInterval  = 30,
    TextSize        = 12,
    HighlightFill   = Color3.fromRGB(255, 0, 0),
    HighlightOutline= Color3.fromRGB(255, 90, 90),
    TextColor       = Color3.fromRGB(255, 70, 70),
    Blacklist = { "baseplate","terrain","camera","workspace","lighting" },
}

local ESPEnabled    = false
local SelectedNames = {}
local selectedESP   = {}
local modelCache    = {}
local rootCache     = {}
local uiRows        = {}

-- ═══════ HELPERS ═══════
local function containsAny(str, list)
    local low = str:lower()
    for i = 1, #list do
        if low:find(list[i]:lower(), 1, true) then return true end
    end
    return false
end

local function getRoot(model)
    local r = rootCache[model]
    if r and r.Parent then return r end
    r = model:FindFirstChild("HumanoidRootPart")
        or model.PrimaryPart
        or model:FindFirstChildWhichIsA("BasePart")
    rootCache[model] = r
    return r
end

local function isPlayerModel(obj)
    if Players:GetPlayerFromCharacter(obj) then return true end
    if obj.Name == LocalPlayer.Name and obj:FindFirstChildOfClass("Humanoid") then
        return true
    end
    return false
end

-- ═══════ CACHE ═══════
local function cacheAdd(obj)
    if not obj:IsA("Model") then return end
    if isPlayerModel(obj) then return end
    if containsAny(obj.Name, CONFIG.Blacklist) then return end
    modelCache[obj] = true
end

local function cacheRemove(obj)
    modelCache[obj] = nil
    rootCache[obj] = nil
    local d = selectedESP[obj]
    if d then
        if d.hl then d.hl:Destroy() end
        if d.bb then d.bb:Destroy() end
        selectedESP[obj] = nil
    end
end

task.spawn(function()
    for _, d in ipairs(Workspace:GetDescendants()) do cacheAdd(d) end
end)

Workspace.DescendantAdded:Connect(cacheAdd)
Workspace.DescendantRemoving:Connect(cacheRemove)

task.spawn(function()
    while true do
        task.wait(CONFIG.RescanInterval)
        for _, d in ipairs(Workspace:GetDescendants()) do
            if d:IsA("Model") and not modelCache[d] then cacheAdd(d) end
        end
    end
end)

-- ═══════ ESP ═══════
local function createESP(model)
    if selectedESP[model] then return end
    local root = getRoot(model)
    if not root then return end

    local hl = Instance.new("Highlight")
    hl.FillColor = CONFIG.HighlightFill
    hl.OutlineColor = CONFIG.HighlightOutline
    hl.FillTransparency = 0.55
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee = model
    hl.Parent = model

    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.new(0, 160, 0, 30)
    bb.StudsOffset = Vector3.new(0, 2, 0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = CONFIG.MaxDistance

    local tl = Instance.new("TextLabel")
    tl.BackgroundTransparency = 1
    tl.Size = UDim2.new(1, 0, 1, 0)
    tl.Font = Enum.Font.GothamBold
    tl.TextSize = CONFIG.TextSize
    tl.TextColor3 = CONFIG.TextColor
    tl.TextStrokeTransparency = 0
    tl.TextStrokeColor3 = Color3.new(0,0,0)
    tl.Text = model.Name
    tl.Parent = bb
    bb.Parent = model

    selectedESP[model] = { hl = hl, bb = bb, text = tl, root = root }
end

local function destroyESP(model)
    local d = selectedESP[model]
    if not d then return end
    if d.hl then d.hl:Destroy() end
    if d.bb then d.bb:Destroy() end
    selectedESP[model] = nil
end

local function rebuildSelectedESP()
    for model in pairs(selectedESP) do
        if not model.Parent or not SelectedNames[model.Name] then
            destroyESP(model)
        end
    end
    for model in pairs(modelCache) do
        if model.Parent and SelectedNames[model.Name] and not selectedESP[model] then
            createESP(model)
        end
    end
end

-- ═══════ RENDER 3D ═══════
local labelAcc = 0
RunService.Heartbeat:Connect(function(dt)
    if not ESPEnabled then return end
    labelAcc = labelAcc + dt
    if labelAcc < 1 / CONFIG.LabelHz then return end
    labelAcc = 0

    local char = LocalPlayer.Character
    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local myPos = myRoot.Position

    for model, data in pairs(selectedESP) do
        local root = data.root
        if not root or not root.Parent then
            root = getRoot(model)
            data.root = root
        end
        if root then
            local dx = root.Position.X - myPos.X
            local dy = root.Position.Y - myPos.Y
            local dz = root.Position.Z - myPos.Z
            local d  = math.sqrt(dx*dx + dy*dy + dz*dz)
            local vis = d <= CONFIG.MaxDistance
            if data.hl.Enabled ~= vis then data.hl.Enabled = vis end
            if data.bb.Enabled ~= vis then data.bb.Enabled = vis end
            if vis then
                local txt = model.Name .. " [" .. math.floor(d) .. "m]"
                if data.text.Text ~= txt then data.text.Text = txt end
            end
        end
    end
end)

-- ═══════ UI ═══════
local old = PlayerGui:FindFirstChild("ESP_PickerUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "ESP_PickerUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

-- ⚙️ BOTÃO — só ícone, sem fundo
local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 60)
mainBtn.BackgroundTransparency = 1
mainBtn.BackgroundColor3 = Color3.new(0,0,0)
mainBtn.BorderSizePixel = 0
mainBtn.Text = "⚙️"
mainBtn.TextSize = 28
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
mainBtn.AutoButtonColor = false
mainBtn.ZIndex = 10
mainBtn.Parent = screen

local stroke = Instance.new("UIStroke", mainBtn)
stroke.Color = Color3.fromRGB(0,0,0)
stroke.Thickness = 1.5
stroke.Transparency = 0.4
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- painel
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 210, 0, 300)
panel.Position = UDim2.new(0.5, -105, 0.5, -150)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(255, 80, 80)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "≡  arraste"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(180, 180, 190)
title.Font = Enum.Font.GothamBold
title.TextSize = 11
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local search = Instance.new("TextBox")
search.Size = UDim2.new(1, -16, 0, 20)
search.Position = UDim2.new(0, 8, 0, 26)
search.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
search.BorderSizePixel = 0
search.Text = ""
search.PlaceholderText = ""
search.TextColor3 = Color3.new(1,1,1)
search.Font = Enum.Font.Gotham
search.TextSize = 11
search.ClearTextOnFocus = false
search.Parent = panel
Instance.new("UICorner", search).CornerRadius = UDim.new(0, 6)
local spad = Instance.new("UIPadding", search)
spad.PaddingLeft = UDim.new(0, 6)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -110)
scroll.Position = UDim2.new(0, 6, 0, 50)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(255, 80, 80)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local actBtn = Instance.new("TextButton")
actBtn.Size = UDim2.new(1, -12, 0, 28)
actBtn.Position = UDim2.new(0, 6, 1, -34)
actBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
actBtn.TextColor3 = Color3.new(1,1,1)
actBtn.Font = Enum.Font.GothamBold
actBtn.TextSize = 12
actBtn.Text = "ATIVAR"
actBtn.AutoButtonColor = false
actBtn.BorderSizePixel = 0
actBtn.Parent = panel
Instance.new("UICorner", actBtn).CornerRadius = UDim.new(0, 8)

-- ═══════ LISTA ═══════
local function buildNearbyList()
    local char = LocalPlayer.Character
    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
    if not myRoot then return {} end
    local myPos = myRoot.Position
    local r2max = CONFIG.ScanRadius * CONFIG.ScanRadius

    local grouped = {}
    for model in pairs(modelCache) do
        if model.Parent then
            local root = getRoot(model)
            if root then
                local dx = root.Position.X - myPos.X
                local dy = root.Position.Y - myPos.Y
                local dz = root.Position.Z - myPos.Z
                local d2 = dx*dx + dy*dy + dz*dz
                if d2 <= r2max then
                    local n = model.Name
                    local g = grouped[n]
                    if not g then
                        grouped[n] = { d2 = d2, count = 1 }
                    else
                        g.count = g.count + 1
                        if d2 < g.d2 then g.d2 = d2 end
                    end
                end
            end
        end
    end

    local arr = {}
    for name, g in pairs(grouped) do
        arr[#arr+1] = { name = name, dist = math.sqrt(g.d2), count = g.count }
    end
    table.sort(arr, function(a,b) return a.dist < b.dist end)
    return arr
end

local function updateUI()
    local arr = buildNearbyList()
    local filter = search.Text:lower()

    local shown = {}
    local shownSet = {}
    for _, item in ipairs(arr) do
        if filter == "" or item.name:lower():find(filter, 1, true) then
            shown[#shown+1] = item
            shownSet[item.name] = true
        end
    end

    for name, btn in pairs(uiRows) do
        if not shownSet[name] then
            btn:Destroy()
            uiRows[name] = nil
        end
    end

    for i, item in ipairs(shown) do
        local btn = uiRows[item.name]
        if not btn then
            btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 26)
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 11
            btn.TextColor3 = Color3.new(1,1,1)
            btn.AutoButtonColor = false
            btn.BorderSizePixel = 0
            btn.BackgroundColor3 = SelectedNames[item.name]
                and Color3.fromRGB(50, 160, 70)
                or  Color3.fromRGB(42, 42, 52)
            btn.Parent = scroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            local np = Instance.new("UIPadding", btn)
            np.PaddingLeft = UDim.new(0, 6)

            local capturedName = item.name
            btn.MouseButton1Click:Connect(function()
                if SelectedNames[capturedName] then
                    SelectedNames[capturedName] = nil
                else
                    SelectedNames[capturedName] = true
                end
                btn.BackgroundColor3 = SelectedNames[capturedName]
                    and Color3.fromRGB(50, 160, 70)
                    or  Color3.fromRGB(42, 42, 52)
                if ESPEnabled then rebuildSelectedESP() end
            end)

            uiRows[item.name] = btn
        end

        btn.LayoutOrder = i
        local txt = " " .. item.name .. "  (" .. item.count .. ")  -  "
                    .. math.floor(item.dist) .. "m"
        if btn.Text ~= txt then btn.Text = txt end
    end

    local empty = scroll:FindFirstChild("EmptyHint")
    if #shown == 0 and not empty then
        local lbl = Instance.new("TextLabel")
        lbl.Name = "EmptyHint"
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = "nada por perto"
        lbl.Parent = scroll
    elseif #shown > 0 and empty then
        empty:Destroy()
    end
end

search:GetPropertyChangedSignal("Text"):Connect(updateUI)

local uiAcc = 0
RunService.Heartbeat:Connect(function(dt)
    if not panel.Visible then return end
    uiAcc = uiAcc + dt
    if uiAcc < 1 / CONFIG.UIHz then return end
    uiAcc = 0
    updateUI()
end)

-- ═══════ ATIVAR / DESATIVAR ═══════
actBtn.MouseButton1Click:Connect(function()
    if ESPEnabled then
        ESPEnabled = false
        for m in pairs(selectedESP) do destroyESP(m) end
        actBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        actBtn.Text = "ATIVAR"
        return
    end
    local has = false
    for _ in pairs(SelectedNames) do has = true; break end
    if not has then
        actBtn.Text = "⚠ selecione"
        actBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.wait(1.2)
        actBtn.Text = "ATIVAR"
        actBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        return
    end
    ESPEnabled = true
    rebuildSelectedESP()
    actBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
    actBtn.Text = "DESATIVAR"
end)

-- ═══════ X = REMOVE TUDO ═══════
closeBtn.MouseButton1Click:Connect(function()
    for m in pairs(selectedESP) do destroyESP(m) end
    screen:Destroy()
    print("[ESP Picker] UI removida")
end)

-- ═══════ DRAG DO PAINEL ═══════
local draggingPanel, dragStartP, startPosP
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingPanel = true
        dragStartP = input.Position
        startPosP = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not draggingPanel then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - dragStartP
        panel.Position = UDim2.new(
            startPosP.X.Scale, startPosP.X.Offset + d.X,
            startPosP.Y.Scale, startPosP.Y.Offset + d.Y)
    end
end)

-- ═══════ DRAG DO ⚙️ + TOQUE PRA ABRIR ═══════
local btnDragging  = false
local btnDragStart = nil
local btnStartPos  = nil
local btnMoved     = false

mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging  = true
        btnMoved     = false
        btnDragStart = input.Position
        btnStartPos  = mainBtn.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then
            btnMoved = true
        end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then
                uiAcc = 1
                updateUI()
            end
        end
        btnDragging = false
        draggingPanel = false
    end
end)

print("[ESP Picker] ✅ ⚙️ carregado — arraste ou toque")
]==]},

{"Speed Loop", [==[
--[[ SPEED LOOP — toggle por linha ]]

local Players     = game:GetService("Players")
local RunService  = game:GetService("RunService")
local UIS         = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local DEF_SPEED = 16

local speeds      = {}
local toggles     = {}
local applied     = nil
local uiRows      = {}
local searchText  = ""
local hookedHum   = nil

local function recalc()
    local last = nil
    for _, v in ipairs(speeds) do
        if toggles[v] then last = v end
    end
    applied = last
end

local function hookHum(hum)
    if hookedHum == hum then return end
    hookedHum = hum
    hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        if applied and hum.WalkSpeed ~= applied then
            hum.WalkSpeed = applied
        end
    end)
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if hum ~= hookedHum then hookHum(hum) end
    local target = applied or DEF_SPEED
    if hum.WalkSpeed ~= target then hum.WalkSpeed = target end
end)

local function has(v)
    for i = 1, #speeds do if speeds[i] == v then return true end end
    return false
end
local function add(v)
    v = tonumber(v)
    if not v or v ~= v or v <= 0 then return false end
    v = math.floor(v)
    if has(v) then return false end
    speeds[#speeds + 1] = v
    table.sort(speeds)
    toggles[v] = false
    return true
end
local function remove(v)
    for i = 1, #speeds do
        if speeds[i] == v then
            table.remove(speeds, i)
            toggles[v] = nil
            recalc()
            return
        end
    end
end

local old = PlayerGui:FindFirstChild("SpeedLoopUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "SpeedLoopUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 60)
mainBtn.BackgroundTransparency = 1
mainBtn.BackgroundColor3 = Color3.new(0,0,0)
mainBtn.BorderSizePixel = 0
mainBtn.Text = "⚡"
mainBtn.TextSize = 28
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextColor3 = Color3.fromRGB(255, 220, 50)
mainBtn.AutoButtonColor = false
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 220, 0, 320)
panel.Position = UDim2.new(0.5, -110, 0.5, -160)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(255, 220, 50)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "⚡  velocidades"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -16, 0, 20)
searchBox.Position = UDim2.new(0, 8, 0, 28)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
searchBox.BorderSizePixel = 0
searchBox.Text = ""
searchBox.PlaceholderText = "buscar"
searchBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 11
searchBox.ClearTextOnFocus = false
searchBox.Parent = panel
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)
local sp1 = Instance.new("UIPadding", searchBox)
sp1.PaddingLeft = UDim.new(0, 6)

local addFrame = Instance.new("Frame")
addFrame.Size = UDim2.new(1, -16, 0, 24)
addFrame.Position = UDim2.new(0, 8, 0, 52)
addFrame.BackgroundTransparency = 1
addFrame.Parent = panel

local speedInput = Instance.new("TextBox")
speedInput.Size = UDim2.new(1, -46, 1, 0)
speedInput.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
speedInput.BorderSizePixel = 0
speedInput.Text = ""
speedInput.PlaceholderText = "speed"
speedInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
speedInput.TextColor3 = Color3.new(1,1,1)
speedInput.Font = Enum.Font.Gotham
speedInput.TextSize = 11
speedInput.ClearTextOnFocus = false
speedInput.Parent = addFrame
Instance.new("UICorner", speedInput).CornerRadius = UDim.new(0, 6)
local sp2 = Instance.new("UIPadding", speedInput)
sp2.PaddingLeft = UDim.new(0, 6)

local addBtn = Instance.new("TextButton")
addBtn.Size = UDim2.new(0, 40, 1, 0)
addBtn.Position = UDim2.new(1, -40, 0, 0)
addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
addBtn.TextColor3 = Color3.new(1,1,1)
addBtn.Font = Enum.Font.GothamBold
addBtn.TextSize = 16
addBtn.Text = "+"
addBtn.AutoButtonColor = false
addBtn.BorderSizePixel = 0
addBtn.Parent = addFrame
Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 6)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -100)
scroll.Position = UDim2.new(0, 6, 0, 84)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(255, 220, 50)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local function updateList()
    local filter = searchText:lower()
    local shown, shownSet = {}, {}
    for _, v in ipairs(speeds) do
        if filter == "" or tostring(v):find(filter, 1, true) then
            shown[#shown + 1] = v
            shownSet[v] = true
        end
    end

    for v, btn in pairs(uiRows) do
        if not shownSet[v] then btn:Destroy(); uiRows[v] = nil end
    end

    for i, v in ipairs(shown) do
        local btn = uiRows[v]
        if not btn then
            btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 30)
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 12
            btn.AutoButtonColor = false
            btn.BorderSizePixel = 0
            btn.Parent = scroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            local p = Instance.new("UIPadding", btn)
            p.PaddingLeft = UDim.new(0, 8)

            local del = Instance.new("TextButton")
            del.Size = UDim2.new(0, 24, 0, 24)
            del.Position = UDim2.new(1, -26, 0.5, -12)
            del.BackgroundTransparency = 1
            del.Text = "✕"
            del.TextColor3 = Color3.fromRGB(255, 120, 120)
            del.Font = Enum.Font.GothamBold
            del.TextSize = 12
            del.AutoButtonColor = false
            del.Parent = btn

            local cv = v
            btn.MouseButton1Click:Connect(function()
                toggles[cv] = not toggles[cv]
                recalc()
                updateList()
            end)
            del.MouseButton1Click:Connect(function()
                remove(cv)
                updateList()
            end)
            uiRows[v] = btn
        end

        btn.LayoutOrder = i
        btn.Text = "  Speed: " .. v
        if toggles[v] then
            btn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            btn.TextColor3 = Color3.new(1, 1, 1)
        else
            btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
            btn.TextColor3 = Color3.fromRGB(200, 200, 210)
        end
    end

    local empty = scroll:FindFirstChild("EmptyHint")
    if #shown == 0 and not empty then
        local lbl = Instance.new("TextLabel")
        lbl.Name = "EmptyHint"
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = "adicione uma velocidade"
        lbl.Parent = scroll
    elseif #shown > 0 and empty then
        empty:Destroy()
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    searchText = searchBox.Text
    updateList()
end)

local function doAdd()
    local v = tonumber(speedInput.Text)
    if v and add(v) then
        speedInput.Text = ""
        updateList()
    else
        addBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.delay(0.6, function() addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70) end)
    end
end
addBtn.MouseButton1Click:Connect(doAdd)
speedInput.FocusLost:Connect(function(e) if e then doAdd() end end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then updateList() end
        end
        btnDragging = false
    end
end)

local panelDragging, panelDragStart, panelStartPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = true
        panelDragStart = input.Position
        panelStartPos = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not panelDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - panelDragStart
        panel.Position = UDim2.new(
            panelStartPos.X.Scale, panelStartPos.X.Offset + d.X,
            panelStartPos.Y.Scale, panelStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    applied = nil
    screen:Destroy()
end)

updateList()
print("[SpeedLoop] ✅ carregado")
]==]},

{"Jump Loop", [==[
--[[ JUMP LOOP — toggle por linha ]]

local Players     = game:GetService("Players")
local RunService  = game:GetService("RunService")
local UIS         = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local DEF_JUMPP = 50
local DEF_JUMPH = 7.2

local jumps       = {}
local toggles     = {}
local applied     = nil
local uiRows      = {}
local searchText  = ""
local hookedHum   = nil

local function recalc()
    local last = nil
    for _, v in ipairs(jumps) do
        if toggles[v] then last = v end
    end
    applied = last
end

local function hookHum(hum)
    if hookedHum == hum then return end
    hookedHum = hum
    hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
        if applied and hum.JumpPower ~= applied then
            hum.JumpPower = applied
        end
    end)
    hum:GetPropertyChangedSignal("JumpHeight"):Connect(function()
        if applied and hum.JumpHeight ~= applied then
            hum.JumpHeight = applied
        end
    end)
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if hum ~= hookedHum then hookHum(hum) end

    if hum.UseJumpPower ~= false then
        local target = applied or DEF_JUMPP
        if hum.JumpPower ~= target then hum.JumpPower = target end
    else
        local target = applied or DEF_JUMPH
        if hum.JumpHeight ~= target then hum.JumpHeight = target end
    end
end)

local function has(v)
    for i = 1, #jumps do if jumps[i] == v then return true end end
    return false
end
local function add(v)
    v = tonumber(v)
    if not v or v ~= v or v <= 0 then return false end
    if has(v) then return false end
    jumps[#jumps + 1] = v
    table.sort(jumps)
    toggles[v] = false
    return true
end
local function remove(v)
    for i = 1, #jumps do
        if jumps[i] == v then
            table.remove(jumps, i)
            toggles[v] = nil
            recalc()
            return
        end
    end
end

local old = PlayerGui:FindFirstChild("JumpLoopUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "JumpLoopUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 110)
mainBtn.BackgroundTransparency = 1
mainBtn.BackgroundColor3 = Color3.new(0,0,0)
mainBtn.BorderSizePixel = 0
mainBtn.Text = "🦘"
mainBtn.TextSize = 28
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextColor3 = Color3.fromRGB(120, 220, 255)
mainBtn.AutoButtonColor = false
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 220, 0, 320)
panel.Position = UDim2.new(0.5, -110, 0.5, -160)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(120, 220, 255)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "🦘  jumps"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -16, 0, 20)
searchBox.Position = UDim2.new(0, 8, 0, 28)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
searchBox.BorderSizePixel = 0
searchBox.Text = ""
searchBox.PlaceholderText = "buscar"
searchBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 11
searchBox.ClearTextOnFocus = false
searchBox.Parent = panel
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)
local sp1 = Instance.new("UIPadding", searchBox)
sp1.PaddingLeft = UDim.new(0, 6)

local addFrame = Instance.new("Frame")
addFrame.Size = UDim2.new(1, -16, 0, 24)
addFrame.Position = UDim2.new(0, 8, 0, 52)
addFrame.BackgroundTransparency = 1
addFrame.Parent = panel

local jumpInput = Instance.new("TextBox")
jumpInput.Size = UDim2.new(1, -46, 1, 0)
jumpInput.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
jumpInput.BorderSizePixel = 0
jumpInput.Text = ""
jumpInput.PlaceholderText = "jump"
jumpInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
jumpInput.TextColor3 = Color3.new(1,1,1)
jumpInput.Font = Enum.Font.Gotham
jumpInput.TextSize = 11
jumpInput.ClearTextOnFocus = false
jumpInput.Parent = addFrame
Instance.new("UICorner", jumpInput).CornerRadius = UDim.new(0, 6)
local sp2 = Instance.new("UIPadding", jumpInput)
sp2.PaddingLeft = UDim.new(0, 6)

local addBtn = Instance.new("TextButton")
addBtn.Size = UDim2.new(0, 40, 1, 0)
addBtn.Position = UDim2.new(1, -40, 0, 0)
addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
addBtn.TextColor3 = Color3.new(1,1,1)
addBtn.Font = Enum.Font.GothamBold
addBtn.TextSize = 16
addBtn.Text = "+"
addBtn.AutoButtonColor = false
addBtn.BorderSizePixel = 0
addBtn.Parent = addFrame
Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 6)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -100)
scroll.Position = UDim2.new(0, 6, 0, 84)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(120, 220, 255)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local function updateList()
    local filter = searchText:lower()
    local shown, shownSet = {}, {}
    for _, v in ipairs(jumps) do
        if filter == "" or tostring(v):find(filter, 1, true) then
            shown[#shown + 1] = v
            shownSet[v] = true
        end
    end

    for v, btn in pairs(uiRows) do
        if not shownSet[v] then btn:Destroy(); uiRows[v] = nil end
    end

    for i, v in ipairs(shown) do
        local btn = uiRows[v]
        if not btn then
            btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 30)
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 12
            btn.AutoButtonColor = false
            btn.BorderSizePixel = 0
            btn.Parent = scroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            local p = Instance.new("UIPadding", btn)
            p.PaddingLeft = UDim.new(0, 8)

            local del = Instance.new("TextButton")
            del.Size = UDim2.new(0, 24, 0, 24)
            del.Position = UDim2.new(1, -26, 0.5, -12)
            del.BackgroundTransparency = 1
            del.Text = "✕"
            del.TextColor3 = Color3.fromRGB(255, 120, 120)
            del.Font = Enum.Font.GothamBold
            del.TextSize = 12
            del.AutoButtonColor = false
            del.Parent = btn

            local cv = v
            btn.MouseButton1Click:Connect(function()
                toggles[cv] = not toggles[cv]
                recalc()
                updateList()
            end)
            del.MouseButton1Click:Connect(function()
                remove(cv)
                updateList()
            end)
            uiRows[v] = btn
        end

        btn.LayoutOrder = i
        btn.Text = "  Jump: " .. v
        if toggles[v] then
            btn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            btn.TextColor3 = Color3.new(1, 1, 1)
        else
            btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
            btn.TextColor3 = Color3.fromRGB(200, 200, 210)
        end
    end

    local empty = scroll:FindFirstChild("EmptyHint")
    if #shown == 0 and not empty then
        local lbl = Instance.new("TextLabel")
        lbl.Name = "EmptyHint"
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = "adicione um jump"
        lbl.Parent = scroll
    elseif #shown > 0 and empty then
        empty:Destroy()
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    searchText = searchBox.Text
    updateList()
end)

local function doAdd()
    local v = tonumber(jumpInput.Text)
    if v and add(v) then
        jumpInput.Text = ""
        updateList()
    else
        addBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.delay(0.6, function() addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70) end)
    end
end
addBtn.MouseButton1Click:Connect(doAdd)
jumpInput.FocusLost:Connect(function(e) if e then doAdd() end end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then updateList() end
        end
        btnDragging = false
    end
end)

local panelDragging, panelDragStart, panelStartPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = true
        panelDragStart = input.Position
        panelStartPos = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not panelDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - panelDragStart
        panel.Position = UDim2.new(
            panelStartPos.X.Scale, panelStartPos.X.Offset + d.X,
            panelStartPos.Y.Scale, panelStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    applied = nil
    screen:Destroy()
end)

updateList()
print("[JumpLoop] ✅ carregado")
]==]},

{"Script Searcher", [==[
--[[ SCRIPT SEARCHER 🔍 — ScriptBlox (com botão 💾) ]]

local Players     = game:GetService("Players")
local UIS         = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local API_SEARCH  = "https://scriptblox.com/api/script/search?q=%s&max=20"
local BROWSER_UA  = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"
local SAVE_FOLDER = "ScriptSaver"
local INDEX_FILE  = SAVE_FOLDER .. "/_index.json"

local function ensureFolder()
    if isfolder and not isfolder(SAVE_FOLDER) then
        makefolder(SAVE_FOLDER)
    end
end

local function filePath(name)
    local safe = name:gsub("[^%w_%-%.]", "_")
    return SAVE_FOLDER .. "/" .. safe .. ".lua"
end

local function loadIndex()
    ensureFolder()
    if not (isfile and readfile) then return {} end
    if not isfile(INDEX_FILE) then return {} end
    local ok, data = pcall(readfile, INDEX_FILE)
    if not ok or not data or data == "" then return {} end
    local ok2, decoded = pcall(function() return HttpService:JSONDecode(data) end)
    if not ok2 or type(decoded) ~= "table" then return {} end
    return decoded
end

local function saveIndex(idx)
    ensureFolder()
    if not writefile then return end
    local ok, encoded = pcall(function() return HttpService:JSONEncode(idx) end)
    if ok then writefile(INDEX_FILE, encoded) end
end

local results = {}

local old = PlayerGui:FindFirstChild("ScriptSearcherUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "ScriptSearcherUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 210)
mainBtn.BackgroundTransparency = 1
mainBtn.Text = "🔍"
mainBtn.TextSize = 26
mainBtn.Font = Enum.Font.GothamBold
mainBtn.AutoButtonColor = false
mainBtn.BorderSizePixel = 0
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 280, 0, 380)
panel.Position = UDim2.new(0.5, -140, 0.5, -190)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(90, 200, 255)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "🔍  scriptblox"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local searchFrame = Instance.new("Frame")
searchFrame.Size = UDim2.new(1, -16, 0, 26)
searchFrame.Position = UDim2.new(0, 8, 0, 30)
searchFrame.BackgroundTransparency = 1
searchFrame.Parent = panel

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -50, 1, 0)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
searchBox.BorderSizePixel = 0
searchBox.Text = ""
searchBox.PlaceholderText = "ex: blox fruits"
searchBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 11
searchBox.ClearTextOnFocus = false
searchBox.Parent = searchFrame
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)
local sp = Instance.new("UIPadding", searchBox)
sp.PaddingLeft = UDim.new(0, 6)

local goBtn = Instance.new("TextButton")
goBtn.Size = UDim2.new(0, 44, 1, 0)
goBtn.Position = UDim2.new(1, -44, 0, 0)
goBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
goBtn.TextColor3 = Color3.new(1,1,1)
goBtn.Font = Enum.Font.GothamBold
goBtn.TextSize = 12
goBtn.Text = "🔍"
goBtn.AutoButtonColor = false
goBtn.BorderSizePixel = 0
goBtn.Parent = searchFrame
Instance.new("UICorner", goBtn).CornerRadius = UDim.new(0, 6)

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -16, 0, 14)
statusLbl.Position = UDim2.new(0, 8, 0, 62)
statusLbl.BackgroundTransparency = 1
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextColor3 = Color3.fromRGB(160, 160, 175)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 10
statusLbl.Text = "digite e toque em 🔍"
statusLbl.Parent = panel

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -16, 1, -90)
scroll.Position = UDim2.new(0, 8, 0, 80)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(90, 200, 255)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local toast = Instance.new("TextLabel")
toast.Size = UDim2.new(0, 240, 0, 34)
toast.Position = UDim2.new(0.5, -120, 0, 40)
toast.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
toast.TextColor3 = Color3.new(1,1,1)
toast.Font = Enum.Font.GothamBold
toast.TextSize = 11
toast.Text = ""
toast.TextWrapped = true
toast.Visible = false
toast.ZIndex = 50
toast.Parent = screen
Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 8)

local function showToast(msg, ok, dur)
    toast.Text = msg
    toast.BackgroundColor3 = ok and Color3.fromRGB(50, 170, 70)
        or Color3.fromRGB(200, 60, 60)
    toast.Visible = true
    task.delay(dur or 1.6, function() toast.Visible = false end)
end

local function httpGet(url)
    local ok, res = pcall(function() return game:HttpGet(url, true) end)
    if ok and res and res ~= "" and not res:find("403") and not res:find("blocked") then
        return res
    end
    local ok2, res2 = pcall(function() return game:HttpGet(url) end)
    if ok2 and res2 and res2 ~= "" then return res2 end
    if syn and syn.request then
        local ok3, r3 = pcall(function()
            return syn.request({Url = url, Method = "GET",
                Headers = {["User-Agent"] = BROWSER_UA}})
        end)
        if ok3 and r3 and r3.Body then return r3.Body end
    end
    if request then
        local ok4, r4 = pcall(function()
            return request({Url = url, Method = "GET",
                Headers = {["User-Agent"] = BROWSER_UA}})
        end)
        if ok4 and r4 and r4.Body then return r4.Body end
    end
    return nil
end

local function saveToSaver(scriptData)
    if not writefile then
        showToast("sem writefile", false)
        return false
    end

    local title = (scriptData.title or "script_unknown"):gsub("[^%w_%-%. ]", ""):gsub("%s+", "_")
    if title == "" then title = "script_" .. tostring(tick()):gsub("%.", "") end

    local sc = scriptData.script or ""
    local content
    if sc:match("^https?://") then
        content = 'loadstring(game:HttpGet("' .. sc .. '"))()'
    else
        content = sc
    end

    ensureFolder()
    local path = filePath(title)
    local idx = loadIndex()

    local exists = false
    for _, e in ipairs(idx) do
        if e.name == title then exists = true; e.file = path; break end
    end
    if not exists then
        table.insert(idx, { name = title, file = path })
    end

    local ok = pcall(writefile, path, content)
    if ok then
        saveIndex(idx)
        return true
    end
    return false
end

local function doSearch()
    local q = searchBox.Text:gsub("%s+", "")
    if q == "" then
        showToast("digite algo", false)
        return
    end

    statusLbl.Text = "buscando..."
    for _, c in ipairs(scroll:GetChildren()) do
        if c:IsA("TextButton") or c:IsA("TextLabel") or c:IsA("Frame") then
            c:Destroy()
        end
    end

    task.spawn(function()
        local url = string.format(API_SEARCH, HttpService:UrlEncode(q))
        local raw = httpGet(url)

        if not raw then
            statusLbl.Text = "❌ falha na conexão"
            showToast("executor bloqueou HTTP", false, 2.5)
            return
        end

        local ok2, data = pcall(function()
            return HttpService:JSONDecode(raw)
        end)

        if not ok2 or type(data) ~= "table" or not data.result then
            statusLbl.Text = "❌ resposta inválida"
            return
        end

        local scripts = data.result.scripts or {}
        results = scripts

        if #scripts == 0 then
            statusLbl.Text = "0 resultados"
            return
        end

        statusLbl.Text = #scripts .. " resultado(s)"

        for i, script in ipairs(scripts) do
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, 0, 0, 46)
            row.LayoutOrder = i
            row.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
            row.BorderSizePixel = 0
            row.Parent = scroll
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

            local nameLbl = Instance.new("TextLabel")
            nameLbl.Size = UDim2.new(1, -100, 0, 20)
            nameLbl.Position = UDim2.new(0, 8, 0, 2)
            nameLbl.BackgroundTransparency = 1
            nameLbl.Text = script.title or "sem título"
            nameLbl.TextXAlignment = Enum.TextXAlignment.Left
            nameLbl.TextColor3 = Color3.fromRGB(220, 220, 230)
            nameLbl.Font = Enum.Font.GothamBold
            nameLbl.TextSize = 11
            nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
            nameLbl.Parent = row

            local gameLbl = Instance.new("TextLabel")
            gameLbl.Size = UDim2.new(1, -100, 0, 18)
            gameLbl.Position = UDim2.new(0, 8, 0, 22)
            gameLbl.BackgroundTransparency = 1
            gameLbl.Text = script.game and script.game.name or "universal"
            gameLbl.TextXAlignment = Enum.TextXAlignment.Left
            gameLbl.TextColor3 = Color3.fromRGB(150, 150, 165)
            gameLbl.Font = Enum.Font.Gotham
            gameLbl.TextSize = 9
            gameLbl.TextTruncate = Enum.TextTruncate.AtEnd
            gameLbl.Parent = row

            local runBtn = Instance.new("TextButton")
            runBtn.Size = UDim2.new(0, 26, 0, 26)
            runBtn.Position = UDim2.new(1, -88, 0.5, -13)
            runBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            runBtn.Text = "▶"
            runBtn.TextColor3 = Color3.new(1,1,1)
            runBtn.Font = Enum.Font.GothamBold
            runBtn.TextSize = 12
            runBtn.AutoButtonColor = false
            runBtn.BorderSizePixel = 0
            runBtn.Parent = row
            Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 4)

            local saveBtn = Instance.new("TextButton")
            saveBtn.Size = UDim2.new(0, 26, 0, 26)
            saveBtn.Position = UDim2.new(1, -60, 0.5, -13)
            saveBtn.BackgroundColor3 = Color3.fromRGB(80, 60, 160)
            saveBtn.Text = "💾"
            saveBtn.TextSize = 12
            saveBtn.AutoButtonColor = false
            saveBtn.BorderSizePixel = 0
            saveBtn.Parent = row
            Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 4)

            local copyBtn = Instance.new("TextButton")
            copyBtn.Size = UDim2.new(0, 26, 0, 26)
            copyBtn.Position = UDim2.new(1, -30, 0.5, -13)
            copyBtn.BackgroundColor3 = Color3.fromRGB(55, 65, 85)
            copyBtn.Text = "📋"
            copyBtn.TextSize = 12
            copyBtn.AutoButtonColor = false
            copyBtn.BorderSizePixel = 0
            copyBtn.Parent = row
            Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 4)

            local capturedScript = script

            runBtn.MouseButton1Click:Connect(function()
                local sc = capturedScript.script or ""
                if sc == "" then
                    showToast("script vazio", false)
                    return
                end

                runBtn.BackgroundColor3 = Color3.fromRGB(80, 200, 100)
                showToast("executando...", true, 1)

                task.spawn(function()
                    if sc:match("^https?://") then
                        local code = httpGet(sc)
                        if not code then
                            runBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                            showToast("falha ao baixar", false, 2.5)
                            return
                        end
                        local fn, err = loadstring(code)
                        if not fn then
                            runBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                            showToast("erro: " .. tostring(err):sub(1, 40), false, 3)
                            return
                        end
                        local ok3, err3 = pcall(fn)
                        runBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                        if not ok3 then
                            showToast("runtime: " .. tostring(err3):sub(1, 40), false, 3)
                        else
                            showToast("executado!", true, 1)
                        end
                        return
                    end
                    local fn, err = loadstring(sc)
                    if not fn then
                        runBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                        showToast("erro: " .. tostring(err):sub(1, 40), false, 3)
                        return
                    end
                    local ok3, err3 = pcall(fn)
                    runBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                    if not ok3 then
                        showToast("runtime: " .. tostring(err3):sub(1, 40), false, 3)
                    else
                        showToast("executado!", true, 1)
                    end
                end)
            end)

            saveBtn.MouseButton1Click:Connect(function()
                local sc = capturedScript.script or ""
                if sc == "" then
                    showToast("script vazio", false)
                    return
                end

                if saveToSaver(capturedScript) then
                    showToast("salvo no saver!", true)
                    saveBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                    task.delay(0.8, function()
                        saveBtn.BackgroundColor3 = Color3.fromRGB(80, 60, 160)
                    end)
                else
                    showToast("falhou ao salvar", false)
                end
            end)

            copyBtn.MouseButton1Click:Connect(function()
                local sc = capturedScript.script or ""
                if sc == "" then
                    showToast("script vazio", false)
                    return
                end

                if not setclipboard then
                    showToast("sem clipboard", false)
                    return
                end

                local output
                if sc:match("^https?://") then
                    output = 'loadstring(game:HttpGet("' .. sc .. '"))()'
                else
                    output = sc
                end

                local ok = pcall(setclipboard, output)
                if ok then
                    showToast("copiado!", true)
                    copyBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                    task.delay(0.5, function()
                        copyBtn.BackgroundColor3 = Color3.fromRGB(55, 65, 85)
                    end)
                else
                    showToast("falhou", false)
                end
            end)
        end
    end)
end

goBtn.MouseButton1Click:Connect(doSearch)
searchBox.FocusLost:Connect(function(enter)
    if enter then doSearch() end
end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
        end
        btnDragging = false
    end
end)

local pd, pds, pps
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pd = true; pds = input.Position; pps = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not pd then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - pds
        panel.Position = UDim2.new(
            pps.X.Scale, pps.X.Offset + d.X,
            pps.Y.Scale, pps.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pd = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screen:Destroy()
end)

print("[ScriptSearcher] ✅ 🔍 carregado")
]==]},

{"Script Saver", [==[
--[[ SCRIPT SAVER 💾 (auto-refresh + scroll) ]]

local Players     = game:GetService("Players")
local UIS         = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local SAVE_FOLDER = "ScriptSaver"
local INDEX_FILE  = SAVE_FOLDER .. "/_index.json"

local function ensureFolder()
    if isfolder and not isfolder(SAVE_FOLDER) then
        makefolder(SAVE_FOLDER)
    end
end

local function filePath(name)
    local safe = name:gsub("[^%w_%-%.]", "_")
    return SAVE_FOLDER .. "/" .. safe .. ".lua"
end

local function loadIndex()
    ensureFolder()
    if not (isfile and readfile) then return {} end
    if not isfile(INDEX_FILE) then return {} end
    local ok, data = pcall(readfile, INDEX_FILE)
    if not ok or not data or data == "" then return {} end
    local ok2, decoded = pcall(function() return HttpService:JSONDecode(data) end)
    if not ok2 or type(decoded) ~= "table" then return {} end
    return decoded
end

local function saveIndex(idx)
    ensureFolder()
    if not writefile then return end
    local ok, encoded = pcall(function() return HttpService:JSONEncode(idx) end)
    if ok then writefile(INDEX_FILE, encoded) end
end

local function indexHash(idx)
    local s = ""
    for _, e in ipairs(idx) do
        s = s .. e.name .. "|"
    end
    return s
end

local index = loadIndex()
local lastHash = indexHash(index)

local old = PlayerGui:FindFirstChild("ScriptSaverUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "ScriptSaverUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 160)
mainBtn.BackgroundTransparency = 1
mainBtn.Text = "💾"
mainBtn.TextSize = 26
mainBtn.Font = Enum.Font.GothamBold
mainBtn.AutoButtonColor = false
mainBtn.BorderSizePixel = 0
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 260, 0, 400)
panel.Position = UDim2.new(0.5, -130, 0.5, -200)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(90, 200, 255)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "💾  script saver"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local outerScroll = Instance.new("ScrollingFrame")
outerScroll.Size = UDim2.new(1, 0, 1, -30)
outerScroll.Position = UDim2.new(0, 0, 0, 30)
outerScroll.BackgroundTransparency = 1
outerScroll.BorderSizePixel = 0
outerScroll.CanvasSize = UDim2.new(0, 0, 0, 470)
outerScroll.ScrollBarThickness = 8
outerScroll.ScrollBarImageColor3 = Color3.fromRGB(90, 200, 255)
outerScroll.ScrollBarImageTransparency = 0.2
outerScroll.ScrollingDirection = Enum.ScrollingDirection.Y
outerScroll.Parent = panel

local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1, -16, 0, 14)
nameLabel.Position = UDim2.new(0, 8, 0, 4)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = "nome"
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.TextColor3 = Color3.fromRGB(160, 160, 175)
nameLabel.Font = Enum.Font.Gotham
nameLabel.TextSize = 10
nameLabel.Parent = outerScroll

local nameInput = Instance.new("TextBox")
nameInput.Size = UDim2.new(1, -16, 0, 22)
nameInput.Position = UDim2.new(0, 8, 0, 20)
nameInput.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
nameInput.BorderSizePixel = 0
nameInput.Text = ""
nameInput.PlaceholderText = "ex: speed"
nameInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
nameInput.TextColor3 = Color3.new(1,1,1)
nameInput.Font = Enum.Font.Gotham
nameInput.TextSize = 11
nameInput.ClearTextOnFocus = false
nameInput.Parent = outerScroll
Instance.new("UICorner", nameInput).CornerRadius = UDim.new(0, 6)
local np = Instance.new("UIPadding", nameInput)
np.PaddingLeft = UDim.new(0, 6)

local codeLabel = Instance.new("TextLabel")
codeLabel.Size = UDim2.new(1, -16, 0, 14)
codeLabel.Position = UDim2.new(0, 8, 0, 46)
codeLabel.BackgroundTransparency = 1
codeLabel.Text = "código"
codeLabel.TextXAlignment = Enum.TextXAlignment.Left
codeLabel.TextColor3 = Color3.fromRGB(160, 160, 175)
codeLabel.Font = Enum.Font.Gotham
codeLabel.TextSize = 10
codeLabel.Parent = outerScroll

local codeInput = Instance.new("TextBox")
codeInput.Size = UDim2.new(1, -16, 0, 120)
codeInput.Position = UDim2.new(0, 8, 0, 62)
codeInput.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
codeInput.BorderSizePixel = 0
codeInput.Text = ""
codeInput.PlaceholderText = "cole seu script aqui"
codeInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
codeInput.TextColor3 = Color3.new(1,1,1)
codeInput.Font = Enum.Font.Code
codeInput.TextSize = 11
codeInput.TextWrapped = true
codeInput.TextXAlignment = Enum.TextXAlignment.Left
codeInput.TextYAlignment = Enum.TextYAlignment.Top
codeInput.ClearTextOnFocus = false
codeInput.MultiLine = true
codeInput.Parent = outerScroll
Instance.new("UICorner", codeInput).CornerRadius = UDim.new(0, 6)
local cp = Instance.new("UIPadding", codeInput)
cp.PaddingLeft = UDim.new(0, 6)
cp.PaddingTop = UDim.new(0, 4)

local saveBtn = Instance.new("TextButton")
saveBtn.Size = UDim2.new(1, -16, 0, 28)
saveBtn.Position = UDim2.new(0, 8, 0, 188)
saveBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
saveBtn.TextColor3 = Color3.new(1,1,1)
saveBtn.Font = Enum.Font.GothamBold
saveBtn.TextSize = 12
saveBtn.Text = "SALVAR"
saveBtn.AutoButtonColor = false
saveBtn.BorderSizePixel = 0
saveBtn.Parent = outerScroll
Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 6)

local listLabel = Instance.new("TextLabel")
listLabel.Size = UDim2.new(1, -16, 0, 14)
listLabel.Position = UDim2.new(0, 8, 0, 222)
listLabel.BackgroundTransparency = 1
listLabel.Text = "scripts salvos"
listLabel.TextXAlignment = Enum.TextXAlignment.Left
listLabel.TextColor3 = Color3.fromRGB(160, 160, 175)
listLabel.Font = Enum.Font.Gotham
listLabel.TextSize = 10
listLabel.Parent = outerScroll

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -16, 0, 140)
scroll.Position = UDim2.new(0, 8, 0, 238)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(90, 200, 255)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = outerScroll
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local renderList

renderList = function()
    for _, c in ipairs(scroll:GetChildren()) do
        if c:IsA("TextButton") or c:IsA("TextLabel") then c:Destroy() end
    end

    listLabel.Text = "scripts salvos (" .. #index .. ")"

    if #index == 0 then
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = "nenhum script salvo"
        lbl.Parent = scroll
        return
    end

    for i, entry in ipairs(index) do
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, 0, 0, 30)
        row.LayoutOrder = i
        row.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
        row.TextColor3 = Color3.fromRGB(200, 200, 210)
        row.Font = Enum.Font.GothamBold
        row.TextSize = 12
        row.TextXAlignment = Enum.TextXAlignment.Left
        row.Text = "  " .. entry.name
        row.AutoButtonColor = false
        row.BorderSizePixel = 0
        row.Parent = scroll
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
        local p = Instance.new("UIPadding", row)
        p.PaddingLeft = UDim.new(0, 8)

        local copyName = Instance.new("TextButton")
        copyName.Size = UDim2.new(0, 24, 0, 24)
        copyName.Position = UDim2.new(1, -80, 0.5, -12)
        copyName.BackgroundColor3 = Color3.fromRGB(55, 65, 85)
        copyName.Text = "📋"
        copyName.TextSize = 12
        copyName.AutoButtonColor = false
        copyName.BorderSizePixel = 0
        copyName.Parent = row
        Instance.new("UICorner", copyName).CornerRadius = UDim.new(0, 4)

        local copyCode = Instance.new("TextButton")
        copyCode.Size = UDim2.new(0, 24, 0, 24)
        copyCode.Position = UDim2.new(1, -52, 0.5, -12)
        copyCode.BackgroundColor3 = Color3.fromRGB(55, 85, 55)
        copyCode.Text = "📄"
        copyCode.TextSize = 12
        copyCode.AutoButtonColor = false
        copyCode.BorderSizePixel = 0
        copyCode.Parent = row
        Instance.new("UICorner", copyCode).CornerRadius = UDim.new(0, 4)

        local del = Instance.new("TextButton")
        del.Size = UDim2.new(0, 24, 0, 24)
        del.Position = UDim2.new(1, -26, 0.5, -12)
        del.BackgroundTransparency = 1
        del.Text = "✕"
        del.TextColor3 = Color3.fromRGB(255, 120, 120)
        del.Font = Enum.Font.GothamBold
        del.TextSize = 12
        del.AutoButtonColor = false
        del.Parent = row

        local capturedEntry = entry
        local capturedRow = row

        row.MouseButton1Click:Connect(function()
            if not readfile or not loadstring then
                capturedRow.Text = "  ⚠ sem loadstring"
                return
            end
            local ok, code = pcall(readfile, capturedEntry.file)
            if not ok or not code then
                capturedRow.Text = "  ⚠ arquivo sumiu"
                return
            end
            local fn, err = loadstring(code)
            if not fn then
                capturedRow.Text = "  ⚠ erro: " .. tostring(err):sub(1, 20)
                task.wait(2)
                capturedRow.Text = "  " .. capturedEntry.name
                return
            end
            capturedRow.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            task.spawn(function()
                local ok2 = pcall(fn)
                task.wait(0.8)
                capturedRow.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
                if not ok2 then
                    capturedRow.Text = "  ⚠ erro runtime"
                    task.wait(1.5)
                    capturedRow.Text = "  " .. capturedEntry.name
                end
            end)
        end)

        copyName.MouseButton1Click:Connect(function()
            if not setclipboard then
                capturedRow.Text = "  ⚠ sem clipboard"
                task.wait(1)
                capturedRow.Text = "  " .. capturedEntry.name
                return
            end
            pcall(setclipboard, capturedEntry.name)
            copyName.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            task.delay(0.5, function()
                copyName.BackgroundColor3 = Color3.fromRGB(55, 65, 85)
            end)
        end)

        copyCode.MouseButton1Click:Connect(function()
            if not readfile or not setclipboard then
                capturedRow.Text = "  ⚠ sem readfile/clipboard"
                task.wait(1)
                capturedRow.Text = "  " .. capturedEntry.name
                return
            end
            local ok, code = pcall(readfile, capturedEntry.file)
            if not ok or not code then
                capturedRow.Text = "  ⚠ arquivo vazio"
                task.wait(1)
                capturedRow.Text = "  " .. capturedEntry.name
                return
            end
            pcall(setclipboard, code)
            copyCode.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            task.delay(0.5, function()
                copyCode.BackgroundColor3 = Color3.fromRGB(55, 85, 55)
            end)
        end)

        del.MouseButton1Click:Connect(function()
            for j = 1, #index do
                if index[j] == capturedEntry then
                    table.remove(index, j)
                    break
                end
            end
            if delfile and isfile(capturedEntry.file) then
                pcall(delfile, capturedEntry.file)
            end
            saveIndex(index)
            lastHash = indexHash(index)
            renderList()
        end)
    end

    outerScroll.CanvasSize = UDim2.new(0, 0, 0, 240 + (#index * 33))
end

task.spawn(function()
    while true do
        task.wait(1)
        if panel.Visible then
            local currentIdx = loadIndex()
            local currentHash = indexHash(currentIdx)
            if currentHash ~= lastHash then
                index = currentIdx
                lastHash = currentHash
                renderList()
            end
        end
    end
end)

saveBtn.MouseButton1Click:Connect(function()
    local name = nameInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
    local code = codeInput.Text

    if name == "" then
        saveBtn.Text = "⚠ digite o nome"
        saveBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.delay(1.2, function()
            saveBtn.Text = "SALVAR"
            saveBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
        end)
        return
    end
    if code == "" then
        saveBtn.Text = "⚠ sem código"
        saveBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.delay(1.2, function()
            saveBtn.Text = "SALVAR"
            saveBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
        end)
        return
    end
    if not writefile then
        saveBtn.Text = "⚠ sem writefile"
        return
    end

    ensureFolder()
    local path = filePath(name)

    local exists = false
    for _, e in ipairs(index) do
        if e.name == name then exists = true; e.file = path; break end
    end
    if not exists then
        table.insert(index, { name = name, file = path })
    end

    local ok = pcall(writefile, path, code)
    if ok then
        saveIndex(index)
        lastHash = indexHash(index)
        nameInput.Text = ""
        codeInput.Text = ""
        saveBtn.Text = "✅ salvo!"
        saveBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 90)
        task.delay(1.2, function()
            saveBtn.Text = "SALVAR"
            saveBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
        end)
        renderList()
    else
        saveBtn.Text = "⚠ falhou"
        saveBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
        task.delay(1.5, function()
            saveBtn.Text = "SALVAR"
            saveBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
        end)
    end
end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then
                index = loadIndex()
                lastHash = indexHash(index)
                renderList()
            end
        end
        btnDragging = false
    end
end)

local pd, pds, pps
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pd = true; pds = input.Position; pps = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not pd then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - pds
        panel.Position = UDim2.new(
            pps.X.Scale, pps.X.Offset + d.X,
            pps.Y.Scale, pps.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pd = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screen:Destroy()
end)

renderList()
print("[ScriptSaver] ✅ 💾 carregado — auto-refresh ativo")
]==]},

{"TPWalk", [==[
--[[ TPWALK 🛜 — distância ilimitada ]]

local Players     = game:GetService("Players")
local RunService  = game:GetService("RunService")
local UIS         = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local steps       = {}
local toggles     = {}
local applied     = nil
local uiRows      = {}
local searchText  = ""

local function recalc()
    local last = nil
    for _, v in ipairs(steps) do
        if toggles[v] then last = v end
    end
    applied = last
end

RunService.Heartbeat:Connect(function()
    if not applied or applied <= 0 then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end

    local dir = hum.MoveDirection
    if dir.Magnitude < 0.1 then return end

    local newPos = hrp.Position + dir.Unit * applied
    hrp.CFrame = CFrame.new(newPos) * (hrp.CFrame - hrp.CFrame.Position)
end)

local function has(v)
    for i = 1, #steps do if steps[i] == v then return true end end
    return false
end
local function add(v)
    v = tonumber(v)
    if not v or v ~= v or v <= 0 then return false end
    v = math.floor(v)
    if has(v) then return false end
    steps[#steps + 1] = v
    table.sort(steps)
    toggles[v] = false
    return true
end
local function remove(v)
    for i = 1, #steps do
        if steps[i] == v then
            table.remove(steps, i)
            toggles[v] = nil
            recalc()
            return
        end
    end
end

local old = PlayerGui:FindFirstChild("TPWalkLoopUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "TPWalkLoopUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 60)
mainBtn.BackgroundTransparency = 1
mainBtn.BackgroundColor3 = Color3.new(0,0,0)
mainBtn.BorderSizePixel = 0
mainBtn.Text = "🛜"
mainBtn.TextSize = 26
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
mainBtn.AutoButtonColor = false
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 220, 0, 320)
panel.Position = UDim2.new(0.5, -110, 0.5, -160)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(100, 200, 255)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "🛜  tpwalk"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -16, 0, 20)
searchBox.Position = UDim2.new(0, 8, 0, 28)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
searchBox.BorderSizePixel = 0
searchBox.Text = ""
searchBox.PlaceholderText = "buscar"
searchBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 11
searchBox.ClearTextOnFocus = false
searchBox.Parent = panel
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)
local sp1 = Instance.new("UIPadding", searchBox)
sp1.PaddingLeft = UDim.new(0, 6)

local addFrame = Instance.new("Frame")
addFrame.Size = UDim2.new(1, -16, 0, 24)
addFrame.Position = UDim2.new(0, 8, 0, 52)
addFrame.BackgroundTransparency = 1
addFrame.Parent = panel

local stepInput = Instance.new("TextBox")
stepInput.Size = UDim2.new(1, -46, 1, 0)
stepInput.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
stepInput.BorderSizePixel = 0
stepInput.Text = ""
stepInput.PlaceholderText = "distância"
stepInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
stepInput.TextColor3 = Color3.new(1,1,1)
stepInput.Font = Enum.Font.Gotham
stepInput.TextSize = 11
stepInput.ClearTextOnFocus = false
stepInput.Parent = addFrame
Instance.new("UICorner", stepInput).CornerRadius = UDim.new(0, 6)
local sp2 = Instance.new("UIPadding", stepInput)
sp2.PaddingLeft = UDim.new(0, 6)

local addBtn = Instance.new("TextButton")
addBtn.Size = UDim2.new(0, 40, 1, 0)
addBtn.Position = UDim2.new(1, -40, 0, 0)
addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
addBtn.TextColor3 = Color3.new(1,1,1)
addBtn.Font = Enum.Font.GothamBold
addBtn.TextSize = 16
addBtn.Text = "+"
addBtn.AutoButtonColor = false
addBtn.BorderSizePixel = 0
addBtn.Parent = addFrame
Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 6)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -100)
scroll.Position = UDim2.new(0, 6, 0, 84)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(100, 200, 255)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local function updateList()
    local filter = searchText:lower()
    local shown, shownSet = {}, {}
    for _, v in ipairs(steps) do
        if filter == "" or tostring(v):find(filter, 1, true) then
            shown[#shown + 1] = v
            shownSet[v] = true
        end
    end

    for v, btn in pairs(uiRows) do
        if not shownSet[v] then btn:Destroy(); uiRows[v] = nil end
    end

    for i, v in ipairs(shown) do
        local btn = uiRows[v]
        if not btn then
            btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 30)
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 12
            btn.AutoButtonColor = false
            btn.BorderSizePixel = 0
            btn.Parent = scroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            local p = Instance.new("UIPadding", btn)
            p.PaddingLeft = UDim.new(0, 8)

            local del = Instance.new("TextButton")
            del.Size = UDim2.new(0, 24, 0, 24)
            del.Position = UDim2.new(1, -26, 0.5, -12)
            del.BackgroundTransparency = 1
            del.Text = "✕"
            del.TextColor3 = Color3.fromRGB(255, 120, 120)
            del.Font = Enum.Font.GothamBold
            del.TextSize = 12
            del.AutoButtonColor = false
            del.Parent = btn

            local cv = v
            btn.MouseButton1Click:Connect(function()
                toggles[cv] = not toggles[cv]
                recalc()
                updateList()
            end)
            del.MouseButton1Click:Connect(function()
                remove(cv)
                updateList()
            end)
            uiRows[v] = btn
        end

        btn.LayoutOrder = i
        btn.Text = "  Passo: " .. v
        if toggles[v] then
            btn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            btn.TextColor3 = Color3.new(1, 1, 1)
        else
            btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
            btn.TextColor3 = Color3.fromRGB(200, 200, 210)
        end
    end

    local empty = scroll:FindFirstChild("EmptyHint")
    if #shown == 0 and not empty then
        local lbl = Instance.new("TextLabel")
        lbl.Name = "EmptyHint"
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = "adicione uma distância"
        lbl.Parent = scroll
    elseif #shown > 0 and empty then
        empty:Destroy()
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    searchText = searchBox.Text
    updateList()
end)

local function doAdd()
    local v = tonumber(stepInput.Text)
    if v and add(v) then
        stepInput.Text = ""
        updateList()
    else
        addBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.delay(0.6, function() addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70) end)
    end
end
addBtn.MouseButton1Click:Connect(doAdd)
stepInput.FocusLost:Connect(function(e) if e then doAdd() end end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then updateList() end
        end
        btnDragging = false
    end
end)

local panelDragging, panelDragStart, panelStartPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = true
        panelDragStart = input.Position
        panelStartPos = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not panelDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - panelDragStart
        panel.Position = UDim2.new(
            panelStartPos.X.Scale, panelStartPos.X.Offset + d.X,
            panelStartPos.Y.Scale, panelStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    applied = nil
    screen:Destroy()
end)

updateList()
print("[TPWalk] ✅ 🛜 carregado (ilimitado)")
]==]},

{"Instant Interact", [==[
--[[ INSTANT PROMPT 🎯
     • Lista todos os ProximityPrompts do mapa
     • Toca → teleporta pro prompt
     • Toggle "instant" = HoldDuration 0 em todos ]]

local Players     = game:GetService("Players")
local RunService  = game:GetService("RunService")
local UIS         = game:GetService("UserInputService")
local Workspace   = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local promptCache = {}
local instantOn   = false
local searchText  = ""
local uiRows      = {}
local hookedPrompts = {}

local function applyInstant(prompt)
    if not prompt or not prompt.Parent then return end
    if hookedPrompts[prompt] then return end
    hookedPrompts[prompt] = true
    pcall(function()
        prompt.HoldDuration = 0
        prompt:GetPropertyChangedSignal("HoldDuration"):Connect(function()
            if instantOn and prompt.HoldDuration ~= 0 then
                prompt.HoldDuration = 0
            end
        end)
    end)
end

local function applyAllInstant()
    for _, p in ipairs(promptCache) do
        if p.prompt and p.prompt.Parent then
            applyInstant(p.prompt)
        end
    end
end

local function getPartFromPrompt(prompt)
    local parent = prompt.Parent
    if not parent then return nil end
    if parent:IsA("BasePart") then return parent end
    if parent:IsA("Attachment") then
        return parent.Parent
    end
    if parent:IsA("Model") then
        return parent.PrimaryPart
            or parent:FindFirstChildWhichIsA("BasePart")
    end
    if parent.Parent and parent.Parent:IsA("BasePart") then
        return parent.Parent
    end
    return nil
end

local function cacheAdd(obj)
    if not obj:IsA("ProximityPrompt") then return end
    local part = getPartFromPrompt(obj)
    if not part then return end

    local ok = false
    for _, item in ipairs(promptCache) do
        if item.prompt == obj then ok = true; break end
    end
    if ok then return end

    table.insert(promptCache, {
        prompt = obj,
        part = part,
        name = obj.ActionText ~= "" and obj.ActionText
            or obj.ObjectText ~= "" and obj.ObjectText
            or (obj.Parent and obj.Parent.Name or "prompt"),
    })

    if instantOn then applyInstant(obj) end
end

local function cacheRemove(obj)
    if not obj:IsA("ProximityPrompt") then return end
    for i = #promptCache, 1, -1 do
        if promptCache[i].prompt == obj then
            table.remove(promptCache, i)
        end
    end
end

task.spawn(function()
    for _, d in ipairs(Workspace:GetDescendants()) do
        cacheAdd(d)
    end
end)

Workspace.DescendantAdded:Connect(cacheAdd)
Workspace.DescendantRemoving:Connect(cacheRemove)

task.spawn(function()
    while true do
        task.wait(5)
        for _, d in ipairs(Workspace:GetDescendants()) do
            cacheAdd(d)
        end
    end
end)

local function teleportTo(part)
    if not part or not part.Parent then return false end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end

    local target = part.Position + Vector3.new(0, 3, 0)
    hrp.CFrame = CFrame.new(target)
    return true
end

local old = PlayerGui:FindFirstChild("InstantPromptUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "InstantPromptUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 60)
mainBtn.BackgroundTransparency = 1
mainBtn.Text = "🎯"
mainBtn.TextSize = 26
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextColor3 = Color3.fromRGB(255, 200, 100)
mainBtn.AutoButtonColor = false
mainBtn.BorderSizePixel = 0
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 240, 0, 380)
panel.Position = UDim2.new(0.5, -120, 0.5, -190)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(255, 200, 100)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "🎯  prompts"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local instantBtn = Instance.new("TextButton")
instantBtn.Size = UDim2.new(1, -16, 0, 30)
instantBtn.Position = UDim2.new(0, 8, 0, 28)
instantBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
instantBtn.TextColor3 = Color3.new(1,1,1)
instantBtn.Font = Enum.Font.GothamBold
instantBtn.TextSize = 12
instantBtn.Text = "INSTANT: OFF"
instantBtn.AutoButtonColor = false
instantBtn.BorderSizePixel = 0
instantBtn.Parent = panel
Instance.new("UICorner", instantBtn).CornerRadius = UDim.new(0, 6)

instantBtn.MouseButton1Click:Connect(function()
    instantOn = not instantOn
    instantBtn.Text = instantOn and "INSTANT: ON" or "INSTANT: OFF"
    instantBtn.BackgroundColor3 = instantOn
        and Color3.fromRGB(50, 170, 70)
        or  Color3.fromRGB(70, 70, 80)
    if instantOn then
        applyAllInstant()
    end
end)

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -16, 0, 22)
searchBox.Position = UDim2.new(0, 8, 0, 64)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
searchBox.BorderSizePixel = 0
searchBox.Text = ""
searchBox.PlaceholderText = "buscar"
searchBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 11
searchBox.ClearTextOnFocus = false
searchBox.Parent = panel
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)
local sp1 = Instance.new("UIPadding", searchBox)
sp1.PaddingLeft = UDim.new(0, 6)

local countLbl = Instance.new("TextLabel")
countLbl.Size = UDim2.new(1, -16, 0, 14)
countLbl.Position = UDim2.new(0, 8, 0, 92)
countLbl.BackgroundTransparency = 1
countLbl.TextXAlignment = Enum.TextXAlignment.Left
countLbl.TextColor3 = Color3.fromRGB(160, 160, 175)
countLbl.Font = Enum.Font.Gotham
countLbl.TextSize = 10
countLbl.Text = "0 prompts"
countLbl.Parent = panel

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -120)
scroll.Position = UDim2.new(0, 6, 0, 112)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(255, 200, 100)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local function updateList()
    for _, c in ipairs(scroll:GetChildren()) do
        if c:IsA("TextButton") or c:IsA("TextLabel") then c:Destroy() end
    end
    uiRows = {}

    local filter = searchText:lower()
    local shown = {}
    for _, item in ipairs(promptCache) do
        if item.prompt.Parent then
            if filter == "" or item.name:lower():find(filter, 1, true) then
                shown[#shown + 1] = item
            end
        end
    end

    countLbl.Text = #shown .. " de " .. #promptCache .. " prompts"

    if #shown == 0 then
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = (#promptCache == 0) and "nenhum prompt no mapa" or "nada encontrado"
        lbl.Parent = scroll
        return
    end

    for i, item in ipairs(shown) do
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, 0, 0, 32)
        row.LayoutOrder = i
        row.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
        row.TextColor3 = Color3.fromRGB(200, 200, 210)
        row.Font = Enum.Font.GothamBold
        row.TextSize = 11
        row.TextXAlignment = Enum.TextXAlignment.Left
        row.Text = "  " .. item.name
        row.TextTruncate = Enum.TextTruncate.AtEnd
        row.AutoButtonColor = false
        row.BorderSizePixel = 0
        row.Parent = scroll
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
        local rp = Instance.new("UIPadding", row)
        rp.PaddingLeft = UDim.new(0, 6)

        local capturedItem = item
        local capturedRow = row

        row.MouseButton1Click:Connect(function()
            if teleportTo(capturedItem.part) then
                capturedRow.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
                task.delay(0.6, function()
                    capturedRow.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
                end)
            end
        end)
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    searchText = searchBox.Text
    updateList()
end)

task.spawn(function()
    while true do
        task.wait(1)
        if panel.Visible then
            updateList()
        end
    end
end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then updateList() end
        end
        btnDragging = false
    end
end)

local pd, pds, pps
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pd = true; pds = input.Position; pps = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not pd then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - pds
        panel.Position = UDim2.new(
            pps.X.Scale, pps.X.Offset + d.X,
            pps.Y.Scale, pps.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pd = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screen:Destroy()
end)

updateList()
print("[InstantPrompt] ✅ 🎯 carregado")
]==]},

{"Hacks Menu", 'loadstring(game:HttpGet("https://pastefy.app/yuKBHLHj/raw"))()'},

{"FOV Loop", [==[
--[[ FOV LOOP — toggle por linha ]]

local Players     = game:GetService("Players")
local RunService  = game:GetService("RunService")
local UIS         = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local cam = workspace.CurrentCamera
local DEF_FOV = cam and cam.FieldOfView or 70

local fovs        = {}
local toggles     = {}
local applied     = nil
local uiRows      = {}
local searchText  = ""

local function recalc()
    local last = nil
    for _, v in ipairs(fovs) do
        if toggles[v] then last = v end
    end
    applied = last
end

RunService.Heartbeat:Connect(function()
    local c = workspace.CurrentCamera
    if not c then return end
    local target = applied or DEF_FOV
    if c.FieldOfView ~= target then 
        c.FieldOfView = target 
    end
end)

local function has(v)
    for i = 1, #fovs do if fovs[i] == v then return true end end
    return false
end
local function add(v)
    v = tonumber(v)
    if not v or v ~= v or v <= 0 then return false end
    v = math.floor(v)
    if has(v) then return false end
    fovs[#fovs + 1] = v
    table.sort(fovs)
    toggles[v] = false
    return true
end
local function remove(v)
    for i = 1, #fovs do
        if fovs[i] == v then
            table.remove(fovs, i)
            toggles[v] = nil
            recalc()
            return
        end
    end
end

local old = PlayerGui:FindFirstChild("FovLoopUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "FovLoopUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 44, 0, 44)
mainBtn.Position = UDim2.new(0, 10, 0, 60)
mainBtn.BackgroundTransparency = 1
mainBtn.BackgroundColor3 = Color3.new(0,0,0)
mainBtn.BorderSizePixel = 0
mainBtn.Text = "👁️"
mainBtn.TextSize = 28
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextColor3 = Color3.fromRGB(180, 160, 255)
mainBtn.AutoButtonColor = false
mainBtn.ZIndex = 10
mainBtn.Parent = screen
local ms = Instance.new("UIStroke", mainBtn)
ms.Color = Color3.new(0,0,0)
ms.Thickness = 1.5
ms.Transparency = 0.4

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 220, 0, 320)
panel.Position = UDim2.new(0.5, -110, 0.5, -160)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(180, 160, 255)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -32, 0, 24)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "👁️  fovs"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = panel

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -16, 0, 20)
searchBox.Position = UDim2.new(0, 8, 0, 28)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
searchBox.BorderSizePixel = 0
searchBox.Text = ""
searchBox.PlaceholderText = "buscar"
searchBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 11
searchBox.ClearTextOnFocus = false
searchBox.Parent = panel
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)
local sp1 = Instance.new("UIPadding", searchBox)
sp1.PaddingLeft = UDim.new(0, 6)

local addFrame = Instance.new("Frame")
addFrame.Size = UDim2.new(1, -16, 0, 24)
addFrame.Position = UDim2.new(0, 8, 0, 52)
addFrame.BackgroundTransparency = 1
addFrame.Parent = panel

local fovInput = Instance.new("TextBox")
fovInput.Size = UDim2.new(1, -46, 1, 0)
fovInput.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
fovInput.BorderSizePixel = 0
fovInput.Text = ""
fovInput.PlaceholderText = "fov"
fovInput.PlaceholderColor3 = Color3.fromRGB(120,120,130)
fovInput.TextColor3 = Color3.new(1,1,1)
fovInput.Font = Enum.Font.Gotham
fovInput.TextSize = 11
fovInput.ClearTextOnFocus = false
fovInput.Parent = addFrame
Instance.new("UICorner", fovInput).CornerRadius = UDim.new(0, 6)
local sp2 = Instance.new("UIPadding", fovInput)
sp2.PaddingLeft = UDim.new(0, 6)

local addBtn = Instance.new("TextButton")
addBtn.Size = UDim2.new(0, 40, 1, 0)
addBtn.Position = UDim2.new(1, -40, 0, 0)
addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
addBtn.TextColor3 = Color3.new(1,1,1)
addBtn.Font = Enum.Font.GothamBold
addBtn.TextSize = 16
addBtn.Text = "+"
addBtn.AutoButtonColor = false
addBtn.BorderSizePixel = 0
addBtn.Parent = addFrame
Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 6)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -100)
scroll.Position = UDim2.new(0, 6, 0, 84)
scroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(180, 160, 255)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLay = Instance.new("UIListLayout")
listLay.Padding = UDim.new(0, 3)
listLay.SortOrder = Enum.SortOrder.LayoutOrder
listLay.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingLeft = UDim.new(0, 4)
pad.PaddingRight = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 4)
pad.Parent = scroll

local function updateList()
    local filter = searchText:lower()
    local shown, shownSet = {}, {}
    for _, v in ipairs(fovs) do
        if filter == "" or tostring(v):find(filter, 1, true) then
            shown[#shown + 1] = v
            shownSet[v] = true
        end
    end

    for v, btn in pairs(uiRows) do
        if not shownSet[v] then btn:Destroy(); uiRows[v] = nil end
    end

    for i, v in ipairs(shown) do
        local btn = uiRows[v]
        if not btn then
            btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 30)
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 12
            btn.AutoButtonColor = false
            btn.BorderSizePixel = 0
            btn.Parent = scroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            local p = Instance.new("UIPadding", btn)
            p.PaddingLeft = UDim.new(0, 8)

            local del = Instance.new("TextButton")
            del.Size = UDim2.new(0, 24, 0, 24)
            del.Position = UDim2.new(1, -26, 0.5, -12)
            del.BackgroundTransparency = 1
            del.Text = "✕"
            del.TextColor3 = Color3.fromRGB(255, 120, 120)
            del.Font = Enum.Font.GothamBold
            del.TextSize = 12
            del.AutoButtonColor = false
            del.Parent = btn

            local cv = v
            btn.MouseButton1Click:Connect(function()
                toggles[cv] = not toggles[cv]
                recalc()
                updateList()
            end)
            del.MouseButton1Click:Connect(function()
                remove(cv)
                updateList()
            end)
            uiRows[v] = btn
        end

        btn.LayoutOrder = i
        btn.Text = "  FOV: " .. v
        if toggles[v] then
            btn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            btn.TextColor3 = Color3.new(1, 1, 1)
        else
            btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
            btn.TextColor3 = Color3.fromRGB(200, 200, 210)
        end
    end

    local empty = scroll:FindFirstChild("EmptyHint")
    if #shown == 0 and not empty then
        local lbl = Instance.new("TextLabel")
        lbl.Name = "EmptyHint"
        lbl.Size = UDim2.new(1, 0, 0, 40)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(140,140,150)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.Text = "adicione um fov"
        lbl.Parent = scroll
    elseif #shown > 0 and empty then
        empty:Destroy()
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    searchText = searchBox.Text
    updateList()
end)

local function doAdd()
    local v = tonumber(fovInput.Text)
    if v and add(v) then
        fovInput.Text = ""
        updateList()
    else
        addBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
        task.delay(0.6, function() addBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70) end)
    end
end
addBtn.MouseButton1Click:Connect(doAdd)
fovInput.FocusLost:Connect(function(e) if e then doAdd() end end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then updateList() end
        end
        btnDragging = false
    end
end)

local panelDragging, panelDragStart, panelStartPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = true
        panelDragStart = input.Position
        panelStartPos = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not panelDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - panelDragStart
        panel.Position = UDim2.new(
            panelStartPos.X.Scale, panelStartPos.X.Offset + d.X,
            panelStartPos.Y.Scale, panelStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    applied = nil
    screen:Destroy()
end)

updateList()
print("[FovLoop] ✅ carregado")
]==]},

{"Executor", [==[
--[[ EXECUTOR 💻 — Compacto ]]

local Players     = game:GetService("Players")
local UIS         = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("ExecutorUI")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "ExecutorUI"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.DisplayOrder = 9999
screen.Parent = PlayerGui

local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 36, 0, 36)
mainBtn.Position = UDim2.new(0, 10, 0, 60)
mainBtn.BackgroundTransparency = 1
mainBtn.Text = "💻"
mainBtn.TextSize = 22
mainBtn.Font = Enum.Font.GothamBold
mainBtn.AutoButtonColor = false
mainBtn.BorderSizePixel = 0
mainBtn.ZIndex = 10
mainBtn.Parent = screen

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 260, 0, 300)
panel.Position = UDim2.new(0.5, -130, 0.5, -150)
panel.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 20
panel.Parent = screen
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 8)
local ps = Instance.new("UIStroke", panel)
ps.Color = Color3.fromRGB(90, 200, 255)
ps.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -24, 0, 20)
title.Position = UDim2.new(0, 8, 0, 2)
title.BackgroundTransparency = 1
title.Text = "💻 executor"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(200, 200, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 11
title.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 20, 0, 20)
closeBtn.Position = UDim2.new(1, -22, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = panel

local codeInput = Instance.new("TextBox")
codeInput.Size = UDim2.new(1, -16, 0, 150)
codeInput.Position = UDim2.new(0, 8, 0, 26)
codeInput.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
codeInput.BorderSizePixel = 0
codeInput.Text = ""
codeInput.PlaceholderText = "Cole seu script, loadstring ou URL..."
codeInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
codeInput.TextColor3 = Color3.new(1,1,1)
codeInput.Font = Enum.Font.Code
codeInput.TextSize = 11
codeInput.TextWrapped = true
codeInput.TextXAlignment = Enum.TextXAlignment.Left
codeInput.TextYAlignment = Enum.TextYAlignment.Top
codeInput.ClearTextOnFocus = false
codeInput.MultiLine = true
codeInput.Parent = panel
Instance.new("UICorner", codeInput).CornerRadius = UDim.new(0, 6)
local cp = Instance.new("UIPadding", codeInput)
cp.PaddingLeft = UDim.new(0, 4)
cp.PaddingTop = UDim.new(0, 2)

local errorLabel = Instance.new("TextLabel")
errorLabel.Size = UDim2.new(1, -16, 0, 28)
errorLabel.Position = UDim2.new(0, 8, 0, 180)
errorLabel.BackgroundTransparency = 1
errorLabel.TextColor3 = Color3.fromRGB(255, 60, 60)
errorLabel.Font = Enum.Font.GothamBold
errorLabel.TextSize = 10
errorLabel.TextXAlignment = Enum.TextXAlignment.Left
errorLabel.TextYAlignment = Enum.TextYAlignment.Top
errorLabel.TextWrapped = true
errorLabel.Text = ""
errorLabel.Parent = panel

local executeBtn = Instance.new("TextButton")
executeBtn.Size = UDim2.new(1, -16, 0, 28)
executeBtn.Position = UDim2.new(0, 8, 0, 210)
executeBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
executeBtn.TextColor3 = Color3.new(1,1,1)
executeBtn.Font = Enum.Font.GothamBold
executeBtn.TextSize = 12
executeBtn.Text = "EXECUTE"
executeBtn.AutoButtonColor = false
executeBtn.BorderSizePixel = 0
executeBtn.Parent = panel
Instance.new("UICorner", executeBtn).CornerRadius = UDim.new(0, 6)

local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0.5, -12, 0, 28)
clearBtn.Position = UDim2.new(0, 8, 0, 244)
clearBtn.BackgroundColor3 = Color3.fromRGB(180, 120, 20)
clearBtn.TextColor3 = Color3.new(1,1,1)
clearBtn.Font = Enum.Font.GothamBold
clearBtn.TextSize = 12
clearBtn.Text = "CLEAR"
clearBtn.AutoButtonColor = false
clearBtn.BorderSizePixel = 0
clearBtn.Parent = panel
Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 6)

local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(0.5, -12, 0, 28)
copyBtn.Position = UDim2.new(0.5, 4, 0, 244)
copyBtn.BackgroundColor3 = Color3.fromRGB(55, 85, 160)
copyBtn.TextColor3 = Color3.new(1,1,1)
copyBtn.Font = Enum.Font.GothamBold
copyBtn.TextSize = 12
copyBtn.Text = "COPY"
copyBtn.AutoButtonColor = false
copyBtn.BorderSizePixel = 0
copyBtn.Parent = panel
Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 6)

local function setError(msg)
    if msg and msg ~= "" then
        errorLabel.Text = "⚠ " .. msg
    else
        errorLabel.Text = ""
    end
end

executeBtn.MouseButton1Click:Connect(function()
    setError("")
    local input = codeInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
    if input == "" then
        setError("O campo está vazio.")
        return
    end

    if input:match("^https?://") then
        executeBtn.Text = "..."
        executeBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        
        task.spawn(function()
            local ok, res = pcall(function() return game:HttpGet(input) end)
            executeBtn.Text = "EXECUTE"
            executeBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
            
            if not ok or not res or res == "" then
                setError("Falha ao baixar a URL.")
                return
            end
            
            if not loadstring then
                setError("Sem suporte a loadstring.")
                return
            end
            
            local func, err = loadstring(res)
            if not func then setError(tostring(err)); return end
            
            local success, runtimeErr = pcall(func)
            if not success then setError(tostring(runtimeErr)) end
        end)
    else
        if not loadstring then
            setError("Sem suporte a loadstring.")
            return
        end
        
        local func, err = loadstring(input)
        if not func then
            setError(tostring(err))
            return
        end
        
        local success, runtimeErr = pcall(func)
        if not success then
            setError(tostring(runtimeErr))
        end
    end
end)

clearBtn.MouseButton1Click:Connect(function()
    codeInput.Text = ""
    setError("")
end)

copyBtn.MouseButton1Click:Connect(function()
    local txt = codeInput.Text
    if txt == "" then
        setError("Nada para copiar.")
        return
    end
    
    if setclipboard then
        pcall(setclipboard, txt)
        copyBtn.Text = "OK!"
        copyBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 70)
        task.delay(1, function()
            copyBtn.Text = "COPY"
            copyBtn.BackgroundColor3 = Color3.fromRGB(55, 85, 160)
        end)
    else
        setError("Sem suporte a clipboard.")
    end
end)

local btnDragging, btnMoved, btnDragStart, btnStartPos
mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        btnDragging = true; btnMoved = false
        btnDragStart = input.Position; btnStartPos = mainBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not btnDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - btnDragStart
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then btnMoved = true end
        mainBtn.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if btnDragging and not btnMoved then
            panel.Visible = not panel.Visible
            if panel.Visible then setError("") end
        end
        btnDragging = false
    end
end)

local panelDragging, panelDragStart, panelStartPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = true
        panelDragStart = input.Position
        panelStartPos = panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if not panelDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - panelDragStart
        panel.Position = UDim2.new(
            panelStartPos.X.Scale, panelStartPos.X.Offset + d.X,
            panelStartPos.Y.Scale, panelStartPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
       or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = false
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screen:Destroy()
end)
]==]},

{"ExperienceSettings", 'loadstring(game:HttpGet("https://bit.ly/49157tB", true))()'},

{"EVER", 'loadstring(game:HttpGet("https://pastefy.app/EMXm5p2G/raw"))()'},

{"TELEKINESIS UI", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Telekinesis-Ui-95037"))()'},

{"FREECAM", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Freecam-script-by-claude-ai-123507"))()'},

{"TOOL PICKER", 'loadstring(game:HttpGet("https://pastefy.app/vRa8WuWT/raw"))()'},

{"NEEDOH", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Needoh-nice-cube-tool-229988"))()'},

{"SAVE SPOT", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Save-Spot-Script-20758"))()'},

{"PROXIMITY ESP", 'loadstring(game:HttpGet("https://pastefy.app/vXfYbBM1/raw"))()'},

{"SCRIPT SEARCHER BOX", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-search-script-93897"))()'},

{"GODMODE", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-God-Mode-Script-Universal-36631"))()'},

{"CAR SPEED", [==[
--[[ Universal Car Boost Script made by R_MP6 [𝙹𝚘𝚎 𝐗 𝗟𝗶𝗺𝗶𝘁𝗮𝗯𝗹𝗲]
     Editado: TextBox sem limite de valor
]]

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "CarBoost loaded!",
    Text = "Made by R_MP6",
    Button1 = "Thanks",
    Duration = 5
})

-- SETTINGS
local DEFAULTS = {
    MAX_BOOST_FORCE = 150,
    BOOST_INCREMENT = 3,
    BOOST_INTERVAL = 0.05,
}

-- SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- BOOST STATE
local boosting = false
local currentForce = 0
local boostConnection = nil
local currentSeat = nil

-- BOOST CONFIG
local boostConfig = table.clone(DEFAULTS)

-- GET MAIN VEHICLE PART
local function getVehicleMainPart(seat)
    local model = seat:FindFirstAncestorOfClass("Model")
    if model and model.PrimaryPart then return model.PrimaryPart end
    for _, p in ipairs(model:GetDescendants()) do
        if p:IsA("BasePart") and p.Name:lower():find("chassis") then return p end
    end
    return seat
end

-- START BOOST
local function startBoost(seat)
    if boosting then return end
    boosting = true
    local part = getVehicleMainPart(seat)
    if not part then return end

    local trail = Instance.new("ParticleEmitter")
    trail.Texture = "rbxassetid://242830270"
    trail.Color = ColorSequence.new(Color3.new(1, 1, 1))
    trail.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0)})
    trail.Rate = 50
    trail.Speed = NumberRange.new(5, 10)
    trail.Lifetime = NumberRange.new(0.3)
    trail.Transparency = NumberSequence.new(0.2, 1)
    trail.VelocitySpread = 30
    trail.Name = "BoostTrail"
    trail.Parent = part

    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://72642478827550"
    sound.Looped = true
    sound.Volume = 0.4
    sound.Name = "BoostSound"
    sound.Parent = part
    sound:Play()

    boostConnection = RunService.Heartbeat:Connect(function()
        if not boosting then return end
        local speed = part.AssemblyLinearVelocity.Magnitude
        local label = player.PlayerGui:WaitForChild("BoostGui"):FindFirstChild("SpeedLabel")
        if label then
            label.Text = "Speed: " .. math.floor(speed + 0.5)
            label.Visible = true
        end

        local currentVelocity = part.AssemblyLinearVelocity
        local forwardDir = seat.CFrame.LookVector
        local forwardSpeed = currentVelocity:Dot(forwardDir)
        local additionalSpeed = math.min(boostConfig.BOOST_INCREMENT, boostConfig.MAX_BOOST_FORCE - forwardSpeed)
        local newVelocity = currentVelocity + (forwardDir * additionalSpeed)

        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(newVelocity.X, currentVelocity.Y, newVelocity.Z)
        bv.MaxForce = Vector3.new(1e6, 0, 1e6)
        bv.P = 10000
        bv.Parent = part
        Debris:AddItem(bv, boostConfig.BOOST_INTERVAL)
    end)
end

-- STOP BOOST
local function stopBoost()
    boosting = false
    if boostConnection then boostConnection:Disconnect() end
    boostConnection = nil

    if currentSeat then
        local part = getVehicleMainPart(currentSeat)
        if part then
            local trail = part:FindFirstChild("BoostTrail")
            if trail then trail:Destroy() end
            local sound = part:FindFirstChild("BoostSound")
            if sound then sound:Stop() sound:Destroy() end
        end
    end

    local label = player.PlayerGui:FindFirstChild("BoostGui") and player.PlayerGui.BoostGui:FindFirstChild("SpeedLabel")
    if label then label.Visible = false end
end

-- CREATE TEXTBOX (sem limite)
local function createTextBox(name, default, onChanged)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, 55)
    container.BackgroundTransparency = 1

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.55, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Font = Enum.Font.Gotham
    label.TextScaled = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0.4, 0, 1, 0)
    box.Position = UDim2.new(0.6, 0, 0, 0)
    box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    box.TextColor3 = Color3.new(1, 1, 1)
    box.PlaceholderText = tostring(default)
    box.Text = tostring(default)
    box.Font = Enum.Font.Gotham
    box.TextScaled = true
    box.ClearTextOnFocus = false
    box.Parent = container

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0.2, 0)
    boxCorner.Parent = box

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Color = Color3.fromRGB(100, 100, 100)
    boxStroke.Thickness = 1
    boxStroke.Parent = box

    box.Focused:Connect(function()
        boxStroke.Color = Color3.fromRGB(255, 255, 255)
    end)
    box.FocusLost:Connect(function()
        boxStroke.Color = Color3.fromRGB(100, 100, 100)

        -- Aceita qualquer número, sem limite
        local num = tonumber(box.Text)
        if not num then
            box.Text = tostring(default)
            return
        end
        box.Text = tostring(num)
        onChanged(num)
    end)

    return container
end

-- CREATE GUI
local function createBoostGui()
    local gui = Instance.new("ScreenGui")
    gui.Name = "BoostGui"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.Parent = player:WaitForChild("PlayerGui")

    local boostBtn = Instance.new("TextButton")
    boostBtn.Name = "BoostButton"
    boostBtn.Size = UDim2.new(0, 90, 0, 90)
    boostBtn.Position = UDim2.new(0.5, -100, 1, -120)
    boostBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    boostBtn.Text = "B"
    boostBtn.TextColor3 = Color3.new(1, 1, 1)
    boostBtn.TextScaled = true
    boostBtn.Font = Enum.Font.GothamBold
    boostBtn.Visible = false
    boostBtn.Parent = gui
    local boostCorner = Instance.new("UICorner", boostBtn)
    boostCorner.CornerRadius = UDim.new(1, 0)

    local settingsBtn = boostBtn:Clone()
    settingsBtn.Name = "SettingsButton"
    settingsBtn.Position = UDim2.new(0.5, 10, 1, -120)
    settingsBtn.Text = "S"
    settingsBtn.Parent = gui

    local speedLabel = Instance.new("TextLabel")
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(0, 120, 0, 40)
    speedLabel.Position = UDim2.new(0.5, -60, 1, -170)
    speedLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    speedLabel.TextColor3 = Color3.new(1, 1, 1)
    speedLabel.BackgroundTransparency = 0.3
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.GothamBold
    speedLabel.Text = "Speed: 0"
    speedLabel.Visible = false
    speedLabel.Parent = gui
    local corner2 = Instance.new("UICorner", speedLabel)
    corner2.CornerRadius = UDim.new(0.2, 0)

    -- Settings Panel
    local settingsPanel = Instance.new("Frame")
    settingsPanel.Name = "SettingsPanel"
    settingsPanel.Size = UDim2.new(0, 260, 0, 250)
    settingsPanel.Position = UDim2.new(0.5, -130, 0.5, -150)
    settingsPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    settingsPanel.Visible = false
    settingsPanel.Parent = gui
    local panelCorner = Instance.new("UICorner", settingsPanel)
    panelCorner.CornerRadius = UDim.new(0.1, 0)

    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 5)
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = settingsPanel

    local resetBtn = Instance.new("TextButton")
    resetBtn.Name = "ResetButton"
    resetBtn.Size = UDim2.new(1, -20, 0, 40)
    resetBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    resetBtn.Text = "Reset to Defaults"
    resetBtn.TextColor3 = Color3.new(1, 1, 1)
    resetBtn.TextScaled = true
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.LayoutOrder = 0
    resetBtn.Parent = settingsPanel
    local resetCorner = Instance.new("UICorner", resetBtn)
    resetCorner.CornerRadius = UDim.new(1, 0)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -20, 0, 30)
    title.BackgroundTransparency = 1
    title.Text = "SETTINGS"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextScaled = true
    title.LayoutOrder = 1
    title.Parent = settingsPanel

    -- DRAG
    local dragToggle, dragStart, startPos = nil, nil, nil
    local dragSpeed = 0.25

    local function updateInput(input)
        local delta = input.Position - dragStart
        local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        TweenService:Create(settingsPanel, TweenInfo.new(dragSpeed), {Position = position}):Play()
    end

    settingsPanel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragToggle = true
            dragStart = input.Position
            startPos = settingsPanel.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragToggle = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragToggle then
                updateInput(input)
            end
        end
    end)

    -- TextBoxes sem limites
    local boxes = {
        createTextBox("Max Force", boostConfig.MAX_BOOST_FORCE, function(v) boostConfig.MAX_BOOST_FORCE = v end),
        createTextBox("Increment", boostConfig.BOOST_INCREMENT, function(v) boostConfig.BOOST_INCREMENT = v end),
        createTextBox("Interval", boostConfig.BOOST_INTERVAL, function(v) boostConfig.BOOST_INTERVAL = v end),
    }

    for i, box in ipairs(boxes) do
        box.LayoutOrder = i + 1
        box.Parent = settingsPanel
    end

    resetBtn.MouseButton1Click:Connect(function()
        boostConfig = table.clone(DEFAULTS)
        for _, box in ipairs(boxes) do
            box:Destroy()
        end
        boxes = {
            createTextBox("Max Force", boostConfig.MAX_BOOST_FORCE, function(v) boostConfig.MAX_BOOST_FORCE = v end),
            createTextBox("Increment", boostConfig.BOOST_INCREMENT, function(v) boostConfig.BOOST_INCREMENT = v end),
            createTextBox("Interval", boostConfig.BOOST_INTERVAL, function(v) boostConfig.BOOST_INTERVAL = v end),
        }
        for i, box in ipairs(boxes) do
            box.LayoutOrder = i + 1
            box.Parent = settingsPanel
        end
    end)

    settingsBtn.MouseButton1Click:Connect(function()
        settingsPanel.Visible = not settingsPanel.Visible
    end)

    return gui, boostBtn, settingsBtn
end

-- SETUP BOOST SYSTEM
local function setupBoost(character)
    local playerGui = player:WaitForChild("PlayerGui")
    if playerGui:FindFirstChild("BoostGui") then
        playerGui.BoostGui:Destroy()
    end

    local gui, boostBtn, settingsBtn = createBoostGui()

    local function monitorSeat(seat)
        if not seat:IsA("VehicleSeat") then return end
        seat:GetPropertyChangedSignal("Occupant"):Connect(function()
            local occupant = seat.Occupant
            if occupant and occupant.Parent == character then
                currentSeat = seat
                boostBtn.Visible = true
                settingsBtn.Visible = true
            elseif currentSeat == seat then
                currentSeat = nil
                boostBtn.Visible = false
                settingsBtn.Visible = false
                stopBoost()
            end
        end)
    end

    for _, s in ipairs(workspace:GetDescendants()) do monitorSeat(s) end
    workspace.DescendantAdded:Connect(monitorSeat)

    boostBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            if currentSeat then startBoost(currentSeat) end
        end
    end)
    boostBtn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            stopBoost()
        end
    end)
end

-- INIT
repeat wait() until player.Character
setupBoost(player.Character)

player.CharacterAdded:Connect(function(char)
    repeat wait() until char:FindFirstChild("Humanoid")
    setupBoost(char)
end)
]==]},
}

for _, entry in ipairs(TAB3) do
	newButton(pages[3], entry[1], function() runCode(entry[2]) end)
end

-- ================= ABA 7: NOVOS =================
local NOVOS = {
{"SUPER SHADERS", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Vida-Real-238593"))()'},
{"STRETCHED SCREEN", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-stretched-screen-v2-210562"))()'},
{"DROPKICK", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Fe-DropKick-Script-165813"))()'},
{"FPS BOOST", [==[
getgenv().more_fps_boost = true -- false/true
loadstring(game:HttpGet("https://pastebin.com/raw/jfabGLYh"))()
]==]},
{"LANTERNAS", [==[
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer

local CORES = {
	Branca = Color3.fromRGB(245, 245, 245),
	Preta = Color3.fromRGB(30, 30, 30),
	Cinza = Color3.fromRGB(130, 130, 130),
	Vermelha = Color3.fromRGB(220, 50, 50),
	Vinho = Color3.fromRGB(120, 20, 45),
	Laranja = Color3.fromRGB(245, 130, 30),
	Amarela = Color3.fromRGB(250, 215, 40),
	Dourada = Color3.fromRGB(212, 170, 55),
	Lima = Color3.fromRGB(160, 235, 50),
	Verde = Color3.fromRGB(70, 170, 110),
	Turquesa = Color3.fromRGB(40, 200, 185),
	Ciano = Color3.fromRGB(60, 220, 245),
	Azul = Color3.fromRGB(50, 110, 230),
	Marinho = Color3.fromRGB(25, 40, 120),
	Roxa = Color3.fromRGB(140, 70, 210),
	Magenta = Color3.fromRGB(230, 40, 200),
	Rosa = Color3.fromRGB(250, 140, 190),
	Marrom = Color3.fromRGB(130, 80, 45),
	Arco = Color3.fromRGB(255, 0, 0),
}

local ORDEM_CORES = {
	"Branca", "Preta", "Cinza", "Vermelha", "Vinho", "Laranja",
	"Amarela", "Dourada", "Lima", "Verde", "Turquesa", "Ciano",
	"Azul", "Marinho", "Roxa", "Magenta", "Rosa", "Marrom", "Arco"
}

local TEMAS_FLUENT = {
	{ Nome = "VS Dark", Tema = "Dark", Cor = Color3.fromRGB(30, 30, 30), Destaque = Color3.fromRGB(0, 122, 204) },
	{ Nome = "Dark", Tema = "Dark", Cor = Color3.fromRGB(20, 20, 25), Destaque = Color3.fromRGB(80, 130, 235) },
	{ Nome = "Darker", Tema = "Darker", Cor = Color3.fromRGB(12, 12, 16), Destaque = Color3.fromRGB(110, 110, 130) },
	{ Nome = "Aqua", Tema = "Aqua", Cor = Color3.fromRGB(15, 35, 45), Destaque = Color3.fromRGB(40, 200, 195) },
	{ Nome = "Amethyst", Tema = "Amethyst", Cor = Color3.fromRGB(28, 18, 42), Destaque = Color3.fromRGB(155, 85, 235) },
	{ Nome = "Rose", Tema = "Rose", Cor = Color3.fromRGB(38, 18, 28), Destaque = Color3.fromRGB(235, 75, 135) },
	{ Nome = "Light", Tema = "Light", Cor = Color3.fromRGB(235, 238, 244), Destaque = Color3.fromRGB(45, 105, 215) },
}

local lanternaData = nil
local corAtualNome = "Branca"
local corUiAtualNome = "VS Dark"
local corUiToken = 0
local arcoToken = 0

local forcaPadrao = 3
local forcaLanterna = forcaPadrao

local sprintBotaoNaTela = false
local sprintAtivo = false
local velocidadeSprintPadrao = 36
local velocidadeSprint = velocidadeSprintPadrao
local velocidadeNormalPadrao = 16

local antiEscuridaoToggle = false
local antiEscuridaoAtivoNoMomento = false
local lightingOriginal = {
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	GlobalShadows = Lighting.GlobalShadows,
}

local function aplicarForcaLanterna()
	if not lanternaData or not lanternaData.luz then return end
	lanternaData.luz.Brightness = forcaLanterna
	lanternaData.luz.Range = math.max(15, forcaLanterna * 16.67)
end

local function atualizarAntiEscuridao()
	local luzLigada = lanternaData ~= nil
		and lanternaData.tool ~= nil
		and lanternaData.tool.Parent == player.Character
		and lanternaData.luz ~= nil
		and lanternaData.luz.Enabled == true

	local deveAtivar = antiEscuridaoToggle and luzLigada

	if deveAtivar and not antiEscuridaoAtivoNoMomento then
		lightingOriginal = {
			Ambient = Lighting.Ambient,
			OutdoorAmbient = Lighting.OutdoorAmbient,
			GlobalShadows = Lighting.GlobalShadows,
		}
		Lighting.Ambient = Color3.fromRGB(175, 175, 185)
		Lighting.OutdoorAmbient = Color3.fromRGB(185, 185, 195)
		Lighting.GlobalShadows = false
		antiEscuridaoAtivoNoMomento = true
	elseif (not deveAtivar) and antiEscuridaoAtivoNoMomento then
		pcall(function()
			Lighting.Ambient = lightingOriginal.Ambient
			Lighting.OutdoorAmbient = lightingOriginal.OutdoorAmbient
			Lighting.GlobalShadows = lightingOriginal.GlobalShadows
		end)
		antiEscuridaoAtivoNoMomento = false
	end
end

local function criarCilindro(tool, handle, comprimento, diametro, z, cor, transparencia, material)
	local p = Instance.new("Part")
	p.Shape = Enum.PartType.Cylinder
	p.Size = Vector3.new(comprimento, diametro, diametro)
	p.CFrame = handle.CFrame * CFrame.new(0, 0, z) * CFrame.Angles(0, math.rad(90), 0)
	p.Color = cor
	p.Transparency = transparencia
	p.Material = material
	p.CanCollide = false
	p.Massless = true
	p.Parent = tool

	local solda = Instance.new("WeldConstraint")
	solda.Part0 = handle
	solda.Part1 = p
	solda.Parent = p

	return p
end

local function aplicarCorLanterna(nome)
	if not CORES[nome] or not lanternaData then return end

	corAtualNome = nome
	arcoToken += 1
	local tokenLocal = arcoToken

	local cor = CORES[nome]
	local escura = cor:Lerp(Color3.new(0, 0, 0), 0.5)
	local clara = cor:Lerp(Color3.new(1, 1, 1), 0.75)

	lanternaData.cabo.Color = cor
	lanternaData.cabeca.Color = cor
	lanternaData.pilha.Color = escura
	lanternaData.lente.Color = clara
	lanternaData.luz.Color = (nome == "Preta") and Color3.new(1, 1, 1) or clara:Lerp(cor, 0.5)
	aplicarForcaLanterna()

	if nome == "Arco" then
		task.defer(function()
			while tokenLocal == arcoToken and lanternaData and lanternaData.tool.Parent do
				local atual = Color3.fromHSV((os.clock() * 0.2) % 1, 0.8, 1)
				local esc = atual:Lerp(Color3.new(0, 0, 0), 0.5)
				local clr = atual:Lerp(Color3.new(1, 1, 1), 0.75)

				lanternaData.cabo.Color = atual
				lanternaData.cabeca.Color = atual
				lanternaData.pilha.Color = esc
				lanternaData.lente.Color = clr
				lanternaData.luz.Color = atual
				task.wait(0.1)
			end
		end)
	end
end

local function removerLanterna()
	arcoToken += 1
	lanternaData = nil

	local personagem = player.Character
	local mochila = player:FindFirstChild("Backpack")

	for _, lugar in {personagem, mochila} do
		if lugar then
			for _, item in lugar:GetChildren() do
				if item:IsA("Tool") and item:GetAttribute("Lanterna") then
					item:Destroy()
				end
			end
		end
	end
	atualizarAntiEscuridao()
end

local function criarLanterna(nome, cor)
	local tool = Instance.new("Tool")
	tool.Name = "Lanterna"
	tool.CanBeDropped = false
	tool:SetAttribute("Lanterna", true)

	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.Size = Vector3.new(0.4, 0.4, 2.4)
	handle.Transparency = 1
	handle.CanCollide = false
	handle.Parent = tool

	local escura = cor:Lerp(Color3.new(0, 0, 0), 0.5)
	local clara = cor:Lerp(Color3.new(1, 1, 1), 0.75)

	local cabo = criarCilindro(tool, handle, 1.6, 0.5, 0.3, cor, 0.4, Enum.Material.Glass)
	local cabeca = criarCilindro(tool, handle, 0.7, 0.75, -0.8, cor, 0.4, Enum.Material.Glass)
	local pilha = criarCilindro(tool, handle, 1.1, 0.25, 0.3, escura, 0, Enum.Material.SmoothPlastic)
	local lente = criarCilindro(tool, handle, 0.08, 0.65, -1.18, clara, 0, Enum.Material.SmoothPlastic)

	local luz = Instance.new("SpotLight")
	luz.Face = Enum.NormalId.Front
	luz.Color = nome == "Preta" and Color3.new(1, 1, 1) or clara:Lerp(cor, 0.5)
	luz.Range = 50
	luz.Angle = 60
	luz.Brightness = forcaLanterna
	luz.Enabled = false
	luz.Parent = handle

	tool.Activated:Connect(function()
		if tool.Parent ~= player.Character then return end
		luz.Enabled = not luz.Enabled
		lente.Material = luz.Enabled and Enum.Material.Neon or Enum.Material.SmoothPlastic
		atualizarAntiEscuridao()
	end)

	tool.Unequipped:Connect(function()
		luz.Enabled = false
		lente.Material = Enum.Material.SmoothPlastic
		atualizarAntiEscuridao()
	end)

	tool.Equipped:Connect(function()
		atualizarAntiEscuridao()
	end)

	return tool, {
		tool = tool,
		handle = handle,
		cabo = cabo,
		cabeca = cabeca,
		pilha = pilha,
		lente = lente,
		luz = luz,
	}
end

local function botarLanternaUnica()
	local personagem = player.Character
	local humanoid = personagem and personagem:FindFirstChildOfClass("Humanoid")
	local mochila = player:FindFirstChild("Backpack")
	if not humanoid or humanoid.Health <= 0 or not mochila then return nil end

	local existente = nil
	for _, lugar in {personagem, mochila} do
		for _, item in lugar:GetChildren() do
			if item:IsA("Tool") and item:GetAttribute("Lanterna") then
				if not existente then
					existente = item
				else
					item:Destroy()
				end
			end
		end
	end

	if existente then
		if existente.Parent ~= personagem then
			humanoid:EquipTool(existente)
		end
		aplicarCorLanterna(corAtualNome)
		atualizarAntiEscuridao()
		return lanternaData
	end

	local tool, dados = criarLanterna(corAtualNome, CORES[corAtualNome] or CORES.Branca)
	lanternaData = dados
	tool.Parent = mochila
	humanoid:EquipTool(tool)
	aplicarCorLanterna(corAtualNome)
	atualizarAntiEscuridao()

	return lanternaData
end

local function selecionarCor(nome)
	if not CORES[nome] then return end
	corAtualNome = nome
	if lanternaData and lanternaData.tool and lanternaData.tool.Parent then
		aplicarCorLanterna(nome)
	end
end

local function tornarArrastavel(guiObject, onClickSemArrastar)
	local dragging = false
	local moved = false
	local dragInput, dragStart, startPos

	guiObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			moved = false
			dragStart = input.Position
			startPos = guiObject.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					if (not moved) and onClickSemArrastar then
						onClickSemArrastar()
					end
				end
			end)
		end
	end)

	guiObject.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			if delta.Magnitude > 6 then
				moved = true
			end
			guiObject.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local function obterContainerGui()
	if typeof(gethui) == "function" then
		local ok, res = pcall(gethui)
		if ok and res then return res end
	end
	local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
	if okCore and coreGui then return coreGui end
	return player:WaitForChild("PlayerGui")
end

local Fluent = nil
pcall(function()
	Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
end)

local Window = nil
if Fluent then
	Window = Fluent:CreateWindow({
		Title = "Lanterna",
		SubTitle = "Mobile",
		TabWidth = 82,
		Size = UDim2.fromOffset(390, 260),
		Acrylic = false,
		Theme = "Dark",
		MinimizeKey = Enum.KeyCode.RightControl
	})
end

local container = obterContainerGui()
local guiAntiga = container:FindFirstChild("LanternaFluentOverlay")
if guiAntiga then
	guiAntiga:Destroy()
end

local overlayGui = Instance.new("ScreenGui")
overlayGui.Name = "LanternaFluentOverlay"
overlayGui.ResetOnSpawn = false
overlayGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
overlayGui.Parent = container

local uiVisivel = true

local function setVisibilidadeFluent(estado)
	uiVisivel = estado
	if not Window then return end
	if Window.Root then
		Window.Root.Visible = estado
	elseif Window.Instance then
		Window.Instance.Visible = estado
	end
	pcall(function()
		if Window.Minimize then
			Window:Minimize(not estado)
		end
	end)
end

local restoreBtn = Instance.new("TextButton")
restoreBtn.Name = "RestoreUiBtn"
restoreBtn.Size = UDim2.new(0, 68, 0, 26)
restoreBtn.Position = UDim2.new(0, 12, 0.35, 0)
restoreBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
restoreBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
restoreBtn.Text = "Restaurar"
restoreBtn.Font = Enum.Font.GothamBold
restoreBtn.TextSize = 10
restoreBtn.Parent = overlayGui
Instance.new("UICorner", restoreBtn).CornerRadius = UDim.new(0, 6)
local restoreStroke = Instance.new("UIStroke", restoreBtn)
restoreStroke.Color = Color3.fromRGB(0, 122, 204)
restoreStroke.Thickness = 1

tornarArrastavel(restoreBtn, function()
	setVisibilidadeFluent(not uiVisivel)
end)

local sprintScreenBtn = Instance.new("TextButton")
sprintScreenBtn.Name = "SprintScreenBtn"
sprintScreenBtn.Size = UDim2.new(0, 54, 0, 54)
sprintScreenBtn.Position = UDim2.new(0.84, 0, 0.65, 0)
sprintScreenBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
sprintScreenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
sprintScreenBtn.Text = "RUN\nOFF"
sprintScreenBtn.Font = Enum.Font.GothamBold
sprintScreenBtn.TextSize = 10
sprintScreenBtn.Visible = false
sprintScreenBtn.Parent = overlayGui
Instance.new("UICorner", sprintScreenBtn).CornerRadius = UDim.new(1, 0)
local sprintBtnStroke = Instance.new("UIStroke", sprintScreenBtn)
sprintBtnStroke.Color = Color3.fromRGB(0, 122, 204)
sprintBtnStroke.Thickness = 1.5

local function atualizarVisualSprintBotao()
	if sprintAtivo then
		sprintScreenBtn.BackgroundColor3 = Color3.fromRGB(45, 165, 95)
		sprintScreenBtn.Text = "RUN\nON"
	else
		sprintScreenBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
		sprintScreenBtn.Text = "RUN\nOFF"
	end
end

local function definirSprintAtivo(estado)
	sprintAtivo = estado
	atualizarVisualSprintBotao()

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum and not sprintAtivo then
		hum.WalkSpeed = velocidadeNormalPadrao
	end
end

tornarArrastavel(sprintScreenBtn, function()
	definirSprintAtivo(not sprintAtivo)
end)

local function aplicarTemaFluent(infoTema)
	corUiAtualNome = infoTema.Nome
	corUiToken += 1

	local corFundo = infoTema.Cor
	local corDestaque = infoTema.Destaque
	local claro = (corFundo.R * 0.299 + corFundo.G * 0.587 + corFundo.B * 0.114) > 0.65
	local corTexto = claro and Color3.fromRGB(20, 20, 25) or Color3.fromRGB(255, 255, 255)

	restoreBtn.BackgroundColor3 = corFundo
	restoreBtn.TextColor3 = corTexto
	restoreStroke.Color = corDestaque

	sprintBtnStroke.Color = corDestaque
	if not sprintAtivo then
		sprintScreenBtn.BackgroundColor3 = corFundo
		sprintScreenBtn.TextColor3 = corTexto
	end

	pcall(function()
		if Fluent and Fluent.SetTheme then
			Fluent:SetTheme(infoTema.Tema)
		end
	end)

	pcall(function()
		if Window and Window.Root then
			for _, obj in Window.Root:GetDescendants() do
				if obj:IsA("Frame") and (obj.Name == "CanvasGroup" or obj.BackgroundTransparency < 0.25) then
					if obj.Size.X.Offset > 120 and obj.Size.Y.Offset > 120 then
						obj.BackgroundColor3 = corFundo
					end
				elseif obj:IsA("UIStroke") then
					obj.Color = corDestaque
				end
			end
		end
	end)
end

RunService.Heartbeat:Connect(function()
	if sprintAtivo then
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health > 0 then
			hum.WalkSpeed = velocidadeSprint
		end
	end
	atualizarAntiEscuridao()
end)

if Window then
	local Tabs = {
		Lanterna = Window:AddTab({ Title = "Lanterna", Icon = "flashlight" }),
		Cores = Window:AddTab({ Title = "Cores", Icon = "palette" }),
		Config = Window:AddTab({ Title = "Config", Icon = "settings" }),
	}

	Tabs.Lanterna:AddButton({
		Title = "Botar",
		Callback = function()
			botarLanternaUnica()
		end
	})

	Tabs.Lanterna:AddButton({
		Title = "Remover",
		Callback = function()
			removerLanterna()
		end
	})

	local forcaInput = Tabs.Lanterna:AddInput("ForcaLanternaInput", {
		Title = "Força",
		Default = tostring(forcaLanterna),
		Numeric = false,
		Finished = false,
		Callback = function(Value)
			local num = tonumber(Value)
			if num and num > 0 then
				forcaLanterna = num
				aplicarForcaLanterna()
			end
		end
	})

	local sprintTelaToggle = Tabs.Lanterna:AddToggle("SprintTelaToggle", {
		Title = "Sprint Tela",
		Default = false,
	})
	sprintTelaToggle:OnChanged(function(Value)
		sprintBotaoNaTela = Value
		sprintScreenBtn.Visible = sprintBotaoNaTela
		if not sprintBotaoNaTela then
			definirSprintAtivo(false)
		end
	end)

	local speedInput = Tabs.Lanterna:AddInput("SpeedSprintInput", {
		Title = "Speed",
		Default = tostring(velocidadeSprint),
		Numeric = false,
		Finished = false,
		Callback = function(Value)
			local num = tonumber(Value)
			if num and num > 0 then
				velocidadeSprint = num
			end
		end
	})

	local antiDarkToggle = Tabs.Lanterna:AddToggle("AntiEscuroToggle", {
		Title = "Anti Escuro (Luz)",
		Default = false,
	})
	antiDarkToggle:OnChanged(function(Value)
		antiEscuridaoToggle = Value
		atualizarAntiEscuridao()
	end)

	Tabs.Lanterna:AddButton({
		Title = "Resetar Stats",
		Callback = function()
			forcaLanterna = forcaPadrao
			forcaInput:SetValue(tostring(forcaPadrao))
			aplicarForcaLanterna()

			velocidadeSprint = velocidadeSprintPadrao
			speedInput:SetValue(tostring(velocidadeSprintPadrao))
			definirSprintAtivo(false)

			antiEscuridaoToggle = false
			antiDarkToggle:SetValue(false)
			atualizarAntiEscuridao()
		end
	})

	for _, nomeCor in ipairs(ORDEM_CORES) do
		Tabs.Cores:AddButton({
			Title = nomeCor,
			Callback = function()
				selecionarCor(nomeCor)
			end
		})
	end

	local temasAbertos = false
	local botoesTema = {}

	Tabs.Config:AddButton({
		Title = "Cor da UI (Abrir Opções)",
		Callback = function()
			temasAbertos = not temasAbertos
			for _, item in ipairs(botoesTema) do
				pcall(function()
					if item.Button and item.Button.Frame then
						item.Button.Frame.Visible = temasAbertos
					end
				end)
			end
		end
	})

	for _, infoTema in ipairs(TEMAS_FLUENT) do
		local btnTema = Tabs.Config:AddButton({
			Title = infoTema.Nome,
			Callback = function()
				aplicarTemaFluent(infoTema)
			end
		})
		table.insert(botoesTema, { Button = btnTema })
	end

	task.defer(function()
		for _, item in ipairs(botoesTema) do
			pcall(function()
				if item.Button and item.Button.Frame then
					item.Button.Frame.Visible = false
				end
			end)
		end
	end)

	Window:SelectTab(1)
end

aplicarTemaFluent(TEMAS_FLUENT[1])
]==]},
{"FPS CAP V1", 'loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Fps-Changer-127983"))()'},
{"FPS CAP V2", [==[
-- FPS Changer GUI Script (with Bottom Notification Banner)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Remove existing GUI if already running
if CoreGui:FindFirstChild("FPSChangerGUI") then
    CoreGui.FPSChangerGUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FPSChangerGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Main Window
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 220, 0, 140)
MainFrame.Position = UDim2.new(0.5, -110, 0.5, -70)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Title Bar
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -35, 0, 30)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "FPS Changer"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

-- Minimize Button
local MinButton = Instance.new("TextButton")
MinButton.Size = UDim2.new(0, 24, 0, 24)
MinButton.Position = UDim2.new(1, -28, 0, 3)
MinButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
MinButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinButton.TextSize = 16
MinButton.Font = Enum.Font.SourceSansBold
MinButton.Text = "-"
MinButton.Parent = MainFrame

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 4)
MinCorner.Parent = MinButton

-- FPS Input Box
local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0.8, 0, 0, 35)
TextBox.Position = UDim2.new(0.1, 0, 0, 40)
TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextSize = 14
TextBox.Font = Enum.Font.SourceSans
TextBox.PlaceholderText = "Enter FPS"
TextBox.Text = "120"
TextBox.Parent = MainFrame

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 6)
BoxCorner.Parent = TextBox

-- Apply Button
local ApplyButton = Instance.new("TextButton")
ApplyButton.Size = UDim2.new(0.8, 0, 0, 35)
ApplyButton.Position = UDim2.new(0.1, 0, 0, 85)
ApplyButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
ApplyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyButton.TextSize = 14
ApplyButton.Font = Enum.Font.SourceSansBold
ApplyButton.Text = "Apply FPS"
ApplyButton.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = ApplyButton

-- Bottom Notification Banner
local NotifFrame = Instance.new("Frame")
NotifFrame.Name = "Notification"
NotifFrame.Size = UDim2.new(0, 280, 0, 55)
NotifFrame.Position = UDim2.new(0.5, -140, 1, 10) -- Starts just off-screen at the bottom
NotifFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
NotifFrame.BorderSizePixel = 0
NotifFrame.Parent = ScreenGui

local NotifCorner = Instance.new("UICorner")
NotifCorner.CornerRadius = UDim.new(0, 8)
NotifCorner.Parent = NotifFrame

local NotifAccent = Instance.new("Frame")
NotifAccent.Size = UDim2.new(0, 4, 1, 0)
NotifAccent.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
NotifAccent.BorderSizePixel = 0
NotifAccent.Parent = NotifFrame

local NotifTitle = Instance.new("TextLabel")
NotifTitle.Size = UDim2.new(1, -15, 0, 20)
NotifTitle.Position = UDim2.new(0, 12, 0, 5)
NotifTitle.BackgroundTransparency = 1
NotifTitle.Text = "FPS Changer Notice"
NotifTitle.TextColor3 = Color3.fromRGB(0, 170, 255)
NotifTitle.TextSize = 14
NotifTitle.Font = Enum.Font.SourceSansBold
NotifTitle.TextXAlignment = Enum.TextXAlignment.Left
NotifTitle.Parent = NotifFrame

local NotifText = Instance.new("TextLabel")
NotifText.Size = UDim2.new(1, -15, 0, 25)
NotifText.Position = UDim2.new(0, 12, 0, 24)
NotifText.BackgroundTransparency = 1
NotifText.Text = "Your phone must support 90 or 120 Hz for this to work."
NotifText.TextColor3 = Color3.fromRGB(235, 235, 235)
NotifText.TextSize = 13
NotifText.Font = Enum.Font.SourceSans
NotifText.TextXAlignment = Enum.TextXAlignment.Left
NotifText.TextWrapped = true
NotifText.Parent = NotifFrame

-- Animate Notification In and Out
task.spawn(function()
    local slideIn = TweenService:Create(NotifFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -140, 1, -75)
    })
    slideIn:Play()
    slideIn.Completed:Wait()
    
    task.wait(5) -- Stays visible for 5 seconds
    
    local slideOut = TweenService:Create(NotifFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = UDim2.new(0.5, -140, 1, 10)
    })
    slideOut:Play()
    slideOut.Completed:Wait()
    NotifFrame:Destroy()
end)

-- Set default 120 FPS immediately on startup
pcall(function()
    setfflag("TaskSchedulerTargetFps", "120")
end)

-- Apply custom FPS
ApplyButton.MouseButton1Click:Connect(function()
    local targetFps = TextBox.Text
    pcall(function()
        setfflag("TaskSchedulerTargetFps", tostring(targetFps))
    end)
end)

-- Minimize / Expand Logic
local minimized = false
MinButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        MainFrame.Size = UDim2.new(0, 220, 0, 30)
        MinButton.Text = "+"
    else
        MainFrame.Size = UDim2.new(0, 220, 0, 140)
        MinButton.Text = "-"
    end
end)

-- Keybind Toggle (RightShift)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Dragging Support (Works on Touch and Mouse)
local dragging, dragInput, dragStart, startPos

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
]==]},
{"AIMLOCK", [==[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera

-- Configurações
local MAX_DISTANCE = 250
local STRICT_TARGET_LOCK = true

local BONECO_LOCK = false
local CAM_LOCK = false
local TARGET_NPCS = true
local TARGET_PLAYERS = true
local CURRENT_TARGET = nil

-- ESP visuals
local currentHighlight = nil
local currentBillboard = nil

local function clearESP()
	if currentHighlight then
		currentHighlight:Destroy()
		currentHighlight = nil
	end
	if currentBillboard then
		currentBillboard:Destroy()
		currentBillboard = nil
	end
end

local function getRootPart(model)
	if not model or not model:IsA("Model") then return nil end
	return model:FindFirstChild("HumanoidRootPart")
		or model:FindFirstChild("UpperTorso")
		or model:FindFirstChild("Torso")
		or model.PrimaryPart
		or model:FindFirstChild("Head")
		or model:FindFirstChildWhichIsA("BasePart")
end

local function getAimPart(model)
	if not model or not model:IsA("Model") then return nil end
	return model:FindFirstChild("Head")
		or model:FindFirstChild("HumanoidRootPart")
		or model:FindFirstChild("UpperTorso")
		or model:FindFirstChild("Torso")
		or getRootPart(model)
end

local function applyESP(targetModel)
	clearESP()
	if not targetModel then return end

	local adorneePart = getAimPart(targetModel)
	if not adorneePart then return end

	local hl = Instance.new("Highlight")
	hl.Name = "FocusLockESP"
	hl.Adornee = targetModel
	hl.FillColor = Color3.fromRGB(255, 55, 55)
	hl.OutlineColor = Color3.fromRGB(255, 255, 255)
	hl.FillTransparency = 0.4
	hl.OutlineTransparency = 0
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Parent = PlayerGui
	currentHighlight = hl

	local bb = Instance.new("BillboardGui")
	bb.Name = "FocusLockTag"
	bb.Adornee = adorneePart
	bb.Size = UDim2.new(0, 110, 0, 24)
	bb.StudsOffset = Vector3.new(0, 2.6, 0)
	bb.AlwaysOnTop = true
	bb.Parent = PlayerGui

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 0.25
	label.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
	label.TextColor3 = Color3.fromRGB(255, 85, 85)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.Text = targetModel.Name
	label.Parent = bb

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = label

	currentBillboard = bb
end

local function isAlive(model)
	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum then
		return hum.Health > 0
	end
	local attrHealth = model:GetAttribute("Health") or model:GetAttribute("HP")
	if typeof(attrHealth) == "number" then
		return attrHealth > 0
	end
	local valHealth = model:FindFirstChild("Health") or model:FindFirstChild("HP")
	if valHealth and valHealth:IsA("ValueBase") and typeof(valHealth.Value) == "number" then
		return valHealth.Value > 0
	end
	return false
end

local function isValidTarget(model)
	if not model or not model:IsA("Model") then return false end
	if model == LocalPlayer.Character then return false end
	if not isAlive(model) then return false end

	local root = getRootPart(model)
	if not root then return false end

	local isPlayer = Players:GetPlayerFromCharacter(model) ~= nil
	if isPlayer and not TARGET_PLAYERS then
		return false
	end
	if not isPlayer and not TARGET_NPCS then
		return false
	end

	return true
end

local function findBestTarget()
	local myChar = LocalPlayer.Character
	local myRoot = getRootPart(myChar)
	if not myRoot then return nil end

	local bestModel = nil
	local bestDist = MAX_DISTANCE

	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("Model") and isValidTarget(obj) then
			local tRoot = getRootPart(obj)
			if tRoot then
				local dist = (tRoot.Position - myRoot.Position).Magnitude
				if dist <= bestDist then
					bestDist = dist
					bestModel = obj
				end
			end
		end
	end

	return bestModel
end

local function anyLockActive()
	return (BONECO_LOCK or CAM_LOCK) and (TARGET_NPCS or TARGET_PLAYERS)
end

-- UI compacta e arrastável com 4 toggles
local oldGui = PlayerGui:FindFirstChild("DualFocusLockGui")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DualFocusLockGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.new(0, 176, 0, 78)
panel.Position = UDim2.new(0.68, 0, 0.18, 0)
panel.BackgroundColor3 = Color3.fromRGB(22, 24, 29)
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = screenGui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 10)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(75, 80, 95)
panelStroke.Thickness = 1.2
panelStroke.Parent = panel

local function makeToggle(name, textOff, textOn, posX, posY)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = UDim2.new(0, 80, 0, 30)
	btn.Position = UDim2.new(0, posX, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(34, 37, 44)
	btn.TextColor3 = Color3.fromRGB(235, 235, 240)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.Text = textOff
	btn.AutoButtonColor = false
	btn.Parent = panel

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 7)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(85, 90, 105)
	stroke.Thickness = 1
	stroke.Parent = btn

	return btn, stroke, textOff, textOn
end

local bonecoBtn, bonecoStroke, bOff, bOn = makeToggle("BonecoToggle", "BONECO: OFF", "BONECO: ON", 6, 6)
local camBtn, camStroke, cOff, cOn = makeToggle("CamToggle", "CAM: OFF", "CAM: ON", 90, 6)
local npcBtn, npcStroke, nOff, nOn = makeToggle("NpcToggle", "NPCS: OFF", "NPCS: ON", 6, 42)
local playerBtn, playerStroke, pOff, pOn = makeToggle("PlayerToggle", "PESSOAS: OFF", "PESSOAS: ON", 90, 42)

local function styleButton(btn, stroke, state, offText, onText, activeColor, activeStroke)
	if state then
		btn.Text = onText
		btn.BackgroundColor3 = activeColor
		stroke.Color = activeStroke
	else
		btn.Text = offText
		btn.BackgroundColor3 = Color3.fromRGB(34, 37, 44)
		stroke.Color = Color3.fromRGB(85, 90, 105)
	end
end

local function refreshButtons()
	styleButton(bonecoBtn, bonecoStroke, BONECO_LOCK, bOff, bOn, Color3.fromRGB(165, 35, 45), Color3.fromRGB(255, 110, 110))
	styleButton(camBtn, camStroke, CAM_LOCK, cOff, cOn, Color3.fromRGB(165, 35, 45), Color3.fromRGB(255, 110, 110))
	styleButton(npcBtn, npcStroke, TARGET_NPCS, nOff, nOn, Color3.fromRGB(35, 115, 165), Color3.fromRGB(100, 195, 255))
	styleButton(playerBtn, playerStroke, TARGET_PLAYERS, pOff, pOn, Color3.fromRGB(35, 145, 85), Color3.fromRGB(100, 235, 155))

	if CURRENT_TARGET and not isValidTarget(CURRENT_TARGET) then
		CURRENT_TARGET = nil
		clearESP()
	end

	if not anyLockActive() then
		CURRENT_TARGET = nil
		clearESP()
	end
end

refreshButtons()

-- Arrastar painel
local dragging = false
local dragStart = nil
local startPos = nil
local movedEnough = false

panel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		movedEnough = false
		dragStart = input.Position
		startPos = panel.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
		local delta = input.Position - dragStart
		if delta.Magnitude > 7 then
			movedEnough = true
		end
		panel.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

bonecoBtn.Activated:Connect(function()
	if movedEnough then return end
	BONECO_LOCK = not BONECO_LOCK
	refreshButtons()
end)

camBtn.Activated:Connect(function()
	if movedEnough then return end
	CAM_LOCK = not CAM_LOCK
	refreshButtons()
end)

npcBtn.Activated:Connect(function()
	if movedEnough then return end
	TARGET_NPCS = not TARGET_NPCS
	refreshButtons()
end)

playerBtn.Activated:Connect(function()
	if movedEnough then return end
	TARGET_PLAYERS = not TARGET_PLAYERS
	refreshButtons()
end)

-- Loop principal
pcall(function()
	RunService:UnbindFromRenderStep("MaxFocusLockLoop")
end)

local priority = Enum.RenderPriority.Camera.Value + 1
RunService:BindToRenderStep("MaxFocusLockLoop", priority, function()
	Camera = Workspace.CurrentCamera
	if not anyLockActive() then
		if CURRENT_TARGET or currentHighlight or currentBillboard then
			CURRENT_TARGET = nil
			clearESP()
		end
		return
	end

	local myChar = LocalPlayer.Character
	local myRoot = getRootPart(myChar)
	if not myRoot then
		CURRENT_TARGET = nil
		clearESP()
		return
	end

	local keepTarget = false
	if STRICT_TARGET_LOCK and CURRENT_TARGET and isValidTarget(CURRENT_TARGET) then
		local tRoot = getRootPart(CURRENT_TARGET)
		if tRoot and (tRoot.Position - myRoot.Position).Magnitude <= MAX_DISTANCE then
			keepTarget = true
		end
	end

	if not keepTarget then
		local nextTarget = findBestTarget()
		if nextTarget ~= CURRENT_TARGET then
			CURRENT_TARGET = nextTarget
			applyESP(CURRENT_TARGET)
		end
	elseif not currentHighlight then
		applyESP(CURRENT_TARGET)
	end

	if not CURRENT_TARGET then
		clearESP()
		return
	end

	local targetRoot = getRootPart(CURRENT_TARGET)
	local targetAim = getAimPart(CURRENT_TARGET)
	if not targetRoot or not targetAim then return end

	if BONECO_LOCK then
		local flatPos = Vector3.new(targetRoot.Position.X, myRoot.Position.Y, targetRoot.Position.Z)
		if (flatPos - myRoot.Position).Magnitude > 0.02 then
			myRoot.CFrame = CFrame.lookAt(myRoot.Position, flatPos)
		end
	end

	if CAM_LOCK and Camera then
		Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetAim.Position)
	end
end)

LocalPlayer.CharacterRemoving:Connect(function()
	CURRENT_TARGET = nil
	clearESP()
end)
]==]},
{"Mini Mod Menu", 'loadstring(game:HttpGet("https://pastefy.app/eMd0iMHn/raw"))()'},
{"DOORS MODES AND MODS", [==[
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/DenDenZZZ/Kavo-UI-Library/main/Kavo.lua"))()

local Window = Library.CreateLib("Doors modes and mods", "DarkTheme")

local Tab = Window:NewTab("mods")

local Section = Tab:NewSection("have fun")

Section:NewButton("hardcore mode by DripCapybara", "fix version", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Doors-Mode-Remakes/refs/heads/main/HardcoreFixed.lua"))()
end)

Section:NewButton("Endless mode fixed", "by DripCapybara", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Doors-Mode-Remakes/refs/heads/main/EndlessMode.lua"))()
end)

Section:NewButton("plamen6789 hardcore", "fixed", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/F9h0qzWW"))()
end)

Section:NewButton("Mayhem Mode", "by localplayerr", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/localplayerr/Doors-stuff/refs/heads/main/Mayhem%20mode%20recreate/Code"))()
end)

Section:NewButton("hardcore remastered", "ButtonInfo", function()
   loadstring(game:HttpGet("https://raw.githubusercontent.com/daiayday/HardcoreRemastered/refs/heads/main/obf_L6zO2N0sG5ehDHd56JBc5z70TZ2piVOvIqsgE88741HXGrwv7E4qd6c8axu8z4oh.lua.txt"))()
end)

Section:NewButton("hardcore old", "by localplayerr", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/localplayerr/Doors-stuff/refs/heads/main/Hardcore%20v4%20recreate/main%20code"))()
end)

Section:NewButton("Darkness v2", "ButtonInfo", function()
    loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\114\97\119\46\103\105\116\104\117\98\117\115\101\114\99\111\110\116\101\110\116\46\99\111\109\47\83\99\114\105\112\116\53\48\51\57\51\57\50\47\68\97\114\107\110\101\115\115\77\111\100\101\47\109\97\105\110\47\83\99\114\105\112\116\47\76\111\97\100\101\114\46\108\117\97\34\41\41\40\41")()
end)

Section:NewButton("Impossible mode", "ButtonInfo", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Ukazix/impossible-mode/main/Protected_79.lua.txt'))()
end)

Section:NewButton("hardcore remake", "by Jay", function()
    loadstring(game:HttpGet("https://glot.io/snippets/gp5pu59o7f/raw"))()
end)

Section:NewButton("kodbolx nightmare mode", "ButtonInfo", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/kodbolx/kodbolhub/refs/heads/main/Nightmare%20Mode/Nightmare%20Mode.lua"))()
end)

Section:NewButton("gace mode", "ButtonInfo", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/IdkMyNameLoll/PublicScripts/refs/heads/main/GraceEntitiesScript"))()
end)

local Tab = Window:NewTab("Extra")

local Section = Tab:NewSection("very cool things")

Section:NewButton("Guiding Candle ", "ButtonInfo", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ChronoAcceleration/Comet-Development/refs/heads/main/Doors/Assets/Storage/Candle.lua"))()
end)

Section:NewButton("smiler spawner", "ButtonInfo", function()
    loadstring(game:HttpGet('https://pastefy.app/YMa2CPBC/raw'))()
 end)
 
 Section:NewButton("golden Flashlight gummy", "ButtonInfo", function()
   loadstring(game:HttpGet(("https://raw.githubusercontent.com/aadyian9000/the-thing/main/GoldenGummyFlashlight.lua"),true))()
end)

Section:NewButton("kodbolhub", "ButtonInfo", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/kodbolx/kodbolhub/refs/heads/main/Kodbol%20Hub/Main.lua"))()
end)

Section:NewButton("Script mode (UPDATE)", "ButtonInfo", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Munciseekawa/Sc/refs/heads/main/ScrtptsMode"))()
end)

Section:NewButton("crucifix", "by PenguinManiack", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/PenguinManiack/Crucifix/main/Crucifix.lua'))()
end)

Section:NewButton("hardcore a-60 spawner", "ButtonInfo", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Idk-lol2/a-60aa/refs/heads/main/---%3D%3D%3D%3D%3D%3D%20a-60%20agresiv%20spawner%20%3D%3D%3D%3D%3D%3D---.txt"))()
end)

Section:NewButton("Entity spawner", "ButtonInfo", function()
loadstring(game:HttpGet('https://raw.githubusercontent.com/plamen6789/UtilitiesHub/main/UtilitiesGUI'))()
end)

local Tab = Window:NewTab("Credits")

local Section = Tab:NewSection("Normal")
local Section = Tab:NewSection("hub by greed (me")
local Section = Tab:NewSection("Credits to everybody")
]==]},
{"moondiety", 'loadstring(game:HttpGet("https://scriptblox.com/raw/The-Strongest-Battlegrounds-KEYLESS-Fastest-Two-Auto-Farms-invisibility-and-90-features-140979"))()'},
{"muscle legends", 'loadstring(game:HttpGet("https://api.2zvh.xyz/getscript/young.lua", true))()'},
{"For The Hotel!!!", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Eldarovich1/Doors-Script/refs/heads/main/.gitignore"))()'},
{"For The Mines!!!", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Eldarovich1/The-Mines-Script/refs/heads/main/.gitignore"))()'},
{"For The Outdoors!!!", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Eldarovich1/The-Outdoors-Script/refs/heads/main/.gitignore"))()'},
{"For The Rooms!!!", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Eldarovich1/The-Rooms-Subfloor-Script/refs/heads/main/.gitignore"))()'},
{"dash", 'loadstring(game:HttpGet("https://pastefy.app/FxvhSVgX/raw"))()'},
{"dropkick 2", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Phnhh8/Dropkick-Gui/refs/heads/main/deltascript.lua"))()'},
{"doors", 'loadstring(game:HttpGet("https://scriptblox.com/raw/DOORS-Ms-Hub-235158"))()'},
{"magnet hub", 'loadstring(game:HttpGet("https://pastefy.app/K7lvYzmJ/raw"))()'},
{"tall", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/zyablicevalexei-star/sizefe/refs/heads/main/sizefe.lua"))()'},
{"peta peta School", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/petaschoolscr/Petapetaschool/refs/heads/main/obf_Ci1HEvK8VD8f3DfeoPJQ028d50KcIUyx5tbRl030TU5GTs0YaITUDxm45pJa2rX7.txt"))()'},
{"parry", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/tixik0383838828383/parry_script/refs/heads/main/parry.lua"))()'},
{"fps", 'loadstring(game:HttpGet("https://pastebin.com/raw/ibKGhYPu"))()'},
{"copy coordenadas", [==[
local p = game.Players.LocalPlayer
local r = p.Character:WaitForChild("HumanoidRootPart")
local v = r.Position
local codigo = string.format('game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(%.3f, %.3f, %.3f)', v.X, v.Y, v.Z)
setclipboard(codigo)
print("Coordenadas copiadas!")
]==]},
{"mori park", [==[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local SPEED = 100
local flying = false
local isMinimized = false
local isAnimating = false
local connection

-- Limpar GUI antiga se já existir (evita duplicatas)
local playerGui = player:WaitForChild("PlayerGui")
if playerGui:FindFirstChild("MoriAirplane") then
    playerGui.MoriAirplane:Destroy()
end

-- ==========================================
-- CONFIGURAÇÃO DE ANIMAÇÕES (HELPER)
-- ==========================================
local function tween(obj, props, duration, style, dir)
    local info = TweenInfo.new(
        duration or 0.25,
        style or Enum.EasingStyle.Quint,
        dir or Enum.EasingDirection.Out
    )
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

-- ==========================================
-- INTERFACE PRINCIPAL (UI)
-- ==========================================
local gui = Instance.new("ScreenGui")
gui.Name = "MoriAirplane"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.fromOffset(0, 0) -- Começa em 0 para animar na entrada
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(16, 19, 28)
frame.BackgroundTransparency = 0.05
frame.ClipsDescendants = true
frame.Active = true
frame.Parent = gui

local frameCorner = Instance.new("UICorner", frame)
frameCorner.CornerRadius = UDim.new(0, 14)

local frameStroke = Instance.new("UIStroke", frame)
frameStroke.Color = Color3.fromRGB(0, 165, 255)
frameStroke.Thickness = 2
frameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Gradiente sutil no fundo
local bgGrad = Instance.new("UIGradient", frame)
bgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 27, 42)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 14, 22))
})
bgGrad.Rotation = 45

-- TOP BAR / TÍTULO
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 42)
topBar.BackgroundColor3 = Color3.fromRGB(25, 32, 48)
topBar.BorderSizePixel = 0
topBar.Parent = frame

local topBarCorner = Instance.new("UICorner", topBar)
topBarCorner.CornerRadius = UDim.new(0, 14)

-- Corrige os cantos inferiores da barra de título
local topBarFix = Instance.new("Frame", topBar)
topBarFix.Size = UDim2.new(1, 0, 0, 14)
topBarFix.Position = UDim2.new(0, 0, 1, -14)
topBarFix.BackgroundColor3 = Color3.fromRGB(25, 32, 48)
topBarFix.BorderSizePixel = 0

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "✈  MORI AIRPLANE"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(240, 248, 255)
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -36, 0.5, 0)
minimize.AnchorPoint = Vector2.new(0, 0.5)
minimize.BackgroundColor3 = Color3.fromRGB(38, 48, 70)
minimize.Text = "−"
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 20
minimize.TextColor3 = Color3.fromRGB(220, 230, 255)
minimize.AutoButtonColor = false
minimize.Parent = topBar
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

-- STATUS BADGE (Mostra se está voando ou parado)
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.84, 0, 0, 20)
statusLabel.Position = UDim2.new(0.08, 0, 0, 50)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "● STATUS: PARADO"
statusLabel.Font = Enum.Font.GothamSemibold
statusLabel.TextSize = 11
statusLabel.TextColor3 = Color3.fromRGB(140, 155, 180)
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = frame

-- INPUT DE VELOCIDADE
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0.84, 0, 0, 34)
speedBox.Position = UDim2.new(0.08, 0, 0, 74)
speedBox.BackgroundColor3 = Color3.fromRGB(28, 34, 48)
speedBox.Text = tostring(SPEED)
speedBox.Font = Enum.Font.GothamMedium
speedBox.TextSize = 14
speedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
speedBox.PlaceholderText = "Velocidade (1 - 1000)"
speedBox.PlaceholderColor3 = Color3.fromRGB(110, 125, 150)
speedBox.ClearTextOnFocus = false
speedBox.Parent = frame
Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 8)

local boxStroke = Instance.new("UIStroke", speedBox)
boxStroke.Color = Color3.fromRGB(50, 62, 88)
boxStroke.Thickness = 1.5

-- FUNÇÃO PARA CRIAR BOTÕES ESTILIZADOS
local function createButton(text, yPos, color1, color2)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.84, 0, 0, 34)
    btn.Position = UDim2.new(0.08, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.new(1, 1, 1)
    btn.Text = text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.AutoButtonColor = false
    btn.Parent = frame

    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local grad = Instance.new("UIGradient", btn)
    grad.Color = ColorSequence.new(color1, color2)
    grad.Rotation = 90

    -- Escala para efeito de clique
    local uiScale = Instance.new("UIScale", btn)
    uiScale.Scale = 1

    btn.MouseEnter:Connect(function()
        tween(uiScale, {Scale = 1.03}, 0.15)
    end)
    btn.MouseLeave:Connect(function()
        tween(uiScale, {Scale = 1}, 0.15)
    end)
    btn.MouseButton1Down:Connect(function()
        tween(uiScale, {Scale = 0.95}, 0.1)
    end)
    btn.MouseButton1Up:Connect(function()
        tween(uiScale, {Scale = 1.03}, 0.1)
    end)

    return btn, grad
end

local confirmBtn = createButton("CONFIRMAR VELOCIDADE", 116, Color3.fromRGB(0, 150, 255), Color3.fromRGB(0, 105, 200))
local startBtn   = createButton("▶  START FLIGHT", 158, Color3.fromRGB(0, 190, 110), Color3.fromRGB(0, 140, 80))
local stopBtn    = createButton("■  STOP FLIGHT", 200, Color3.fromRGB(220, 60, 60), Color3.fromRGB(165, 35, 35))

-- BOTÃO FLUTUANTE (+) QUANDO MINIMIZADO
local plus = Instance.new("TextButton")
plus.Size = UDim2.fromOffset(0, 0)
plus.Position = UDim2.new(0.85, 0, 0.5, 0)
plus.AnchorPoint = Vector2.new(0.5, 0.5)
plus.BackgroundColor3 = Color3.fromRGB(0, 145, 255)
plus.Text = "✈"
plus.Font = Enum.Font.GothamBold
plus.TextSize = 22
plus.TextColor3 = Color3.new(1, 1, 1)
plus.Visible = false
plus.Active = true
plus.AutoButtonColor = false
plus.Parent = gui

Instance.new("UICorner", plus).CornerRadius = UDim.new(1, 0)

local plusStroke = Instance.new("UIStroke", plus)
plusStroke.Color = Color3.fromRGB(140, 215, 255)
plusStroke.Thickness = 2

local plusScale = Instance.new("UIScale", plus)
plus.MouseEnter:Connect(function() tween(plusScale, {Scale = 1.12}, 0.15) end)
plus.MouseLeave:Connect(function() tween(plusScale, {Scale = 1}, 0.15) end)

-- Efeito de foco na caixa de texto
speedBox.Focused:Connect(function()
    tween(boxStroke, {Color = Color3.fromRGB(0, 165, 255)}, 0.2)
end)
speedBox.FocusLost:Connect(function()
    tween(boxStroke, {Color = Color3.fromRGB(50, 62, 88)}, 0.2)
end)

-- Animação de entrada da janela
tween(frame, {Size = UDim2.fromOffset(240, 252)}, 0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

-- Animação suave de brilho na borda principal
task.spawn(function()
    while gui.Parent do
        tween(frameStroke, {Color = Color3.fromRGB(0, 225, 255)}, 1.5, Enum.EasingStyle.Sine)
        task.wait(1.5)
        tween(frameStroke, {Color = Color3.fromRGB(0, 115, 220)}, 1.5, Enum.EasingStyle.Sine)
        task.wait(1.5)
    end
end)

-- ==========================================
-- LÓGICA DE MINIMIZAR / RESTAURAR (SEM BUG)
-- ==========================================
minimize.MouseButton1Click:Connect(function()
    if isAnimating or isMinimized then return end
    isAnimating = true
    isMinimized = true

    local t = tween(frame, {Size = UDim2.fromOffset(0, 0)}, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    t.Completed:Wait()
    frame.Visible = false

    plus.Visible = true
    plus.Size = UDim2.fromOffset(0, 0)
    tween(plus, {Size = UDim2.fromOffset(52, 52)}, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out).Completed:Wait()

    isAnimating = false
end)

plus.MouseButton1Click:Connect(function()
    if isAnimating or not isMinimized then return end
    isAnimating = true
    isMinimized = false

    local t = tween(plus, {Size = UDim2.fromOffset(0, 0)}, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    t.Completed:Wait()
    plus.Visible = false

    frame.Visible = true
    frame.Size = UDim2.fromOffset(0, 0)
    tween(frame, {Size = UDim2.fromOffset(240, 252)}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out).Completed:Wait()

    isAnimating = false
end)

-- ==========================================
-- SISTEMA DE VELOCIDADE E FEEDBACK
-- ==========================================
confirmBtn.MouseButton1Click:Connect(function()
    local value = tonumber(speedBox.Text)
    if value and value > 0 and value <= 1000 then
        SPEED = value
        confirmBtn.Text = "✓  VELOCIDADE: " .. SPEED
        tween(boxStroke, {Color = Color3.fromRGB(0, 210, 120)}, 0.2)
    else
        confirmBtn.Text = "✕  VALOR INVÁLIDO"
        tween(boxStroke, {Color = Color3.fromRGB(235, 65, 65)}, 0.2)
        speedBox.Text = tostring(SPEED)
    end

    task.delay(1.5, function()
        confirmBtn.Text = "CONFIRMAR VELOCIDADE"
        tween(boxStroke, {Color = Color3.fromRGB(50, 62, 88)}, 0.2)
    end)
end)

-- ==========================================
-- SISTEMA DE VOO (ESTÁVEL & SEM TREMER)
-- ==========================================
local function getRoot()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health > 0 then
        return char:FindFirstChild("HumanoidRootPart")
    end
    return nil
end

local function stopFlight()
    flying = false
    startBtn.Text = "▶  START FLIGHT"
    statusLabel.Text = "● STATUS: PARADO"
    tween(statusLabel, {TextColor3 = Color3.fromRGB(140, 155, 180)}, 0.2)

    if connection then
        connection:Disconnect()
        connection = nil
    end
end

startBtn.MouseButton1Click:Connect(function()
    if flying then return end
    local root = getRoot()
    if not root then return end

    flying = true
    startBtn.Text = "✈  VOANDO..."
    statusLabel.Text = "● STATUS: VOANDO (" .. SPEED .. ")"
    tween(statusLabel, {TextColor3 = Color3.fromRGB(0, 230, 130)}, 0.2)

    connection = RunService.Heartbeat:Connect(function(dt)
        local currentRoot = getRoot()
        if not currentRoot then
            stopFlight()
            return
        end

        -- Zera a velocidade da gravidade para não tremer ou cair
        currentRoot.AssemblyLinearVelocity = Vector3.zero
        currentRoot.AssemblyAngularVelocity = Vector3.zero

        local direction = currentRoot.CFrame.LookVector
        currentRoot.CFrame = currentRoot.CFrame + (direction * SPEED * dt)
    end)
end)

stopBtn.MouseButton1Click:Connect(stopFlight)

-- Para o voo automaticamente se o personagem renascer
player.CharacterAdded:Connect(stopFlight)

-- ==========================================
-- SISTEMA DE ARRASTE (DRAG) CORRIGIDO
-- ==========================================
local function makeDraggable(object, handle)
    local dragging = false
    local dragInput, dragStart, startPos

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = object.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            local newPos = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
            -- Movimento suave ao arrastar
            tween(object, {Position = newPos}, 0.08, Enum.EasingStyle.Sine)
        end
    end)
end

makeDraggable(frame, topBar)
makeDraggable(plus, plus)

print("✈ MORI AIRPLANE v2.0 carregado com sucesso!")

]==]},
}
for _, entry in ipairs(NOVOS) do
	newButton(pages[7], entry[1], function() runCode(entry[2]) end)
end

-- ================= ABAS 4, 5 e 6 =================
local HttpService = game:GetService("HttpService")
local RED = Color3.fromRGB(255, 80, 80)
local GREEN = Color3.fromRGB(50, 170, 70)

for _, i in ipairs({4, 5, 6}) do
	local lay = pages[i]:FindFirstChildOfClass("UIListLayout")
	if lay then lay.SortOrder = Enum.SortOrder.LayoutOrder end
end

local function mkBox(parentFrame, h, placeholder, multi, order, inset)
	local t = Instance.new("TextBox")
	t.Size = UDim2.new(1, inset, 0, h)
	t.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
	t.BorderSizePixel = 0
	t.Text = ""
	t.PlaceholderText = placeholder
	t.PlaceholderColor3 = Color3.fromRGB(130, 130, 145)
	t.TextColor3 = Color3.new(1, 1, 1)
	t.Font = multi and Enum.Font.Code or Enum.Font.Gotham
	t.TextSize = 12
	t.ClearTextOnFocus = false
	t.TextWrapped = true
	t.MultiLine = multi
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.TextYAlignment = multi and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
	t.LayoutOrder = order
	t.Parent = parentFrame
	round(t, 8)
	local p = Instance.new("UIPadding")
	p.PaddingLeft = UDim.new(0, 6)
	p.PaddingRight = UDim.new(0, 6)
	p.PaddingTop = UDim.new(0, 4)
	p.Parent = t
	return t
end

-- Executa URL, https, loadstring ou codigo Lua. Retorna ok, erro
local function runInput(text)
	text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if text == "" then return false, "O campo esta vazio." end
	if not loadstring then return false, "Seu executor nao tem loadstring." end
	local code = text
	if text:match("^https?://%S+$") then
		local ok, res = pcall(function() return game:HttpGet(text) end)
		if not ok or not res or res == "" then
			return false, "Falha ao baixar a URL: " .. tostring(res)
		end
		code = res
	end
	local fn, err = loadstring(code)
	if not fn then return false, tostring(err) end
	local ok2, rerr = pcall(fn)
	if not ok2 then return false, tostring(rerr) end
	return true
end

-- ---------- Armazenamento (persiste mesmo saindo do jogo) ----------
local SAVE_FILE = "NinjaHub_scripts.json"
local saved = {}

local function loadSaved()
	if not (isfile and readfile) then return end
	local ok, data = pcall(function()
		if isfile(SAVE_FILE) then return readfile(SAVE_FILE) end
	end)
	if ok and data and data ~= "" then
		local ok2, dec = pcall(function() return HttpService:JSONDecode(data) end)
		if ok2 and type(dec) == "table" then saved = dec end
	end
end

local function persist()
	if not writefile then
		toast("Executor sem writefile: nao salva no disco")
		return
	end
	pcall(function() writefile(SAVE_FILE, HttpService:JSONEncode(saved)) end)
end

loadSaved()

local addSaved -- definido na aba 5

-- ---------- ABA 4: Executor ----------
local execBox = mkBox(pages[4], 150, "Cole aqui: URL, https, loadstring ou codigo Lua...", true, 1, -8)

local errLbl = Instance.new("TextLabel")
errLbl.Size = UDim2.new(1, -8, 0, 0)
errLbl.AutomaticSize = Enum.AutomaticSize.Y
errLbl.BackgroundTransparency = 1
errLbl.Text = ""
errLbl.TextColor3 = RED
errLbl.Font = Enum.Font.GothamBold
errLbl.TextSize = 11
errLbl.TextWrapped = true
errLbl.TextXAlignment = Enum.TextXAlignment.Left
errLbl.TextYAlignment = Enum.TextYAlignment.Top
errLbl.LayoutOrder = 2
errLbl.Parent = pages[4]

local btnRow = Instance.new("Frame")
btnRow.Size = UDim2.new(1, -8, 0, 30)
btnRow.BackgroundTransparency = 1
btnRow.LayoutOrder = 3
btnRow.Parent = pages[4]
local rowLay = Instance.new("UIListLayout")
rowLay.FillDirection = Enum.FillDirection.Horizontal
rowLay.Padding = UDim.new(0, 3)
rowLay.Parent = btnRow

local function rowBtn(text, color, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.25, -3, 1, 0)
	b.BackgroundColor3 = color
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 11
	b.Parent = btnRow
	round(b, 8)
	b.MouseButton1Click:Connect(cb)
	return b
end

rowBtn("Execute", GREEN, function()
	task.spawn(function()
		errLbl.Text = ""
		local ok, err = runInput(execBox.Text)
		if ok then
			errLbl.TextColor3 = GREEN
			errLbl.Text = "Executado!"
		else
			errLbl.TextColor3 = RED
			errLbl.Text = "Erro: " .. tostring(err)
		end
	end)
end)
rowBtn("Clear", Color3.fromRGB(180, 120, 20), function()
	execBox.Text = ""
	errLbl.Text = ""
end)
rowBtn("Copy", Color3.fromRGB(55, 85, 160), function()
	if execBox.Text == "" then
		errLbl.TextColor3 = RED
		errLbl.Text = "Nada para copiar."
		return
	end
	copy(execBox.Text)
end)
rowBtn("Save", Color3.fromRGB(100, 70, 170), function()
	if execBox.Text:match("^%s*$") then
		errLbl.TextColor3 = RED
		errLbl.Text = "Nada para salvar."
		return
	end
	addSaved("Script " .. (#saved + 1), execBox.Text)
	errLbl.TextColor3 = GREEN
	errLbl.Text = "Salvo na aba 5!"
end)

-- ---------- ABA 5: Script Saver ----------
local plusBtn = newButton(pages[5], "+", function() end)
plusBtn.LayoutOrder = 1
plusBtn.TextSize = 20

local form = Instance.new("Frame")
form.Size = UDim2.new(1, -8, 0, 0)
form.AutomaticSize = Enum.AutomaticSize.Y
form.BackgroundTransparency = 1
form.Visible = false
form.LayoutOrder = 2
form.Parent = pages[5]
local formLay = Instance.new("UIListLayout")
formLay.Padding = UDim.new(0, 4)
formLay.SortOrder = Enum.SortOrder.LayoutOrder
formLay.Parent = form

local nameBox = mkBox(form, 28, "Nome do script", false, 1, 0)
local codeBox5 = mkBox(form, 90, "Codigo do script", true, 2, 0)
local saveNew = newButton(form, "Salvar", function() end)
saveNew.Size = UDim2.new(1, 0, 0, 30)
saveNew.LayoutOrder = 3
saveNew.BackgroundColor3 = GREEN

local listHolder = Instance.new("Frame")
listHolder.Size = UDim2.new(1, -8, 0, 0)
listHolder.AutomaticSize = Enum.AutomaticSize.Y
listHolder.BackgroundTransparency = 1
listHolder.LayoutOrder = 3
listHolder.Parent = pages[5]
local holderLay = Instance.new("UIListLayout")
holderLay.Padding = UDim.new(0, 4)
holderLay.Parent = listHolder

local renderSaved

local function emojiBtn(row, text, xOffset, color, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 26, 0, 26)
	b.Position = UDim2.new(1, xOffset, 0.5, -13)
	b.BackgroundColor3 = color
	b.BorderSizePixel = 0
	b.Text = text
	b.TextSize = 13
	b.Parent = row
	round(b, 6)
	b.MouseButton1Click:Connect(cb)
	return b
end

renderSaved = function()
	for _, c in ipairs(listHolder:GetChildren()) do
		if c:IsA("Frame") then c:Destroy() end
	end
	for _, item in ipairs(saved) do
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, 0, 0, 34)
		row.BackgroundColor3 = BTN
		row.BorderSizePixel = 0
		row.Parent = listHolder
		round(row, 8)

		local nm = Instance.new("TextLabel")
		nm.Size = UDim2.new(1, -100, 1, 0)
		nm.Position = UDim2.new(0, 8, 0, 0)
		nm.BackgroundTransparency = 1
		nm.Text = item.name
		nm.TextColor3 = Color3.new(1, 1, 1)
		nm.Font = Enum.Font.GothamBold
		nm.TextSize = 12
		nm.TextXAlignment = Enum.TextXAlignment.Left
		nm.TextTruncate = Enum.TextTruncate.AtEnd
		nm.Parent = row

		emojiBtn(row, "▶️", -92, Color3.fromRGB(40, 120, 60), function()
			task.spawn(function()
				local ok, err = runInput(item.code)
				if not ok then toast("Erro: " .. tostring(err):sub(1, 60)) end
			end)
		end)
		emojiBtn(row, "📋", -62, Color3.fromRGB(55, 85, 160), function()
			copy(item.code)
		end)
		emojiBtn(row, "🗑️", -32, Color3.fromRGB(160, 50, 50), function()
			local idx = table.find(saved, item)
			if idx then table.remove(saved, idx) end
			persist()
			renderSaved()
		end)
	end
end

addSaved = function(name, code)
	table.insert(saved, {name = name, code = code})
	persist()
	renderSaved()
end

plusBtn.MouseButton1Click:Connect(function()
	form.Visible = not form.Visible
	plusBtn.Text = form.Visible and "-" or "+"
end)

saveNew.MouseButton1Click:Connect(function()
	if nameBox.Text:match("^%s*$") then toast("Digite o nome do script") return end
	if codeBox5.Text:match("^%s*$") then toast("Cole o codigo do script") return end
	addSaved(nameBox.Text, codeBox5.Text)
	nameBox.Text = ""
	codeBox5.Text = ""
	form.Visible = false
	plusBtn.Text = "+"
	toast("Script salvo!")
end)

renderSaved()

-- ---------- ABA 6: Buscar scripts (ScriptBlox / RScripts) ----------
local apiName = "ScriptBlox"

local apiBtn = newButton(pages[6], "API: ScriptBlox  (toque para trocar)", function() end)
apiBtn.Size = UDim2.new(1, -8, 0, 22)
apiBtn.TextSize = 10
apiBtn.LayoutOrder = 1
apiBtn.MouseButton1Click:Connect(function()
	apiName = (apiName == "ScriptBlox") and "RScripts" or "ScriptBlox"
	apiBtn.Text = "API: " .. apiName .. "  (toque para trocar)"
end)

local sRow = Instance.new("Frame")
sRow.Size = UDim2.new(1, -8, 0, 30)
sRow.BackgroundTransparency = 1
sRow.LayoutOrder = 2
sRow.Parent = pages[6]

local searchBox6 = mkBox(sRow, 30, "Buscar script...", false, 1, -38)
local goBtn = Instance.new("TextButton")
goBtn.Size = UDim2.new(0, 34, 1, 0)
goBtn.Position = UDim2.new(1, -34, 0, 0)
goBtn.BackgroundColor3 = GREEN
goBtn.BorderSizePixel = 0
goBtn.Text = "🔍"
goBtn.TextSize = 14
goBtn.Parent = sRow
round(goBtn, 8)

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -8, 0, 16)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Digite e toque em 🔍"
statusLbl.TextColor3 = Color3.fromRGB(170, 170, 185)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 10
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.LayoutOrder = 3
statusLbl.Parent = pages[6]

local resHolder = Instance.new("Frame")
resHolder.Size = UDim2.new(1, -8, 0, 0)
resHolder.AutomaticSize = Enum.AutomaticSize.Y
resHolder.BackgroundTransparency = 1
resHolder.LayoutOrder = 4
resHolder.Parent = pages[6]
local resLay = Instance.new("UIListLayout")
resLay.Padding = UDim.new(0, 4)
resLay.Parent = resHolder

local function loadstringFor(src)
	return 'loadstring(game:HttpGet("' .. src .. '"))()'
end

local function addResult(title, sub, src)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 44)
	row.BackgroundColor3 = BTN
	row.BorderSizePixel = 0
	row.Parent = resHolder
	round(row, 8)

	local t1 = Instance.new("TextLabel")
	t1.Size = UDim2.new(1, -100, 0, 22)
	t1.Position = UDim2.new(0, 8, 0, 3)
	t1.BackgroundTransparency = 1
	t1.Text = title
	t1.TextColor3 = Color3.new(1, 1, 1)
	t1.Font = Enum.Font.GothamBold
	t1.TextSize = 11
	t1.TextXAlignment = Enum.TextXAlignment.Left
	t1.TextTruncate = Enum.TextTruncate.AtEnd
	t1.Parent = row

	local t2 = Instance.new("TextLabel")
	t2.Size = UDim2.new(1, -100, 0, 16)
	t2.Position = UDim2.new(0, 8, 0, 24)
	t2.BackgroundTransparency = 1
	t2.Text = sub
	t2.TextColor3 = Color3.fromRGB(160, 160, 175)
	t2.Font = Enum.Font.Gotham
	t2.TextSize = 9
	t2.TextXAlignment = Enum.TextXAlignment.Left
	t2.TextTruncate = Enum.TextTruncate.AtEnd
	t2.Parent = row

	emojiBtn(row, "▶️", -92, Color3.fromRGB(40, 120, 60), function()
		task.spawn(function()
			local ok, err = runInput(src)
			if not ok then toast("Erro: " .. tostring(err):sub(1, 60)) end
		end)
	end)
	emojiBtn(row, "📋", -62, Color3.fromRGB(55, 85, 160), function()
		copy(loadstringFor(src))
	end)
	emojiBtn(row, "💾", -32, Color3.fromRGB(100, 70, 170), function()
		addSaved(title, loadstringFor(src))
		toast("Salvo na aba 5!")
	end)
end

local function doSearch()
	local q = searchBox6.Text
	if q:match("^%s*$") then
		statusLbl.Text = "Digite algo para buscar."
		return
	end
	for _, c in ipairs(resHolder:GetChildren()) do
		if c:IsA("Frame") then c:Destroy() end
	end
	statusLbl.Text = "Buscando em " .. apiName .. "..."
	local api = apiName
	task.spawn(function()
		local url
		if api == "ScriptBlox" then
			url = "https://scriptblox.com/api/script/search?max=20&q=" .. HttpService:UrlEncode(q)
		else
			url = "https://rscripts.net/api/v2/scripts?page=1&orderBy=date&sort=desc&q=" .. HttpService:UrlEncode(q)
		end
		local okH, raw = pcall(function() return game:HttpGet(url) end)
		if not okH or not raw or raw == "" then
			statusLbl.Text = "Falha na conexao com " .. api .. "."
			return
		end
		local okJ, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if not okJ or type(data) ~= "table" then
			statusLbl.Text = "Resposta invalida de " .. api .. "."
			return
		end
		local list
		if api == "ScriptBlox" then
			list = data.result and data.result.scripts
		else
			list = data.scripts
		end
		if type(list) ~= "table" or #list == 0 then
			statusLbl.Text = "Nenhum resultado."
			return
		end
		local count = 0
		for _, s in ipairs(list) do
			if count >= 20 then break end
			local title = s.title or "sem titulo"
			local src, sub
			if api == "ScriptBlox" then
				if s.slug then src = "https://scriptblox.com/raw/" .. s.slug end
				sub = (type(s.game) == "table" and s.game.name) or "universal"
			else
				src = s.rawScript or (s.slug and ("https://rscripts.net/raw/" .. s.slug))
				sub = (type(s.game) == "table" and (s.game.title or s.game.name)) or "RScripts"
			end
			if src then
				count = count + 1
				addResult(title, tostring(sub), src)
			end
		end
		statusLbl.Text = count .. " resultado(s) em " .. api
	end)
end

goBtn.MouseButton1Click:Connect(doSearch)
searchBox6.FocusLost:Connect(function(enter) if enter then doSearch() end end)

selectTab(1)

-- Bola flutuante (minimizar)
local ball = Instance.new("ImageButton")
ball.Name = "Ball"
ball.Size = UDim2.new(0, 62, 0, 46)
ball.Position = UDim2.new(0, 20, 0.5, -28)
ball.BackgroundTransparency = 1
ball.BorderSizePixel = 0
ball.ScaleType = Enum.ScaleType.Stretch
ball.Visible = false
ball.Parent = gui

-- Carrega o PNG local da pasta workspace do Delta
local ICON_FILES = {
	"Ninjadeltateach.png", "Pictures/Ninjadeltateach.png", "pictures/Ninjadeltateach.png",
	"tchau.png", "Pictures/tchau.png", "pictures/tchau.png",
	"ninjadeltateach.png", "Pictures/ninjadeltateach.png", "pictures/ninjadeltateach.png",
}
local iconLoaded = false
-- Cole aqui o link direto (raw) do PNG hospedado (GitHub, etc). Ele baixa uma vez e salva.
local ICON_URL = "https://raw.githubusercontent.com/n2212rodrigues-afk/REPORITORIO-HOP/main/ninjadeltateach.png"
local okDl, errDl = pcall(function()
	if ICON_URL ~= "" and writefile and isfile and not isfile("Ninjadeltateach.png") then
		writefile("Ninjadeltateach.png", game:HttpGet(ICON_URL))
	end
end)
if not okDl then toast("Icone: " .. tostring(errDl):sub(1, 50)) end
if not (writefile and isfile and getcustomasset) then toast("Executor sem suporte a imagem (writefile/getcustomasset)") end
pcall(function()
	if isfile and getcustomasset then
		for _, f in ipairs(ICON_FILES) do
			if isfile(f) then
				ball.Image = getcustomasset(f)
				iconLoaded = true
				break
			end
		end
	end
end)
if not iconLoaded and ICON_ID ~= "" then
	ball.Image = ICON_ID
	iconLoaded = true
end

if not iconLoaded then
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 1, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = "N"
	lbl.TextColor3 = Color3.new(1, 1, 1)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 24
	lbl.Parent = ball
end

-- Bola arrastavel + clique abre a janela
local moved, down, dStart, dPos = false, false, nil, nil
ball.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		down, moved = true, false
		dStart, dPos = input.Position, ball.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				down = false
				if not moved and not resizing then
					ball.Visible = false
					main.Visible = true
				end
			end
		end)
	end
end)
UIS.InputChanged:Connect(function(input)
	if down and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
		local d = input.Position - dStart
		if d.Magnitude > 6 then moved = true end
		if moved and not locked and not resizing then
			ball.Position = UDim2.new(dPos.X.Scale, dPos.X.Offset + d.X, dPos.Y.Scale, dPos.Y.Offset + d.Y)
		end
	end
end)

minBtn.MouseButton1Click:Connect(function()
	main.Visible = false
	ball.Visible = true
end)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- ================= MODO REDIMENSIONAR =================
-- Botao ↔ na barra de cima. Ligado: puxe/empurre qualquer borda da janela ou da bola
-- para mudar o tamanho. Enquanto estiver ligado, janela e bola ficam travadas (nao arrastam).
local MAIN_MIN, MAIN_MAX = Vector2.new(150, 180), Vector2.new(420, 520)
local BALL_MIN, BALL_MAX = 28, 160

tabBar.Size = UDim2.new(1, -136, 0, 24)
local resizeBtn = topButton("↔", BTN, -128)
resizeBtn.TextSize = 15

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = ACCENT
mainStroke.Thickness = 2
mainStroke.Enabled = false
mainStroke.Parent = main

local ballStroke = Instance.new("UIStroke")
ballStroke.Color = ACCENT
ballStroke.Thickness = 2
ballStroke.Enabled = false
ballStroke.Parent = ball

local handles = {}
local activeR = nil

local function makeHandles(target, isBall)
	local T = isBall and 16 or 24       -- espessura da area de toque
	local OUT = isBall and 10 or 14     -- parte que fica pra fora da borda
	local C = isBall and 12 or 24       -- tamanho dos cantos
	local defs = { {-1,0}, {1,0}, {0,-1}, {0,1}, {-1,-1}, {1,-1}, {-1,1}, {1,1} }
	for _, d in ipairs(defs) do
		local dx, dy = d[1], d[2]
		local h = Instance.new("Frame")
		h.BackgroundColor3 = ACCENT
		h.BackgroundTransparency = 0.5
		h.BorderSizePixel = 0
		h.Active = true
		h.Visible = false
		h.ZIndex = 50
		if dx == -1 and dy == 0 then
			h.Position = UDim2.new(0, -OUT, 0, C); h.Size = UDim2.new(0, T, 1, -2 * C)
		elseif dx == 1 and dy == 0 then
			h.Position = UDim2.new(1, -(T - OUT), 0, C); h.Size = UDim2.new(0, T, 1, -2 * C)
		elseif dx == 0 and dy == -1 then
			h.Position = UDim2.new(0, C, 0, -OUT); h.Size = UDim2.new(1, -2 * C, 0, T)
		elseif dx == 0 and dy == 1 then
			h.Position = UDim2.new(0, C, 1, -(T - OUT)); h.Size = UDim2.new(1, -2 * C, 0, T)
		else
			local x = (dx == -1) and UDim.new(0, -OUT) or UDim.new(1, -(T - OUT))
			local y = (dy == -1) and UDim.new(0, -OUT) or UDim.new(1, -(T - OUT))
			h.Position = UDim2.new(x.Scale, x.Offset, y.Scale, y.Offset)
			h.Size = UDim2.new(0, T, 0, T)
			round(h, 6)
		end
		h.Parent = target
		table.insert(handles, h)

		h.InputBegan:Connect(function(input)
			if not resizing then return end
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				activeR = {
					dx = dx, dy = dy, isBall = isBall,
					startIn = input.Position,
					startPos = target.Position,
					w = target.Size.X.Offset, h = target.Size.Y.Offset,
				}
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then activeR = nil end
				end)
			end
		end)
	end
end
makeHandles(main, false)
makeHandles(ball, true)

UIS.InputChanged:Connect(function(input)
	if not (resizing and activeR) then return end
	if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
	local r = activeR
	local dX = input.Position.X - r.startIn.X
	local dY = input.Position.Y - r.startIn.Y
	if r.isBall then
		local delta
		if r.dx ~= 0 and r.dy ~= 0 then
			delta = (r.dx * dX + r.dy * dY) / 2
		elseif r.dx ~= 0 then
			delta = r.dx * dX
		else
			delta = r.dy * dY
		end
		local newS = math.clamp(r.h + delta, BALL_MIN, BALL_MAX)
		local newW = newS * 1.35
		local px, py = r.startPos.X.Offset, r.startPos.Y.Offset
		if r.dx == -1 then px = px + (r.w - newW) end
		if r.dy == -1 then py = py + (r.h - newS) end
		ball.Size = UDim2.new(0, newW, 0, newS)
		ball.Position = UDim2.new(r.startPos.X.Scale, px, r.startPos.Y.Scale, py)
	else
		local sc = uiScale.Scale
		local newW = math.clamp(r.w + r.dx * dX / sc, MAIN_MIN.X, MAIN_MAX.X)
		local newH = math.clamp(r.h + r.dy * dY / sc, MAIN_MIN.Y, MAIN_MAX.Y)
		local px, py = r.startPos.X.Offset, r.startPos.Y.Offset
		if r.dx == -1 then px = px + (r.w - newW) * sc end
		if r.dy == -1 then py = py + (r.h - newH) * sc end
		main.Size = UDim2.new(0, newW, 0, newH)
		main.Position = UDim2.new(r.startPos.X.Scale, px, r.startPos.Y.Scale, py)
	end
end)

local function setResize(on)
	resizing = on
	activeR = nil
	resizeBtn.BackgroundColor3 = on and ACCENT or BTN
	mainStroke.Enabled = on
	ballStroke.Enabled = on
	for _, h in ipairs(handles) do h.Visible = on end
	if on then
		ball.Visible = true -- mostra a bola junto, pra ajustar os dois
	else
		ball.Visible = not main.Visible
	end
	toast(on and "Redimensionar: puxe as bordas (UI e bola travadas)" or "Redimensionar desligado")
end
resizeBtn.MouseButton1Click:Connect(function() setResize(not resizing) end)

-- ================= ABAS 8 e 9 + NINJA EXPLORER (tela cheia) =================
;(function(A)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TS = game:GetService("TweenService")
local WS = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")
local LP = Players.LocalPlayer

local function toast(t) pcall(A.toast, t) end
local function clean(t)
	return (tostring(t):gsub("\n", " "):gsub("<[^>]+>", ""))
end

-- ---------- gerenciador de conexoes ----------
local conns = {}
local function unbind(key)
	local c = conns[key]
	if c then
		pcall(function() c:Disconnect() end)
		conns[key] = nil
	end
end
local function bind(key, signal, fn)
	unbind(key)
	conns[key] = signal:Connect(fn)
end

-- ---------- helpers ----------
local S = { flySpeed = 60, spin = 5, walk = 50, jump = 100 }
local saved = {}
local function hum()
	local c = LP.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function root()
	local c = LP.Character
	return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso"))
end
local function camera() return WS.CurrentCamera end
local function N(v, d)
	local n = tonumber(v)
	if n then return n end
	return d
end
local function eachPart(fn)
	local c = LP.Character
	if not c then return end
	for _, p in ipairs(c:GetDescendants()) do
		if p:IsA("BasePart") then pcall(fn, p) end
	end
end
local function findPlayer(name)
	name = tostring(name or ""):lower()
	if name == "" then return nil end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LP and (p.Name:lower():find(name, 1, true) or p.DisplayName:lower():find(name, 1, true)) then
			return p
		end
	end
end
local function setClip(t)
	if setclipboard then
		setclipboard(tostring(t))
		toast("Copiado!")
	else
		toast("Executor sem setclipboard")
	end
end
local function saveLighting()
	if saved.light then return end
	saved.light = {
		Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd,
		FogStart = Lighting.FogStart, GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient,
		OutdoorAmbient = Lighting.OutdoorAmbient,
	}
end
local function restoreLighting()
	if not saved.light then return end
	for k, v in pairs(saved.light) do pcall(function() Lighting[k] = v end) end
end
local origGravity = WS.Gravity
local function folder()
	if saved.folder and saved.folder.Parent then return saved.folder end
	local f = Instance.new("Folder")
	f.Name = "NinjaUtilFolder"
	local ok = pcall(function() f.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not ok or not f.Parent then f.Parent = LP:WaitForChild("PlayerGui") end
	saved.folder = f
	return f
end

-- ---------- registro das 100 utilidades ----------
local U = {}
local function inp(name, hint, default, fn) U[#U + 1] = { name = name, kind = "input", hint = hint, default = default, fn = fn } end
local function tog(name, on, off) U[#U + 1] = { name = name, kind = "toggle", on = on, off = off, state = false } end
local function btn(name, fn) U[#U + 1] = { name = name, kind = "button", fn = fn } end

-- ===== 32 CAMPOS DE TEXTO =====
inp("WalkSpeed", "ex: 50", "50", function(v) local h = hum() if h then S.walk = N(v, 50) h.WalkSpeed = S.walk end end)
inp("JumpPower", "ex: 100", "100", function(v) local h = hum() if h then S.jump = N(v, 100) h.UseJumpPower = true h.JumpPower = S.jump end end)
inp("JumpHeight", "ex: 20", "20", function(v) local h = hum() if h then h.UseJumpPower = false h.JumpHeight = N(v, 20) end end)
inp("Gravity", "ex: 50", "50", function(v) WS.Gravity = N(v, 196.2) end)
inp("FOV", "ex: 100", "100", function(v) local c = camera() if c then c.FieldOfView = math.clamp(N(v, 70), 1, 120) end end)
inp("Max Zoom", "ex: 500", "500", function(v) LP.CameraMaxZoomDistance = N(v, 128) end)
inp("Min Zoom", "ex: 0.5", "0.5", function(v) LP.CameraMinZoomDistance = N(v, 0.5) end)
inp("Vida", "ex: 500", "500", function(v) local h = hum() if h then local n = N(v, 100) h.MaxHealth = n h.Health = n end end)
inp("Hip Height", "ex: 5", "5", function(v) local h = hum() if h then h.HipHeight = N(v, 2) end end)
inp("Hora do Dia", "0 a 24", "14", function(v) Lighting.ClockTime = N(v, 14) end)
inp("Brilho", "ex: 3", "3", function(v) Lighting.Brightness = N(v, 2) end)
inp("Neblina Fim", "ex: 100000", "100000", function(v) Lighting.FogEnd = N(v, 100000) end)
inp("Max Slope Angle", "0 a 89", "89", function(v) local h = hum() if h then h.MaxSlopeAngle = math.clamp(N(v, 89), 0, 89) end end)
inp("TP Cima", "studs", "50", function(v) local r = root() if r then r.CFrame = r.CFrame + Vector3.new(0, N(v, 50), 0) end end)
inp("TP Frente", "studs", "50", function(v) local r = root() if r then r.CFrame = r.CFrame * CFrame.new(0, 0, -N(v, 50)) end end)
inp("Velocidade Fly", "ex: 100", "100", function(v) S.flySpeed = N(v, 60) end)
inp("Velocidade Giro", "graus/frame", "10", function(v) S.spin = N(v, 5) end)
inp("FPS Cap", "ex: 144", "144", function(v) if setfpscap then setfpscap(N(v, 60)) else toast("Sem setfpscap") end end)
inp("Camera Offset Y", "ex: 2", "2", function(v) local h = hum() if h then h.CameraOffset = Vector3.new(0, N(v, 0), 0) end end)
local function scaleVal(name)
	return function(v)
		local h = hum()
		local sv = h and h:FindFirstChild(name)
		if sv then sv.Value = N(v, 1) else toast("Precisa de R15") end
	end
end
inp("Head Scale", "ex: 3", "3", scaleVal("HeadScale"))
inp("Body Height Scale", "ex: 2", "2", scaleVal("BodyHeightScale"))
inp("Body Width Scale", "ex: 2", "2", scaleVal("BodyWidthScale"))
inp("Body Depth Scale", "ex: 2", "2", scaleVal("BodyDepthScale"))
inp("Transparencia Personagem", "0 a 1", "0.5", function(v)
	local n = math.clamp(N(v, 0), 0, 1)
	eachPart(function(p) if p.Name ~= "HumanoidRootPart" then p.Transparency = n end end)
end)
inp("Ambiente (cinza)", "0 a 255", "150", function(v)
	local n = math.clamp(N(v, 127), 0, 255)
	Lighting.Ambient = Color3.fromRGB(n, n, n)
end)
inp("TP Para Jogador", "nome", "", function(v)
	local p = findPlayer(v)
	local r, o = root(), p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
	if r and o then r.CFrame = o.CFrame * CFrame.new(0, 0, 3) else toast("Jogador nao encontrado") end
end)
inp("Espectar Jogador", "nome (vazio = voltar)", "", function(v)
	local c = camera()
	if not c then return end
	local p = findPlayer(v)
	if p and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then
		c.CameraSubject = p.Character:FindFirstChildOfClass("Humanoid")
	else
		c.CameraSubject = hum()
	end
end)
inp("Qualidade Grafica", "1 a 21", "1", function(v)
	pcall(function() settings().Rendering.QualityLevel = math.clamp(math.floor(N(v, 5)), 1, 21) end)
end)
inp("Velocidade Animacao", "ex: 2", "2", function(v)
	local h = hum()
	local an = h and h:FindFirstChildOfClass("Animator")
	if an then
		for _, t in ipairs(an:GetPlayingAnimationTracks()) do pcall(function() t:AdjustSpeed(N(v, 1)) end) end
	end
end)
inp("Mouse Sensibilidade", "ex: 1", "1", function(v)
	pcall(function() UserSettings():GetService("UserGameSettings").MouseSensitivity = N(v, 1) end)
end)
inp("Volume do Jogo", "0 a 1", "0.5", function(v)
	pcall(function() UserSettings():GetService("UserGameSettings").MasterVolume = math.clamp(N(v, 1), 0, 1) end)
end)
inp("Densidade Atmosfera", "0 a 1", "0", function(v)
	local a = Lighting:FindFirstChildOfClass("Atmosphere")
	if a then a.Density = math.clamp(N(v, 0.3), 0, 1) end
end)

-- ===== 36 TOGGLES =====
tog("Noclip",
	function() bind("noclip", RunService.Stepped, function() eachPart(function(p) p.CanCollide = false end) end) end,
	function() unbind("noclip") end)
tog("Infinite Jump",
	function() bind("ij", UIS.JumpRequest, function() local h = hum() if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end) end,
	function() unbind("ij") end)
tog("Fly",
	function()
		local r, h = root(), hum()
		if not r or not h then return end
		local bv = Instance.new("BodyVelocity")
		bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		bv.Velocity = Vector3.zero
		bv.Parent = r
		local bg = Instance.new("BodyGyro")
		bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
		bg.P = 9e4
		bg.Parent = r
		saved.flyBV, saved.flyBG = bv, bg
		h.PlatformStand = true
		bind("fly", RunService.Heartbeat, function()
			local cam, h2, r2 = camera(), hum(), root()
			if not (cam and h2 and r2 and bv.Parent) then return end
			local md = h2.MoveDirection
			local look = cam.CFrame.LookVector
			local flat = Vector3.new(look.X, 0, look.Z)
			local fwd = 0
			if flat.Magnitude > 0 then fwd = md:Dot(flat.Unit) end
			local vel = md * S.flySpeed + Vector3.new(0, look.Y * fwd * S.flySpeed, 0)
			bv.Velocity = vel
			bg.CFrame = cam.CFrame
		end)
	end,
	function()
		unbind("fly")
		pcall(function() saved.flyBV:Destroy() end)
		pcall(function() saved.flyBG:Destroy() end)
		local h = hum()
		if h then h.PlatformStand = false end
	end)
tog("Speed Loop",
	function() bind("speedloop", RunService.Heartbeat, function() local h = hum() if h then h.WalkSpeed = S.walk end end) end,
	function() unbind("speedloop") local h = hum() if h then h.WalkSpeed = 16 end end)
tog("Jump Loop",
	function() bind("jumploop", RunService.Heartbeat, function() local h = hum() if h then h.UseJumpPower = true h.JumpPower = S.jump end end) end,
	function() unbind("jumploop") local h = hum() if h then h.JumpPower = 50 end end)
tog("God Mode",
	function() bind("god", RunService.Heartbeat, function() local h = hum() if h and h.Health > 0 then h.Health = h.MaxHealth end end) end,
	function() unbind("god") end)
tog("Anti AFK",
	function()
		bind("afk", LP.Idled, function()
			pcall(function()
				local vu = game:GetService("VirtualUser")
				vu:CaptureController()
				vu:ClickButton2(Vector2.new())
			end)
		end)
	end,
	function() unbind("afk") end)
tog("Fullbright",
	function()
		saveLighting()
		bind("fb", RunService.Heartbeat, function()
			Lighting.Brightness = 2
			Lighting.ClockTime = 14
			Lighting.FogEnd = 1e6
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(178, 178, 178)
			Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
		end)
	end,
	function() unbind("fb") restoreLighting() end)
tog("Sem Neblina",
	function()
		saveLighting()
		bind("nofog", RunService.Heartbeat, function()
			Lighting.FogEnd = 1e9
			Lighting.FogStart = 1e9
		end)
	end,
	function() unbind("nofog") restoreLighting() end)

local function clearEsp(prefix)
	local f = folder()
	for _, c in ipairs(f:GetChildren()) do
		if c.Name:sub(1, #prefix) == prefix then c:Destroy() end
	end
end
tog("ESP Jogadores",
	function()
		local last = 0
		bind("esp", RunService.Heartbeat, function()
			if os.clock() - last < 1 then return end
			last = os.clock()
			local f = folder()
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LP and p.Character then
					local nm = "ESP_" .. p.UserId
					local h = f:FindFirstChild(nm)
					if not h or h.Adornee ~= p.Character then
						if h then h:Destroy() end
						h = Instance.new("Highlight")
						h.Name = nm
						h.FillColor = Color3.fromRGB(255, 60, 60)
						h.OutlineColor = Color3.new(1, 1, 1)
						h.FillTransparency = 0.5
						h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						h.Adornee = p.Character
						h.Parent = f
					end
				end
			end
		end)
	end,
	function() unbind("esp") clearEsp("ESP_") end)
tog("ESP Nomes",
	function()
		local last = 0
		bind("espn", RunService.Heartbeat, function()
			if os.clock() - last < 1 then return end
			last = os.clock()
			local f = folder()
			for _, p in ipairs(Players:GetPlayers()) do
				local head = p ~= LP and p.Character and p.Character:FindFirstChild("Head")
				if head then
					local nm = "NAME_" .. p.UserId
					local b = f:FindFirstChild(nm)
					if not b or b.Adornee ~= head then
						if b then b:Destroy() end
						b = Instance.new("BillboardGui")
						b.Name = nm
						b.Size = UDim2.new(0, 140, 0, 24)
						b.StudsOffset = Vector3.new(0, 2.5, 0)
						b.AlwaysOnTop = true
						b.Adornee = head
						local tl = Instance.new("TextLabel")
						tl.Size = UDim2.fromScale(1, 1)
						tl.BackgroundTransparency = 1
						tl.Text = p.DisplayName
						tl.TextColor3 = Color3.new(1, 1, 1)
						tl.TextStrokeTransparency = 0
						tl.Font = Enum.Font.GothamBold
						tl.TextSize = 14
						tl.Parent = b
						b.Parent = f
					end
				end
			end
		end)
	end,
	function() unbind("espn") clearEsp("NAME_") end)
tog("Click Teleport",
	function()
		local m = LP:GetMouse()
		bind("clicktp", m.Button1Down, function()
			local r = root()
			if r and m.Hit then r.CFrame = CFrame.new(m.Hit.Position + Vector3.new(0, 3, 0)) end
		end)
	end,
	function() unbind("clicktp") end)
tog("Girar",
	function() bind("spin", RunService.Heartbeat, function() local r = root() if r then r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(S.spin), 0) end end) end,
	function() unbind("spin") end)
tog("Anti Void",
	function()
		local safe
		bind("antivoid", RunService.Heartbeat, function()
			local r, h = root(), hum()
			if not r or not h then return end
			if h.FloorMaterial ~= Enum.Material.Air then safe = r.CFrame end
			if safe and r.Position.Y < WS.FallenPartsDestroyHeight + 60 then
				r.AssemblyLinearVelocity = Vector3.zero
				r.CFrame = safe + Vector3.new(0, 4, 0)
			end
		end)
	end,
	function() unbind("antivoid") end)
tog("Congelar",
	function() local r = root() if r then r.Anchored = true end end,
	function() local r = root() if r then r.Anchored = false end end)
tog("Invisivel",
	function()
		saved.invis = saved.invis or {}
		eachPart(function(p)
			if p.Name ~= "HumanoidRootPart" then
				saved.invis[p] = p.Transparency
				p.Transparency = 1
			end
		end)
		local c = LP.Character
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("Decal") then saved.invis[d] = d.Transparency d.Transparency = 1 end
			end
		end
	end,
	function()
		for o, t in pairs(saved.invis or {}) do pcall(function() o.Transparency = t end) end
		saved.invis = {}
	end)
tog("X-Ray",
	function()
		task.spawn(function()
			local c = LP.Character
			local n = 0
			for _, p in ipairs(WS:GetDescendants()) do
				if p:IsA("BasePart") and not (c and p:IsDescendantOf(c)) then
					pcall(function() p.LocalTransparencyModifier = 0.6 end)
					n = n + 1
					if n % 400 == 0 then task.wait() end
				end
			end
		end)
	end,
	function()
		task.spawn(function()
			local n = 0
			for _, p in ipairs(WS:GetDescendants()) do
				if p:IsA("BasePart") then
					pcall(function() p.LocalTransparencyModifier = 0 end)
					n = n + 1
					if n % 400 == 0 then task.wait() end
				end
			end
		end)
	end)
tog("Primeira Pessoa",
	function() LP.CameraMode = Enum.CameraMode.LockFirstPerson end,
	function() LP.CameraMode = Enum.CameraMode.Classic end)
tog("Terceira Pessoa (zoom longe)",
	function() LP.CameraMode = Enum.CameraMode.Classic LP.CameraMaxZoomDistance = 500 LP.CameraMinZoomDistance = 12 end,
	function() LP.CameraMinZoomDistance = 0.5 LP.CameraMaxZoomDistance = 128 end)
tog("Pulo Automatico",
	function() bind("autojump", RunService.Heartbeat, function() local h = hum() if h then h.Jump = true end end) end,
	function() unbind("autojump") end)
tog("Gravidade Baixa",
	function() WS.Gravity = 50 end,
	function() WS.Gravity = origGravity end)
tog("Super Pulo",
	function()
		local h = hum()
		if h then
			saved.jp = { h.UseJumpPower, h.JumpPower }
			h.UseJumpPower = true
			h.JumpPower = 150
		end
	end,
	function()
		local h = hum()
		if h and saved.jp then h.UseJumpPower = saved.jp[1] h.JumpPower = saved.jp[2] end
	end)
tog("Cabeca Grande",
	function()
		local h = hum()
		local sv = h and h:FindFirstChild("HeadScale")
		if sv then
			saved.head = sv.Value
			sv.Value = 3
		else
			local hd = LP.Character and LP.Character:FindFirstChild("Head")
			if hd then saved.headSize = hd.Size hd.Size = hd.Size * 3 end
		end
	end,
	function()
		local h = hum()
		local sv = h and h:FindFirstChild("HeadScale")
		if sv and saved.head then sv.Value = saved.head
		else
			local hd = LP.Character and LP.Character:FindFirstChild("Head")
			if hd and saved.headSize then hd.Size = saved.headSize end
		end
	end)
tog("Arco-iris",
	function()
		saved.colors = saved.colors or {}
		eachPart(function(p) saved.colors[p] = p.Color end)
		bind("rainbow", RunService.Heartbeat, function()
			local col = Color3.fromHSV((os.clock() % 5) / 5, 1, 1)
			eachPart(function(p) p.Color = col end)
		end)
	end,
	function()
		unbind("rainbow")
		for p, c in pairs(saved.colors or {}) do pcall(function() p.Color = c end) end
		saved.colors = {}
	end)
tog("Sempre Dia",
	function() saveLighting() bind("day", RunService.Heartbeat, function() Lighting.ClockTime = 14 end) end,
	function() unbind("day") end)
tog("Sempre Noite",
	function() saveLighting() bind("night", RunService.Heartbeat, function() Lighting.ClockTime = 0 end) end,
	function() unbind("night") end)
tog("Esconder Nomes",
	function()
		bind("hidenames", RunService.Heartbeat, function()
			for _, p in ipairs(Players:GetPlayers()) do
				local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
				if h then h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
			end
		end)
	end,
	function()
		unbind("hidenames")
		for _, p in ipairs(Players:GetPlayers()) do
			local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
			if h then h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer end
		end
	end)
tog("Mostrar Mouse",
	function()
		bind("mouse", RunService.RenderStepped, function()
			UIS.MouseBehavior = Enum.MouseBehavior.Default
			UIS.MouseIconEnabled = true
		end)
	end,
	function() unbind("mouse") end)
tog("Sem Sombras",
	function() saveLighting() Lighting.GlobalShadows = false end,
	function() Lighting.GlobalShadows = saved.light and saved.light.GlobalShadows or true end)
tog("Sem Particulas",
	function()
		saved.fx = saved.fx or {}
		task.spawn(function()
			local n = 0
			for _, d in ipairs(WS:GetDescendants()) do
				if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
					if d.Enabled then
						saved.fx[d] = true
						pcall(function() d.Enabled = false end)
					end
				end
				n = n + 1
				if n % 400 == 0 then task.wait() end
			end
		end)
	end,
	function()
		for d in pairs(saved.fx or {}) do pcall(function() d.Enabled = true end) end
		saved.fx = {}
	end)
tog("Anti Ragdoll",
	function()
		local h = hum()
		if h then
			h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
			h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		end
	end,
	function()
		local h = hum()
		if h then
			h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		end
	end)
tog("Nadar no Ar",
	function()
		WS.Gravity = 0
		bind("airswim", RunService.Heartbeat, function()
			local h = hum()
			if h then h:ChangeState(Enum.HumanoidStateType.Swimming) end
		end)
	end,
	function() unbind("airswim") WS.Gravity = origGravity end)
tog("Contador FPS",
	function()
		local g = Instance.new("ScreenGui")
		g.Name = "NinjaFPS"
		g.ResetOnSpawn = false
		pcall(function() g.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
		if not g.Parent then g.Parent = LP:WaitForChild("PlayerGui") end
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(0, 90, 0, 24)
		l.Position = UDim2.new(1, -100, 0, 6)
		l.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
		l.BackgroundTransparency = 0.3
		l.TextColor3 = Color3.fromRGB(120, 255, 140)
		l.Font = Enum.Font.GothamBold
		l.TextSize = 14
		l.Text = "FPS"
		l.Parent = g
		Instance.new("UICorner", l)
		saved.fpsGui = g
		local frames, t0 = 0, os.clock()
		bind("fps", RunService.RenderStepped, function()
			frames = frames + 1
			if os.clock() - t0 >= 0.5 then
				l.Text = "FPS " .. math.floor(frames / (os.clock() - t0))
				frames, t0 = 0, os.clock()
			end
		end)
	end,
	function() unbind("fps") pcall(function() saved.fpsGui:Destroy() end) end)
tog("Esconder Interface",
	function() pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false) end) end,
	function() pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true) end) end)
tog("Sem Gravidade",
	function() WS.Gravity = 0 end,
	function() WS.Gravity = origGravity end)
tog("Neon",
	function()
		saved.mats = saved.mats or {}
		eachPart(function(p) saved.mats[p] = p.Material p.Material = Enum.Material.Neon end)
	end,
	function()
		for p, m in pairs(saved.mats or {}) do pcall(function() p.Material = m end) end
		saved.mats = {}
	end)

-- ===== 32 BOTOES =====
btn("Resetar Personagem", function() local h = hum() if h then h.Health = 0 end end)
btn("Rejoin", function() game:GetService("TeleportService"):Teleport(game.PlaceId, LP) end)
btn("Server Hop", function()
	local ok, res = pcall(function()
		local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
		return game:GetService("HttpService"):JSONDecode(game:HttpGet(url))
	end)
	if ok and res and res.data then
		for _, s in ipairs(res.data) do
			if s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers then
				game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, s.id, LP)
				return
			end
		end
		toast("Nenhum servidor livre")
	else
		toast("Falha ao listar servidores")
	end
end)
btn("Copiar Posicao", function()
	local r = root()
	if r then
		local v = r.Position
		setClip(string.format("CFrame.new(%.3f, %.3f, %.3f)", v.X, v.Y, v.Z))
	end
end)
btn("Copiar PlaceId", function() setClip(game.PlaceId) end)
btn("Copiar JobId", function() setClip(game.JobId) end)
btn("Copiar UserId", function() setClip(LP.UserId) end)
btn("Copiar Link do Jogo", function() setClip("https://www.roblox.com/games/" .. game.PlaceId) end)
btn("Resetar WalkSpeed", function() local h = hum() if h then h.WalkSpeed = 16 end end)
btn("Resetar JumpPower", function() local h = hum() if h then h.UseJumpPower = true h.JumpPower = 50 end end)
btn("Resetar Gravidade", function() WS.Gravity = 196.2 end)
btn("Resetar FOV", function() local c = camera() if c then c.FieldOfView = 70 end end)
btn("Resetar Iluminacao", function() restoreLighting() end)
btn("Resetar Escala do Corpo", function()
	local h = hum()
	if not h then return end
	for _, n in ipairs({ "HeadScale", "BodyHeightScale", "BodyWidthScale", "BodyDepthScale" }) do
		local sv = h:FindFirstChild(n)
		if sv then sv.Value = 1 end
	end
end)
btn("Resetar Camera", function()
	local c, h = camera(), hum()
	if c and h then c.CameraSubject = h end
	LP.CameraMode = Enum.CameraMode.Classic
	LP.CameraMinZoomDistance = 0.5
	LP.CameraMaxZoomDistance = 128
end)
btn("Desancorar Tudo", function()
	task.spawn(function()
		local n = 0
		for _, p in ipairs(WS:GetDescendants()) do
			if p:IsA("BasePart") and p.Anchored and not (LP.Character and p:IsDescendantOf(LP.Character)) then
				pcall(function() p.Anchored = false end)
			end
			n = n + 1
			if n % 400 == 0 then task.wait() end
		end
	end)
end)
btn("Ir ao Spawn", function()
	local r = root()
	local sp
	for _, d in ipairs(WS:GetDescendants()) do
		if d:IsA("SpawnLocation") then sp = d break end
	end
	if r and sp then r.CFrame = sp.CFrame + Vector3.new(0, 5, 0) else toast("Spawn nao encontrado") end
end)
btn("Ir Jogador Aleatorio", function()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then list[#list + 1] = p end
	end
	local r = root()
	if r and #list > 0 then
		r.CFrame = list[math.random(1, #list)].Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
	else
		toast("Ninguem para ir")
	end
end)
btn("Sentar", function() local h = hum() if h then h.Sit = true end end)
btn("Pular", function() local h = hum() if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end)
btn("Remover Acessorios", function()
	local h = hum()
	if h then pcall(function() h:RemoveAccessories() end) end
end)
btn("Equipar Todas Tools", function()
	local bp, c = LP:FindFirstChildOfClass("Backpack"), LP.Character
	if bp and c then
		for _, t in ipairs(bp:GetChildren()) do
			if t:IsA("Tool") then t.Parent = c end
		end
	end
end)
btn("Guardar Todas Tools", function() local h = hum() if h then h:UnequipTools() end end)
btn("Remover Neblina e Atmosfera", function()
	Lighting.FogEnd = 1e9
	Lighting.FogStart = 1e9
	for _, d in ipairs(Lighting:GetChildren()) do
		if d:IsA("Atmosphere") then d:Destroy() end
	end
end)
btn("Remover Ceu", function()
	for _, d in ipairs(Lighting:GetChildren()) do
		if d:IsA("Sky") then d:Destroy() end
	end
end)
btn("Parar Todos Sons", function()
	for _, d in ipairs(game:GetDescendants()) do
		if d:IsA("Sound") then pcall(function() d:Stop() end) end
	end
end)
btn("Mutar Jogo", function()
	pcall(function() UserSettings():GetService("UserGameSettings").MasterVolume = 0 end)
end)
btn("Mostrar Interface", function()
	pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true) end)
end)
btn("Listar Jogadores (console)", function()
	for _, p in ipairs(Players:GetPlayers()) do print(p.DisplayName .. " (@" .. p.Name .. ") id " .. p.UserId) end
	toast("Lista no console (F9)")
end)
btn("Copiar Nomes dos Jogadores", function()
	local t = {}
	for _, p in ipairs(Players:GetPlayers()) do t[#t + 1] = p.Name end
	setClip(table.concat(t, ", "))
end)
btn("Apagar Efeitos", function()
	for _, d in ipairs(Lighting:GetChildren()) do
		if d:IsA("PostEffect") or d:IsA("BlurEffect") or d:IsA("ColorCorrectionEffect") or d:IsA("SunRaysEffect") or d:IsA("BloomEffect") then
			d:Destroy()
		end
	end
end)
btn("Tornar Mapa Liso", function()
	task.spawn(function()
		local n = 0
		for _, p in ipairs(WS:GetDescendants()) do
			if p:IsA("BasePart") then
				pcall(function() p.Material = Enum.Material.SmoothPlastic end)
				n = n + 1
				if n % 400 == 0 then task.wait() end
			end
		end
	end)
end)

-- ================= ABA 8 =================
A.section(8, "Campos de texto (digite e confirme)")
for _, e in ipairs(U) do
	if e.kind == "input" then
		A.input(8, e.name, e.hint, function(t) pcall(e.fn, t) end)
	end
end
A.section(8, "Toggles")
for _, e in ipairs(U) do
	if e.kind == "toggle" then
		A.switch(8, e.name, function(v)
			e.state = v and true or false
			local ok, err = pcall(v and e.on or e.off)
			if not ok then toast("Erro: " .. tostring(err):sub(1, 50)) end
		end)
	end
end
A.section(8, "Botoes")
for _, e in ipairs(U) do
	if e.kind == "button" then
		A.btn(8, e.name, function()
			local ok, err = pcall(e.fn)
			if not ok then toast("Erro: " .. tostring(err):sub(1, 50)) end
		end)
	end
end

-- ================= NINJA EXPLORER (tela cheia) =================
local BG = Color3.fromRGB(12, 12, 18)
local PANEL = Color3.fromRGB(24, 24, 34)
local CARD = Color3.fromRGB(32, 32, 46)
local ACC = Color3.fromRGB(185, 185, 195)
local OKC = Color3.fromRGB(120, 120, 130)
local ERRC = Color3.fromRGB(70, 70, 76)

local function tw(o, t, props, style, dir)
	local tween = TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	tween:Play()
	return tween
end
local function corner(o, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = o
	return c
end
local function guiParent()
	local ok, h = pcall(function() return gethui and gethui() end)
	if ok and h then return h end
	local t = Instance.new("Folder")
	local ok2 = pcall(function() t.Parent = game:GetService("CoreGui") end)
	pcall(function() t:Destroy() end)
	if ok2 then return game:GetService("CoreGui") end
	return LP:WaitForChild("PlayerGui")
end

local function gather()
	local list = {}
	for _, t in ipairs({ 1, 2, 3, 7 }) do
		local ok, es = pcall(A.entries, t)
		if ok and es then
			for _, e in ipairs(es) do
				list[#list + 1] = { tab = t, name = clean(e.text), cb = e.cb }
			end
		end
	end
	for _, e in ipairs(U) do
		list[#list + 1] = { tab = 8, name = e.name, util = e }
	end
	return list
end

local explorer = nil
local PANEL = { [4] = true, [5] = true, [6] = true }
local hubGuiRef = nil
local function openExplorer(query, filter)
	if explorer then pcall(explorer.destroy, true) end
	query = tostring(query or "")
	filter = filter or "all"

	local destroyed, busy, minimized = false, false, false
	local myConns = {}
	local function keep(c) myConns[#myConns + 1] = c return c end

	local gui = Instance.new("ScreenGui")
	gui.Name = "NinjaExplorer"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 998
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = guiParent()

	local root0 = Instance.new("CanvasGroup")
	root0.AnchorPoint = Vector2.new(0.5, 0.5)
	root0.Position = UDim2.fromScale(0.5, 0.5)
	root0.Size = UDim2.fromScale(1, 1)
	root0.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	root0.BackgroundTransparency = 0.18
	root0.BorderSizePixel = 0
	root0.GroupTransparency = 1
	root0.Parent = gui
	local scale = Instance.new("UIScale")
	scale.Scale = 0.92
	scale.Parent = root0
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Color = ACC
	stroke.Parent = root0

	-- barra superior
	local top = Instance.new("Frame")
	top.Size = UDim2.new(1, 0, 0, 52)
	top.BackgroundColor3 = PANEL
	top.BorderSizePixel = 0
	top.Parent = root0
	local topGrad = Instance.new("UIGradient")
	topGrad.Color = ColorSequence.new(Color3.fromRGB(50, 50, 56), Color3.fromRGB(14, 14, 18))
	topGrad.Parent = top

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(0, 104, 1, 0)
	title.Position = UDim2.new(0, 10, 0, 0)
	title.BackgroundTransparency = 1
	title.Text = ""
	title.TextColor3 = Color3.new(1, 1, 1)
	title.Font = Enum.Font.GothamBlack
	title.TextSize = 17
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = top

	local search = Instance.new("TextBox")
	search.Size = UDim2.new(1, -160 - 96, 0, 36)
	search.Position = UDim2.new(0, 160, 0.5, -18)
	search.BackgroundColor3 = CARD
	search.BorderSizePixel = 0
	search.PlaceholderText = "Pesquisar script..."
	search.PlaceholderColor3 = Color3.fromRGB(140, 140, 160)
	search.Text = query
	search.TextColor3 = Color3.new(1, 1, 1)
	search.Font = Enum.Font.GothamMedium
	search.TextSize = 14
	search.ClearTextOnFocus = false
	search.TextXAlignment = Enum.TextXAlignment.Left
	search.Parent = top
	corner(search, 10)
	local sp = Instance.new("UIPadding")
	sp.PaddingLeft = UDim.new(0, 10)
	sp.Parent = search

	local function topBtn(txt, xOff, color)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, 38, 0, 36)
		b.Position = UDim2.new(1, xOff, 0.5, -18)
		b.BackgroundColor3 = color
		b.BorderSizePixel = 0
		b.Text = txt
		b.TextColor3 = Color3.new(1, 1, 1)
		b.Font = Enum.Font.GothamBlack
		b.TextSize = 18
		b.AutoButtonColor = false
		b.Parent = top
		corner(b, 10)
		local us = Instance.new("UIScale")
		us.Parent = b
		keep(b.MouseEnter:Connect(function() tw(us, 0.12, { Scale = 1.08 }) end))
		keep(b.MouseLeave:Connect(function() tw(us, 0.12, { Scale = 1 }) end))
		return b, us
	end
	local closeBtn = topBtn("X", -46, ERRC)
	local minBtn = topBtn("-", -90, Color3.fromRGB(60, 60, 84))

	-- perfil compacto no canto (foto, nome, subnome)
	local avatar = Instance.new("ImageLabel")
	avatar.Size = UDim2.new(0, 38, 0, 38)
	avatar.Position = UDim2.new(0, 8, 0.5, -19)
	avatar.BackgroundColor3 = CARD
	avatar.BorderSizePixel = 0
	avatar.Image = ""
	avatar.ScaleType = Enum.ScaleType.Crop
	avatar.Parent = top
	corner(avatar, 19)
	local avStroke = Instance.new("UIStroke")
	avStroke.Thickness = 2
	avStroke.Color = ACC
	avStroke.Parent = avatar
	task.spawn(function()
		local ok, img = pcall(function()
			return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok and img and not destroyed then
			avatar.Image = img
			avatar.ImageTransparency = 1
			tw(avatar, 0.5, { ImageTransparency = 0 })
		end
	end)
	local nameL = Instance.new("TextLabel")
	nameL.Size = UDim2.new(0, 100, 0, 20)
	nameL.Position = UDim2.new(0, 52, 0, 7)
	nameL.BackgroundTransparency = 1
	nameL.Text = LP.DisplayName
	nameL.TextColor3 = Color3.new(1, 1, 1)
	nameL.Font = Enum.Font.GothamBlack
	nameL.TextSize = 14
	nameL.TextXAlignment = Enum.TextXAlignment.Left
	nameL.TextTruncate = Enum.TextTruncate.AtEnd
	nameL.Parent = top
	local subL = Instance.new("TextLabel")
	subL.Size = UDim2.new(0, 100, 0, 16)
	subL.Position = UDim2.new(0, 52, 0, 28)
	subL.BackgroundTransparency = 1
	subL.Text = "@" .. LP.Name
	subL.TextColor3 = Color3.fromRGB(165, 165, 175)
	subL.Font = Enum.Font.GothamMedium
	subL.TextSize = 11
	subL.TextXAlignment = Enum.TextXAlignment.Left
	subL.TextTruncate = Enum.TextTruncate.AtEnd
	subL.Parent = top

	-- chips de filtro
	local chips = Instance.new("ScrollingFrame")
	chips.Size = UDim2.new(1, -16, 0, 36)
	chips.Position = UDim2.new(0, 8, 0, 58)
	chips.BackgroundTransparency = 1
	chips.BorderSizePixel = 0
	chips.ScrollBarThickness = 0
	chips.ScrollingDirection = Enum.ScrollingDirection.X
	chips.AutomaticCanvasSize = Enum.AutomaticSize.X
	chips.CanvasSize = UDim2.new(0, 0, 0, 0)
	chips.Parent = root0
	local cl = Instance.new("UIListLayout")
	cl.FillDirection = Enum.FillDirection.Horizontal
	cl.Padding = UDim.new(0, 8)
	cl.VerticalAlignment = Enum.VerticalAlignment.Center
	cl.Parent = chips

	local status = Instance.new("TextLabel")
	status.Size = UDim2.new(1, -16, 0, 18)
	status.Position = UDim2.new(0, 8, 0, 96)
	status.BackgroundTransparency = 1
	status.TextColor3 = Color3.fromRGB(170, 170, 190)
	status.Font = Enum.Font.Gotham
	status.TextSize = 12
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.Text = ""
	status.Parent = root0

	local grid = Instance.new("ScrollingFrame")
	grid.Size = UDim2.new(1, -16, 1, -124)
	grid.Position = UDim2.new(0, 8, 0, 118)
	grid.BackgroundTransparency = 1
	grid.BorderSizePixel = 0
	grid.ScrollBarThickness = 5
	grid.ScrollBarImageColor3 = ACC
	grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
	grid.CanvasSize = UDim2.new(0, 0, 0, 0)
	grid.Parent = root0
	local gl = Instance.new("UIGridLayout")
	gl.CellPadding = UDim2.new(0, 8, 0, 8)
	gl.CellSize = UDim2.new(0, 160, 0, 58)
	gl.SortOrder = Enum.SortOrder.LayoutOrder
	gl.Parent = grid


	-- ===== paineis nativos: 4 Executor, 5 Salvos, 6 Buscar =====
	local HttpService = game:GetService("HttpService")
	local panels = {}
	local function newPanel(p)
		local f = Instance.new("ScrollingFrame")
		f.Size = UDim2.new(1, -16, 1, -124)
		f.Position = UDim2.new(0, 8, 0, 118)
		f.BackgroundTransparency = 1
		f.BorderSizePixel = 0
		f.ScrollBarThickness = 5
		f.ScrollBarImageColor3 = ACC
		f.AutomaticCanvasSize = Enum.AutomaticSize.Y
		f.CanvasSize = UDim2.new(0, 0, 0, 0)
		f.Visible = false
		f.Parent = root0
		local l = Instance.new("UIListLayout")
		l.Padding = UDim.new(0, 8)
		l.SortOrder = Enum.SortOrder.LayoutOrder
		l.Parent = f
		panels[p] = f
		return f
	end
	local function pBox(parent, ph, h, multi)
		local t = Instance.new("TextBox")
		t.Size = UDim2.new(1, -8, 0, h)
		t.BackgroundColor3 = CARD
		t.BorderSizePixel = 0
		t.PlaceholderText = ph
		t.PlaceholderColor3 = Color3.fromRGB(140, 140, 160)
		t.Text = ""
		t.TextColor3 = Color3.new(1, 1, 1)
		t.Font = Enum.Font.Code
		t.TextSize = 13
		t.ClearTextOnFocus = false
		t.MultiLine = multi or false
		t.TextWrapped = multi or false
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.TextYAlignment = multi and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
		t.Parent = parent
		corner(t, 10)
		local pd = Instance.new("UIPadding")
		pd.PaddingLeft = UDim.new(0, 10)
		pd.PaddingTop = UDim.new(0, multi and 8 or 0)
		pd.Parent = t
		return t
	end
	local function pBtn(parent, text, cb)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, -8, 0, 40)
		b.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
		b.BorderSizePixel = 0
		b.Text = text
		b.TextColor3 = Color3.new(1, 1, 1)
		b.Font = Enum.Font.GothamBold
		b.TextSize = 14
		b.AutoButtonColor = true
		b.Parent = parent
		corner(b, 10)
		keep(b.Activated:Connect(function() local ok, e = pcall(cb, b) if not ok then toast("Erro: " .. tostring(e):sub(1, 60)) end end))
		return b
	end
	local function pLabel(parent, text)
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(1, -8, 0, 20)
		l.BackgroundTransparency = 1
		l.Text = text
		l.TextColor3 = Color3.fromRGB(170, 170, 190)
		l.Font = Enum.Font.GothamBold
		l.TextSize = 12
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Parent = parent
		return l
	end
	local function runText(text)
		text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		if text == "" then toast("Campo vazio") return end
		task.spawn(function()
			local code = text
			if text:match("^https?://%S+$") then
				local ok, res = pcall(function() return game:HttpGet(text) end)
				if not ok or not res or res == "" then toast("Falha ao baixar a URL") return end
				code = res
			end
			local fn, err = loadstring(code)
			if not fn then toast("Erro: " .. tostring(err):sub(1, 70)) return end
			local ok2, e2 = pcall(fn)
			if ok2 then toast("Executado!") else toast("Erro: " .. tostring(e2):sub(1, 70)) end
		end)
	end

	-- aba 4: executor
	local okPanel = pcall(function()
		local p = newPanel(4)
		pLabel(p, "Cole um loadstring, URL ou codigo Lua")
		local box = pBox(p, "Codigo / URL", 170, true)
		pBtn(p, "Executar", function() runText(box.Text) end)
		pBtn(p, "Limpar", function() box.Text = "" end)
		pBtn(p, "Copiar", function() if setclipboard then setclipboard(box.Text) toast("Copiado!") end end)
	end)

	-- aba 5: salvos
	local okPanel = pcall(function()
		local SAVE_FILE = "NinjaTela_scripts.json"
		local list = {}
		pcall(function()
			if isfile and readfile and isfile(SAVE_FILE) then
				local d = HttpService:JSONDecode(readfile(SAVE_FILE))
				if type(d) == "table" then list = d end
			end
		end)
		local p = newPanel(5)
		pLabel(p, "Novo script")
		local nameBox = pBox(p, "Nome do script", 38, false)
		local codeBox = pBox(p, "Codigo / loadstring / URL", 110, true)
		local delMode = false
		local listFrame = Instance.new("Frame")
		listFrame.Size = UDim2.new(1, -8, 0, 0)
		listFrame.AutomaticSize = Enum.AutomaticSize.Y
		listFrame.BackgroundTransparency = 1
		listFrame.LayoutOrder = 50
		listFrame.Parent = p
		local ll = Instance.new("UIListLayout")
		ll.Padding = UDim.new(0, 6)
		ll.Parent = listFrame
		local function persist()
			pcall(function() if writefile then writefile(SAVE_FILE, HttpService:JSONEncode(list)) end end)
		end
		local function refresh()
			for _, c in ipairs(listFrame:GetChildren()) do
				if c:IsA("TextButton") then c:Destroy() end
			end
			for i, it in ipairs(list) do
				local b = Instance.new("TextButton")
				b.Size = UDim2.new(1, 0, 0, 40)
				b.BackgroundColor3 = CARD
				b.BorderSizePixel = 0
				b.Text = it.name
				b.TextColor3 = Color3.new(1, 1, 1)
				b.Font = Enum.Font.GothamBold
				b.TextSize = 13
				b.Parent = listFrame
				corner(b, 10)
				keep(b.Activated:Connect(function()
					if delMode then
						table.remove(list, i)
						persist()
						refresh()
					else
						runText(it.code)
					end
				end))
			end
		end
		pBtn(p, "+ Salvar script", function()
			if nameBox.Text == "" or codeBox.Text == "" then toast("Preencha nome e codigo") return end
			table.insert(list, { name = nameBox.Text, code = codeBox.Text })
			persist()
			nameBox.Text, codeBox.Text = "", ""
			refresh()
			toast("Salvo!")
		end)
		pBtn(p, "Modo excluir: OFF", function(b)
			delMode = not delMode
			b.Text = "Modo excluir: " .. (delMode and "ON (toque no script para apagar)" or "OFF")
			b.BackgroundColor3 = delMode and Color3.fromRGB(110, 50, 50) or Color3.fromRGB(60, 60, 70)
		end)
		pLabel(p, "Meus scripts (toque para executar)").LayoutOrder = 49
		refresh()
	end)

	-- aba 6: buscar na ScriptBlox
	local okPanel = pcall(function()
		local p = newPanel(6)
		pLabel(p, "Buscar na ScriptBlox")
		local q = pBox(p, "Nome do script", 38, false)
		local statusL = pLabel(p, "")
		local resFrame = Instance.new("Frame")
		resFrame.Size = UDim2.new(1, -8, 0, 0)
		resFrame.AutomaticSize = Enum.AutomaticSize.Y
		resFrame.BackgroundTransparency = 1
		resFrame.LayoutOrder = 50
		resFrame.Parent = p
		local rl = Instance.new("UIListLayout")
		rl.Padding = UDim.new(0, 6)
		rl.Parent = resFrame
		local searching = false
		pBtn(p, "Buscar", function()
			if searching then return end
			local term = q.Text
			if term == "" then toast("Digite algo") return end
			searching = true
			statusL.Text = "Buscando..."
			task.spawn(function()
				local ok, data = pcall(function()
					local url = "https://scriptblox.com/api/script/search?q=" .. HttpService:UrlEncode(term) .. "&max=20"
					return HttpService:JSONDecode(game:HttpGet(url))
				end)
				searching = false
				if destroyed then return end
				for _, c in ipairs(resFrame:GetChildren()) do
					if c:IsA("TextButton") then c:Destroy() end
				end
				local scripts = ok and data and data.result and data.result.scripts
				if not scripts or #scripts == 0 then statusL.Text = "Nenhum resultado" return end
				statusL.Text = #scripts .. " resultado(s) - toque para executar"
				for _, sc in ipairs(scripts) do
					local b = Instance.new("TextButton")
					b.Size = UDim2.new(1, 0, 0, 40)
					b.BackgroundColor3 = CARD
					b.BorderSizePixel = 0
					b.Text = clean(sc.title or "?")
					b.TextColor3 = Color3.new(1, 1, 1)
					b.Font = Enum.Font.GothamBold
					b.TextSize = 13
					b.TextTruncate = Enum.TextTruncate.AtEnd
					b.Parent = resFrame
					corner(b, 10)
					keep(b.Activated:Connect(function()
						if sc.slug then runText("https://scriptblox.com/raw/" .. sc.slug)
						elseif sc.script then runText(sc.script) end
					end))
				end
			end)
		end)
		pLabel(p, "Resultados").LayoutOrder = 49
	end)

	local function relayout()
		local w = grid.AbsoluteSize.X - 8
		if w <= 0 then return end
		local cols = math.max(1, math.floor(w / 170))
		local cw = math.floor((w - 8 * (cols - 1)) / cols)
		gl.CellSize = UDim2.new(0, cw, 0, 58)
	end
	keep(grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout))
	relayout()

	-- botao flutuante (restaurar)
	local fab = Instance.new("TextButton")
	fab.Size = UDim2.new(0, 0, 0, 0)
	fab.AnchorPoint = Vector2.new(0, 0)
	fab.Position = UDim2.new(1, -76, 0.5, -28)
	fab.BackgroundColor3 = ACC
	fab.BorderSizePixel = 0
	fab.Text = "N"
	fab.TextColor3 = Color3.new(1, 1, 1)
	fab.Font = Enum.Font.GothamBlack
	fab.TextSize = 24
	fab.AutoButtonColor = false
	fab.Visible = false
	fab.ZIndex = 5
	fab.Parent = gui
	corner(fab, 28)
	local fabStroke = Instance.new("UIStroke")
	fabStroke.Thickness = 2
	fabStroke.Color = Color3.new(1, 1, 1)
	fabStroke.Parent = fab
	fab.Text = ""
	local fabImg = Instance.new("ImageLabel")
	fabImg.Size = UDim2.fromScale(1, 1)
	fabImg.BackgroundTransparency = 1
	fabImg.ScaleType = Enum.ScaleType.Crop
	fabImg.Image = ""
	fabImg.ZIndex = 5
	fabImg.Parent = fab
	corner(fabImg, 28)
	task.spawn(function()
		local ok, img = pcall(function()
			return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok and img and fabImg.Parent then fabImg.Image = img end
	end)

	-- estado / render
	local cur = { filter = filter, query = query }
	local token, searchTick = 0, 0
	local chipBtns = {}
	local all = gather()
	local counts = { all = #all, [1] = 0, [2] = 0, [3] = 0, [7] = 0, [8] = 0 }
	for _, it in ipairs(all) do counts[it.tab] = (counts[it.tab] or 0) + 1 end

	local function paintChips()
		for key, b in pairs(chipBtns) do
			local on = (key == cur.filter)
			tw(b, 0.18, { BackgroundColor3 = on and ACC or CARD })
		end
	end

	local render
	local chipDefs = { { "all", "Todas" }, { 1, "ABA 1" }, { 2, "ABA 2" }, { 3, "ABA 3" }, { 4, "EXECUTOR" }, { 5, "SALVOS" }, { 6, "BUSCAR" }, { 7, "ABA 7" }, { 8, "ABA 8" } }
	for _, d in ipairs(chipDefs) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, 96, 0, 30)
		b.BackgroundColor3 = CARD
		b.BorderSizePixel = 0
		b.Text = PANEL[d[1]] and d[2] or (d[2] .. " (" .. tostring(counts[d[1]] or 0) .. ")")
		b.TextColor3 = Color3.new(1, 1, 1)
		b.Font = Enum.Font.GothamBold
		b.TextSize = 12
		b.AutoButtonColor = false
		b.Parent = chips
		corner(b, 15)
		chipBtns[d[1]] = b
		keep(b.Activated:Connect(function()
			cur.filter = d[1]
			paintChips()
			render()
		end))
	end
	paintChips()

	local function tagText(it)
		if it.util then
			if it.util.kind == "toggle" then return "ABA 8 | " .. (it.util.state and "ON" or "OFF") end
			if it.util.kind == "input" then return "ABA 8 | valor " .. tostring(it.util.default) end
			return "ABA 8 | botao"
		end
		return "ABA " .. it.tab
	end

	local minimize

	local function buildCard(it, idx, animate)
		local c = Instance.new("TextButton")
		c.Name = "Card"
		c.LayoutOrder = idx
		c.BackgroundColor3 = CARD
		c.BorderSizePixel = 0
		c.AutoButtonColor = false
		c.Text = it.name
		c.TextColor3 = Color3.new(1, 1, 1)
		c.Font = Enum.Font.GothamBold
		c.TextSize = 13
		c.TextWrapped = true
		c.TextXAlignment = Enum.TextXAlignment.Left
		c.TextYAlignment = Enum.TextYAlignment.Top
		corner(c, 10)
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 10)
		pad.PaddingRight = UDim.new(0, 8)
		pad.PaddingTop = UDim.new(0, 7)
		pad.Parent = c
		local cs = Instance.new("UIStroke")
		cs.Thickness = 1
		cs.Color = Color3.fromRGB(60, 60, 84)
		cs.Parent = c
		local us = Instance.new("UIScale")
		us.Parent = c
		local tag = Instance.new("TextLabel")
		tag.Size = UDim2.new(1, 0, 0, 14)
		tag.Position = UDim2.new(0, 0, 1, -20)
		tag.BackgroundTransparency = 1
		tag.Text = tagText(it)
		tag.TextColor3 = ACC
		tag.Font = Enum.Font.GothamBold
		tag.TextSize = 10
		tag.TextXAlignment = Enum.TextXAlignment.Left
		tag.Parent = c

		if animate then
			c.BackgroundTransparency = 1
			c.TextTransparency = 1
			cs.Transparency = 1
			tag.TextTransparency = 1
			us.Scale = 0.85
			tw(c, 0.28, { BackgroundTransparency = 0, TextTransparency = 0 })
			tw(cs, 0.28, { Transparency = 0 })
			tw(tag, 0.28, { TextTransparency = 0 })
			tw(us, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
		end

		keep(c.MouseEnter:Connect(function() tw(us, 0.12, { Scale = 1.04 }) tw(cs, 0.12, { Color = ACC }) end))
		keep(c.MouseLeave:Connect(function() tw(us, 0.12, { Scale = 1 }) tw(cs, 0.12, { Color = Color3.fromRGB(60, 60, 84) }) end))

		local running = false
		keep(c.Activated:Connect(function()
			if running then return end
			running = true
			tw(us, 0.08, { Scale = 0.93 })
			task.delay(0.1, function() if not destroyed then tw(us, 0.15, { Scale = 1 }, Enum.EasingStyle.Back) end end)
			task.spawn(function()
				local ok, err = true, nil
				if it.util then
					local e = it.util
					if e.kind == "toggle" then
						e.state = not e.state
						ok, err = pcall(e.state and e.on or e.off)
					elseif e.kind == "input" then
						ok, err = pcall(e.fn, e.default)
					else
						ok, err = pcall(e.fn)
					end
				else
					ok, err = pcall(it.cb)
				end
				if destroyed then running = false return end
				tag.Text = tagText(it)
				if not ok then toast("Erro: " .. tostring(err):sub(1, 50)) end
				tw(c, 0.15, { BackgroundColor3 = ok and OKC or ERRC })
				task.wait(0.35)
				if not destroyed then tw(c, 0.3, { BackgroundColor3 = CARD }) end
				running = false
				-- scripts de outras abas abrem a propria UI: minimiza o explorador
				if ok and not it.util and not destroyed and not minimized then
					task.wait(0.4)
					if not destroyed and not minimized then minimize() end
				end
			end)
		end))
		c.Parent = grid
		return c
	end

	render = function()
		token = token + 1
		local my = token
		local isPanel = PANEL[cur.filter] and true or false
		grid.Visible = not isPanel
		for p, f in pairs(panels) do f.Visible = (cur.filter == p) end
		if isPanel then
			status.Text = ({ [4] = "Executor", [5] = "Scripts salvos", [6] = "Buscar scripts" })[cur.filter] or ""
			return
		end
		for _, ch in ipairs(grid:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		grid.CanvasPosition = Vector2.new(0, 0)
		local q = search.Text:lower()
		local matches = {}
		for _, it in ipairs(all) do
			if (cur.filter == "all" or it.tab == cur.filter) and (q == "" or it.name:lower():find(q, 1, true)) then
				matches[#matches + 1] = it
			end
		end
		status.Text = #matches .. " script(s)" .. (q ~= "" and (' para "' .. search.Text .. '"') or "")
		task.spawn(function()
			for idx, it in ipairs(matches) do
				if destroyed or my ~= token then return end
				buildCard(it, idx, idx <= 40)
				if idx <= 40 then task.wait(0.012) elseif idx % 25 == 0 then task.wait() end
			end
		end)
	end

	keep(search:GetPropertyChangedSignal("Text"):Connect(function()
		searchTick = searchTick + 1
		local my = searchTick
		task.delay(0.25, function()
			if not destroyed and my == searchTick then render() end
		end)
	end))

	-- minimizar / restaurar / fechar
	minimize = function()
		if busy or destroyed or minimized then return end
		busy = true
		pcall(function() search:ReleaseFocus() end)
		tw(root0, 0.25, { GroupTransparency = 1 })
		tw(scale, 0.25, { Scale = 0.85 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.delay(0.27, function()
			if destroyed then return end
			root0.Visible = false
			minimized = true
			fab.Visible = true
			fab.Size = UDim2.new(0, 0, 0, 0)
			tw(fab, 0.3, { Size = UDim2.new(0, 56, 0, 56) }, Enum.EasingStyle.Back)
			busy = false
		end)
	end
	local function restore()
		if busy or destroyed or not minimized then return end
		busy = true
		tw(fab, 0.2, { Size = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.delay(0.2, function()
			if destroyed then return end
			fab.Visible = false
			root0.Visible = true
			minimized = false
			scale.Scale = 0.88
			root0.GroupTransparency = 1
			tw(root0, 0.3, { GroupTransparency = 0 })
			tw(scale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
			task.delay(0.36, function() busy = false end)
		end)
	end

	local function destroy(instant)
		if destroyed then return end
		destroyed = true
		explorer = nil
		for _, c in ipairs(myConns) do pcall(function() c:Disconnect() end) end
		if not instant and hubGuiRef then pcall(function() hubGuiRef:Destroy() end) end
		if instant then
			pcall(function() gui:Destroy() end)
		else
			pcall(function()
				tw(root0, 0.22, { GroupTransparency = 1 })
				tw(scale, 0.22, { Scale = 0.9 })
				tw(fab, 0.2, { Size = UDim2.new(0, 0, 0, 0) })
			end)
			task.delay(0.26, function() pcall(function() gui:Destroy() end) end)
		end
	end

	keep(minBtn.Activated:Connect(minimize))
	keep(closeBtn.Activated:Connect(function() destroy(false) end))

	-- botao flutuante arrastavel (toque = restaurar)
	local dragging, moved, dragStart, startAbs = false, false, nil, nil
	keep(fab.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging, moved = true, false
			dragStart = input.Position
			startAbs = fab.AbsolutePosition
			tw(fab, 0.1, { BackgroundColor3 = Color3.fromRGB(235, 235, 240) })
			local ch
			ch = input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					if ch then ch:Disconnect() end
					dragging = false
					if not destroyed then tw(fab, 0.15, { BackgroundColor3 = ACC }) end
					if not moved then restore() end
				end
			end)
		end
	end))
	keep(UIS.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			if d.Magnitude > 6 then moved = true end
			if moved then
				local sz = gui.AbsoluteSize
				local x = math.clamp(startAbs.X + d.X, 0, math.max(0, sz.X - fab.AbsoluteSize.X))
				local y = math.clamp(startAbs.Y + d.Y, 0, math.max(0, sz.Y - fab.AbsoluteSize.Y))
				fab.Position = UDim2.fromOffset(x, y)
			end
		end
	end))

	-- borda e barra animadas
	local t0 = os.clock()
	local anim
	anim = RunService.Heartbeat:Connect(function()
		if destroyed then anim:Disconnect() return end
		local t = os.clock() - t0
		stroke.Color = Color3.fromHSV(0, 0, 0.45 + 0.35 * (math.sin(t * 2) * 0.5 + 0.5))
		topGrad.Rotation = (t * 30) % 360
		avStroke.Color = Color3.fromHSV(0, 0, 0.5 + 0.35 * (math.sin(t * 3) * 0.5 + 0.5))
		if minimized then
			fabStroke.Transparency = 0.5 + 0.5 * math.sin(t * 4)
		end
	end)
	keep(anim)

	explorer = { destroy = destroy }

	-- animacao de entrada
	tw(root0, 0.3, { GroupTransparency = 0 })
	tw(scale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
	render()
end

task.spawn(function()
	task.wait(1)
	local ok, err = pcall(openExplorer, "", "all")
	if ok and explorer then
		pcall(function()
			local hg = guiParent():FindFirstChild("NinjaHubUI")
			if hg then hg.Enabled = false end
			hubGuiRef = hg
		end)
	else
		toast("Tela cheia falhou: " .. tostring(err):sub(1, 80))
		print("[NinjaTudo] erro:", err)
	end
end)

-- ================= ABA 9 =================
local filterKey = "all"
local filterNames = { all = "Todas as abas", [2] = "Aba 2", [3] = "Aba 3", [7] = "Aba 7", [8] = "Aba 8" }
local query9 = ""

A.section(9, "Escolha onde pesquisar")
for _, d in ipairs({ { "all", "Filtro: Todas as abas" }, { 2, "Filtro: Aba 2" }, { 3, "Filtro: Aba 3" }, { 7, "Filtro: Aba 7" }, { 8, "Filtro: Aba 8" } }) do
	A.btn(9, d[2], function()
		filterKey = d[1]
		toast("Pesquisando em: " .. filterNames[d[1]])
	end)
end
A.section(9, "Pesquisar")
A.input(9, "Pesquisar script", "Digite o nome do script", function(t) query9 = tostring(t or "") end)
A.btn(9, "Buscar", function() openExplorer(query9, filterKey) end)
A.btn(9, "Ver todos (filtro atual)", function() openExplorer("", filterKey) end)
A.btn(9, "Ver todos (todas as abas)", function() openExplorer("", "all") end)

end)({
 toast=toast,
 entries=function(i) return NH_REG[pages[i]] or {} end,
 btn=function(i,n,cb) newButton(pages[i],n,function() cb() end) end,
 switch=function(i,n,cb)
	local on=false
	local b=newButton(pages[i],n.."  [OFF]",function() end)
	b.MouseButton1Click:Connect(function()
		on=not on
		b.Text=n..(on and "  [ON]" or "  [OFF]")
		b.BackgroundColor3=on and ACCENT or BTN
		cb(on)
	end)
 end,
 input=function(i,n,ph,cb)
	local t=Instance.new("TextBox")
	t.Size=UDim2.new(1,-8,0,34)
	t.BackgroundColor3=Color3.fromRGB(40,40,52)
	t.BorderSizePixel=0
	t.PlaceholderText=n.." ("..tostring(ph)..")"
	t.Text=""
	t.TextColor3=Color3.new(1,1,1)
	t.PlaceholderColor3=Color3.fromRGB(150,150,170)
	t.Font=Enum.Font.GothamBold
	t.TextSize=12
	t.ClearTextOnFocus=false
	t.Parent=pages[i]
	round(t,8)
	t.FocusLost:Connect(function() if t.Text~="" then cb(t.Text) end end)
 end,
 section=function(i,n)
	local l=Instance.new("TextLabel")
	l.Size=UDim2.new(1,-8,0,22)
	l.BackgroundTransparency=1
	l.Text="— "..n.." —"
	l.TextColor3=ACCENT
	l.Font=Enum.Font.GothamBold
	l.TextSize=12
	l.Parent=pages[i]
 end,
})
