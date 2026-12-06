--!nocheck
--[[
	AURIX UI  -  Dynamic Island edition                                   v1.0.0
	Single-file Roblox UI library (Luau)

	USAGE
		local Library = loadstring(game:HttpGet("YOUR_LIBRARY_URL"))()

		local Window = Library:CreateWindow({
			Name = "Aurix Hub",
			Logo = "rbxassetid://000000000",   -- optional; a letter badge is drawn if missing/invalid
			Theme = "Dark",                    -- Dark | Midnight | Graphite | Crimson | Emerald | custom table
			ToggleKey = Enum.KeyCode.RightShift,
			ConfigFolder = "AurixHub/Configs", -- optional
			Open = false,                      -- start expanded?
		})

		local Main = Window:CreateTab({ Name = "Main", Icon = "home" })
		Main:CreateSection("General")
		Main:CreateToggle({ Name = "Example", Default = false, Flag = "ex", Callback = function(v) end })
		Main:CreateButton({ Name = "Click me", Callback = function() end })
		Main:CreateDropdown({ Name = "Pick", Options = {"A","B"}, Default = "A", Multi = false, Callback = function(v) end })
		Main:CreateSlider({ Name = "Speed", Min = 0, Max = 100, Default = 50, Step = 1, Callback = function(v) end })
		Main:CreateTextBox({ Name = "Name", Placeholder = "Type...", Callback = function(text) end })
		Main:CreateKeybind({ Name = "Hotkey", Default = Enum.KeyCode.F, Callback = function() end })
		Main:CreateLabel("Some text")
		Main:CreateParagraph({ Title = "About", Content = "Longer wrapped description." })

		Window:CreateSettingsTab()           -- theme, toggle key, config manager, unload
		Window:Notify({ Title = "Loaded", Content = "Aurix is ready.", Type = "Success" })

	NOTES
		* Every element returns an object: :Set(value, silent) :Get() :Destroy() :SetVisible(bool)
		* Elements with a `Flag` are stored in Window.Flags and saved by Window:SaveConfig(name)
		* Callbacks fire once on creation with the default value (toggles only when default is true).
		* Tab icons: asset id / "rbxassetid://..." string, a short emoji/glyph, or a name from Library.Icons
		  (extend it: Library.Icons.myicon = "rbxassetid://123").
		* Window:Collapse() / :Expand() / :Toggle() / :Destroy(), Library:Notify(), Library:Unload()
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local CoreGui = game:GetService("CoreGui")

local Library = {
	Version = "1.0.0",
	Windows = {},
}

local Window = {}
Window.__index = Window

local Tab = {}
Tab.__index = Tab

----------------------------------------------------------------------
-- Constants
----------------------------------------------------------------------

local FONT = Enum.Font.GothamMedium
local FONT_REGULAR = Enum.Font.Gotham
local FONT_SEMI = Enum.Font.GothamSemibold
local FONT_BOLD = Enum.Font.GothamBold

local Quad, Quint, Back, Linear = Enum.EasingStyle.Quad, Enum.EasingStyle.Quint, Enum.EasingStyle.Back, Enum.EasingStyle.Linear
local Out, In = Enum.EasingDirection.Out, Enum.EasingDirection.In

local FAST = TweenInfo.new(0.15, Quad, Out)
local MEDIUM = TweenInfo.new(0.25, Quint, Out)

local ISLAND_H = 36
local ISLAND_TOP = 10
local RADIUS = 18
local HEADER_H = 46

----------------------------------------------------------------------
-- Themes & icons
----------------------------------------------------------------------

local function extend(base, overrides)
	local result = {}
	for k, v in pairs(base) do
		result[k] = v
	end
	for k, v in pairs(overrides or {}) do
		result[k] = v
	end
	return result
end

local Dark = {
	Island = Color3.fromRGB(0, 0, 0),
	Background = Color3.fromRGB(12, 12, 14),
	Surface = Color3.fromRGB(22, 22, 25),
	SurfaceHover = Color3.fromRGB(29, 29, 33),
	SurfacePressed = Color3.fromRGB(38, 38, 43),
	Control = Color3.fromRGB(46, 46, 52),
	Stroke = Color3.fromRGB(40, 40, 46),
	Text = Color3.fromRGB(242, 242, 245),
	SubText = Color3.fromRGB(152, 152, 160),
	Muted = Color3.fromRGB(98, 98, 106),
	Accent = Color3.fromRGB(10, 132, 255),
	Success = Color3.fromRGB(48, 209, 88),
	Warning = Color3.fromRGB(255, 159, 10),
	Error = Color3.fromRGB(255, 69, 58),
	Knob = Color3.fromRGB(255, 255, 255),
}

Library.Themes = {
	Dark = Dark,
	Midnight = extend(Dark, {
		Background = Color3.fromRGB(8, 9, 16),
		Surface = Color3.fromRGB(16, 18, 30),
		SurfaceHover = Color3.fromRGB(22, 25, 42),
		SurfacePressed = Color3.fromRGB(29, 33, 56),
		Control = Color3.fromRGB(38, 42, 68),
		Stroke = Color3.fromRGB(32, 36, 60),
		Accent = Color3.fromRGB(124, 92, 255),
	}),
	Graphite = extend(Dark, {
		Background = Color3.fromRGB(20, 20, 22),
		Surface = Color3.fromRGB(30, 30, 33),
		SurfaceHover = Color3.fromRGB(38, 38, 42),
		SurfacePressed = Color3.fromRGB(47, 47, 52),
		Control = Color3.fromRGB(58, 58, 64),
		Stroke = Color3.fromRGB(52, 52, 58),
		Accent = Color3.fromRGB(150, 160, 182),
	}),
	Crimson = extend(Dark, { Accent = Color3.fromRGB(255, 69, 58) }),
	Emerald = extend(Dark, { Accent = Color3.fromRGB(48, 209, 88) }),
}

Library.Icons = {
	home = "\u{1F3E0}", main = "\u{1F3E0}", farm = "\u{1F33E}", farming = "\u{1F33E}",
	combat = "\u{2694}\u{FE0F}", fight = "\u{2694}\u{FE0F}", sword = "\u{1F5E1}\u{FE0F}",
	teleport = "\u{1F4CD}", map = "\u{1F5FA}\u{FE0F}", world = "\u{1F30D}",
	settings = "\u{2699}\u{FE0F}", config = "\u{2699}\u{FE0F}", misc = "\u{2728}", miscellaneous = "\u{2728}",
	player = "\u{1F464}", user = "\u{1F464}", visual = "\u{1F441}\u{FE0F}", eye = "\u{1F441}\u{FE0F}", esp = "\u{1F441}\u{FE0F}",
	info = "\u{2139}\u{FE0F}", star = "\u{2B50}", fire = "\u{1F525}", bolt = "\u{26A1}",
	shop = "\u{1F6D2}", list = "\u{1F4CB}", target = "\u{1F3AF}", lock = "\u{1F512}", key = "\u{1F511}",
	code = "\u{1F4BB}", bell = "\u{1F514}", gift = "\u{1F381}", shield = "\u{1F6E1}\u{FE0F}",
	skull = "\u{1F480}", heart = "\u{2764}\u{FE0F}",
}

local function resolveTheme(theme)
	if type(theme) == "table" then
		return extend(Dark, theme), "Custom"
	end
	local name = tostring(theme or "Dark")
	local found = Library.Themes[name]
	if found then
		return found, name
	end
	return Dark, "Dark"
end

----------------------------------------------------------------------
-- Helpers
----------------------------------------------------------------------

local function new(className, props, parent)
	local inst = Instance.new(className)
	if inst:IsA("GuiObject") then
		inst.BorderSizePixel = 0
	end
	if inst:IsA("GuiButton") then
		inst.AutoButtonColor = false
	end
	if props then
		for k, v in pairs(props) do
			inst[k] = v
		end
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function corner(parent, radius)
	return new("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function stroke(parent, color, thickness, transparency)
	return new("UIStroke", {
		Color = color,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function padding(parent, left, top, right, bottom)
	return new("UIPadding", {
		PaddingLeft = UDim.new(0, left or 0),
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or 0),
		PaddingBottom = UDim.new(0, bottom or 0),
	}, parent)
end

local function tween(inst, info, goal)
	local t = TweenService:Create(inst, info, goal)
	t:Play()
	return t
end

local function safe(callback, ...)
	if type(callback) ~= "function" then
		return
	end
	local ok, err = pcall(callback, ...)
	if not ok then
		warn("[AurixUI] callback error: " .. tostring(err))
	end
end

local function measureText(text, size, font, width)
	local ok, result = pcall(function()
		return TextService:GetTextSize(text, size, font, Vector2.new(width or 1000, 10000))
	end)
	if ok and result then
		return result
	end
	return Vector2.new(#text * size * 0.55, size + 2)
end

local function decimalsOf(n)
	local s = string.format("%.8f", n)
	s = s:gsub("0+$", "")
	local dot = s:find("%.", 1)
	if not dot then
		return 0
	end
	return #s - dot
end

local function roundTo(x, decimals)
	local m = 10 ^ decimals
	return math.floor(x * m + 0.5) / m
end

local function resolveKey(value)
	if typeof(value) == "EnumItem" then
		return value
	end
	if type(value) == "string" and value ~= "" and value ~= "None" then
		local ok, key = pcall(function()
			return Enum.KeyCode[value]
		end)
		if ok then
			return key
		end
	end
	return nil
end

local function normalizeAsset(v)
	if type(v) == "number" then
		if v == 0 then
			return nil
		end
		return "rbxassetid://" .. tostring(math.floor(v))
	end
	if type(v) == "string" and v ~= "" then
		local n = tonumber(v)
		if n then
			if n == 0 then
				return nil
			end
			return "rbxassetid://" .. v
		end
		if v:match("^rbxassetid://0*$") then
			return nil
		end
		if v:match("^rbxassetid://") or v:match("^rbxasset://") or v:match("^https?://") then
			return v
		end
	end
	return nil
end

local function getGuiParent()
	local ok, hidden = pcall(function()
		if type(gethui) == "function" then
			return gethui()
		end
		return nil
	end)
	if ok and typeof(hidden) == "Instance" then
		return hidden
	end
	local okCore = pcall(function()
		local probe = Instance.new("Folder")
		probe.Parent = CoreGui
		probe:Destroy()
	end)
	if okCore then
		return CoreGui
	end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Small vector icons (no assets needed)
local function drawCross(parent, length, thickness)
	local holder = new("Frame", {
		Name = "Cross",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(length, length),
		BackgroundTransparency = 1,
	}, parent)
	local bars = {}
	for i = 1, 2 do
		local bar = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(length, thickness),
			Rotation = (i == 1) and 45 or -45,
		}, holder)
		corner(bar, math.floor(thickness / 2))
		bars[i] = bar
	end
	return holder, bars
end

local function drawChevron(parent)
	local holder = new("Frame", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
	}, parent)
	local bars = {}
	for i = 1, 2 do
		local bar = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset((i == 1) and 3 or 8, 6),
			Size = UDim2.fromOffset(7, 2),
			Rotation = (i == 1) and 45 or -45,
		}, holder)
		corner(bar, 1)
		bars[i] = bar
	end
	return holder, bars
end

----------------------------------------------------------------------
-- Maid (connection / instance cleanup)
----------------------------------------------------------------------

local Maid = {}
Maid.__index = Maid

function Maid.new()
	return setmetatable({ _items = {} }, Maid)
end

function Maid:Add(item)
	table.insert(self._items, item)
	return item
end

function Maid:Clean()
	local items = self._items
	self._items = {}
	for _, item in ipairs(items) do
		local kind = typeof(item)
		if kind == "RBXScriptConnection" then
			item:Disconnect()
		elseif kind == "Instance" then
			item:Destroy()
		elseif kind == "function" then
			pcall(item)
		end
	end
end

----------------------------------------------------------------------
-- File system helpers (executor APIs, all optional)
----------------------------------------------------------------------

local function fsAvailable()
	return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
end

local function ensureFolder(path)
	if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
		return
	end
	local current = ""
	for part in path:gmatch("[^/\\]+") do
		if current == "" then
			current = part
		else
			current = current .. "/" .. part
		end
		if not isfolder(current) then
			makefolder(current)
		end
	end
end

local function sanitizeName(name)
	local cleaned = tostring(name or ""):gsub("[^%w%s_%-]", "")
	cleaned = cleaned:gsub("^%s+", "")
	cleaned = cleaned:gsub("%s+$", "")
	return cleaned
end

----------------------------------------------------------------------
-- Library API
----------------------------------------------------------------------

function Library:RegisterTheme(name, theme)
	Library.Themes[tostring(name)] = extend(Dark, theme)
end

function Library:Notify(options)
	local window = Library.Windows[#Library.Windows]
	if window then
		window:Notify(options)
	else
		warn("[AurixUI] Library:Notify called before a window exists")
	end
end

function Library:Unload()
	for i = #Library.Windows, 1, -1 do
		local window = Library.Windows[i]
		if window then
			window:Destroy()
		end
	end
end

function Library:CreateWindow(options)
	if type(options) == "string" then
		options = { Name = options }
	end
	options = options or {}

	local self = setmetatable({}, Window)
	self.Name = tostring(options.Name or "Aurix")
	self.Maid = Maid.new()
	self.Tabs = {}
	self.Flags = {}
	self.Elements = {}
	self.Expanded = false
	self.Destroyed = false
	self.ToggleKey = resolveKey(options.ToggleKey) or Enum.KeyCode.RightShift
	self.ConfigFolder = options.ConfigFolder or ((sanitizeName(self.Name) ~= "" and sanitizeName(self.Name) or "AurixUI") .. "/Configs")

	local maxSize = options.Size
	if typeof(maxSize) == "UDim2" then
		maxSize = Vector2.new(maxSize.X.Offset, maxSize.Y.Offset)
	end
	self.MaxSize = (typeof(maxSize) == "Vector2") and maxSize or Vector2.new(580, 400)

	self._pos = Vector2.new(0, ISLAND_TOP)
	self._anim = 0
	self._notifyOrder = 0
	self._themed = setmetatable({}, { __mode = "k" })
	self._updaters = {}
	self._keybinds = {}
	self._allElements = {}
	self._temp = {}

	local theme, themeName = resolveTheme(options.Theme)
	if typeof(options.Accent) == "Color3" then
		theme = extend(theme, { Accent = options.Accent })
	end
	self.Theme, self.ThemeName = theme, themeName

	-- remove previous instance of the same hub
	local safeName = (self.Name:gsub("%W", ""))
	self.GuiName = "AurixUI_" .. safeName
	for i = #Library.Windows, 1, -1 do
		if Library.Windows[i].GuiName == self.GuiName then
			Library.Windows[i]:Destroy()
		end
	end

	self:_build(options)
	table.insert(Library.Windows, self)

	if options.Open then
		task.defer(function()
			self:Expand()
		end)
	end
	return self
end

----------------------------------------------------------------------
-- Window: internals
----------------------------------------------------------------------

function Window:_connect(signal, fn)
	local conn = signal:Connect(fn)
	self.Maid:Add(conn)
	return conn
end

function Window:_tempConnect(signal, fn)
	local conn = signal:Connect(fn)
	self._temp[conn] = true
	return conn
end

function Window:_release(conn)
	if conn then
		self._temp[conn] = nil
		conn:Disconnect()
	end
end

function Window:_addUpdater(fn)
	self._updaters[fn] = true
	return function()
		self._updaters[fn] = nil
	end
end

-- binds { Property = "ThemeKey" } on an instance and applies it now
function Window:_theme(inst, map)
	local entry = self._themed[inst]
	if not entry then
		entry = {}
		self._themed[inst] = entry
	end
	for prop, key in pairs(map) do
		entry[prop] = key
		inst[prop] = self.Theme[key]
	end
	return inst
end

function Window:_label(parent, props, colorKey)
	local lbl = new("TextLabel", {
		BackgroundTransparency = 1,
		Font = FONT,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextColor3 = self.Theme[colorKey or "Text"],
		Text = "",
	})
	for k, v in pairs(props) do
		lbl[k] = v
	end
	if colorKey then
		self:_theme(lbl, { TextColor3 = colorKey })
	end
	lbl.Parent = parent
	return lbl
end

function Window:_icon(parent, icon, size)
	if icon == nil or icon == "" then
		return nil
	end
	local value = icon
	if type(icon) == "string" then
		local mapped = Library.Icons[string.lower(icon)]
		if mapped ~= nil then
			value = mapped
		end
	end
	local asset = normalizeAsset(value)
	if asset then
		local img = new("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(size, size),
			Image = asset,
			ScaleType = Enum.ScaleType.Fit,
			ImageColor3 = self.Theme.Muted,
		}, parent)
		return img, "image"
	end
	if type(value) == "string" and value:find("[\128-\255]") then
		local len = utf8.len(value)
		if len and len > 0 and len <= 4 then
			local lbl = new("TextLabel", {
				Name = "Icon",
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(size, size),
				Text = value,
				TextSize = size - 2,
				Font = FONT_REGULAR,
				TextColor3 = Color3.new(1, 1, 1),
				TextXAlignment = Enum.TextXAlignment.Center,
			}, parent)
			return lbl, "glyph"
		end
	end
	return nil
end

function Window:_makeLogo(parent, size, logo)
	local asset = normalizeAsset(logo)
	local frame = new("Frame", {
		Name = "Logo",
		Size = UDim2.fromOffset(size, size),
		BackgroundColor3 = self.Theme.Accent,
	}, parent)
	local radius = math.floor(size * 0.3)
	corner(frame, radius)
	if asset then
		frame.BackgroundTransparency = 1
		local img = new("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = asset,
			ScaleType = Enum.ScaleType.Fit,
		}, frame)
		corner(img, radius)
	else
		self:_theme(frame, { BackgroundColor3 = "Accent" })
		new("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = string.upper(string.sub(self.Name, 1, 1)),
			Font = FONT_BOLD,
			TextSize = math.floor(size * 0.58),
			TextColor3 = Color3.new(1, 1, 1),
		}, frame)
	end
	return frame
end

function Window:_viewport()
	local size = self.Gui.AbsoluteSize
	if size.X > 0 and size.Y > 0 then
		return size
	end
	local cam = workspace.CurrentCamera
	if cam then
		return cam.ViewportSize
	end
	return Vector2.new(1280, 720)
end

function Window:_currentSize()
	if self.Expanded then
		return self.WindowSize
	end
	return Vector2.new(self.IslandW, self.IslandH)
end

function Window:_clampPos(pos, size)
	local vp = self:_viewport()
	local maxX = math.max((vp.X - size.X) / 2, 0)
	local x = math.clamp(pos.X, -maxX, maxX)
	local y = math.clamp(pos.Y, 0, math.max(vp.Y - size.Y, 0))
	return Vector2.new(x, y)
end

function Window:_updateMetrics()
	local vp = self:_viewport()
	local w = math.floor(math.min(math.max(vp.X - 24, 280), self.MaxSize.X))
	local h = math.floor(math.min(math.max(vp.Y - 80, 200), self.MaxSize.Y))
	self.WindowSize = Vector2.new(w, h)
	self.Compact = w < 480
	self.Content.Size = UDim2.fromOffset(w, h)
	self:_applyLayout()

	local notifyWidth = math.clamp(vp.X - 24, 200, 320)
	self.NotifyWidth = notifyWidth
	self.NotifyHolder.Size = UDim2.fromOffset(notifyWidth, 10)
end

function Window:_applyLayout()
	local compact = self.Compact
	local list, layout = self.TabList, self.TabLayout
	if compact then
		self.TabList.Position = UDim2.fromOffset(10, HEADER_H + 6)
		self.TabList.Size = UDim2.new(1, -20, 0, 34)
		self.PageHolder.Position = UDim2.fromOffset(10, HEADER_H + 46)
		self.PageHolder.Size = UDim2.new(1, -20, 1, -(HEADER_H + 54))
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.VerticalAlignment = Enum.VerticalAlignment.Center
		list.ScrollingDirection = Enum.ScrollingDirection.X
		list.AutomaticCanvasSize = Enum.AutomaticSize.X
	else
		self.TabList.Position = UDim2.fromOffset(8, HEADER_H + 8)
		self.TabList.Size = UDim2.new(0, 128, 1, -(HEADER_H + 16))
		self.PageHolder.Position = UDim2.fromOffset(144, HEADER_H + 8)
		self.PageHolder.Size = UDim2.new(1, -152, 1, -(HEADER_H + 16))
		layout.FillDirection = Enum.FillDirection.Vertical
		layout.VerticalAlignment = Enum.VerticalAlignment.Top
		list.ScrollingDirection = Enum.ScrollingDirection.Y
		list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	end
	list.CanvasSize = UDim2.new()
	list.CanvasPosition = Vector2.new(0, 0)
	for _, tab in ipairs(self.Tabs) do
		tab:_applyMode(compact)
	end
end

function Window:_onResize()
	if self.Destroyed then
		return
	end
	self:_updateMetrics()
	self._pos = self:_clampPos(self._pos, self:_currentSize())
	if self.Expanded then
		self.Root.Size = UDim2.fromOffset(self.WindowSize.X, self.WindowSize.Y)
	end
	self.Root.Position = UDim2.new(0.5, self._pos.X, 0, self._pos.Y)
end

function Window:_makeDraggable(handle, onClick, onPress)
	local dragging, moved = false, false
	local dragInput, startPoint, startPos

	handle.InputBegan:Connect(function(input)
		if dragging then
			return
		end
		local t = input.UserInputType
		if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then
			return
		end
		dragging, moved = true, false
		dragInput = input
		startPoint = input.Position
		startPos = self._pos
		if onPress then
			onPress(true)
		end
	end)

	self:_connect(UserInputService.InputChanged, function(input)
		if not dragging then
			return
		end
		local t = dragInput.UserInputType
		local isMouse = t == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
		local isTouch = t == Enum.UserInputType.Touch and input == dragInput
		if not (isMouse or isTouch) then
			return
		end
		local delta = input.Position - startPoint
		if not moved then
			if math.abs(delta.X) + math.abs(delta.Y) < 6 then
				return
			end
			moved = true
		end
		self._pos = self:_clampPos(Vector2.new(startPos.X + delta.X, startPos.Y + delta.Y), self:_currentSize())
		self.Root.Position = UDim2.new(0.5, self._pos.X, 0, self._pos.Y)
	end)

	self:_connect(UserInputService.InputEnded, function(input)
		if not dragging then
			return
		end
		local t = dragInput.UserInputType
		local mouseUp = t == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1
		if mouseUp or input == dragInput then
			dragging = false
			if onPress then
				onPress(false)
			end
			if not moved and onClick then
				onClick()
			end
		end
	end)
end

----------------------------------------------------------------------
-- Window: construction
----------------------------------------------------------------------

function Window:_build(options)
	local theme = self.Theme

	local gui = new("ScreenGui", {
		Name = self.GuiName,
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 10000,
	})
	pcall(function()
		if syn and syn.protect_gui then
			syn.protect_gui(gui)
		end
	end)
	local parent = getGuiParent()
	local stale = parent:FindFirstChild(self.GuiName)
	if stale then
		stale:Destroy()
	end
	gui.Parent = parent
	self.Gui = gui
	self.Maid:Add(gui)

	-- island metrics
	local nameSize = measureText(self.Name, 13, FONT_SEMI, 400)
	self.IslandH = ISLAND_H
	self.IslandW = math.clamp(math.ceil(nameSize.X) + 72, 124, 240)
	self.WindowSize = Vector2.new(580, 400)
	self.Compact = false

	-- root shell (island <-> window)
	local root = new("Frame", {
		Name = "Root",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, self._pos.Y),
		Size = UDim2.fromOffset(self.IslandW, self.IslandH),
		BackgroundColor3 = theme.Island,
		ClipsDescendants = true,
		Active = true,
	}, gui)
	corner(root, RADIUS)
	local rootStroke = stroke(root, theme.Stroke, 1)
	self:_theme(rootStroke, { Color = "Stroke" })
	local rootScale = new("UIScale", { Scale = 0.6 }, root)
	self.Root, self.RootScale = root, rootScale

	self:_addUpdater(function()
		tween(root, MEDIUM, { BackgroundColor3 = self.Expanded and self.Theme.Background or self.Theme.Island })
	end)

	-- collapsed island content
	local islandContent = new("CanvasGroup", {
		Name = "IslandContent",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(self.IslandW, self.IslandH),
		BackgroundTransparency = 1,
	}, root)
	self.IslandContent = islandContent

	local islandLogo = self:_makeLogo(islandContent, 22, options.Logo)
	islandLogo.AnchorPoint = Vector2.new(0, 0.5)
	islandLogo.Position = UDim2.new(0, 9, 0.5, 0)

	self:_label(islandContent, {
		Name = "Title",
		Text = self.Name,
		Font = FONT_SEMI,
		TextSize = 13,
		Position = UDim2.fromOffset(40, 0),
		Size = UDim2.new(1, -64, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")

	local dot = new("Frame", {
		Name = "Status",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = theme.Accent,
	}, islandContent)
	corner(dot, 3)
	self:_theme(dot, { BackgroundColor3 = "Accent" })

	local islandHit = new("TextButton", {
		Name = "IslandHit",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(self.IslandW, self.IslandH),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 10,
	}, root)
	self.IslandHit = islandHit

	-- expanded window content
	local content = new("CanvasGroup", {
		Name = "Content",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(580, 400),
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		Visible = false,
		ZIndex = 2,
	}, root)
	self.Content = content

	local header = new("Frame", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, HEADER_H),
		BackgroundTransparency = 1,
	}, content)

	local dragArea = new("Frame", {
		Name = "DragArea",
		Size = UDim2.new(1, -84, 1, 0),
		BackgroundTransparency = 1,
		Active = true,
	}, header)
	local headerLogo = self:_makeLogo(dragArea, 24, options.Logo)
	headerLogo.AnchorPoint = Vector2.new(0, 0.5)
	headerLogo.Position = UDim2.new(0, 14, 0.5, 0)
	self:_label(dragArea, {
		Name = "Title",
		Text = self.Name,
		Font = FONT_BOLD,
		TextSize = 14,
		Position = UDim2.fromOffset(46, 0),
		Size = UDim2.new(1, -54, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")

	local divider = new("Frame", {
		Name = "Divider",
		Position = UDim2.fromOffset(14, HEADER_H),
		Size = UDim2.new(1, -28, 0, 1),
	}, content)
	self:_theme(divider, { BackgroundColor3 = "Stroke" })

	local function headerButton(offsetX)
		local btn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, offsetX, 0.5, 0),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = theme.Surface,
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 3,
		}, header)
		corner(btn, 9)
		self:_theme(btn, { BackgroundColor3 = "Surface" })
		return btn
	end

	local minimizeBtn = headerButton(-46)
	local minimizeBar = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(11, 2),
	}, minimizeBtn)
	corner(minimizeBar, 1)
	self:_theme(minimizeBar, { BackgroundColor3 = "SubText" })

	local closeBtn = headerButton(-12)
	local _, closeBars = drawCross(closeBtn, 12, 2)
	for _, bar in ipairs(closeBars) do
		self:_theme(bar, { BackgroundColor3 = "SubText" })
	end

	if UserInputService.MouseEnabled then
		minimizeBtn.MouseEnter:Connect(function()
			tween(minimizeBtn, FAST, { BackgroundTransparency = 0 })
			tween(minimizeBar, FAST, { BackgroundColor3 = self.Theme.Text })
		end)
		minimizeBtn.MouseLeave:Connect(function()
			tween(minimizeBtn, FAST, { BackgroundTransparency = 1 })
			tween(minimizeBar, FAST, { BackgroundColor3 = self.Theme.SubText })
		end)
	end
	minimizeBtn.MouseButton1Click:Connect(function()
		self:Collapse()
	end)

	local armed = false
	if UserInputService.MouseEnabled then
		closeBtn.MouseEnter:Connect(function()
			if not armed then
				tween(closeBtn, FAST, { BackgroundTransparency = 0 })
			end
		end)
		closeBtn.MouseLeave:Connect(function()
			if not armed then
				tween(closeBtn, FAST, { BackgroundTransparency = 1 })
			end
		end)
	end
	closeBtn.MouseButton1Click:Connect(function()
		if armed then
			self:Destroy()
			return
		end
		armed = true
		tween(closeBtn, FAST, { BackgroundTransparency = 0, BackgroundColor3 = self.Theme.Error })
		for _, bar in ipairs(closeBars) do
			tween(bar, FAST, { BackgroundColor3 = Color3.new(1, 1, 1) })
		end
		self:Notify({
			Title = "Unload UI?",
			Content = "Press the close button again to unload the UI.",
			Duration = 2.5,
			Type = "Warning",
		})
		task.delay(2.5, function()
			if self.Destroyed or not armed then
				return
			end
			armed = false
			tween(closeBtn, FAST, { BackgroundTransparency = 1, BackgroundColor3 = self.Theme.Surface })
			for _, bar in ipairs(closeBars) do
				tween(bar, FAST, { BackgroundColor3 = self.Theme.SubText })
			end
		end)
	end)

	-- tab strip (sidebar on wide screens, scrolling top bar on narrow screens)
	local tabList = new("ScrollingFrame", {
		Name = "TabList",
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Position = UDim2.fromOffset(8, HEADER_H + 8),
		Size = UDim2.new(0, 128, 1, -(HEADER_H + 16)),
	}, content)
	local tabLayout = new("UIListLayout", {
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
	}, tabList)
	self.TabList, self.TabLayout = tabList, tabLayout

	self.PageHolder = new("Frame", {
		Name = "Pages",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(144, HEADER_H + 8),
		Size = UDim2.new(1, -152, 1, -(HEADER_H + 16)),
	}, content)

	-- notification stack (drops down from the island)
	self.NotifyHolder = new("Frame", {
		Name = "Notifications",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, ISLAND_TOP + ISLAND_H + 10),
		Size = UDim2.fromOffset(300, 10),
		BackgroundTransparency = 1,
		ZIndex = 100,
	}, gui)
	new("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
	}, self.NotifyHolder)

	self:_updateMetrics()

	-- dragging: island (click = expand) and window header
	self:_makeDraggable(islandHit, function()
		self:Expand()
	end, function(pressed)
		if not self.Expanded then
			tween(self.RootScale, FAST, { Scale = pressed and 0.95 or 1 })
		end
	end)
	self:_makeDraggable(dragArea)

	if UserInputService.MouseEnabled then
		islandHit.MouseEnter:Connect(function()
			if not self.Expanded then
				tween(self.RootScale, FAST, { Scale = 1.04 })
			end
		end)
		islandHit.MouseLeave:Connect(function()
			tween(self.RootScale, FAST, { Scale = 1 })
		end)
	end

	-- global input: toggle key + keybind elements
	self:_connect(UserInputService.InputBegan, function(input, processed)
		if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
		for kb in pairs(self._keybinds) do
			if kb._listening then
				return
			end
		end
		if self.ToggleKey and input.KeyCode == self.ToggleKey then
			self:Toggle()
			return
		end
		for kb in pairs(self._keybinds) do
			if kb._key and kb._key == input.KeyCode then
				safe(kb._callback, kb._key)
			end
		end
	end)

	self:_connect(gui:GetPropertyChangedSignal("AbsoluteSize"), function()
		self:_onResize()
	end)

	-- intro pop
	tween(rootScale, TweenInfo.new(0.55, Back, Out), { Scale = 1 })
end

----------------------------------------------------------------------
-- Window: public API
----------------------------------------------------------------------

function Window:Expand()
	if self.Destroyed or self.Expanded then
		return
	end
	self.Expanded = true
	self._anim = self._anim + 1

	self:_updateMetrics()
	local size = self.WindowSize
	self._pos = self:_clampPos(self._pos, size)

	self.IslandHit.Visible = false
	tween(self.RootScale, FAST, { Scale = 1 })
	tween(self.IslandContent, TweenInfo.new(0.12, Quad, Out), { GroupTransparency = 1 })

	self.Content.GroupTransparency = 1
	self.Content.Visible = true
	tween(self.Content, TweenInfo.new(0.28, Quad, Out, 0, false, 0.16), { GroupTransparency = 0 })

	local info = TweenInfo.new(0.5, Quint, Out)
	tween(self.Root, info, {
		Size = UDim2.fromOffset(size.X, size.Y),
		Position = UDim2.new(0.5, self._pos.X, 0, self._pos.Y),
		BackgroundColor3 = self.Theme.Background,
	})
end

function Window:Collapse()
	if self.Destroyed or not self.Expanded then
		return
	end
	self.Expanded = false
	self._anim = self._anim + 1
	local id = self._anim

	self.IslandHit.Visible = true
	tween(self.Content, TweenInfo.new(0.12, Quad, Out), { GroupTransparency = 1 })
	tween(self.IslandContent, TweenInfo.new(0.2, Quad, Out, 0, false, 0.22), { GroupTransparency = 0 })

	tween(self.Root, TweenInfo.new(0.42, Quint, Out), {
		Size = UDim2.fromOffset(self.IslandW, self.IslandH),
		BackgroundColor3 = self.Theme.Island,
	})

	task.delay(0.4, function()
		if not self.Destroyed and self._anim == id then
			self.Content.Visible = false
		end
	end)
end

function Window:Toggle()
	if self.Expanded then
		self:Collapse()
	else
		self:Expand()
	end
end

function Window:IsExpanded()
	return self.Expanded
end

function Window:SetToggleKey(key)
	self.ToggleKey = resolveKey(key)
end

function Window:SetTheme(theme)
	local resolved, name = resolveTheme(theme)
	if type(theme) ~= "table" and name == self.ThemeName then
		return true
	end
	self.Theme, self.ThemeName = resolved, name
	for inst, entry in pairs(self._themed) do
		if inst.Parent then
			local goal = {}
			for prop, key in pairs(entry) do
				goal[prop] = resolved[key]
			end
			tween(inst, MEDIUM, goal)
		end
	end
	for fn in pairs(self._updaters) do
		pcall(fn)
	end
	return true
end

function Window:SelectTab(target)
	if type(target) == "string" then
		for _, tab in ipairs(self.Tabs) do
			if tab.Name == target then
				target = tab
				break
			end
		end
	end
	if type(target) == "table" and target.Page then
		self:_selectTab(target)
	end
end

function Window:_selectTab(tab)
	if self.ActiveTab == tab then
		return
	end
	local previous = self.ActiveTab
	self.ActiveTab = tab
	if previous then
		previous:_refresh(true)
	end
	tab:_refresh(true)

	local page = tab.Page
	if not previous then
		page.Position = UDim2.new()
		page.GroupTransparency = 0
		page.Visible = true
		return
	end

	page.Position = UDim2.fromOffset(0, 12)
	page.GroupTransparency = 1
	page.Visible = true
	tween(page, TweenInfo.new(0.3, Quint, Out), { Position = UDim2.new(), GroupTransparency = 0 })

	local old = previous.Page
	tween(old, TweenInfo.new(0.12, Quad, Out), { GroupTransparency = 1 })
	task.delay(0.14, function()
		if not self.Destroyed and self.ActiveTab ~= previous then
			old.Visible = false
		end
	end)
end

function Window:CreateTab(options)
	if type(options) == "string" then
		options = { Name = options }
	end
	options = options or {}
	local theme = self.Theme
	local name = tostring(options.Name or ("Tab " .. tostring(#self.Tabs + 1)))

	local tab = setmetatable({
		Window = self,
		Name = name,
		_order = 0,
	}, Tab)

	-- tab button
	local btn = new("TextButton", {
		Name = name,
		Text = "",
		BackgroundColor3 = theme.Surface,
		BackgroundTransparency = 1,
		LayoutOrder = #self.Tabs + 1,
	}, self.TabList)
	corner(btn, 9)
	padding(btn, 10, 0, 12, 0)
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
	}, btn)

	local icon, iconKind = self:_icon(btn, options.Icon, 16)
	if icon then
		icon.LayoutOrder = 1
	end
	local label = new("TextLabel", {
		Name = "Label",
		LayoutOrder = 2,
		Text = name,
		BackgroundTransparency = 1,
		Font = FONT,
		TextSize = 13,
		TextColor3 = theme.SubText,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
	}, btn)

	tab.Button, tab.Label, tab.IconObject, tab.IconKind = btn, label, icon, iconKind

	-- page
	local page = new("CanvasGroup", {
		Name = name,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
	}, self.PageHolder)
	local scroll = new("ScrollingFrame", {
		Name = "Scroll",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = theme.Muted,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
	}, page)
	self:_theme(scroll, { ScrollBarImageColor3 = "Muted" })
	padding(scroll, 1, 1, 8, 8)
	new("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, scroll)
	tab.Page, tab.Container = page, scroll

	table.insert(self.Tabs, tab)
	tab:_applyMode(self.Compact)

	-- interactions
	btn.MouseEnter:Connect(function()
		if UserInputService.MouseEnabled and self.ActiveTab ~= tab then
			tween(btn, FAST, { BackgroundTransparency = 0.55 })
		end
	end)
	btn.MouseLeave:Connect(function()
		if self.ActiveTab ~= tab then
			tween(btn, FAST, { BackgroundTransparency = 1 })
		end
	end)
	btn.MouseButton1Click:Connect(function()
		self:_selectTab(tab)
	end)
	self:_addUpdater(function()
		tab:_refresh(true)
	end)

	tab:_refresh(false)
	if not self.ActiveTab then
		self:_selectTab(tab)
	end
	return tab
end

----------------------------------------------------------------------
-- Tab internals
----------------------------------------------------------------------

function Tab:_applyMode(compact)
	local b = self.Button
	if compact then
		b.AutomaticSize = Enum.AutomaticSize.X
		b.Size = UDim2.new(0, 0, 0, 30)
	else
		b.AutomaticSize = Enum.AutomaticSize.None
		b.Size = UDim2.new(1, 0, 0, 34)
	end
end

function Tab:_refresh(animated)
	local theme = self.Window.Theme
	local active = self.Window.ActiveTab == self
	local info = animated and FAST or nil
	local function apply(inst, goal)
		if info then
			tween(inst, info, goal)
		else
			for k, v in pairs(goal) do
				inst[k] = v
			end
		end
	end
	apply(self.Button, { BackgroundTransparency = active and 0 or 1, BackgroundColor3 = theme.Surface })
	apply(self.Label, { TextColor3 = active and theme.Text or theme.SubText })
	if self.IconObject then
		if self.IconKind == "image" then
			apply(self.IconObject, { ImageColor3 = active and theme.Accent or theme.Muted })
		else
			apply(self.IconObject, { TextTransparency = active and 0 or 0.55 })
		end
	end
end

function Tab:_row(height)
	local window = self.Window
	self._order = self._order + 1
	local row = new("Frame", {
		Name = "Row",
		LayoutOrder = self._order,
		Size = UDim2.new(1, 0, 0, height),
		BackgroundColor3 = window.Theme.Surface,
	}, self.Container)
	corner(row, 10)
	local rowStroke = stroke(row, window.Theme.Stroke, 1)
	window:_theme(row, { BackgroundColor3 = "Surface" })
	window:_theme(rowStroke, { Color = "Stroke" })
	return row
end

function Tab:_interactive(row, hit)
	local window = self.Window
	local hovering, pressed = false, false
	local function paint()
		local theme = window.Theme
		local color = theme.Surface
		if pressed then
			color = theme.SurfacePressed
		elseif hovering then
			color = theme.SurfaceHover
		end
		tween(row, FAST, { BackgroundColor3 = color })
	end
	hit.MouseEnter:Connect(function()
		if UserInputService.MouseEnabled then
			hovering = true
			paint()
		end
	end)
	hit.MouseLeave:Connect(function()
		hovering, pressed = false, false
		paint()
	end)
	hit.MouseButton1Down:Connect(function()
		pressed = true
		paint()
	end)
	hit.MouseButton1Up:Connect(function()
		pressed = false
		paint()
	end)
end

local function newElement(window, row, kind, flag)
	local el = { Type = kind, Flag = flag, Instance = row, _cleanups = {} }

	function el._store(value)
		if flag then
			window.Flags[flag] = value
		end
	end

	function el:SetVisible(state)
		row.Visible = state and true or false
	end

	function el:Destroy()
		if self._destroyed then
			return
		end
		self._destroyed = true
		for _, fn in ipairs(self._cleanups) do
			pcall(fn)
		end
		self._cleanups = {}
		window._allElements[self] = nil
		if flag and window.Elements[flag] == self then
			window.Elements[flag] = nil
			window.Flags[flag] = nil
		end
		row:Destroy()
	end

	if flag then
		if window.Elements[flag] then
			warn("[AurixUI] duplicate flag '" .. tostring(flag) .. "' - the newer element replaces the old one")
		end
		window.Elements[flag] = el
	end
	window._allElements[el] = true
	return el
end

----------------------------------------------------------------------
-- Elements
----------------------------------------------------------------------

function Tab:CreateSection(text)
	local window = self.Window
	self._order = self._order + 1
	local frame = new("Frame", {
		Name = "Section",
		LayoutOrder = self._order,
		Size = UDim2.new(1, 0, 0, 26),
		BackgroundTransparency = 1,
	}, self.Container)
	local lbl = window:_label(frame, {
		Text = string.upper(tostring(text or "Section")),
		Font = FONT_BOLD,
		TextSize = 11,
		Position = UDim2.fromOffset(4, 8),
		Size = UDim2.new(1, -8, 0, 16),
	}, "SubText")
	local section = { Instance = frame }
	function section:Set(newText)
		lbl.Text = string.upper(tostring(newText))
	end
	function section:Destroy()
		frame:Destroy()
	end
	return section
end

function Tab:CreateLabel(options)
	if type(options) == "string" then
		options = { Text = options }
	end
	options = options or {}
	local window = self.Window
	self._order = self._order + 1
	local lbl = window:_label(self.Container, {
		Name = "Label",
		LayoutOrder = self._order,
		Text = tostring(options.Text or "Label"),
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, "SubText")
	padding(lbl, 4, 2, 4, 2)
	local object = { Instance = lbl }
	function object:Set(text)
		lbl.Text = tostring(text)
	end
	function object:Get()
		return lbl.Text
	end
	function object:SetVisible(state)
		lbl.Visible = state and true or false
	end
	function object:Destroy()
		lbl:Destroy()
	end
	return object
end

function Tab:CreateParagraph(options)
	options = options or {}
	local window = self.Window
	local row = self:_row(0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.Size = UDim2.new(1, 0, 0, 0)
	padding(row, 12, 10, 12, 10)
	new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, row)

	local title = window:_label(row, {
		LayoutOrder = 1,
		Text = tostring(options.Title or ""),
		Font = FONT_SEMI,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Visible = (options.Title ~= nil and options.Title ~= ""),
	}, "Text")
	local body = window:_label(row, {
		LayoutOrder = 2,
		Text = tostring(options.Content or ""),
		Font = FONT_REGULAR,
		TextSize = 12,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, "SubText")

	local el = newElement(window, row, "Paragraph", nil)
	function el:Set(data)
		data = data or {}
		if data.Title ~= nil then
			title.Text = tostring(data.Title)
			title.Visible = data.Title ~= ""
		end
		if data.Content ~= nil then
			body.Text = tostring(data.Content)
		end
	end
	return el
end

function Tab:CreateButton(options)
	options = options or {}
	local window = self.Window
	local theme = window.Theme
	local row = self:_row(40)
	local el = newElement(window, row, "Button", nil)

	local textX = 12
	local icon, iconKind = window:_icon(row, options.Icon, 16)
	if icon then
		icon.Position = UDim2.fromOffset(12, 12)
		textX = 36
		if iconKind == "image" then
			window:_theme(icon, { ImageColor3 = "SubText" })
		end
	end

	local label = window:_label(row, {
		Text = tostring(options.Name or "Button"),
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -(textX + 36), 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")

	local arrow, arrowBars = drawChevron(row)
	arrow.Position = UDim2.new(1, -20, 0.5, 0)
	arrow.Rotation = -90
	for _, bar in ipairs(arrowBars) do
		window:_theme(bar, { BackgroundColor3 = "Muted" })
	end

	local hit = new("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 5,
	}, row)
	self:_interactive(row, hit)

	function el:Fire()
		label.TextColor3 = window.Theme.Accent
		tween(label, TweenInfo.new(0.4, Quad, Out), { TextColor3 = window.Theme.Text })
		safe(options.Callback)
	end
	function el:SetText(text)
		label.Text = tostring(text)
	end
	hit.MouseButton1Click:Connect(function()
		el:Fire()
	end)
	return el
end

function Tab:CreateToggle(options)
	options = options or {}
	local window = self.Window
	local theme = window.Theme
	local row = self:_row(40)
	local el = newElement(window, row, "Toggle", options.Flag)
	local value = options.Default == true

	window:_label(row, {
		Text = tostring(options.Name or "Toggle"),
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -72, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")

	local track = new("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(40, 22),
		BackgroundColor3 = theme.Control,
	}, row)
	corner(track, 11)
	local knob = new("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = theme.Knob,
	}, track)
	corner(knob, 8)
	window:_theme(knob, { BackgroundColor3 = "Knob" })

	local hit = new("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 5,
	}, row)
	self:_interactive(row, hit)

	local function render(animated)
		local t = window.Theme
		local color = value and t.Accent or t.Control
		local pos = UDim2.new(0, value and 21 or 3, 0.5, 0)
		if animated then
			tween(track, FAST, { BackgroundColor3 = color })
			tween(knob, TweenInfo.new(0.22, Back, Out), { Position = pos })
		else
			track.BackgroundColor3 = color
			knob.Position = pos
		end
	end
	table.insert(el._cleanups, window:_addUpdater(function()
		render(true)
	end))

	function el:Set(v, silent)
		v = v and true or false
		if v == value then
			return
		end
		value = v
		render(true)
		el._store(value)
		if not silent then
			safe(options.Callback, value)
		end
	end
	function el:Get()
		return value
	end
	function el:Toggle()
		el:Set(not value)
	end
	function el:Serialize()
		return value
	end
	function el:Deserialize(v)
		el:Set(v == true)
	end

	hit.MouseButton1Click:Connect(function()
		el:Set(not value)
	end)

	render(false)
	el._store(value)
	if value then
		task.defer(safe, options.Callback, value)
	end
	return el
end

function Tab:CreateSlider(options)
	options = options or {}
	local window = self.Window
	local theme = window.Theme
	local min = tonumber(options.Min) or 0
	local max = tonumber(options.Max) or 100
	if max < min then
		min, max = max, min
	end
	local step = tonumber(options.Step) or tonumber(options.Increment) or 1
	if step <= 0 then
		step = 1
	end
	local decimals = decimalsOf(step)
	local suffix = options.Suffix and tostring(options.Suffix) or ""

	local row = self:_row(56)
	local el = newElement(window, row, "Slider", options.Flag)
	local value = min

	local function snap(v)
		v = math.clamp(v, min, max)
		local steps = math.floor((v - min) / step + 0.5)
		v = roundTo(min + steps * step, decimals)
		return math.clamp(v, min, max)
	end
	local function format(v)
		if decimals == 0 then
			return tostring(math.floor(v + 0.5))
		end
		return string.format("%." .. decimals .. "f", v)
	end

	window:_label(row, {
		Text = tostring(options.Name or "Slider"),
		Position = UDim2.fromOffset(12, 8),
		Size = UDim2.new(1, -100, 0, 18),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")
	local valueLabel = window:_label(row, {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -12, 0, 8),
		Size = UDim2.fromOffset(80, 18),
		TextXAlignment = Enum.TextXAlignment.Right,
	}, "SubText")

	local bar = new("Frame", {
		Position = UDim2.new(0, 12, 0, 38),
		Size = UDim2.new(1, -24, 0, 6),
		BackgroundColor3 = theme.Control,
	}, row)
	corner(bar, 3)
	window:_theme(bar, { BackgroundColor3 = "Control" })
	local fill = new("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = theme.Accent,
	}, bar)
	corner(fill, 3)
	window:_theme(fill, { BackgroundColor3 = "Accent" })
	local knob = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = theme.Knob,
		ZIndex = 2,
	}, bar)
	corner(knob, 7)
	window:_theme(knob, { BackgroundColor3 = "Knob" })

	local hit = new("TextButton", {
		Position = UDim2.fromOffset(0, 26),
		Size = UDim2.new(1, 0, 1, -26),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 5,
	}, row)

	local function render(animated)
		local alpha = 0
		if max > min then
			alpha = (value - min) / (max - min)
		end
		valueLabel.Text = format(value) .. suffix
		if animated then
			local info = TweenInfo.new(0.12, Quad, Out)
			tween(fill, info, { Size = UDim2.fromScale(alpha, 1) })
			tween(knob, info, { Position = UDim2.fromScale(alpha, 0.5) })
		else
			fill.Size = UDim2.fromScale(alpha, 1)
			knob.Position = UDim2.fromScale(alpha, 0.5)
		end
	end

	function el:Set(v, silent, instant)
		v = tonumber(v)
		if not v then
			return
		end
		v = snap(v)
		if v == value then
			return
		end
		value = v
		render(not instant)
		el._store(value)
		if not silent then
			safe(options.Callback, value)
		end
	end
	function el:Get()
		return value
	end
	function el:Serialize()
		return value
	end
	function el:Deserialize(v)
		el:Set(v)
	end

	local dragging = false
	local function setFromX(x)
		local width = bar.AbsoluteSize.X
		if width <= 0 then
			return
		end
		local alpha = math.clamp((x - bar.AbsolutePosition.X) / width, 0, 1)
		el:Set(min + alpha * (max - min), false, true)
	end

	local tab = self
	hit.InputBegan:Connect(function(input)
		local t = input.UserInputType
		if dragging or (t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch) then
			return
		end
		dragging = true
		tab.Container.ScrollingEnabled = false
		tween(knob, FAST, { Size = UDim2.fromOffset(18, 18) })
		setFromX(input.Position.X)

		local dragInput = input
		local moveConn, endConn
		moveConn = window:_tempConnect(UserInputService.InputChanged, function(changed)
			local isMouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
				and changed.UserInputType == Enum.UserInputType.MouseMovement
			local isTouch = dragInput.UserInputType == Enum.UserInputType.Touch and changed == dragInput
			if isMouse or isTouch then
				setFromX(changed.Position.X)
			end
		end)
		endConn = window:_tempConnect(UserInputService.InputEnded, function(ended)
			local mouseUp = dragInput.UserInputType == Enum.UserInputType.MouseButton1
				and ended.UserInputType == Enum.UserInputType.MouseButton1
			if mouseUp or ended == dragInput then
				dragging = false
				tab.Container.ScrollingEnabled = true
				tween(knob, FAST, { Size = UDim2.fromOffset(14, 14) })
				window:_release(moveConn)
				window:_release(endConn)
			end
		end)
	end)

	table.insert(el._cleanups, function()
		tab.Container.ScrollingEnabled = true
	end)

	value = snap(tonumber(options.Default) or min)
	render(false)
	el._store(value)
	task.defer(safe, options.Callback, value)
	return el
end

function Tab:CreateDropdown(options)
	options = options or {}
	local window = self.Window
	local theme = window.Theme
	local multi = options.Multi == true or options.MultipleOptions == true
	local ROW_H = 40
	local ITEM_H = 30
	local MAX_VISIBLE = 5

	local row = self:_row(ROW_H)
	row.ClipsDescendants = true
	local el = newElement(window, row, "Dropdown", options.Flag)

	local items = {}
	local function normalize(list)
		local result = {}
		for _, option in ipairs(list or {}) do
			result[#result + 1] = tostring(option)
		end
		return result
	end
	items = normalize(options.Options)

	local selectedValue = nil -- single mode
	local selectedSet = {} -- multi mode
	local opened = false
	local buttons = {}

	window:_label(row, {
		Text = tostring(options.Name or "Dropdown"),
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(0.5, -12, 0, ROW_H),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")
	local valueLabel = window:_label(row, {
		Text = "None",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -36, 0, 0),
		Size = UDim2.new(0.5, -44, 0, ROW_H),
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "SubText")

	local chevron, chevronBars = drawChevron(row)
	chevron.Position = UDim2.new(1, -20, 0, ROW_H / 2)
	for _, bar in ipairs(chevronBars) do
		window:_theme(bar, { BackgroundColor3 = "SubText" })
	end

	local header = new("TextButton", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, ROW_H),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 5,
	}, row)
	self:_interactive(row, header)

	local body = new("ScrollingFrame", {
		Name = "Options",
		Position = UDim2.fromOffset(8, ROW_H + 2),
		Size = UDim2.new(1, -16, 0, 0),
		BackgroundTransparency = 1,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = theme.Muted,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
	}, row)
	window:_theme(body, { ScrollBarImageColor3 = "Muted" })
	new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, body)
	local emptyLabel = window:_label(body, {
		Text = "No options",
		Size = UDim2.new(1, 0, 0, ITEM_H),
		TextXAlignment = Enum.TextXAlignment.Center,
		Visible = false,
	}, "Muted")

	local function listHeight()
		local n = #items
		if n == 0 then
			return ITEM_H
		end
		return math.min(n, MAX_VISIBLE) * ITEM_H + (math.min(n, MAX_VISIBLE) - 1) * 2
	end
	local function openHeight()
		return ROW_H + 2 + listHeight() + 8
	end

	local function isSelected(name)
		if multi then
			return selectedSet[name] == true
		end
		return selectedValue == name
	end

	local function getValue()
		if multi then
			local list = {}
			for _, name in ipairs(items) do
				if selectedSet[name] then
					list[#list + 1] = name
				end
			end
			return list
		end
		return selectedValue
	end

	local function updateDisplay()
		if multi then
			local list = getValue()
			valueLabel.Text = (#list > 0) and table.concat(list, ", ") or "None"
		else
			valueLabel.Text = selectedValue or "None"
		end
	end

	local function paintOption(name, animated)
		local entry = buttons[name]
		if not entry then
			return
		end
		local t = window.Theme
		local selected = isSelected(name)
		local info = animated and FAST or nil
		local function apply(inst, goal)
			if info then
				tween(inst, info, goal)
			else
				for k, v in pairs(goal) do
					inst[k] = v
				end
			end
		end
		apply(entry.Button, { BackgroundTransparency = selected and 0 or 1, BackgroundColor3 = t.SurfaceHover })
		apply(entry.Label, { TextColor3 = selected and t.Text or t.SubText })
		if multi then
			apply(entry.Mark, { BackgroundTransparency = selected and 0 or 1, BackgroundColor3 = t.Accent })
			apply(entry.MarkStroke, { Color = selected and t.Accent or t.Muted })
		else
			apply(entry.Mark, { BackgroundTransparency = selected and 0 or 1, BackgroundColor3 = t.Accent })
		end
	end
	local function paintAll(animated)
		for name in pairs(buttons) do
			paintOption(name, animated)
		end
	end
	table.insert(el._cleanups, window:_addUpdater(function()
		paintAll(true)
	end))

	local function setOpen(state, instant)
		opened = state
		local height = state and openHeight() or ROW_H
		body.Size = UDim2.new(1, -16, 0, listHeight())
		if instant then
			row.Size = UDim2.new(1, 0, 0, height)
			chevron.Rotation = state and 180 or 0
		else
			tween(row, MEDIUM, { Size = UDim2.new(1, 0, 0, height) })
			tween(chevron, MEDIUM, { Rotation = state and 180 or 0 })
		end
	end

	local function commit(silent)
		paintAll(true)
		updateDisplay()
		local value = getValue()
		el._store(value)
		if not silent then
			safe(options.Callback, value)
		end
	end

	local function choose(name)
		if multi then
			if selectedSet[name] then
				selectedSet[name] = nil
			else
				selectedSet[name] = true
			end
		else
			selectedValue = name
			if options.CloseOnSelect ~= false then
				setOpen(false)
			end
		end
		commit(false)
	end

	local function build()
		for _, entry in pairs(buttons) do
			entry.Button:Destroy()
		end
		buttons = {}
		emptyLabel.Visible = #items == 0
		local t = window.Theme
		for i, name in ipairs(items) do
			local btn = new("TextButton", {
				Name = name,
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, ITEM_H),
				BackgroundColor3 = t.SurfaceHover,
				BackgroundTransparency = 1,
				Text = "",
			}, body)
			corner(btn, 7)
			local lbl = new("TextLabel", {
				BackgroundTransparency = 1,
				Text = name,
				Font = FONT,
				TextSize = 13,
				TextColor3 = t.SubText,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -40, 1, 0),
			}, btn)
			local mark, markStroke
			if multi then
				mark = new("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.fromOffset(14, 14),
					BackgroundColor3 = t.Accent,
					BackgroundTransparency = 1,
				}, btn)
				corner(mark, 4)
				markStroke = stroke(mark, t.Muted, 1)
			else
				mark = new("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(8, 8),
					BackgroundColor3 = t.Accent,
					BackgroundTransparency = 1,
				}, btn)
				corner(mark, 4)
			end
			buttons[name] = { Button = btn, Label = lbl, Mark = mark, MarkStroke = markStroke }
			btn.MouseButton1Click:Connect(function()
				choose(name)
			end)
			paintOption(name, false)
		end
		body.Size = UDim2.new(1, -16, 0, listHeight())
		if opened then
			row.Size = UDim2.new(1, 0, 0, openHeight())
		end
	end

	local function applyValue(v)
		if multi then
			selectedSet = {}
			local list = type(v) == "table" and v or { v }
			for _, name in ipairs(list) do
				name = tostring(name)
				if table.find(items, name) then
					selectedSet[name] = true
				end
			end
		else
			if type(v) == "table" then
				v = v[1]
			end
			if v ~= nil and table.find(items, tostring(v)) then
				selectedValue = tostring(v)
			else
				selectedValue = nil
			end
		end
	end

	function el:Set(v, silent)
		applyValue(v)
		commit(silent)
	end
	function el:Get()
		return getValue()
	end
	function el:Refresh(newOptions, keepSelection)
		local previous = getValue()
		items = normalize(newOptions)
		if keepSelection == false then
			selectedValue, selectedSet = nil, {}
		else
			applyValue(previous)
		end
		build()
		updateDisplay()
		el._store(getValue())
	end
	function el:Open()
		setOpen(true)
	end
	function el:Close()
		setOpen(false)
	end
	function el:Toggle()
		setOpen(not opened)
	end
	function el:Serialize()
		return getValue()
	end
	function el:Deserialize(v)
		el:Set(v)
	end

	header.MouseButton1Click:Connect(function()
		setOpen(not opened)
	end)

	build()
	local hasDefault = options.Default ~= nil
	if hasDefault then
		applyValue(options.Default)
	end
	paintAll(false)
	updateDisplay()
	setOpen(false, true)
	el._store(getValue())
	if hasDefault then
		task.defer(safe, options.Callback, getValue())
	end
	return el
end

function Tab:CreateTextBox(options)
	options = options or {}
	local window = self.Window
	local theme = window.Theme
	local row = self:_row(40)
	local el = newElement(window, row, "TextBox", options.Flag)
	local clearable = options.Clearable ~= false
	local value = ""

	window:_label(row, {
		Text = tostring(options.Name or "TextBox"),
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(0.4, -12, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")

	local field = new("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8, 0.5, 0),
		Size = UDim2.new(0.6, -14, 0, 28),
		BackgroundColor3 = theme.Control,
	}, row)
	corner(field, 7)
	window:_theme(field, { BackgroundColor3 = "Control" })
	local fieldStroke = stroke(field, theme.Stroke, 1)
	window:_theme(fieldStroke, { Color = "Stroke" })

	local box = new("TextBox", {
		Position = UDim2.fromOffset(9, 0),
		Size = UDim2.new(1, -34, 1, 0),
		BackgroundTransparency = 1,
		Font = FONT_REGULAR,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = options.ClearTextOnFocus == true,
		PlaceholderText = tostring(options.Placeholder or "Type here..."),
		Text = "",
		ClipsDescendants = true,
	}, field)
	window:_theme(box, { TextColor3 = "Text", PlaceholderColor3 = "Muted" })

	local clearBtn = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		ZIndex = 3,
	}, field)
	local _, clearBars = drawCross(clearBtn, 9, 2)
	for _, bar in ipairs(clearBars) do
		window:_theme(bar, { BackgroundColor3 = "Muted" })
	end

	local suppress = false
	local function setValue(text, silent)
		text = tostring(text or "")
		if options.Numeric then
			text = text:gsub("[^%d%.%-]", "")
		end
		value = text
		if box.Text ~= text then
			suppress = true
			box.Text = text
			suppress = false
		end
		clearBtn.Visible = clearable and text ~= ""
		el._store(value)
		if not silent then
			safe(options.Callback, value)
		end
	end

	function el:Set(text, silent)
		setValue(text, silent)
	end
	function el:Get()
		return value
	end
	function el:Serialize()
		return value
	end
	function el:Deserialize(v)
		setValue(v, false)
	end

	box:GetPropertyChangedSignal("Text"):Connect(function()
		if suppress then
			return
		end
		local text = box.Text
		if options.Numeric then
			local filtered = text:gsub("[^%d%.%-]", "")
			if filtered ~= text then
				box.Text = filtered
				return
			end
		end
		clearBtn.Visible = clearable and text ~= ""
		if options.LiveCallback then
			value = text
			el._store(value)
			safe(options.Callback, value)
		end
	end)
	box.Focused:Connect(function()
		tween(fieldStroke, FAST, { Color = window.Theme.Accent })
	end)
	box.FocusLost:Connect(function()
		tween(fieldStroke, FAST, { Color = window.Theme.Stroke })
		if not options.LiveCallback or box.Text ~= value then
			setValue(box.Text, false)
		end
		if options.ClearOnEnter then
			setValue("", true)
		end
	end)
	clearBtn.MouseButton1Click:Connect(function()
		setValue("", false)
	end)

	local default = options.Default
	if default ~= nil and tostring(default) ~= "" then
		setValue(default, true)
		task.defer(safe, options.Callback, value)
	else
		el._store(value)
	end
	return el
end

function Tab:CreateKeybind(options)
	options = options or {}
	local window = self.Window
	local theme = window.Theme
	local row = self:_row(40)
	local el = newElement(window, row, "Keybind", options.Flag)
	el._key = resolveKey(options.Default)
	el._callback = options.Callback
	el._listening = false
	local listenConn

	window:_label(row, {
		Text = tostring(options.Name or "Keybind"),
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -110, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, "Text")

	local btn = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8, 0.5, 0),
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = theme.Control,
		Font = FONT,
		TextSize = 12,
		TextColor3 = theme.SubText,
		Text = "None",
	}, row)
	corner(btn, 7)
	padding(btn, 10, 0, 10, 0)
	new("UISizeConstraint", { MinSize = Vector2.new(58, 26) }, btn)
	window:_theme(btn, { BackgroundColor3 = "Control" })
	local btnStroke = stroke(btn, theme.Stroke, 1)
	window:_theme(btnStroke, { Color = "Stroke" })

	local function render()
		local t = window.Theme
		btn.Text = el._listening and "..." or (el._key and el._key.Name or "None")
		tween(btn, FAST, { TextColor3 = el._listening and t.Accent or t.SubText })
	end
	table.insert(el._cleanups, window:_addUpdater(render))

	local function stopListening()
		if listenConn then
			window:_release(listenConn)
			listenConn = nil
		end
		-- deferred so the same key press cannot also fire the bound callback
		task.defer(function()
			el._listening = false
			if not el._destroyed then
				render()
			end
		end)
	end
	table.insert(el._cleanups, function()
		if listenConn then
			window:_release(listenConn)
			listenConn = nil
		end
		window._keybinds[el] = nil
	end)

	function el:Set(key, silent)
		el._key = resolveKey(key)
		render()
		el._store(el._key and el._key.Name or "None")
		if not silent then
			safe(options.ChangedCallback, el._key)
		end
	end
	function el:Get()
		return el._key
	end
	function el:Serialize()
		return el._key and el._key.Name or "None"
	end
	function el:Deserialize(v)
		el:Set(v)
	end

	btn.MouseButton1Click:Connect(function()
		if el._listening then
			return
		end
		el._listening = true
		render()
		listenConn = window:_tempConnect(UserInputService.InputBegan, function(input)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end
			local code = input.KeyCode
			if code == Enum.KeyCode.Escape then
				stopListening()
			elseif code == Enum.KeyCode.Backspace then
				el:Set(nil)
				stopListening()
			else
				el:Set(code)
				stopListening()
			end
		end)
	end)

	window._keybinds[el] = true
	render()
	el._store(el._key and el._key.Name or "None")
	return el
end

----------------------------------------------------------------------
-- Notifications
----------------------------------------------------------------------

function Window:Notify(options)
	if self.Destroyed then
		return
	end
	if type(options) == "string" then
		options = { Content = options }
	end
	options = options or {}

	local theme = self.Theme
	local width = self.NotifyWidth or 300
	local title = tostring(options.Title or self.Name)
	local content = tostring(options.Content or "")
	local duration = tonumber(options.Duration) or 4
	local kind = options.Type or "Info"

	local accent = theme.Accent
	if kind == "Success" then
		accent = theme.Success
	elseif kind == "Warning" then
		accent = theme.Warning
	elseif kind == "Error" then
		accent = theme.Error
	end

	local textWidth = width - 44
	local contentHeight = 0
	if content ~= "" then
		contentHeight = math.ceil(measureText(content, 12, FONT_REGULAR, textWidth).Y)
	end
	local height = 14 + 16 + ((contentHeight > 0) and (contentHeight + 4) or 0) + 18

	self._notifyOrder = self._notifyOrder + 1
	local holder = new("Frame", {
		Name = "Notification",
		LayoutOrder = self._notifyOrder,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
	}, self.NotifyHolder)

	local card = new("CanvasGroup", {
		Size = UDim2.new(1, 0, 0, height),
		BackgroundColor3 = theme.Island,
		GroupTransparency = 1,
	}, holder)
	corner(card, 16)
	stroke(card, theme.Stroke, 1)

	local dot = new("Frame", {
		Position = UDim2.fromOffset(14, 18),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = accent,
	}, card)
	corner(dot, 4)

	self:_label(card, {
		Text = title,
		Font = FONT_SEMI,
		Position = UDim2.fromOffset(30, 14),
		Size = UDim2.new(1, -44, 0, 16),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, nil)
	if contentHeight > 0 then
		self:_label(card, {
			Text = content,
			Font = FONT_REGULAR,
			TextSize = 12,
			TextColor3 = theme.SubText,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
			Position = UDim2.fromOffset(30, 34),
			Size = UDim2.new(1, -44, 0, contentHeight),
		}, nil)
	end

	local track = new("Frame", {
		Position = UDim2.new(0, 14, 0, height - 8),
		Size = UDim2.new(1, -28, 0, 2),
		BackgroundColor3 = theme.Control,
	}, card)
	corner(track, 1)
	local progress = new("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = accent,
	}, track)
	corner(progress, 1)

	local closeHit = new("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 10,
	}, card)

	local dismissed = false
	local function dismiss()
		if dismissed or not holder.Parent then
			return
		end
		dismissed = true
		tween(card, TweenInfo.new(0.2, Quad, Out), { GroupTransparency = 1 })
		tween(holder, TweenInfo.new(0.3, Quad, In), { Size = UDim2.new(1, 0, 0, 0) })
		task.delay(0.35, function()
			if holder.Parent then
				holder:Destroy()
			end
		end)
	end
	closeHit.MouseButton1Click:Connect(dismiss)

	tween(holder, TweenInfo.new(0.4, Quint, Out), { Size = UDim2.new(1, 0, 0, height) })
	tween(card, TweenInfo.new(0.3, Quad, Out), { GroupTransparency = 0 })
	tween(progress, TweenInfo.new(math.max(duration, 0.5), Linear), { Size = UDim2.fromScale(0, 1) })
	task.delay(duration, dismiss)
end

----------------------------------------------------------------------
-- Configuration save / load
----------------------------------------------------------------------

function Window:SaveConfig(name)
	name = sanitizeName(name)
	if name == "" then
		return false, "Enter a valid config name"
	end
	if not fsAvailable() then
		return false, "File functions are not available in this environment"
	end
	local data = {}
	for flag, el in pairs(self.Elements) do
		if el.Serialize then
			local ok, value = pcall(el.Serialize, el)
			if ok and value ~= nil then
				data[flag] = value
			end
		end
	end
	local ok, err = pcall(function()
		ensureFolder(self.ConfigFolder)
		writefile(self.ConfigFolder .. "/" .. name .. ".json", HttpService:JSONEncode(data))
	end)
	if not ok then
		return false, tostring(err)
	end
	return true
end

function Window:LoadConfig(name)
	name = sanitizeName(name)
	if name == "" then
		return false, "Select a config first"
	end
	if not fsAvailable() then
		return false, "File functions are not available in this environment"
	end
	local path = self.ConfigFolder .. "/" .. name .. ".json"
	local okRead, raw = pcall(function()
		if not isfile(path) then
			return nil
		end
		return readfile(path)
	end)
	if not okRead or not raw then
		return false, "Config '" .. name .. "' was not found"
	end
	local okDecode, data = pcall(function()
		return HttpService:JSONDecode(raw)
	end)
	if not okDecode or type(data) ~= "table" then
		return false, "Config file is corrupted"
	end
	for flag, value in pairs(data) do
		local el = self.Elements[flag]
		if el and el.Deserialize then
			local ok, err = pcall(el.Deserialize, el, value)
			if not ok then
				warn("[AurixUI] failed to load flag '" .. tostring(flag) .. "': " .. tostring(err))
			end
		end
	end
	return true
end

function Window:ListConfigs()
	local result = {}
	if type(listfiles) ~= "function" or type(isfolder) ~= "function" then
		return result
	end
	local ok, files = pcall(function()
		if not isfolder(self.ConfigFolder) then
			return {}
		end
		return listfiles(self.ConfigFolder)
	end)
	if ok and type(files) == "table" then
		for _, path in ipairs(files) do
			local n = tostring(path):match("([^/\\]+)%.json$")
			if n then
				result[#result + 1] = n
			end
		end
	end
	table.sort(result)
	return result
end

function Window:DeleteConfig(name)
	name = sanitizeName(name)
	if name == "" then
		return false, "Select a config first"
	end
	if type(delfile) ~= "function" then
		return false, "File functions are not available in this environment"
	end
	local path = self.ConfigFolder .. "/" .. name .. ".json"
	local ok, err = pcall(function()
		if isfile(path) then
			delfile(path)
		end
	end)
	if not ok then
		return false, tostring(err)
	end
	return true
end

----------------------------------------------------------------------
-- Ready-made settings tab
----------------------------------------------------------------------

function Window:CreateSettingsTab(options)
	options = options or {}
	local window = self
	local tab = self:CreateTab({ Name = options.Name or "Settings", Icon = options.Icon or "settings" })

	tab:CreateSection("Interface")
	local themeNames = {}
	for name in pairs(Library.Themes) do
		themeNames[#themeNames + 1] = name
	end
	table.sort(themeNames)
	tab:CreateDropdown({
		Name = "Theme",
		Options = themeNames,
		Default = Library.Themes[self.ThemeName] and self.ThemeName or "Dark",
		Flag = "AurixUI_Theme",
		Callback = function(value)
			window:SetTheme(value)
		end,
	})
	tab:CreateKeybind({
		Name = "Toggle UI Key",
		Default = self.ToggleKey,
		Flag = "AurixUI_ToggleKey",
		ChangedCallback = function(key)
			window.ToggleKey = key
		end,
	})
	tab:CreateButton({
		Name = "Test Notification",
		Callback = function()
			window:Notify({ Title = "Notification", Content = "This is how notifications look.", Type = "Info" })
		end,
	})

	tab:CreateSection("Configuration")
	local nameBox = tab:CreateTextBox({ Name = "Config Name", Placeholder = "my-config" })
	local list = tab:CreateDropdown({ Name = "Saved Configs", Options = self:ListConfigs() })

	local function currentName()
		local typed = sanitizeName(nameBox:Get())
		if typed ~= "" then
			return typed
		end
		return list:Get() or ""
	end
	local function report(ok, err, success)
		if ok then
			window:Notify({ Title = "Configuration", Content = success, Type = "Success", Duration = 3 })
		else
			window:Notify({ Title = "Configuration", Content = tostring(err), Type = "Error", Duration = 4 })
		end
	end

	tab:CreateButton({
		Name = "Save Config",
		Callback = function()
			local name = currentName()
			local ok, err = window:SaveConfig(name)
			report(ok, err, "Saved '" .. name .. "'")
			list:Refresh(window:ListConfigs())
			if ok then
				list:Set(name, true)
			end
		end,
	})
	tab:CreateButton({
		Name = "Load Config",
		Callback = function()
			local name = currentName()
			local ok, err = window:LoadConfig(name)
			report(ok, err, "Loaded '" .. name .. "'")
		end,
	})
	tab:CreateButton({
		Name = "Delete Config",
		Callback = function()
			local name = currentName()
			local ok, err = window:DeleteConfig(name)
			report(ok, err, "Deleted '" .. name .. "'")
			list:Refresh(window:ListConfigs(), false)
		end,
	})
	tab:CreateButton({
		Name = "Refresh List",
		Callback = function()
			list:Refresh(window:ListConfigs())
		end,
	})

	tab:CreateSection("Danger zone")
	tab:CreateButton({
		Name = "Unload UI",
		Callback = function()
			window:Destroy()
		end,
	})
	return tab
end

----------------------------------------------------------------------
-- Destroy
----------------------------------------------------------------------

function Window:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true

	for conn in pairs(self._temp) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	self._temp = {}

	for el in pairs(self._allElements) do
		pcall(el.Destroy, el)
	end
	self._allElements = {}
	self._updaters = {}
	self._keybinds = {}
	self.Elements = {}
	self.Flags = {}

	self.Maid:Clean()

	for i, window in ipairs(Library.Windows) do
		if window == self then
			table.remove(Library.Windows, i)
			break
		end
	end
end

return Library
