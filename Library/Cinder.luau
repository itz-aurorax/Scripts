--!nocheck
--[[
    Cinder UI  v1.0.0
    A compact, dark, desktop-style interface library for Roblox (PC + touch).

    Modules in this file, in order:
      1. Services / environment     6. Window
      2. Utilities + Maid           7. Tabs
      3. Themes                     8. Components
      4. Icons (drawn, no assets)   9. Notifications, dialogs, tooltips
      5. Theme binding             10. Config system
]]

---------------------------------------------------------------------------
-- 1. Services / environment
---------------------------------------------------------------------------
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer

local Library = { Version = "1.0.0", Windows = {} }

local FONT = Enum.Font.GothamMedium
local FONT_BOLD = Enum.Font.GothamBold
local FONT_REG = Enum.Font.Gotham

---------------------------------------------------------------------------
-- 2. Utilities + Maid
---------------------------------------------------------------------------
local Maid = {}
Maid.__index = Maid

function Maid.new()
    return setmetatable({ tasks = {}, dead = false }, Maid)
end

local function dispose(item)
    local kind = typeof(item)
    if kind == "function" then
        item()
    elseif kind == "RBXScriptConnection" then
        item:Disconnect()
    elseif kind == "Instance" then
        item:Destroy()
    elseif kind == "table" and item.Clean then
        item:Clean()
    end
end

function Maid:Give(item)
    if self.dead then
        dispose(item)
    else
        table.insert(self.tasks, item)
    end
    return item
end

function Maid:Clean()
    if self.dead then
        return
    end
    self.dead = true
    for i = #self.tasks, 1, -1 do
        pcall(dispose, self.tasks[i])
        self.tasks[i] = nil
    end
end

local function create(class, props, children)
    local inst = Instance.new(class)
    if inst:IsA("GuiObject") then
        inst.BorderSizePixel = 0
    end
    if inst:IsA("GuiButton") then
        inst.AutoButtonColor = false
    end
    if class == "TextLabel" or class == "TextButton" or class == "TextBox" then
        inst.Font = FONT
        inst.TextSize = 13
        inst.Text = ""
    end
    local parent
    for key, value in pairs(props or {}) do
        if key == "Parent" then
            parent = value
        else
            inst[key] = value
        end
    end
    for _, child in ipairs(children or {}) do
        child.Parent = inst
    end
    inst.Parent = parent
    return inst
end

local function corner(radius, parent)
    return create("UICorner", { CornerRadius = UDim.new(0, radius), Parent = parent })
end

local function padding(parent, top, right, bottom, left)
    return create("UIPadding", {
        PaddingTop = UDim.new(0, top),
        PaddingRight = UDim.new(0, right),
        PaddingBottom = UDim.new(0, bottom),
        PaddingLeft = UDim.new(0, left),
        Parent = parent,
    })
end

local function list(parent, gap, horizontal)
    return create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, gap),
        FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
        Parent = parent,
    })
end

local function tween(inst, time, props, style, direction)
    local info = TweenInfo.new(time, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out)
    local t = TweenService:Create(inst, info, props)
    t:Play()
    return t
end

local function safeCall(callback, ...)
    if not callback then
        return
    end
    local args = table.pack(...)
    task.spawn(function()
        local ok, err = pcall(callback, table.unpack(args, 1, args.n))
        if not ok then
            warn("[Cinder] callback error: " .. tostring(err))
        end
    end)
end

local function isPress(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function environment()
    if typeof(getgenv) == "function" then
        return getgenv()
    end
    return shared
end

---------------------------------------------------------------------------
-- 3. Themes
---------------------------------------------------------------------------
local rgb = Color3.fromRGB

Library.Themes = {
    Dark = {
        Background = rgb(20, 20, 23), Sidebar = rgb(26, 26, 30), Surface = rgb(33, 33, 38),
        Hover = rgb(42, 42, 48), Stroke = rgb(52, 52, 60), Track = rgb(58, 58, 66),
        Text = rgb(240, 240, 244), SubText = rgb(146, 146, 156), Accent = rgb(220, 35, 55),
    },
    Midnight = {
        Background = rgb(13, 16, 26), Sidebar = rgb(18, 22, 35), Surface = rgb(25, 30, 47),
        Hover = rgb(33, 40, 62), Stroke = rgb(45, 54, 82), Track = rgb(52, 62, 92),
        Text = rgb(233, 237, 250), SubText = rgb(132, 144, 180), Accent = rgb(88, 128, 255),
    },
    Amoled = {
        Background = rgb(0, 0, 0), Sidebar = rgb(8, 8, 9), Surface = rgb(16, 16, 18),
        Hover = rgb(26, 26, 29), Stroke = rgb(36, 36, 40), Track = rgb(44, 44, 50),
        Text = rgb(245, 245, 245), SubText = rgb(135, 135, 140), Accent = rgb(220, 35, 55),
    },
    Light = {
        Background = rgb(246, 246, 248), Sidebar = rgb(237, 237, 241), Surface = rgb(255, 255, 255),
        Hover = rgb(232, 232, 237), Stroke = rgb(214, 214, 222), Track = rgb(200, 200, 209),
        Text = rgb(28, 28, 33), SubText = rgb(108, 108, 120), Accent = rgb(220, 35, 55),
    },
}

function Library:AddTheme(name, colors)
    local theme = {}
    for key, value in pairs(Library.Themes.Dark) do
        theme[key] = value
    end
    for key, value in pairs(colors) do
        theme[key] = value
    end
    Library.Themes[name] = theme
end

---------------------------------------------------------------------------
-- 4. Icons: line drawings on a 24x24 grid, so no image assets are needed.
--    { x1, y1, x2, y2 } is a line; { "o", cx, cy, r } is a circle.
---------------------------------------------------------------------------
local atan2 = math.atan2 or math.atan

local ICONS = {
    home = { {3,11,12,3}, {12,3,21,11}, {5,10,5,21}, {19,10,19,21}, {5,21,19,21}, {10,21,10,15}, {14,21,14,15}, {10,15,14,15} },
    main = { {3,11,12,3}, {12,3,21,11}, {6,9,6,21}, {18,9,18,21}, {6,21,18,21} },
    layers = { {12,3,21,8}, {21,8,12,13}, {12,13,3,8}, {3,8,12,3}, {3,13,12,18}, {12,18,21,13}, {3,17,12,22}, {12,22,21,17} },
    settings = { {3,6,21,6}, {3,12,21,12}, {3,18,21,18}, {"o",9,6,2.5}, {"o",16,12,2.5}, {"o",8,18,2.5} },
    user = { {"o",12,8,4}, {4,21,6,16}, {6,16,18,16}, {18,16,20,21} },
    sword = { {4,4,17,17}, {20,4,7,17}, {14,20,20,14}, {4,14,10,20}, {17,17,21,21}, {7,17,3,21} },
    star = { {12,2,15,9}, {15,9,22,9}, {22,9,16,14}, {16,14,19,21}, {19,21,12,17}, {12,17,5,21}, {5,21,8,14}, {8,14,2,9}, {2,9,9,9}, {9,9,12,2} },
    eye = { {2,12,7,7}, {7,7,17,7}, {17,7,22,12}, {22,12,17,17}, {17,17,7,17}, {7,17,2,12}, {"o",12,12,3} },
    grid = { {3,3,10,3}, {10,3,10,10}, {10,10,3,10}, {3,10,3,3}, {14,3,21,3}, {21,3,21,10}, {21,10,14,10}, {14,10,14,3},
             {3,14,10,14}, {10,14,10,21}, {10,21,3,21}, {3,21,3,14}, {14,14,21,14}, {21,14,21,21}, {21,21,14,21}, {14,21,14,14} },
    map = { {3,6,9,3}, {9,3,15,6}, {15,6,21,3}, {21,3,21,18}, {21,18,15,21}, {15,21,9,18}, {9,18,3,21}, {3,21,3,6}, {9,3,9,18}, {15,6,15,21} },
    bell = { {6,17,6,10}, {6,10,9,5}, {9,5,15,5}, {15,5,18,10}, {18,10,18,17}, {4,17,20,17}, {10,21,14,21} },
    info = { {"o",12,12,9}, {12,11,12,17}, {12,7,12,8} },
    code = { {8,6,2,12}, {2,12,8,18}, {16,6,22,12}, {22,12,16,18} },
    search = { {"o",10.5,10.5,6.5}, {15.5,15.5,21,21} },
    close = { {6,6,18,18}, {18,6,6,18} },
    minimize = { {5,12,19,12} },
    maximize = { {5,5,19,5}, {19,5,19,19}, {19,19,5,19}, {5,19,5,5} },
    menu = { {4,6,20,6}, {4,12,20,12}, {4,18,20,18} },
    chevron = { {6,9,12,15}, {12,15,18,9} },
    chevronUp = { {6,15,12,9}, {12,9,18,15} },
    chevronRight = { {9,6,15,12}, {15,12,9,18} },
    check = { {4,12,10,18}, {10,18,20,6} },
}

Library.Icons = ICONS

---------------------------------------------------------------------------
-- 5. Theme binding
--    Every themed property is registered once, so SetTheme/SetAccent can
--    repaint live. A binding is removed when its Maid is cleaned.
---------------------------------------------------------------------------
local Window = {}
Window.__index = Window

local function resolve(theme, key)
    if typeof(key) == "function" then
        return key(theme)
    end
    return theme[key]
end

function Window:_bind(maid, inst, prop, key)
    local binding = { inst = inst, prop = prop, key = key }
    self._bindings[binding] = true
    inst[prop] = resolve(self.Theme, key)
    maid:Give(function()
        self._bindings[binding] = nil
    end)
    return binding
end

function Window:_paint(binding, time)
    local value = resolve(self.Theme, binding.key)
    if time then
        tween(binding.inst, time, { [binding.prop] = value })
    else
        binding.inst[binding.prop] = value
    end
end

function Window:_repaint()
    for binding in pairs(self._bindings) do
        self:_paint(binding, 0.25)
    end
end

function Window:_icon(maid, parent, name, size, key)
    key = key or "SubText"
    if typeof(name) == "string" and (name:find("rbxasset") or name:find("rbxthumb")) then
        local image = create("ImageLabel", {
            Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, Image = name, Parent = parent,
        })
        local binding = self:_bind(maid, image, "ImageColor3", key)
        return image, { binding }
    end
    -- Roblox does not clip rotated frames inside scrolling lists, but a
    -- CanvasGroup does, so icons with diagonal strokes are drawn inside one.
    local shapes = ICONS[name] or ICONS.grid
    local holderClass = "Frame"
    for _, shape in ipairs(shapes) do
        if shape[1] ~= "o" and shape[1] ~= shape[3] and shape[2] ~= shape[4] then
            holderClass = "CanvasGroup"
        end
    end
    local holder = create(holderClass, {
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, Parent = parent,
    })
    local bindings = {}
    local scale = size / 24
    local thickness = math.max(1.4, size / 11)
    for _, shape in ipairs(shapes) do
        if shape[1] == "o" then
            local diameter = shape[4] * 2 * scale
            local ring = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(shape[2] * scale, shape[3] * scale),
                Size = UDim2.fromOffset(diameter - thickness, diameter - thickness),
                BackgroundTransparency = 1, Parent = holder,
            })
            corner(100, ring)
            local stroke = create("UIStroke", { Thickness = thickness, Parent = ring })
            table.insert(bindings, self:_bind(maid, stroke, "Color", key))
        else
            local x1, y1 = shape[1] * scale, shape[2] * scale
            local x2, y2 = shape[3] * scale, shape[4] * scale
            local dx, dy = x2 - x1, y2 - y1
            local line = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2),
                Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + thickness, thickness),
                Rotation = math.deg(atan2(dy, dx)),
                Parent = holder,
            })
            corner(4, line)
            table.insert(bindings, self:_bind(maid, line, "BackgroundColor3", key))
        end
    end
    return holder, bindings
end

local function recolorIcon(window, bindings, key)
    for _, binding in ipairs(bindings) do
        binding.key = key
        window:_paint(binding, 0.15)
    end
end

-- Small helpers that build themed pieces.
function Window:_frame(maid, props, key, radius)
    local frame = create("Frame", props)
    local binding
    if key then
        binding = self:_bind(maid, frame, "BackgroundColor3", key)
    end
    if radius then
        corner(radius, frame)
    end
    return frame, binding
end

function Window:_text(maid, props, key)
    local class = props.Class or "TextLabel"
    props.Class = nil
    if props.BackgroundTransparency == nil then
        props.BackgroundTransparency = 1
    end
    if props.TextXAlignment == nil and class ~= "TextButton" then
        props.TextXAlignment = Enum.TextXAlignment.Left
    end
    local label = create(class, props)
    local binding = self:_bind(maid, label, "TextColor3", key or "Text")
    return label, binding
end

function Window:_stroke(maid, parent, key, transparency)
    local stroke = create("UIStroke", {
        Thickness = 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
    self:_bind(maid, stroke, "Color", key or "Stroke")
    return stroke
end

-- Hover + press feedback for any clickable surface.
function Window:_feedback(maid, button, binding, restKey, hoverKey)
    local function to(key)
        binding.key = key
        self:_paint(binding, 0.12)
    end
    maid:Give(button.MouseEnter:Connect(function() to(hoverKey or "Hover") end))
    maid:Give(button.MouseLeave:Connect(function() to(restKey) end))
    maid:Give(button.InputBegan:Connect(function(input)
        if isPress(input) then to(hoverKey or "Hover") end
    end))
    maid:Give(button.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then to(restKey) end
    end))
end

-- One shared drag handler per window (window drag, sliders, colour picker).
function Window:_drag(input, onMove, onEnd)
    if self._activeDrag and self._activeDrag.onEnd then
        self._activeDrag.onEnd()
    end
    self._activeDrag = { input = input, onMove = onMove, onEnd = onEnd }
end

---------------------------------------------------------------------------
-- 6. Window
---------------------------------------------------------------------------
local TITLE_H = 46
local SIDE_W = 156
local SIDE_MIN = 48

local function guiParent()
    if typeof(gethui) == "function" then
        return gethui()
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

function Library:CreateWindow(options)
    options = options or {}
    local self = setmetatable({}, Window)
    self.Name = options.Name or "Cinder"
    self.Flags = {}
    self.Tabs = {}
    self.State = "Normal"
    self.Folder = options.ConfigFolder or ("CinderUI/" .. self.Name:gsub("[^%w_%- ]", ""))
    self.Size = options.Size or Vector2.new(530, 340)
    self.ToggleKey = options.ToggleKey or Enum.KeyCode.RightShift
    self.ConfirmClose = options.ConfirmClose ~= false
    self.UserScale = options.Scale or 1
    self.Transparency = options.Transparency or 0.06
    self._maid = Maid.new()
    self._bindings = {}
    self._keybinds = {}
    self._stateListeners = {}
    self._notifyQueue = {}
    self._notifyActive = 0
    self._dialogQueue = {}
    self._collapsed = false
    self._token = 0

    local base = Library.Themes[options.Theme or "Dark"] or Library.Themes.Dark
    self.ThemeName = Library.Themes[options.Theme or "Dark"] and (options.Theme or "Dark") or "Dark"
    self._accent = options.AccentColor
    self.Theme = {}
    for key, value in pairs(base) do
        self.Theme[key] = value
    end
    self.Theme.Accent = self._accent or base.Accent

    -- Re-running a script replaces the old window instead of stacking a copy.
    local env = environment()
    env.__CinderWindows = env.__CinderWindows or {}
    if env.__CinderWindows[self.Name] then
        pcall(function() env.__CinderWindows[self.Name]:Destroy() end)
    end
    env.__CinderWindows[self.Name] = self
    table.insert(Library.Windows, self)

    local maid = self._maid
    local gui = create("ScreenGui", {
        Name = "Cinder_" .. self.Name,
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 50,
    })
    gui.Parent = guiParent()
    self.Gui = gui
    maid:Give(gui)

    -- Window root
    local root = create("CanvasGroup", {
        Name = "Window",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(self.Size.X, self.Size.Y),
        GroupTransparency = 1,
        BackgroundTransparency = self.Transparency,
        Parent = gui,
    })
    self:_bind(maid, root, "BackgroundColor3", "Background")
    corner(12, root)
    self:_stroke(maid, root, "Stroke", 0.15)
    self.Root = root
    self.Scale = create("UIScale", { Scale = 0.9, Parent = root })

    -- Title bar
    local titleBar = create("Frame", {
        Size = UDim2.new(1, 0, 0, TITLE_H), BackgroundTransparency = 1, Active = true, Parent = root,
    })
    local logo = create("Frame", {
        Position = UDim2.fromOffset(12, 10), Size = UDim2.fromOffset(26, 26), Parent = titleBar,
    })
    corner(8, logo)
    self:_bind(maid, logo, "BackgroundColor3", "Accent")
    if options.Logo then
        logo.BackgroundTransparency = 1
        create("ImageLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = options.Logo, Parent = logo,
        })
    else
        self:_text(maid, {
            Size = UDim2.fromScale(1, 1), Text = self.Name:sub(1, 1):upper(), Font = FONT_BOLD,
            TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, Parent = logo,
        }, function() return rgb(255, 255, 255) end)
    end
    self:_text(maid, {
        Position = UDim2.fromOffset(46, 8), Size = UDim2.new(0, 150, 0, 16), Text = self.Name,
        Font = FONT_BOLD, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, Parent = titleBar,
    }, "Accent")
    self:_text(maid, {
        Position = UDim2.fromOffset(46, 25), Size = UDim2.new(0, 150, 0, 13),
        Text = options.Subtitle or "", TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = titleBar,
    }, "SubText")

    local function titleButton(icon, offset, onClick)
        local button = create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -offset, 0.5, 0),
            Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, Parent = titleBar,
        })
        corner(8, button)
        self:_bind(maid, button, "BackgroundColor3", "Hover")
        local glyph = self:_icon(maid, button, icon, 14, "Text")
        glyph.AnchorPoint = Vector2.new(0.5, 0.5)
        glyph.Position = UDim2.fromScale(0.5, 0.5)
        maid:Give(button.MouseEnter:Connect(function() tween(button, 0.12, { BackgroundTransparency = 0 }) end))
        maid:Give(button.MouseLeave:Connect(function() tween(button, 0.12, { BackgroundTransparency = 1 }) end))
        maid:Give(button.Activated:Connect(onClick))
        return button
    end

    titleButton("close", 8, function() self:Close() end)
    titleButton("maximize", 40, function()
        self:SetState(self.State == "Maximized" and "Normal" or "Maximized")
    end)
    titleButton("minimize", 72, function() self:SetState("Minimized") end)
    titleButton("search", 104, function() self:ToggleSearch() end)

    local searchBox = create("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -140, 0.5, 0),
        Size = UDim2.fromOffset(0, 28), ClipsDescendants = true, Visible = false,
        PlaceholderText = "Search settings...", ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left, TextSize = 12, Parent = titleBar,
    })
    corner(8, searchBox)
    padding(searchBox, 0, 8, 0, 10)
    self:_bind(maid, searchBox, "BackgroundColor3", "Surface")
    self:_bind(maid, searchBox, "TextColor3", "Text")
    self:_bind(maid, searchBox, "PlaceholderColor3", "SubText")
    self._searchBox = searchBox
    maid:Give(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        self:Search(searchBox.Text)
    end))

    self:_frame(maid, {
        Position = UDim2.fromOffset(0, TITLE_H - 1), Size = UDim2.new(1, 0, 0, 1),
        BackgroundTransparency = 0.4, Parent = root,
    }, "Stroke")

    -- Sidebar
    local side = self:_frame(maid, {
        Position = UDim2.fromOffset(0, TITLE_H), Size = UDim2.new(0, SIDE_W, 1, -TITLE_H),
        BackgroundTransparency = 0.25, ClipsDescendants = true, Parent = root,
    }, "Sidebar")
    self._side = side

    local showProfile = options.ShowProfile ~= false
    local listTop = 8
    if showProfile then
        local card = self:_frame(maid, {
            Position = UDim2.fromOffset(7, 8), Size = UDim2.new(1, -14, 0, 42),
            ClipsDescendants = true, Parent = side,
        }, "Surface", 9)
        local avatar = self:_frame(maid, {
            Position = UDim2.fromOffset(4, 7), Size = UDim2.fromOffset(27, 27), Parent = card,
        }, "Track", 14)
        local image = create("ImageLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150",
            Parent = avatar,
        })
        corner(14, image)
        self:_text(maid, {
            Position = UDim2.fromOffset(37, 7), Size = UDim2.new(1, -41, 0, 14),
            Text = LocalPlayer.DisplayName, Font = FONT_BOLD, TextSize = 11,
            TextTruncate = Enum.TextTruncate.AtEnd, Parent = card,
        })
        self:_text(maid, {
            Position = UDim2.fromOffset(37, 22), Size = UDim2.new(1, -41, 0, 12),
            Text = "@" .. LocalPlayer.Name, TextSize = 10,
            TextTruncate = Enum.TextTruncate.AtEnd, Parent = card,
        }, "SubText")
        listTop = 58
    end

    local tabList = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, listTop), Size = UDim2.new(1, 0, 1, -listTop - 34),
        BackgroundTransparency = 1, ScrollBarThickness = 0, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = side,
    })
    list(tabList, 3)
    padding(tabList, 0, 7, 0, 7)
    self._tabList = tabList

    local collapse = create("TextButton", {
        AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 7, 1, -5),
        Size = UDim2.fromOffset(34, 26), BackgroundTransparency = 1, Parent = side,
    })
    local menuIcon = self:_icon(maid, collapse, "menu", 15)
    menuIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    menuIcon.Position = UDim2.fromScale(0.5, 0.5)
    maid:Give(collapse.Activated:Connect(function() self:SetSidebarCollapsed(not self._collapsed) end))

    -- Content
    local content = create("Frame", {
        Position = UDim2.fromOffset(SIDE_W, TITLE_H), Size = UDim2.new(1, -SIDE_W, 1, -TITLE_H),
        BackgroundTransparency = 1, ClipsDescendants = true, Parent = root,
    })
    self._content = content

    -- Layers above the window
    self._overlay = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5, Parent = gui,
    })
    local notifications = create("Frame", {
        AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -12),
        Size = UDim2.new(0, 260, 1, -24), BackgroundTransparency = 1, Parent = self._overlay,
    })
    local stack = list(notifications, 8)
    stack.VerticalAlignment = Enum.VerticalAlignment.Bottom
    self._notifications = notifications
    self._notifyScale = create("UIScale", { Scale = 1, Parent = notifications })

    -- Floating button shown while minimized or hidden (needed on touch devices).
    local bubble = create("TextButton", {
        AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 64),
        Size = UDim2.fromOffset(46, 46), Visible = false, Parent = gui,
    })
    corner(23, bubble)
    self:_bind(maid, bubble, "BackgroundColor3", "Background")
    self:_stroke(maid, bubble, "Accent")
    if options.Logo then
        create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, Image = options.Logo, Parent = bubble,
        })
    else
        self:_text(maid, {
            Size = UDim2.fromScale(1, 1), Text = self.Name:sub(1, 1):upper(), Font = FONT_BOLD,
            TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, Parent = bubble,
        }, "Accent")
    end
    self._bubble = bubble
    local bubbleMoved = false
    maid:Give(bubble.InputBegan:Connect(function(input)
        if not isPress(input) then return end
        local start, origin = input.Position, bubble.Position
        bubbleMoved = false
        self:_drag(input, function(position)
            local delta = position - start
            if math.abs(delta.X) + math.abs(delta.Y) > 8 then bubbleMoved = true end
            bubble.Position = UDim2.new(origin.X.Scale, origin.X.Offset + delta.X, origin.Y.Scale, origin.Y.Offset + delta.Y)
        end)
    end))
    maid:Give(bubble.Activated:Connect(function()
        if not bubbleMoved then self:Open() end
    end))

    -- Window dragging
    maid:Give(titleBar.InputBegan:Connect(function(input)
        if not isPress(input) or self.State == "Maximized" then return end
        local start, origin = input.Position, root.Position
        self:_drag(input, function(position)
            local delta = position - start
            root.Position = UDim2.new(origin.X.Scale, origin.X.Offset + delta.X, origin.Y.Scale, origin.Y.Offset + delta.Y)
        end)
    end))

    maid:Give(UserInputService.InputChanged:Connect(function(input)
        local drag = self._activeDrag
        if not drag then return end
        local touch = drag.input.UserInputType == Enum.UserInputType.Touch
        if (touch and input == drag.input) or (not touch and input.UserInputType == Enum.UserInputType.MouseMovement) then
            drag.onMove(input.Position)
        end
    end))
    maid:Give(UserInputService.InputEnded:Connect(function(input)
        local drag = self._activeDrag
        if drag and (input == drag.input or (input.UserInputType == Enum.UserInputType.MouseButton1
            and drag.input.UserInputType == Enum.UserInputType.MouseButton1)) then
            self._activeDrag = nil
            if drag.onEnd then drag.onEnd() end
        end
        for _, bind in ipairs(self._keybinds) do
            if bind._held and input.KeyCode == bind.Value then
                bind._held = false
                safeCall(bind.Callback, false)
            end
        end
    end))
    maid:Give(UserInputService.InputBegan:Connect(function(input, processed)
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if self._capturing then
            self._capturing(input.KeyCode)
            return
        end
        if processed then return end
        if input.KeyCode == self.ToggleKey then
            if self.State == "Hidden" or self.State == "Minimized" then self:Open() else self:Hide() end
        end
        for _, bind in ipairs(self._keybinds) do
            if input.KeyCode == bind.Value then bind:_trigger() end
        end
    end))

    -- Responsive scaling
    local camera = workspace.CurrentCamera
    if camera then
        maid:Give(camera:GetPropertyChangedSignal("ViewportSize"):Connect(function() self:_rescale() end))
    end

    if options.Blur then
        self:SetBlur(true)
    end

    self:_rescale(true)
    tween(root, 0.35, { GroupTransparency = 0 })
    tween(self.Scale, 0.4, { Scale = self:_targetScale() }, Enum.EasingStyle.Back)

    local viewport = camera and camera.ViewportSize
    if options.SidebarCollapsed or (viewport and viewport.X < 520) then
        self:SetSidebarCollapsed(true)
    end
    return self
end

function Window:_targetScale()
    local camera = workspace.CurrentCamera
    if not camera then return self.UserScale end
    local viewport = camera.ViewportSize
    local fit = math.min((viewport.X - 24) / self.Size.X, viewport.Y * 0.86 / self.Size.Y, 1)
    return math.max(0.4, fit) * self.UserScale
end

function Window:_rescale(instant)
    local scale = self:_targetScale()
    self._notifyScale.Scale = math.min(1, math.max(0.7, scale))
    if not instant and (self.State == "Normal" or self.State == "Maximized") then
        self.Scale.Scale = scale
    end
    if self.State == "Maximized" then self:_applyMaximized() end
end

function Window:SetScale(value)
    self.UserScale = math.clamp(value, 0.5, 1.6)
    if self.State == "Maximized" then
        self:_rescale()
    else
        tween(self.Scale, 0.2, { Scale = self:_targetScale() })
    end
end

function Window:_applyMaximized()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport, scale = camera.ViewportSize, self:_targetScale()
    self.Scale.Scale = scale
    tween(self.Root, 0.3, {
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset((viewport.X - 24) / scale, (viewport.Y - 24) / scale),
    })
end

function Window:GetState()
    return self.State
end

function Window:OnStateChanged(callback)
    table.insert(self._stateListeners, callback)
end

function Window:SetState(state)
    if state == self.State or self._maid.dead then return end
    local previous = self.State
    self.State = state
    self._token = self._token + 1
    local token = self._token
    local root = self.Root
    self:_hideTooltip()

    if state == "Minimized" or state == "Hidden" then
        self._activeDrag = nil
        tween(root, 0.22, { GroupTransparency = 1 })
        tween(self.Scale, 0.22, { Scale = self:_targetScale() * 0.85 })
        task.delay(0.22, function()
            if self._token == token and not self._maid.dead then
                root.Visible = false
                self._bubble.Visible = true
            end
        end)
    else
        root.Visible = true
        self._bubble.Visible = false
        tween(root, 0.25, { GroupTransparency = 0 })
        if state == "Maximized" then
            self._restore = self._restore or root.Position
            self:_applyMaximized()
        else
            tween(self.Scale, 0.3, { Scale = self:_targetScale() }, Enum.EasingStyle.Back)
            tween(root, 0.3, {
                Size = UDim2.fromOffset(self.Size.X, self.Size.Y),
                Position = self._restore or root.Position,
            })
            self._restore = nil
        end
    end
    if self._blur then
        tween(self._blur, 0.25, { Size = (state == "Normal" or state == "Maximized") and 14 or 0 })
    end
    for _, listener in ipairs(self._stateListeners) do
        safeCall(listener, state, previous)
    end
end

function Window:Open()
    self:SetState(self._restore and "Maximized" or "Normal")
end

function Window:Hide()
    self:SetState("Hidden")
end

function Window:Close()
    if not self.ConfirmClose then
        self:Destroy()
        return
    end
    self:Confirm({
        Title = "Close " .. self.Name .. "?",
        Content = "This unloads the interface. Use minimize to keep it running.",
        ConfirmText = "Close",
        OnConfirm = function() self:Destroy() end,
    })
end

function Window:Destroy()
    if self._maid.dead then return end
    self._activeDrag = nil
    self._capturing = nil
    for _, tab in ipairs(self.Tabs) do
        for i = #tab.Elements, 1, -1 do
            tab.Elements[i]:Destroy()
        end
    end
    if self._blur then
        self._blur:Destroy()
        self._blur = nil
    end
    local env = environment()
    if env.__CinderWindows and env.__CinderWindows[self.Name] == self then
        env.__CinderWindows[self.Name] = nil
    end
    local index = table.find(Library.Windows, self)
    if index then table.remove(Library.Windows, index) end
    self._maid:Clean()
    self.State = "Destroyed"
    for _, listener in ipairs(self._stateListeners) do
        safeCall(listener, "Destroyed")
    end
end

function Library:Unload()
    for i = #Library.Windows, 1, -1 do
        Library.Windows[i]:Destroy()
    end
end

-- Blur affects the 3D world behind the UI (Roblox cannot blur only one panel).
function Window:SetBlur(enabled)
    if enabled and not self._blur then
        self._blur = create("BlurEffect", { Size = 0, Name = "CinderBlur", Parent = Lighting })
        tween(self._blur, 0.3, { Size = 14 })
    elseif not enabled and self._blur then
        self._blur:Destroy()
        self._blur = nil
    end
end

function Window:SetTransparency(value)
    self.Transparency = math.clamp(value, 0, 0.7)
    tween(self.Root, 0.2, { BackgroundTransparency = self.Transparency })
end

function Window:SetTheme(name)
    local base = Library.Themes[name]
    if not base then return false end
    self.ThemeName = name
    for key, value in pairs(base) do
        self.Theme[key] = value
    end
    self.Theme.Accent = self._accent or base.Accent
    self:_repaint()
    return true
end

function Window:SetAccent(color)
    -- Passing nil returns to the theme's own accent.
    self._accent = color
    self.Theme.Accent = color or Library.Themes[self.ThemeName].Accent
    self:_repaint()
end

function Window:SetSidebarCollapsed(collapsed)
    self._collapsed = collapsed
    local width = collapsed and SIDE_MIN or SIDE_W
    tween(self._side, 0.28, { Size = UDim2.new(0, width, 1, -TITLE_H) })
    tween(self._content, 0.28, {
        Position = UDim2.fromOffset(width, TITLE_H),
        Size = UDim2.new(1, -width, 1, -TITLE_H),
    })
    for _, tab in ipairs(self.Tabs) do
        tween(tab._label, 0.18, { TextTransparency = collapsed and 1 or 0 })
    end
end

function Window:ToggleSearch()
    local box = self._searchBox
    self._searching = not self._searching
    if self._searching then
        box.Visible = true
        tween(box, 0.25, { Size = UDim2.fromOffset(170, 28) })
        box:CaptureFocus()
    else
        box.Text = ""
        box:ReleaseFocus()
        tween(box, 0.2, { Size = UDim2.fromOffset(0, 28) })
        task.delay(0.2, function()
            if not self._searching and not self._maid.dead then box.Visible = false end
        end)
    end
end

-- Filters every tab; jumps to the first tab with a match if this one has none.
function Window:Search(query)
    query = string.lower(query or "")
    local first, currentHasMatch = nil, false
    for _, tab in ipairs(self.Tabs) do
        if tab:_filter(query) then
            first = first or tab
            if tab == self.ActiveTab then currentHasMatch = true end
        end
    end
    if query ~= "" and first and not currentHasMatch then
        self:SelectTab(first)
    end
end

---------------------------------------------------------------------------
-- 7. Tabs
---------------------------------------------------------------------------
local Tab = {}
Tab.__index = Tab

function Window:CreateTab(options)
    options = options or {}
    local tab = setmetatable({
        Window = self, Name = options.Name or "Tab", Elements = {},
    }, Tab)
    local maid = self._maid:Give(Maid.new())
    tab._maid = maid

    local button = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, ClipsDescendants = true,
        LayoutOrder = #self.Tabs + 1, Parent = self._tabList,
    })
    corner(8, button)
    self:_bind(maid, button, "BackgroundColor3", "Surface")
    local indicator = self:_frame(maid, {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(3, 0), Parent = button,
    }, "Accent", 2)
    local icon, iconBindings = self:_icon(maid, button, options.Icon or "grid", 15)
    icon.Position = UDim2.fromOffset(10, 8)
    local label, labelBinding = self:_text(maid, {
        Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -36, 1, 0), Text = tab.Name,
        TextSize = 12, TextTransparency = self._collapsed and 1 or 0,
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = button,
    }, "SubText")
    tab._button, tab._label, tab._indicator, tab._iconBindings = button, label, indicator, iconBindings
    tab._labelBinding = labelBinding

    local page = create("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false,
        ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, Parent = self._content,
    })
    self:_bind(maid, page, "ScrollBarImageColor3", "Track")
    list(page, 6)
    padding(page, 10, 12, 12, 12)
    self:_text(maid, {
        Size = UDim2.new(1, 0, 0, 26), Text = tab.Name, Font = FONT_BOLD, TextSize = 20,
        LayoutOrder = 0, Parent = page,
    })
    tab._page = page
    tab._order = 0

    maid:Give(button.Activated:Connect(function() self:SelectTab(tab) end))
    maid:Give(button.MouseEnter:Connect(function()
        if self.ActiveTab ~= tab then tween(button, 0.15, { BackgroundTransparency = 0.5 }) end
    end))
    maid:Give(button.MouseLeave:Connect(function()
        if self.ActiveTab ~= tab then tween(button, 0.15, { BackgroundTransparency = 1 }) end
    end))

    table.insert(self.Tabs, tab)
    if not self.ActiveTab then self:SelectTab(tab) end
    return tab
end

function Window:SelectTab(target)
    if typeof(target) == "string" then
        for _, tab in ipairs(self.Tabs) do
            if tab.Name == target then target = tab break end
        end
    end
    if typeof(target) ~= "table" or target == self.ActiveTab then return end
    self.ActiveTab = target
    self:_hideTooltip()
    for _, tab in ipairs(self.Tabs) do
        local active = tab == target
        tab._page.Visible = active
        tween(tab._button, 0.2, { BackgroundTransparency = active and 0 or 1 })
        tween(tab._indicator, 0.25, { Size = UDim2.fromOffset(3, active and 16 or 0) })
        tab._labelBinding.key = active and "Text" or "SubText"
        self:_paint(tab._labelBinding, 0.2)
        recolorIcon(self, tab._iconBindings, active and "Accent" or "SubText")
    end
    target._page.Position = UDim2.fromOffset(0, 14)
    tween(target._page, 0.3, { Position = UDim2.fromOffset(0, 0) })
end

function Tab:_filter(query)
    local any = false
    local section, sectionHit = nil, false
    local function closeSection()
        if section then
            section._match = query == "" or sectionHit
            section:_refreshVisible()
        end
    end
    for _, element in ipairs(self.Elements) do
        if element.Type == "Section" then
            closeSection()
            section = element
            sectionHit = query ~= "" and element:_matches(query)
            if sectionHit then any = true end
        elseif element.Type ~= "SearchBar" then
            local hit = query == "" or element:_matches(query)
                or (section ~= nil and section:_matches(query))
            element._match = hit
            element:_refreshVisible()
            if hit and element.Type ~= "Divider" and element._userVisible then
                any = true
                sectionHit = true
            end
        end
    end
    closeSection()
    return any
end

---------------------------------------------------------------------------
-- 8. Components
---------------------------------------------------------------------------
local Element = {}
Element.__index = Element

function Tab:_element(kind, options)
    local window = self.Window
    self._order = self._order + 1
    local element = setmetatable({
        Type = kind, Tab = self, Window = window,
        Name = options.Name or "", Description = options.Description,
        Tooltip = options.Tooltip, Callback = options.Callback, Flag = options.Flag,
        _userVisible = options.Visible ~= false, _match = true, _locked = false,
        _maid = Maid.new(),
    }, Element)
    table.insert(self.Elements, element)
    return element
end

function Element:_refreshVisible()
    if self.Frame then
        self.Frame.Visible = self._userVisible and self._match
    end
end

function Element:_matches(query)
    local haystack = string.lower(self.Name .. " " .. (self.Description or "") .. " " .. (self.Content or ""))
    return string.find(haystack, query, 1, true) ~= nil
end

function Element:SetVisible(visible)
    self._userVisible = visible
    self:_refreshVisible()
end

function Element:SetName(name)
    self.Name = name
    if self._title then self._title.Text = name end
end

function Element:SetDescription(text)
    self.Description = text
    if self._desc then
        self._desc.Text = text or ""
        self._desc.Visible = (text or "") ~= ""
    end
end

function Element:SetTooltip(text)
    self.Tooltip = text
end

function Element:SetLocked(locked)
    self._locked = locked
    if self._header then self.Frame.BackgroundTransparency = locked and 0.55 or 0 end
    if self._title then self._title.TextTransparency = locked and 0.5 or 0 end
end

function Element:Get()
    return self.Value
end

function Element:Destroy()
    if self._maid.dead then return end
    self._maid:Clean()
    local window = self.Window
    if self.Flag and window.Flags[self.Flag] == self then
        window.Flags[self.Flag] = nil
    end
    local bindIndex = table.find(window._keybinds, self)
    if bindIndex then table.remove(window._keybinds, bindIndex) end
    local index = table.find(self.Tab.Elements, self)
    if index then table.remove(self.Tab.Elements, index) end
    window:_hideTooltip()
end

function Element:_register(options)
    if self.Flag then
        self.Window.Flags[self.Flag] = self
    end
    if options.Locked then self:SetLocked(true) end
    self:_refreshVisible()
    return self
end

-- Standard card: [title / description]  [control], plus an expandable body.
function Element:_card(controlWidth, controlHeight)
    local window, maid = self.Window, self._maid
    local frame, background = window:_frame(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = self.Tab._order, Parent = self.Tab._page,
    }, "Surface", 9)
    maid:Give(frame)
    window:_stroke(maid, frame, "Stroke", 0.55)
    list(frame, 0)

    local header = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, LayoutOrder = 1, Parent = frame,
    })
    corner(9, header)
    padding(header, 6, 10, 6, 11)
    local row = list(header, 0, true)
    row.VerticalAlignment = Enum.VerticalAlignment.Center

    local textWidth = -controlWidth - 9
    local column = create("Frame", {
        Size = UDim2.new(1, textWidth, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, LayoutOrder = 1, Parent = header,
    })
    list(column, 2)
    self._title = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = self.Name, TextSize = 12, LayoutOrder = 1, Parent = column,
    })
    self._desc = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = self.Description or "", TextSize = 11, Font = FONT_REG, LayoutOrder = 2,
        Visible = self.Description ~= nil, Parent = column,
    }, "SubText")
    -- Keeps a comfortable touch height even without a description.
    create("Frame", { Size = UDim2.fromOffset(1, 30), BackgroundTransparency = 1, LayoutOrder = 4, Parent = header })
    local control = create("Frame", {
        Size = UDim2.fromOffset(controlWidth, controlHeight or 26), BackgroundTransparency = 1,
        LayoutOrder = 3, Parent = header,
    })
    create("Frame", { Size = UDim2.fromOffset(8, 1), BackgroundTransparency = 1, LayoutOrder = 2, Parent = header })

    self.Frame, self._header, self._control = frame, header, control
    self._background = background
    window:_attachTooltip(maid, header, self)
    return frame, header, control
end

function Element:_body()
    local body = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, ClipsDescendants = true,
        Visible = false, LayoutOrder = 2, Parent = self.Frame,
    })
    self._bodyFrame = body
    return body
end

function Element:_expand(open, height)
    local body = self._bodyFrame
    self.Open = open
    if open then body.Visible = true end
    tween(body, 0.25, { Size = UDim2.new(1, 0, 0, open and height or 0) })
    if not open then
        task.delay(0.26, function()
            if not self.Open and not self._maid.dead then body.Visible = false end
        end)
    end
end

function Element:_onClick(handler)
    self._maid:Give(self._header.Activated:Connect(function()
        if self._locked or self.Window._suppressClick then return end
        handler()
    end))
end

function Element:_hoverCard()
    local window, maid = self.Window, self._maid
    window:_feedback(maid, self._header, self._background, "Surface")
end

-- Section ---------------------------------------------------------------
function Tab:CreateSection(options)
    if typeof(options) == "string" then options = { Name = options } end
    local element = self:_element("Section", options)
    local window, maid = self.Window, element._maid
    local label = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 24), Text = element.Name, Font = FONT_BOLD, TextSize = 13,
        TextYAlignment = Enum.TextYAlignment.Bottom, LayoutOrder = self._order, Parent = self._page,
    })
    maid:Give(label)
    element.Frame, element._title = label, label
    return element:_register(options)
end

-- Label -----------------------------------------------------------------
function Tab:CreateLabel(options)
    if typeof(options) == "string" then options = { Name = options } end
    local element = self:_element("Label", options)
    local window, maid = self.Window, element._maid
    local label = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = element.Name, TextSize = 12, LayoutOrder = self._order, Parent = self._page,
    }, "SubText")
    maid:Give(label)
    element.Frame, element._title, element.Value = label, label, element.Name
    function element:Set(text)
        self.Value = text
        self:SetName(text)
    end
    window:_attachTooltip(maid, label, element)
    return element:_register(options)
end

-- Paragraph -------------------------------------------------------------
function Tab:CreateParagraph(options)
    local element = self:_element("Paragraph", options)
    element.Name = options.Title or options.Name or ""
    element.Content = options.Content or ""
    local window, maid = self.Window, element._maid
    local frame = window:_frame(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = self._order, Parent = self._page,
    }, "Surface", 9)
    maid:Give(frame)
    window:_stroke(maid, frame, "Stroke", 0.55)
    padding(frame, 9, 11, 9, 11)
    list(frame, 4)
    element._title = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = element.Name, Font = FONT_BOLD, TextSize = 12, LayoutOrder = 1, Parent = frame,
    })
    local body = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = element.Content, Font = FONT_REG, TextSize = 11, LayoutOrder = 2, Parent = frame,
    }, "SubText")
    element.Frame = frame
    function element:Set(title, content)
        if title then self:SetName(title) end
        if content then
            self.Content = content
            body.Text = content
        end
    end
    window:_attachTooltip(maid, frame, element)
    return element:_register(options)
end

-- Divider ---------------------------------------------------------------
function Tab:CreateDivider()
    local element = self:_element("Divider", {})
    local window, maid = self.Window, element._maid
    local holder = create("Frame", {
        Size = UDim2.new(1, 0, 0, 9), BackgroundTransparency = 1,
        LayoutOrder = self._order, Parent = self._page,
    })
    maid:Give(holder)
    window:_frame(maid, {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.new(1, 0, 0, 1), Parent = holder,
    }, "Stroke")
    element.Frame = holder
    return element:_register({})
end

-- Button ----------------------------------------------------------------
function Tab:CreateButton(options)
    local element = self:_element("Button", options)
    local window, maid = self.Window, element._maid
    local _, _, control = element:_card(30)
    element:_hoverCard()
    local arrow = window:_icon(maid, control, "chevronRight", 14)
    arrow.AnchorPoint = Vector2.new(0.5, 0.5)
    arrow.Position = UDim2.fromScale(0.5, 0.5)
    function element:Fire()
        safeCall(self.Callback)
    end
    element:_onClick(function()
        arrow.Position = UDim2.new(0.5, -5, 0.5, 0)
        tween(arrow, 0.25, { Position = UDim2.fromScale(0.5, 0.5) })
        element:Fire()
    end)
    return element:_register(options)
end

-- Toggle ----------------------------------------------------------------
function Tab:CreateToggle(options)
    local element = self:_element("Toggle", options)
    local window, maid = self.Window, element._maid
    local _, _, control = element:_card(38)
    element:_hoverCard()
    element.Value = options.Default == true

    local track = create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(38, 20), Parent = control,
    })
    corner(10, track)
    local trackColor = window:_bind(maid, track, "BackgroundColor3", function(theme)
        return element.Value and theme.Accent or theme.Track
    end)
    local knob = create("Frame", {
        Position = UDim2.fromOffset(element.Value and 21 or 3, 3), Size = UDim2.fromOffset(14, 14),
        BackgroundColor3 = rgb(255, 255, 255), Parent = track,
    })
    corner(7, knob)

    function element:Set(value, silent)
        value = value == true
        if value == self.Value then return end
        self.Value = value
        window:_paint(trackColor, 0.2)
        tween(knob, 0.2, { Position = UDim2.fromOffset(value and 21 or 3, 3) })
        if not silent then safeCall(self.Callback, value) end
    end
    element:_onClick(function() element:Set(not element.Value) end)
    element:_register(options)
    if element.Value then safeCall(element.Callback, true) end
    return element
end

-- Slider ----------------------------------------------------------------
function Tab:CreateSlider(options)
    local element = self:_element("Slider", options)
    local window, maid = self.Window, element._maid
    local _, _, control = element:_card(150, 32)
    local minimum, maximum = options.Min or 0, options.Max or 100
    local step = options.Increment or 1
    local suffix = options.Suffix or ""

    local function snap(value)
        value = math.clamp(tonumber(value) or minimum, minimum, maximum)
        value = minimum + math.floor((value - minimum) / step + 0.5) * step
        value = math.floor(value * 10000 + 0.5) / 10000
        return math.clamp(value, minimum, maximum)
    end
    local function ratio(value)
        if maximum == minimum then return 0 end
        return (value - minimum) / (maximum - minimum)
    end

    element.Value = snap(options.Default or minimum)
    local readout = window:_text(maid, {
        Size = UDim2.new(1, 0, 0, 14), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right,
        Text = string.format("%.14g", element.Value) .. suffix, Parent = control,
    }, "SubText")
    local hit = create("TextButton", {
        Position = UDim2.fromOffset(0, 14), Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1, Parent = control,
    })
    local bar = window:_frame(maid, {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0),
        Size = UDim2.new(1, -12, 0, 4), Parent = hit,
    }, "Track", 2)
    local fill = window:_frame(maid, {
        Size = UDim2.fromScale(ratio(element.Value), 1), Parent = bar,
    }, "Accent", 2)
    local knob = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(ratio(element.Value), 0.5),
        Size = UDim2.fromOffset(12, 12), BackgroundColor3 = rgb(255, 255, 255), Parent = bar,
    })
    corner(6, knob)

    function element:Set(value, silent)
        value = snap(value)
        if value == self.Value then return end
        self.Value = value
        readout.Text = string.format("%.14g", value) .. suffix
        tween(fill, 0.08, { Size = UDim2.fromScale(ratio(value), 1) })
        tween(knob, 0.08, { Position = UDim2.fromScale(ratio(value), 0.5) })
        if not silent then safeCall(self.Callback, value) end
    end

    maid:Give(hit.InputBegan:Connect(function(input)
        if element._locked or not isPress(input) then return end
        local page = element.Tab._page
        page.ScrollingEnabled = false
        local function move(position)
            local width = math.max(bar.AbsoluteSize.X, 1)
            local alpha = math.clamp((position.X - bar.AbsolutePosition.X) / width, 0, 1)
            element:Set(minimum + (maximum - minimum) * alpha)
        end
        tween(knob, 0.1, { Size = UDim2.fromOffset(15, 15) })
        move(input.Position)
        window:_drag(input, move, function()
            page.ScrollingEnabled = true
            tween(knob, 0.1, { Size = UDim2.fromOffset(12, 12) })
        end)
    end))
    maid:Give(function()
        element.Tab._page.ScrollingEnabled = true
    end)
    return element:_register(options)
end

-- Dropdown / Multi-dropdown ----------------------------------------------
local function buildDropdown(tab, options, multi)
    local element = tab:_element(multi and "MultiDropdown" or "Dropdown", options)
    local window, maid = tab.Window, element._maid
    local _, _, control = element:_card(130)
    element:_hoverCard()

    local choices = {}
    local rows = maid:Give(Maid.new())

    local selection = window:_text(maid, {
        Size = UDim2.new(1, -18, 1, 0), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = control,
    }, "SubText")
    local function arrowIcon(name)
        local icon = window:_icon(maid, control, name, 12)
        icon.AnchorPoint = Vector2.new(1, 0.5)
        icon.Position = UDim2.fromScale(1, 0.5)
        return icon
    end
    local chevronDown, chevronUp = arrowIcon("chevron"), arrowIcon("chevronUp")
    chevronUp.Visible = false
    local function showArrow(open)
        chevronDown.Visible, chevronUp.Visible = not open, open
    end

    local body = element:_body()
    local filter = create("TextBox", {
        Position = UDim2.fromOffset(8, 2), Size = UDim2.new(1, -16, 0, 26), PlaceholderText = "Filter...",
        ClearTextOnFocus = false, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
        Visible = false, Parent = body,
    })
    corner(6, filter)
    padding(filter, 0, 8, 0, 8)
    window:_bind(maid, filter, "BackgroundColor3", "Background")
    window:_bind(maid, filter, "TextColor3", "Text")
    window:_bind(maid, filter, "PlaceholderColor3", "SubText")
    local scroller = create("ScrollingFrame", {
        BackgroundTransparency = 1, ScrollBarThickness = 2, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = body,
    })
    window:_bind(maid, scroller, "ScrollBarImageColor3", "Track")
    list(scroller, 2)
    padding(scroller, 0, 8, 0, 8)

    local rowBindings = {}

    local function isSelected(choice)
        if multi then return table.find(element.Value, choice) ~= nil end
        return element.Value == choice
    end
    local function refreshText()
        local text
        if multi then
            text = #element.Value > 0 and table.concat(element.Value, ", ") or "None"
        else
            text = element.Value or "Select..."
        end
        selection.Text = tostring(text)
        for _, binding in ipairs(rowBindings) do
            window:_paint(binding, 0.12)
        end
    end
    local function layout()
        local searchable = #choices > 7
        filter.Visible = searchable
        local top = searchable and 32 or 2
        local listHeight = math.min(math.max(#choices, 1), 5) * 28
        scroller.Position = UDim2.fromOffset(0, top)
        scroller.Size = UDim2.new(1, 0, 0, listHeight)
        return top + listHeight + 6
    end

    local function rebuild()
        rows:Clean()
        local index = table.find(maid.tasks, rows)
        if index then table.remove(maid.tasks, index) end
        rows = maid:Give(Maid.new())
        rowBindings = {}
        for index, choice in ipairs(choices) do
            local row = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 26), LayoutOrder = index, Parent = scroller,
            })
            rows:Give(row)
            corner(6, row)
            table.insert(rowBindings, window:_bind(rows, row, "BackgroundColor3", function(theme)
                return isSelected(choice) and theme.Hover or theme.Surface
            end))
            local mark = window:_frame(rows, {
                Position = UDim2.fromOffset(6, 7), Size = UDim2.fromOffset(3, 12), Parent = row,
            }, nil, 2)
            table.insert(rowBindings, window:_bind(rows, mark, "BackgroundColor3", function(theme)
                return theme.Accent
            end))
            table.insert(rowBindings, window:_bind(rows, mark, "BackgroundTransparency", function()
                return isSelected(choice) and 0 or 1
            end))
            window:_text(rows, {
                Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -20, 1, 0),
                Text = tostring(choice), TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
            })
            rows:Give(row.Activated:Connect(function()
                if element._locked then return end
                if multi then
                    local nextValue = { table.unpack(element.Value) }
                    local found = table.find(nextValue, choice)
                    if found then table.remove(nextValue, found) else table.insert(nextValue, choice) end
                    element:Set(nextValue)
                else
                    element:Set(choice)
                    element:_expand(false, 0)
                    showArrow(false)
                end
            end))
        end
        refreshText()
    end

    maid:Give(filter:GetPropertyChangedSignal("Text"):Connect(function()
        local query = string.lower(filter.Text)
        for _, child in ipairs(scroller:GetChildren()) do
            if child:IsA("TextButton") then
                local choice = choices[child.LayoutOrder]
                child.Visible = string.find(string.lower(tostring(choice)), query, 1, true) ~= nil
            end
        end
    end))

    local function normalise(value)
        if not multi then
            if table.find(choices, value) then return value end
            return nil
        end
        local result = {}
        if typeof(value) == "table" then
            for _, choice in ipairs(choices) do
                if table.find(value, choice) then table.insert(result, choice) end
            end
        end
        return result
    end

    function element:Set(value, silent)
        self.Value = normalise(value)
        refreshText()
        if not silent then
            safeCall(self.Callback, multi and { table.unpack(self.Value) } or self.Value)
        end
    end

    function element:Refresh(newChoices, keepSelection)
        choices = { table.unpack(newChoices or {}) }
        self.Value = normalise(keepSelection and self.Value or (multi and {} or nil))
        filter.Text = ""
        rebuild()
        if self.Open then self:_expand(true, layout()) else layout() end
    end

    choices = { table.unpack(options.Options or {}) }
    element.Value = normalise(options.Default)
    rebuild()
    layout()
    element:_onClick(function()
        local open = not element.Open
        element:_expand(open, layout())
        showArrow(open)
    end)
    return element:_register(options)
end

function Tab:CreateDropdown(options)
    return buildDropdown(self, options, false)
end

function Tab:CreateMultiDropdown(options)
    return buildDropdown(self, options, true)
end

-- Input ------------------------------------------------------------------
function Tab:CreateInput(options)
    local element = self:_element("Input", options)
    local window, maid = self.Window, element._maid
    local _, _, control = element:_card(130)
    element.Value = tostring(options.Default or "")
    local box = create("TextBox", {
        Size = UDim2.fromScale(1, 1), Text = element.Value, TextSize = 11,
        PlaceholderText = options.Placeholder or "Type here...",
        ClearTextOnFocus = options.ClearOnFocus == true, ClipsDescendants = true, Parent = control,
    })
    corner(6, box)
    padding(box, 0, 6, 0, 6)
    window:_bind(maid, box, "BackgroundColor3", "Background")
    window:_bind(maid, box, "TextColor3", "Text")
    window:_bind(maid, box, "PlaceholderColor3", "SubText")
    local stroke = window:_stroke(maid, box, "Stroke")

    function element:Set(value, silent)
        value = tostring(value == nil and "" or value)
        if options.Numeric and value ~= "" and not tonumber(value) then
            value = self.Value
        end
        if options.MaxLength then value = value:sub(1, options.MaxLength) end
        local changed = value ~= self.Value
        self.Value = value
        box.Text = value
        if changed and not silent then safeCall(self.Callback, value) end
    end
    maid:Give(box.Focused:Connect(function()
        if element._locked then box:ReleaseFocus() return end
        tween(stroke, 0.15, { Color = window.Theme.Accent })
    end))
    maid:Give(box.FocusLost:Connect(function()
        tween(stroke, 0.15, { Color = window.Theme.Stroke })
        if element._locked then box.Text = element.Value return end
        element:Set(box.Text)
    end))
    return element:_register(options)
end

-- Keybind ----------------------------------------------------------------
function Tab:CreateKeybind(options)
    local element = self:_element("Keybind", options)
    local window, maid = self.Window, element._maid
    local _, _, control = element:_card(86)
    element:_hoverCard()
    element.Value = options.Default
    element.Mode = options.Mode or "Press" -- "Press", "Toggle" or "Hold"
    element._on = false

    local pill = create("TextButton", { Size = UDim2.fromScale(1, 1), TextSize = 11, Parent = control })
    corner(6, pill)
    window:_bind(maid, pill, "BackgroundColor3", "Background")
    window:_bind(maid, pill, "TextColor3", "Text")
    window:_stroke(maid, pill, "Stroke")
    local function show()
        pill.Text = element.Value and element.Value.Name or "None"
    end
    show()

    function element:Set(key, silent)
        if typeof(key) == "string" then key = Enum.KeyCode[key] end
        self.Value = key
        show()
        if not silent then safeCall(options.ChangedCallback, key) end
    end
    -- Also usable from touch code: element:_trigger() simulates a key press.
    function element:_trigger()
        if self._locked then return end
        if self.Mode == "Toggle" then
            self._on = not self._on
            safeCall(self.Callback, self._on)
        elseif self.Mode == "Hold" then
            self._held = true
            safeCall(self.Callback, true)
        else
            safeCall(self.Callback, self.Value)
        end
    end
    local function capture()
        if element._locked then return end
        pill.Text = "Press a key"
        window._capturing = function(key)
            window._capturing = nil
            if key == Enum.KeyCode.Escape then
                show()
            elseif key == Enum.KeyCode.Backspace then
                element:Set(nil)
            else
                element:Set(key)
            end
        end
    end
    maid:Give(pill.Activated:Connect(capture))
    element:_onClick(capture)
    table.insert(window._keybinds, element)
    return element:_register(options)
end

-- Colour picker ------------------------------------------------------------
function Tab:CreateColorPicker(options)
    local element = self:_element("ColorPicker", options)
    local window, maid = self.Window, element._maid
    local _, _, control = element:_card(40)
    element:_hoverCard()
    element.Value = options.Default or rgb(255, 255, 255)
    local hue, sat, val = element.Value:ToHSV()

    local swatch = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = element.Value, Parent = control })
    corner(7, swatch)
    window:_stroke(maid, swatch, "Stroke")

    local body = element:_body()
    local square = create("TextButton", {
        Position = UDim2.fromOffset(11, 4), Size = UDim2.new(1, -22, 0, 90), Parent = body,
    })
    corner(6, square)
    local function overlay(color, rotation, from, to)
        local layer = create("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = color, Parent = square,
        })
        corner(6, layer)
        create("UIGradient", {
            Rotation = rotation,
            Transparency = NumberSequence.new(from, to),
            Parent = layer,
        })
    end
    overlay(rgb(255, 255, 255), 0, 0, 1)
    overlay(rgb(0, 0, 0), 90, 1, 0)
    local cursor = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(10, 10),
        BackgroundTransparency = 1, ZIndex = 2, Parent = square,
    })
    corner(5, cursor)
    create("UIStroke", { Thickness = 2, Color = rgb(255, 255, 255), Parent = cursor })

    local hueBar = create("TextButton", {
        Position = UDim2.fromOffset(11, 101), Size = UDim2.new(1, -22, 0, 14),
        BackgroundColor3 = rgb(255, 255, 255), Parent = body,
    })
    corner(5, hueBar)
    local points = {}
    for i = 0, 6 do
        table.insert(points, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i % 6) / 6, 1, 1)))
    end
    create("UIGradient", { Color = ColorSequence.new(points), Parent = hueBar })
    local hueCursor = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(5, 18),
        BackgroundColor3 = rgb(255, 255, 255), Parent = hueBar,
    })
    corner(2, hueCursor)

    local hex = create("TextBox", {
        Position = UDim2.fromOffset(11, 122), Size = UDim2.fromOffset(100, 24),
        ClearTextOnFocus = false, TextSize = 11, Parent = body,
    })
    corner(6, hex)
    window:_bind(maid, hex, "BackgroundColor3", "Background")
    window:_bind(maid, hex, "TextColor3", "Text")

    local function toHex(color)
        return string.format("#%02X%02X%02X",
            math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
    end
    local function render()
        square.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
        cursor.Position = UDim2.fromScale(sat, 1 - val)
        hueCursor.Position = UDim2.fromScale(hue, 0.5)
        swatch.BackgroundColor3 = element.Value
        hex.Text = toHex(element.Value)
    end
    local function commit(silent)
        element.Value = Color3.fromHSV(hue, sat, val)
        render()
        if not silent then safeCall(element.Callback, element.Value) end
    end
    function element:Set(color, silent)
        hue, sat, val = color:ToHSV()
        self.Value = color
        render()
        if not silent then safeCall(self.Callback, color) end
    end

    local function draggable(target, apply)
        maid:Give(target.InputBegan:Connect(function(input)
            if element._locked or not isPress(input) then return end
            local page = element.Tab._page
            page.ScrollingEnabled = false
            local function move(position)
                local x = math.clamp((position.X - target.AbsolutePosition.X) / math.max(target.AbsoluteSize.X, 1), 0, 1)
                local y = math.clamp((position.Y - target.AbsolutePosition.Y) / math.max(target.AbsoluteSize.Y, 1), 0, 1)
                apply(x, y)
                commit()
            end
            move(input.Position)
            window:_drag(input, move, function() page.ScrollingEnabled = true end)
        end))
    end
    draggable(square, function(x, y) sat, val = x, 1 - y end)
    draggable(hueBar, function(x) hue = math.min(x, 0.999) end)

    maid:Give(hex.FocusLost:Connect(function()
        local r, g, b = hex.Text:match("^%s*#?(%x%x)(%x%x)(%x%x)%s*$")
        if r and not element._locked then
            element:Set(rgb(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)))
        else
            render()
        end
    end))
    render()
    element:_onClick(function() element:_expand(not element.Open, 152) end)
    return element:_register(options)
end

-- Search bar (filters the tab it lives in, and/or calls back) ---------------
function Tab:CreateSearchBar(options)
    options = options or {}
    local element = self:_element("SearchBar", options)
    local window, maid = self.Window, element._maid
    local box = create("TextBox", {
        Size = UDim2.new(1, 0, 0, 32), PlaceholderText = options.Placeholder or "Search this tab...",
        ClearTextOnFocus = false, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = self._order, Parent = self._page,
    })
    maid:Give(box)
    corner(9, box)
    padding(box, 0, 10, 0, 12)
    window:_bind(maid, box, "BackgroundColor3", "Surface")
    window:_bind(maid, box, "TextColor3", "Text")
    window:_bind(maid, box, "PlaceholderColor3", "SubText")
    window:_stroke(maid, box, "Stroke", 0.3)
    element.Frame, element.Value = box, ""
    function element:Set(text, silent)
        box.Text = text
        self.Value = text
        if not silent then safeCall(self.Callback, text) end
    end
    local tab = self
    maid:Give(box:GetPropertyChangedSignal("Text"):Connect(function()
        element.Value = box.Text
        if options.FilterTab ~= false then tab:_filter(string.lower(box.Text)) end
        safeCall(element.Callback, box.Text)
    end))
    return element:_register(options)
end

---------------------------------------------------------------------------
-- 9. Tooltips, notifications, dialogs
---------------------------------------------------------------------------
function Window:_hideTooltip()
    self._tooltipToken = (self._tooltipToken or 0) + 1
    if self._tooltip then
        self._tooltip:Clean()
        self._tooltip = nil
    end
end

function Window:_showTooltip(target, text)
    self:_hideTooltip()
    local maid = Maid.new()
    self._tooltip = maid
    local tip = self:_text(maid, {
        AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.new(), Text = text, TextSize = 11,
        BackgroundTransparency = 0, TextWrapped = true, Parent = self._overlay,
    })
    maid:Give(tip)
    create("UISizeConstraint", { MaxSize = Vector2.new(240, 200), Parent = tip })
    padding(tip, 6, 8, 6, 8)
    corner(6, tip)
    self:_bind(maid, tip, "BackgroundColor3", "Hover")
    self:_stroke(maid, tip, "Stroke")
    local offset = target.AbsolutePosition - self._overlay.AbsolutePosition
    tip.AnchorPoint = Vector2.new(0, 1)
    tip.Position = UDim2.fromOffset(offset.X + 8, offset.Y - 4)
end

-- Hover on desktop, press-and-hold on touch.
function Window:_attachTooltip(maid, target, element)
    local function schedule(delayTime)
        self:_hideTooltip()
        local token = self._tooltipToken
        task.delay(delayTime, function()
            if token == self._tooltipToken and element.Tooltip and not element._maid.dead then
                self:_showTooltip(target, element.Tooltip)
                if element._touching then
                    -- A long press shows help; it must not also activate the row.
                    self._suppressClick = true
                end
            end
        end)
    end
    maid:Give(target.MouseEnter:Connect(function()
        if element.Tooltip then schedule(0.5) end
    end))
    maid:Give(target.MouseLeave:Connect(function() self:_hideTooltip() end))
    maid:Give(target.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch and element.Tooltip then
            element._touching = true
            schedule(0.55)
        end
    end))
    maid:Give(target.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            element._touching = false
            self:_hideTooltip()
            task.delay(0.1, function() self._suppressClick = false end)
        end
    end))
end

local NOTIFY_COLORS = {
    Success = rgb(60, 200, 110), Warning = rgb(240, 175, 50), Error = rgb(235, 70, 70),
}
local MAX_NOTIFICATIONS = 4

function Window:Notify(options)
    if self._maid.dead then return end
    table.insert(self._notifyQueue, options)
    self:_pumpNotifications()
end

function Window:_pumpNotifications()
    while not self._maid.dead and self._notifyActive < MAX_NOTIFICATIONS and #self._notifyQueue > 0 do
        self:_showNotification(table.remove(self._notifyQueue, 1))
    end
end

function Window:_showNotification(options)
    self._notifyActive = self._notifyActive + 1
    self._notifyOrder = (self._notifyOrder or 0) + 1
    local maid = self._maid:Give(Maid.new())
    local duration = options.Duration or 4
    local color = NOTIFY_COLORS[options.Type]

    local holder = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, LayoutOrder = self._notifyOrder, Parent = self._notifications,
    })
    maid:Give(holder)
    local card = create("TextButton", {
        Position = UDim2.new(1.15, 0, 0, 0), Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, Parent = holder,
    })
    corner(10, card)
    self:_bind(maid, card, "BackgroundColor3", "Surface")
    self:_stroke(maid, card, "Stroke")
    padding(card, 10, 12, 10, 12)
    list(card, 4)
    self:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = options.Title or self.Name, Font = FONT_BOLD, TextSize = 12, LayoutOrder = 1, Parent = card,
    }, function(theme) return color or theme.Accent end)
    self:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = options.Content or "", TextSize = 11, Font = FONT_REG, LayoutOrder = 2, Parent = card,
    })
    local rail = self:_frame(maid, {
        Size = UDim2.new(1, 0, 0, 2), LayoutOrder = 3, Parent = card,
    }, "Track", 1)
    local timer = create("Frame", { Size = UDim2.fromScale(1, 1), Parent = rail })
    self:_bind(maid, timer, "BackgroundColor3", function(theme) return color or theme.Accent end)

    local closed = false
    local function dismiss()
        if closed or maid.dead then return end
        closed = true
        tween(card, 0.25, { Position = UDim2.new(1.15, 0, 0, 0) })
        task.delay(0.26, function()
            if self._maid.dead then return end
            maid:Clean()
            local index = table.find(self._maid.tasks, maid)
            if index then table.remove(self._maid.tasks, index) end
            self._notifyActive = self._notifyActive - 1
            self:_pumpNotifications()
        end)
    end
    maid:Give(card.Activated:Connect(function()
        safeCall(options.Callback)
        dismiss()
    end))
    tween(card, 0.35, { Position = UDim2.new(0, 0, 0, 0) })
    tween(timer, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)
    task.delay(duration, dismiss)
end

function Window:Dialog(options)
    if self._maid.dead then return end
    if self._dialog then
        table.insert(self._dialogQueue, options)
        return
    end
    if self.State == "Minimized" or self.State == "Hidden" then self:Open() end
    local maid = self._maid:Give(Maid.new())
    self._dialog = maid

    local shade = create("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(0, 0, 0), BackgroundTransparency = 1,
        ZIndex = 20, Modal = true, Parent = self.Root,
    })
    maid:Give(shade)
    tween(shade, 0.2, { BackgroundTransparency = 0.45 })
    local panel = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(310, 0), AutomaticSize = Enum.AutomaticSize.Y, Active = true, Parent = shade,
    })
    corner(11, panel)
    self:_bind(maid, panel, "BackgroundColor3", "Surface")
    self:_stroke(maid, panel, "Stroke")
    padding(panel, 14, 14, 14, 14)
    list(panel, 10)
    local scale = create("UIScale", { Scale = 0.85, Parent = panel })
    tween(scale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
    self:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = options.Title or "Confirm", Font = FONT_BOLD, TextSize = 15, LayoutOrder = 1, Parent = panel,
    })
    self:_text(maid, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        Text = options.Content or "", TextSize = 12, Font = FONT_REG, LayoutOrder = 2, Parent = panel,
    }, "SubText")
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = 3, Parent = panel,
    })
    local rowList = list(row, 8, true)
    rowList.HorizontalAlignment = Enum.HorizontalAlignment.Right

    local buttons = options.Buttons or { { Text = "OK", Primary = true } }
    local done = false
    local function close()
        if done then return end
        done = true
        maid:Clean()
        local index = table.find(self._maid.tasks, maid)
        if index then table.remove(self._maid.tasks, index) end
        self._dialog = nil
        local nextDialog = table.remove(self._dialogQueue, 1)
        if nextDialog then self:Dialog(nextDialog) end
    end
    for index, info in ipairs(buttons) do
        local button = create("TextButton", {
            Size = UDim2.new(1 / #buttons, -8 * (#buttons - 1) / #buttons, 1, 0),
            Text = info.Text or "OK", TextSize = 12, LayoutOrder = index, Parent = row,
        })
        corner(7, button)
        self:_bind(maid, button, "BackgroundColor3", info.Primary and "Accent" or "Track")
        self:_bind(maid, button, "TextColor3", function(theme)
            return info.Primary and rgb(255, 255, 255) or theme.Text
        end)
        maid:Give(button.Activated:Connect(function()
            close()
            safeCall(info.Callback)
        end))
    end
    return { Close = close }
end

function Window:Confirm(options)
    return self:Dialog({
        Title = options.Title,
        Content = options.Content,
        Buttons = {
            { Text = options.CancelText or "Cancel", Callback = options.OnCancel },
            { Text = options.ConfirmText or "Confirm", Primary = true, Callback = options.OnConfirm },
        },
    })
end

---------------------------------------------------------------------------
-- 10. Config system
--     Uses writefile/readfile when the environment provides them, otherwise
--     keeps configs in memory. ExportConfig/ImportConfig work everywhere.
---------------------------------------------------------------------------
local hasFiles = typeof(writefile) == "function" and typeof(readfile) == "function"
    and typeof(isfile) == "function"
local memory = {}

local function cleanName(name)
    name = tostring(name or "default"):gsub("[^%w_%- ]", "")
    return name ~= "" and name or "default"
end

function Window:_path(name)
    return self.Folder .. "/" .. cleanName(name) .. ".json"
end

function Window:ExportConfig()
    local data = { flags = {}, theme = self.ThemeName, scale = self.UserScale }
    if self._accent then
        data.accent = { self._accent.R, self._accent.G, self._accent.B }
    end
    for flag, element in pairs(self.Flags) do
        local value = element.Value
        if element.Type == "ColorPicker" then
            data.flags[flag] = { color = { value.R, value.G, value.B } }
        elseif element.Type == "Keybind" then
            data.flags[flag] = { key = value and value.Name or "" }
        elseif element.Type == "MultiDropdown" then
            data.flags[flag] = { list = value }
        elseif value ~= nil then
            data.flags[flag] = { value = value }
        end
    end
    return HttpService:JSONEncode(data)
end

function Window:ImportConfig(json)
    local ok, data = pcall(HttpService.JSONDecode, HttpService, json)
    if not ok or typeof(data) ~= "table" or typeof(data.flags) ~= "table" then
        return false, "Invalid config data"
    end
    if typeof(data.accent) == "table" then
        self._accent = Color3.new(data.accent[1], data.accent[2], data.accent[3])
    else
        self._accent = nil
    end
    if data.theme then self:SetTheme(data.theme) end
    if tonumber(data.scale) then self:SetScale(tonumber(data.scale)) end
    for flag, entry in pairs(data.flags) do
        local element = self.Flags[flag]
        if element and typeof(entry) == "table" then
            local applied, err = pcall(function()
                if element.Type == "ColorPicker" then
                    element:Set(Color3.new(entry.color[1], entry.color[2], entry.color[3]))
                elseif element.Type == "Keybind" then
                    element:Set(entry.key ~= "" and entry.key or nil)
                elseif element.Type == "MultiDropdown" then
                    element:Set(entry.list)
                else
                    element:Set(entry.value)
                end
            end)
            if not applied then warn("[Cinder] could not load flag " .. flag .. ": " .. tostring(err)) end
        end
    end
    return true
end

function Window:SaveConfig(name)
    local json = self:ExportConfig()
    local path = self:_path(name)
    if not hasFiles then
        memory[path] = json
        return true, "memory"
    end
    local ok, err = pcall(function()
        if typeof(makefolder) == "function" then
            local built = ""
            for part in self.Folder:gmatch("[^/]+") do
                built = built == "" and part or (built .. "/" .. part)
                if typeof(isfolder) ~= "function" or not isfolder(built) then makefolder(built) end
            end
        end
        writefile(path, json)
    end)
    return ok, ok and "file" or err
end

function Window:LoadConfig(name)
    local path = self:_path(name)
    local json = memory[path]
    if hasFiles then
        local ok, result = pcall(function() return isfile(path) and readfile(path) or nil end)
        json = ok and result or nil
    end
    if not json then return false, "Config not found" end
    return self:ImportConfig(json)
end

function Window:ListConfigs()
    local names = {}
    local paths = {}
    if hasFiles and typeof(listfiles) == "function" then
        local ok, result = pcall(listfiles, self.Folder)
        if ok then paths = result end
    else
        for path in pairs(memory) do
            if path:sub(1, #self.Folder + 1) == self.Folder .. "/" then table.insert(paths, path) end
        end
    end
    for _, path in ipairs(paths) do
        local name = path:match("([^/\\]+)%.json$")
        if name then table.insert(names, name) end
    end
    table.sort(names)
    return names
end

function Window:DeleteConfig(name)
    local path = self:_path(name)
    if memory[path] then
        memory[path] = nil
        return true
    end
    if hasFiles and typeof(delfile) == "function" and isfile(path) then
        return pcall(delfile, path)
    end
    return false
end

return Library
