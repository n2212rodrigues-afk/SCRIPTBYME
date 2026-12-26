-- Ninja Explorer (tela cheia) - arquivo independente
-- Edite a tabela SCRIPTS abaixo: { "Nome", "codigo ou loadstring" }
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local LP = Players.LocalPlayer

local SCRIPTS = {
	{ "Infinite Yield", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()' },
	{ "Dex Explorer", 'loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()' },
}

local function toast(t)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Ninja", Text = tostring(t), Duration = 3 })
	end)
end
local function clean(t)
	return (tostring(t):gsub("\n", " "):gsub("<[^>]+>", ""))
end
local U = {} -- utilidades opcionais (aba 8); deixe vazio se nao usar

local function gather()
	local list = {}
	for _, e in ipairs(SCRIPTS) do
		list[#list + 1] = {
			tab = 2,
			name = clean(e[1]),
			cb = function() loadstring(e[2])() end,
		}
	end
	return list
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

local explorer = nil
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
	local counts = { all = #all, [2] = 0, [3] = 0, [7] = 0, [8] = 0 }
	for _, it in ipairs(all) do counts[it.tab] = (counts[it.tab] or 0) + 1 end

	local function paintChips()
		for key, b in pairs(chipBtns) do
			local on = (key == cur.filter)
			tw(b, 0.18, { BackgroundColor3 = on and ACC or CARD })
		end
	end

	local render
	local chipDefs = { { "all", "Todas" }, { 2, "ABA 2" }, { 3, "ABA 3" }, { 7, "ABA 7" }, { 8, "ABA 8" } }
	for _, d in ipairs(chipDefs) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, 96, 0, 30)
		b.BackgroundColor3 = CARD
		b.BorderSizePixel = 0
		b.Text = d[2] .. " (" .. tostring(counts[d[1]] or 0) .. ")"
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


openExplorer("", "all")
