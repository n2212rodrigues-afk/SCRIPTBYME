-- Ninja Perfil: UI de tela cheia (preto transparente) com foto, nome e subnome do jogador
-- Botoes: minimizar (-) e excluir (X). Minimizado vira uma bolinha arrastavel; toque nela para restaurar.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local LP = Players.LocalPlayer

local genv = (getgenv and getgenv()) or {}
if genv.NinjaPerfilDestroy then pcall(genv.NinjaPerfilDestroy, true) end

local ACC = Color3.fromRGB(230, 57, 70)
local CARD = Color3.fromRGB(32, 32, 46)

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

local destroyed, busy, minimized = false, false, false
local myConns = {}
local function keep(c) myConns[#myConns + 1] = c return c end

local gui = Instance.new("ScreenGui")
gui.Name = "NinjaPerfil"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 997
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent()

local root = Instance.new("CanvasGroup")
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Position = UDim2.fromScale(0.5, 0.5)
root.Size = UDim2.fromScale(1, 1)
root.BackgroundColor3 = Color3.new(0, 0, 0)
root.BackgroundTransparency = 0.25
root.BorderSizePixel = 0
root.GroupTransparency = 1
root.Parent = gui
local scale = Instance.new("UIScale")
scale.Scale = 0.92
scale.Parent = root
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = ACC
stroke.Parent = root

-- barra superior
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 52)
top.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
top.BackgroundTransparency = 0.3
top.BorderSizePixel = 0
top.Parent = root
local topGrad = Instance.new("UIGradient")
topGrad.Color = ColorSequence.new(Color3.fromRGB(70, 20, 30), Color3.fromRGB(15, 15, 22))
topGrad.Parent = top
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "NINJA PERFIL"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBlack
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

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
	keep(b.MouseEnter:Connect(function() tw(us, 0.12, { Scale = 1.1 }) end))
	keep(b.MouseLeave:Connect(function() tw(us, 0.12, { Scale = 1 }) end))
	return b
end
local closeBtn = topBtn("X", -46, Color3.fromRGB(190, 40, 40))
local minBtn = topBtn("-", -90, Color3.fromRGB(60, 60, 84))

-- cartao central do jogador
local card = Instance.new("Frame")
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.new(0.5, 0, 0.5, 20)
card.Size = UDim2.new(0.9, 0, 0, 300)
card.BackgroundColor3 = Color3.new(0, 0, 0)
card.BackgroundTransparency = 0.4
card.BorderSizePixel = 0
card.Parent = root
corner(card, 24)
local cs = Instance.new("UISizeConstraint")
cs.MaxSize = Vector2.new(460, 340)
cs.Parent = card
local cardStroke = Instance.new("UIStroke")
cardStroke.Thickness = 1.5
cardStroke.Color = ACC
cardStroke.Transparency = 0.3
cardStroke.Parent = card
local cardGrad = Instance.new("UIGradient")
cardGrad.Color = ColorSequence.new(Color3.fromRGB(90, 20, 30), Color3.fromRGB(10, 10, 14))
cardGrad.Transparency = NumberSequence.new(0.3, 0.8)
cardGrad.Parent = card

local avatar = Instance.new("ImageLabel")
avatar.AnchorPoint = Vector2.new(0.5, 0)
avatar.Position = UDim2.new(0.5, 0, 0, 22)
avatar.Size = UDim2.new(0, 130, 0, 130)
avatar.BackgroundColor3 = CARD
avatar.BorderSizePixel = 0
avatar.ScaleType = Enum.ScaleType.Crop
avatar.Image = ""
avatar.Parent = card
corner(avatar, 65)
local avStroke = Instance.new("UIStroke")
avStroke.Thickness = 3.5
avStroke.Color = ACC
avStroke.Parent = avatar
task.spawn(function()
	local ok, img = pcall(function()
		return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
	end)
	if ok and img and not destroyed then
		avatar.Image = img
		avatar.ImageTransparency = 1
		tw(avatar, 0.6, { ImageTransparency = 0 })
	end
end)

local function label(txt, y, h, size, font, color)
	local l = Instance.new("TextLabel")
	l.AnchorPoint = Vector2.new(0.5, 0)
	l.Position = UDim2.new(0.5, 0, 0, y)
	l.Size = UDim2.new(1, -30, 0, h)
	l.BackgroundTransparency = 1
	l.Text = txt
	l.TextColor3 = color
	l.Font = font
	l.TextSize = size
	l.TextTruncate = Enum.TextTruncate.AtEnd
	l.Parent = card
	local t0 = l.TextTransparency
	l.TextTransparency = 1
	tw(l, 0.7, { TextTransparency = t0 })
	return l
end
label(LP.DisplayName, 162, 34, 28, Enum.Font.GothamBlack, Color3.new(1, 1, 1))
label("@" .. LP.Name, 198, 22, 17, Enum.Font.GothamMedium, Color3.fromRGB(255, 120, 130))
label("ID " .. LP.UserId .. "   |   conta de " .. LP.AccountAge .. " dias", 228, 18, 13, Enum.Font.Gotham, Color3.fromRGB(160, 160, 180))
label("Personagem do Roblox", 256, 18, 12, Enum.Font.GothamBold, ACC)

-- bolinha flutuante (restaurar)
local fab = Instance.new("TextButton")
fab.Size = UDim2.new(0, 0, 0, 0)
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

local function minimize()
	if busy or destroyed or minimized then return end
	busy = true
	tw(root, 0.25, { GroupTransparency = 1 })
	tw(scale, 0.25, { Scale = 0.85 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
	task.delay(0.27, function()
		if destroyed then return end
		root.Visible = false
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
		root.Visible = true
		minimized = false
		scale.Scale = 0.88
		root.GroupTransparency = 1
		tw(root, 0.3, { GroupTransparency = 0 })
		tw(scale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
		task.delay(0.36, function() busy = false end)
	end)
end
local function destroy(instant)
	if destroyed then return end
	destroyed = true
	genv.NinjaPerfilDestroy = nil
	for _, c in ipairs(myConns) do pcall(function() c:Disconnect() end) end
	if instant then
		pcall(function() gui:Destroy() end)
	else
		pcall(function()
			tw(root, 0.22, { GroupTransparency = 1 })
			tw(scale, 0.22, { Scale = 0.9 })
			tw(fab, 0.2, { Size = UDim2.new(0, 0, 0, 0) })
		end)
		task.delay(0.26, function() pcall(function() gui:Destroy() end) end)
	end
end
genv.NinjaPerfilDestroy = destroy
keep(minBtn.Activated:Connect(minimize))
keep(closeBtn.Activated:Connect(function() destroy(false) end))

-- arrastar a bolinha (toque sem mover = restaurar)
local dragging, moved, dragStart, startAbs = false, false, nil, nil
keep(fab.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging, moved = true, false
		dragStart = input.Position
		startAbs = fab.AbsolutePosition
		local ch
		ch = input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				if ch then ch:Disconnect() end
				dragging = false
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

-- animacoes continuas
local t0 = os.clock()
local anim
anim = RunService.Heartbeat:Connect(function()
	if destroyed then anim:Disconnect() return end
	local t = os.clock() - t0
	local pulse = math.sin(t * 2) * 0.5 + 0.5
	stroke.Color = Color3.fromHSV(0.02 * pulse, 0.8, 1)
	avStroke.Color = Color3.fromHSV(0.05 * pulse, 0.8, 1)
	topGrad.Rotation = (t * 30) % 360
	cardGrad.Rotation = (t * 20) % 360
	card.Position = UDim2.new(0.5, 0, 0.5, 20 + math.sin(t * 1.5) * 4)
	if minimized then fabStroke.Transparency = 0.5 + 0.5 * math.sin(t * 4) end
end)
keep(anim)

-- entrada
tw(root, 0.35, { GroupTransparency = 0 })
tw(scale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
