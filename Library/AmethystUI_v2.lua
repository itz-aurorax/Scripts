--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║  AMETHYST UI  v2.0  -  "Next Generation" purple hub library   ║
    ╠═══════════════════════════════════════════════════════════════╣
    ║  • Montserrat typography, vector-drawn icons (always sharp)   ║
    ║  • Gradient sliders / toggles / tabs / borders / glow         ║
    ║  • Home dashboard: player info, credits, FPS-ping-region,     ║
    ║    pinned controls, quick settings, active functions          ║
    ║  • Toggle · Slider · Dropdown (single/multi + search) ·       ║
    ║    Button · Input · Keybind · Label · Paragraph               ║
    ║  • Global search · Save Manager · Settings · Theme Manager    ║
    ║  • Toast notifications · mobile button · long-press pin       ║
    ╚═══════════════════════════════════════════════════════════════╝
    See Example_v2.lua for usage.
]]

local Players             = game:GetService("Players")
local UIS                 = game:GetService("UserInputService")
local TweenService        = game:GetService("TweenService")
local RunService          = game:GetService("RunService")
local HttpService         = game:GetService("HttpService")
local Stats               = game:GetService("Stats")
local LocalizationService = game:GetService("LocalizationService")
local LocalPlayer         = Players.LocalPlayer

local V2, U2 = Vector2.new, UDim2.new
local WHITE = Color3.new(1, 1, 1)

--------------------------------------------------------------------------------
-- Library
--------------------------------------------------------------------------------
local Library = {
    Version = "2.0.0",
    Flags = {}, Options = {}, Registry = {}, Toggles = {}, Pinned = {}, Windows = {},
    Settings = { AutoSave = true, Performance = false, Scale = 1, Theme = "Amethyst", Key = "RightControl" },
    ConfigFolder = "Amethyst",
    Icons = {
        Home = "home", Search = "search", Save = "save", Players = "users", Settings = "gear",
        Min = "min", Close = "close", Check = "check", Bell = "bell", Arrow = "chevR",
        Section = "grid", Down = "chevUD", Eye = "eye",
    },
    _themed = {}, _themeCbs = {}, _changeCbs = {}, _pinCbs = {}, _conns = {},
    _mem = {}, _saveToken = 0, _loading = false,
}

--------------------------------------------------------------------------------
-- Themes (generated from a hue, tuned to the dark-violet look)
--------------------------------------------------------------------------------
local function MakeTheme(h)
    return {
        Background   = Color3.fromHSV(h, 0.82, 0.065),
        Panel        = Color3.fromHSV(h, 0.74, 0.095),
        Element      = Color3.fromHSV(h, 0.58, 0.135),
        ElementHover = Color3.fromHSV(h, 0.55, 0.185),
        Stroke       = Color3.fromHSV(h, 0.52, 0.24),
        Accent       = Color3.fromHSV(h, 0.78, 0.95),
        AccentDark   = Color3.fromHSV(h, 0.88, 0.50),
        AccentLight  = Color3.fromHSV(h, 0.42, 0.99),
        Text         = Color3.fromHSV(h, 0.09, 0.92),
        SubText      = Color3.fromHSV(h, 0.20, 0.60),
        Knob         = Color3.fromHSV(h, 0.26, 0.86),
        White        = WHITE,
        Good         = Color3.fromRGB(74, 222, 128),
        Bad          = Color3.fromRGB(248, 113, 113),
        Warn         = Color3.fromRGB(251, 191, 36),
    }
end

local ThemeList = { "Amethyst", "Violet", "Crimson", "Ocean", "Emerald", "Sunset" }
local Themes = {
    Amethyst = MakeTheme(0.745), Violet = MakeTheme(0.705), Crimson = MakeTheme(0.975),
    Ocean = MakeTheme(0.585), Emerald = MakeTheme(0.400), Sunset = MakeTheme(0.070),
}
Library.Themes, Library.Theme, Library.ThemeName = Themes, Themes.Amethyst, "Amethyst"

--------------------------------------------------------------------------------
-- Fonts (Montserrat, weights mapped from the Gotham enums used below)
--------------------------------------------------------------------------------
local FAM = "rbxasset://fonts/families/Montserrat.json"
local function mkFont(w, style)
    local ok, f = pcall(function() return Font.new(FAM, w, style or Enum.FontStyle.Normal) end)
    return ok and f or nil
end
local FontMap = {
    [Enum.Font.Gotham]         = mkFont(Enum.FontWeight.Medium),
    [Enum.Font.GothamMedium]   = mkFont(Enum.FontWeight.SemiBold),
    [Enum.Font.GothamSemibold] = mkFont(Enum.FontWeight.SemiBold),
    [Enum.Font.GothamBold]     = mkFont(Enum.FontWeight.Bold),
    [Enum.Font.GothamBlack]    = mkFont(Enum.FontWeight.Black),
}

--------------------------------------------------------------------------------
-- Core helpers
--------------------------------------------------------------------------------
local orders = setmetatable({}, { __mode = "k" })
local function NextOrder(c) orders[c] = (orders[c] or 0) + 1 return orders[c] end

local function New(class, props, children)
    local o = Instance.new(class)
    if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
    if class == "TextLabel" or class == "ImageLabel" then o.BackgroundTransparency = 1 end
    if class == "TextButton" or class == "ImageButton" then o.AutoButtonColor = false end
    if class == "TextBox" then o.ClearTextOnFocus = false end
    if class == "ScrollingFrame" then
        o.ScrollBarImageTransparency = 0.25
        o.CanvasSize = U2(0, 0, 0, 0)
    end
    local parent
    for k, v in pairs(props or {}) do
        if k == "Parent" then
            parent = v
        elseif k == "Font" and typeof(v) == "EnumItem" and FontMap[v] then
            o.FontFace = FontMap[v]
        else
            o[k] = v
        end
    end
    for _, c in ipairs(children or {}) do c.Parent = o end
    if parent then o.Parent = parent end
    return o
end

local function Tween(inst, props, t, style, dir)
    if Library.Settings.Performance or not t or t <= 0 then
        for k, v in pairs(props) do inst[k] = v end
        return
    end
    local tw = TweenService:Create(inst, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

function Library:Themed(inst, map)
    table.insert(self._themed, { inst = inst, map = map })
    for prop, key in pairs(map) do inst[prop] = self.Theme[key] end
    return inst
end
function Library:OnTheme(fn) table.insert(self._themeCbs, fn) end
function Library:OnChange(fn) table.insert(self._changeCbs, fn) end
function Library:OnPin(fn) table.insert(self._pinCbs, fn) end

function Library:SetTheme(name)
    local t = Themes[name]
    if not t then return end
    self.Theme, self.ThemeName = t, name
    self.Settings.Theme = name
    local alive = {}
    for _, e in ipairs(self._themed) do
        if e.inst and e.inst.Parent then
            table.insert(alive, e)
            for prop, key in pairs(e.map) do Tween(e.inst, { [prop] = t[key] }, 0.25) end
        end
    end
    self._themed = alive
    for _, fn in ipairs(self._themeCbs) do pcall(fn, t) end
    self:_saveSettings()
end

-- gradient that follows the theme (base color of the instance must be white)
function Library:Grad(inst, a, b, rot, ta, tb)
    local g = New("UIGradient", { Parent = inst, Rotation = rot or 0 })
    local function paint()
        g.Color = ColorSequence.new(self.Theme[a], self.Theme[b])
        if typeof(ta) == "NumberSequence" then g.Transparency = ta else g.Transparency = NumberSequence.new(ta or 0, tb or 0) end
    end
    paint()
    table.insert(self._themeCbs, paint)
    return g
end

local function Corner(p, r) return New("UICorner", { CornerRadius = UDim.new(0, r or 6), Parent = p }) end
local function Round(p) return New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = p }) end

local function Stroke(p, key, thick, trans)
    local s = New("UIStroke", { Thickness = thick or 1, Transparency = trans or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round, Parent = p })
    Library:Themed(s, { Color = key or "Stroke" })
    return s
end

-- gradient border (bright -> dim), used on the window and modals
local function GStroke(p, a, b, rot, thick, trans)
    local s = New("UIStroke", { Color = WHITE, Thickness = thick or 1.2, Transparency = trans or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round, Parent = p })
    Library:Grad(s, a, b, rot or 45)
    return s
end

local function Pad(p, l, t, r, b)
    return New("UIPadding", { PaddingLeft = UDim.new(0, l or 0), PaddingTop = UDim.new(0, t or 0), PaddingRight = UDim.new(0, r or 0), PaddingBottom = UDim.new(0, b or 0), Parent = p })
end

local function List(p, pad, dir, ha, va)
    return New("UIListLayout", {
        Padding = UDim.new(0, pad or 0), FillDirection = dir or Enum.FillDirection.Vertical,
        HorizontalAlignment = ha or Enum.HorizontalAlignment.Left, VerticalAlignment = va or Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder, Parent = p,
    })
end

local function Box(parent, key, radius, props)
    props = props or {}
    props.Parent = parent
    local f = New("Frame", props)
    if key then Library:Themed(f, { BackgroundColor3 = key }) end
    if radius then Corner(f, radius) end
    return f
end

local function Lbl(parent, text, size, key, font, extra)
    local l = New("TextLabel", {
        Parent = parent, Text = text or "", TextSize = size or 12, Font = font or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left, Size = U2(1, 0, 0, (size or 12) + 4),
    })
    for k, v in pairs(extra or {}) do l[k] = v end
    Library:Themed(l, { TextColor3 = key or "Text" })
    return l
end

local function Scroller(parent, props, pad)
    props = props or {}
    props.Parent = parent
    props.BackgroundTransparency = 1
    props.ScrollBarThickness = 3
    props.AutomaticCanvasSize = Enum.AutomaticSize.Y
    props.ScrollingDirection = Enum.ScrollingDirection.Y
    local s = New("ScrollingFrame", props)
    Library:Themed(s, { ScrollBarImageColor3 = "Accent" })
    List(s, pad or 6)
    return s
end

local function Drag(handle, target, onTap)
    local dragging, startPos, startIn, moved = false, nil, nil, false
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, moved = true, false
            startIn, startPos = i.Position, target.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if not moved and onTap then onTap() end
                end
            end)
        end
    end)
    table.insert(Library._conns, UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startIn
            if d.Magnitude > 4 then moved = true end
            if moved then target.Position = U2(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end
        end
    end))
end

local function decimals(n) local d = tostring(n):match("%.(%d+)") return d and #d or 0 end
local function Snap(v, inc)
    inc = inc or 1
    local r = math.floor(v / inc + 0.5) * inc
    return tonumber(string.format("%." .. decimals(inc) .. "f", r))
end
local function fmtTime(s)
    s = math.floor(s)
    local m = math.floor(s / 60)
    local h = math.floor(m / 60)
    if h > 0 then return h .. "h " .. (m % 60) .. "m" end
    return m .. "m " .. (s % 60) .. "s"
end
local function has(arr, x) for _, v in ipairs(arr) do if v == x then return true end end return false end
local function copyArr(a) local n = {} for i, v in ipairs(a) do n[i] = v end return n end
local function safeKey(name)
    if typeof(name) == "EnumItem" then return name end
    if type(name) ~= "string" then return nil end
    local ok, k = pcall(function() return Enum.KeyCode[name] end)
    return ok and k or nil
end
local function setClip(text)
    if setclipboard then pcall(setclipboard, text) return true end
    if toclipboard then pcall(toclipboard, text) return true end
    return false
end

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function b64enc(data)
    return ((data:gsub(".", function(x)
        local r, b = "", x:byte()
        for i = 8, 1, -1 do r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0") end
        return r
    end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
        if #x < 6 then return "" end
        local c = 0
        for i = 1, 6 do c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0) end
        return B64:sub(c + 1, c + 1)
    end) .. ({ "", "==", "=" })[#data % 3 + 1])
end
local function b64dec(data)
    data = data:gsub("[^" .. B64 .. "=]", "")
    return (data:gsub(".", function(x)
        if x == "=" then return "" end
        local r, f = "", (B64:find(x, 1, true) - 1)
        for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
        return r
    end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
        if #x ~= 8 then return "" end
        local c = 0
        for i = 1, 8 do c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0) end
        return string.char(c)
    end))
end

local function Mount(gui)
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    local ok = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
    if not ok or not gui.Parent then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
end

--------------------------------------------------------------------------------
-- Vector icons (drawn with frames, so they stay razor sharp at any scale)
--------------------------------------------------------------------------------
local Draw = {}
local function seg(c, x1, y1, x2, y2, th, key)
    local dx, dy = x2 - x1, y2 - y1
    local f = New("Frame", {
        Parent = c, AnchorPoint = V2(0.5, 0.5), Position = U2((x1 + x2) / 32, 0, (y1 + y2) / 32, 0),
        Size = U2(math.sqrt(dx * dx + dy * dy) / 16, 0, th / 16, 0), Rotation = math.deg(math.atan2(dy, dx)),
    })
    Round(f)
    Library:Themed(f, { BackgroundColor3 = key })
    return f
end
local function shape(c, cx, cy, w, h, th, key, S, corner)
    local f = New("Frame", { Parent = c, AnchorPoint = V2(0.5, 0.5), Position = U2(cx / 16, 0, cy / 16, 0), Size = U2(w / 16, 0, h / 16, 0), BackgroundTransparency = 1 })
    New("UICorner", { CornerRadius = UDim.new(corner or 1, 0), Parent = f })
    local s = New("UIStroke", { Thickness = math.max(1, S * th / 16), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = f })
    Library:Themed(s, { Color = key })
    return f
end
local function dot(c, cx, cy, d, key)
    local f = New("Frame", { Parent = c, AnchorPoint = V2(0.5, 0.5), Position = U2(cx / 16, 0, cy / 16, 0), Size = U2(d / 16, 0, d / 16, 0) })
    Round(f)
    Library:Themed(f, { BackgroundColor3 = key })
    return f
end

Draw.search = function(c, S, k) shape(c, 7, 7, 10, 10, 1.7, k, S) seg(c, 11.6, 11.6, 14.4, 14.4, 1.9, k) end
Draw.close  = function(c, S, k) seg(c, 3.5, 3.5, 12.5, 12.5, 1.8, k) seg(c, 12.5, 3.5, 3.5, 12.5, 1.8, k) end
Draw.min    = function(c, S, k) seg(c, 3, 8, 13, 8, 1.8, k) end
Draw.check  = function(c, S, k) seg(c, 3, 8.5, 6.5, 12, 2, k) seg(c, 6.5, 12, 13, 4.5, 2, k) end
Draw.chevR  = function(c, S, k) seg(c, 6, 3.5, 10.5, 8, 1.9, k) seg(c, 10.5, 8, 6, 12.5, 1.9, k) end
Draw.chevD  = function(c, S, k) seg(c, 3.5, 6, 8, 10.5, 1.9, k) seg(c, 8, 10.5, 12.5, 6, 1.9, k) end
Draw.chevUD = function(c, S, k)
    seg(c, 4.5, 6.2, 8, 2.8, 1.7, k) seg(c, 8, 2.8, 11.5, 6.2, 1.7, k)
    seg(c, 4.5, 9.8, 8, 13.2, 1.7, k) seg(c, 8, 13.2, 11.5, 9.8, 1.7, k)
end
Draw.list   = function(c, S, k) seg(c, 3, 4, 13, 4, 1.7, k) seg(c, 3, 8, 13, 8, 1.7, k) seg(c, 3, 12, 13, 12, 1.7, k) end
Draw.grid   = function(c, S, k)
    for _, p in ipairs({ { 5, 5 }, { 11, 5 }, { 5, 11 }, { 11, 11 } }) do shape(c, p[1], p[2], 5, 5, 1.5, k, S, 0.22) end
end
Draw.home   = function(c, S, k)
    seg(c, 2, 7.8, 8, 2.6, 1.7, k) seg(c, 8, 2.6, 14, 7.8, 1.7, k)
    shape(c, 8, 10.6, 8, 6, 1.6, k, S, 0.18)
end
Draw.save   = function(c, S, k)
    shape(c, 8, 8, 12, 12, 1.6, k, S, 0.16)
    shape(c, 8, 5.2, 6, 3.2, 1.4, k, S, 0.2)
    shape(c, 8, 11.2, 7, 3.6, 1.4, k, S, 0.2)
end
Draw.user   = function(c, S, k) shape(c, 8, 5.2, 5, 5, 1.6, k, S) shape(c, 8, 13.2, 10, 6, 1.6, k, S, 0.5) end
Draw.users  = function(c, S, k)
    shape(c, 6, 5.2, 4.6, 4.6, 1.5, k, S) shape(c, 6, 13, 8.6, 5.6, 1.5, k, S, 0.5)
    shape(c, 11.6, 5.8, 3.6, 3.6, 1.4, k, S) shape(c, 12.4, 12.6, 5.4, 4.6, 1.4, k, S, 0.5)
end
Draw.gear   = function(c, S, k)
    for i = 0, 7 do
        local a = math.rad(i * 45)
        local x1, y1 = 8 + math.cos(a) * 5.3, 8 + math.sin(a) * 5.3
        local x2, y2 = 8 + math.cos(a) * 7.3, 8 + math.sin(a) * 7.3
        seg(c, x1, y1, x2, y2, 2.2, k)
    end
    shape(c, 8, 8, 10, 10, 1.6, k, S)
    shape(c, 8, 8, 3.6, 3.6, 1.5, k, S)
end
Draw.bell   = function(c, S, k) shape(c, 8, 7, 8, 8, 1.6, k, S, 0.5) seg(c, 3.2, 12, 12.8, 12, 1.7, k) dot(c, 8, 14, 2, k) end
Draw.clock  = function(c, S, k) shape(c, 8, 8, 12.5, 12.5, 1.6, k, S) seg(c, 8, 8, 8, 4.8, 1.6, k) seg(c, 8, 8, 10.6, 9.6, 1.6, k) end
Draw.shield = function(c, S, k) shape(c, 8, 7.2, 9.5, 10.5, 1.6, k, S, 0.3) seg(c, 5.4, 11.2, 8, 14, 1.6, k) seg(c, 8, 14, 10.6, 11.2, 1.6, k) end
Draw.eye    = function(c, S, k) shape(c, 8, 8, 14, 8, 1.5, k, S) shape(c, 8, 8, 3.6, 3.6, 1.5, k, S) end
Draw.eyeoff = function(c, S, k) shape(c, 8, 8, 14, 8, 1.5, k, S) seg(c, 3, 13, 13, 3, 1.7, k) end
Draw.pin    = function(c, S, k) shape(c, 8, 5.6, 6, 6, 1.6, k, S) seg(c, 8, 8.6, 8, 14, 1.7, k) end
Draw.bolt   = function(c, S, k) seg(c, 9.5, 2, 4.5, 9, 1.8, k) seg(c, 4.5, 9, 11.5, 9, 1.8, k) seg(c, 11.5, 9, 6.5, 14, 1.8, k) end
Draw.pulse  = function(c, S, k) seg(c, 1.5, 8, 4.5, 8, 1.7, k) seg(c, 4.5, 8, 6.5, 3, 1.7, k) seg(c, 6.5, 3, 9.5, 13, 1.7, k) seg(c, 9.5, 13, 11.5, 8, 1.7, k) seg(c, 11.5, 8, 14.5, 8, 1.7, k) end
Draw.expand = function(c, S, k) seg(c, 9.5, 2.5, 13.5, 2.5, 1.6, k) seg(c, 13.5, 2.5, 13.5, 6.5, 1.6, k) seg(c, 6.5, 13.5, 2.5, 13.5, 1.6, k) seg(c, 2.5, 13.5, 2.5, 9.5, 1.6, k) end
Draw.crown  = function(c, S, k) seg(c, 2.5, 12, 2.5, 5, 1.6, k) seg(c, 2.5, 5, 6, 8.5, 1.6, k) seg(c, 6, 8.5, 8, 3.5, 1.6, k) seg(c, 8, 3.5, 10, 8.5, 1.6, k) seg(c, 10, 8.5, 13.5, 5, 1.6, k) seg(c, 13.5, 5, 13.5, 12, 1.6, k) seg(c, 2.5, 12.6, 13.5, 12.6, 1.6, k) end
Draw.pulseSm = Draw.pulse
Draw.cpu    = function(c, S, k) shape(c, 8, 8, 9, 9, 1.5, k, S, 0.2) shape(c, 8, 8, 3.8, 3.8, 1.4, k, S, 0.2) end
Draw.globe  = function(c, S, k) shape(c, 8, 8, 12.5, 12.5, 1.5, k, S) shape(c, 8, 8, 5.5, 12.5, 1.4, k, S) seg(c, 2, 8, 14, 8, 1.4, k) end
Draw.wifi   = function(c, S, k) shape(c, 8, 12, 2.4, 2.4, 1.4, k, S) shape(c, 8, 12, 8, 8, 1.5, k, S) shape(c, 8, 12, 13, 13, 1.5, k, S) end
Draw.gauge  = function(c, S, k) shape(c, 8, 9, 13, 13, 1.6, k, S) seg(c, 8, 9, 10.5, 5.5, 1.7, k) end
Draw.gearIcon = Draw.gear

local function Icon(parent, icon, size, key)
    size = size or 14
    key = key or "Text"
    if type(icon) == "string" and Draw[icon] then
        local c = New("Frame", { Parent = parent, BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0), Size = UDim2.fromOffset(size, size) })
        Draw[icon](c, size, key)
        return c
    end
    local isImg = type(icon) == "number" or (type(icon) == "string" and icon:find("rbxasset") ~= nil)
    local o
    if isImg then
        o = New("ImageLabel", { Parent = parent, Image = type(icon) == "number" and ("rbxassetid://" .. icon) or icon, AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0), Size = UDim2.fromOffset(size, size) })
        Library:Themed(o, { ImageColor3 = key })
    else
        o = New("TextLabel", { Parent = parent, Text = tostring(icon or ""), TextSize = size, Font = Enum.Font.GothamBold, AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0), Size = U2(1, 0, 1, 0) })
        Library:Themed(o, { TextColor3 = key })
    end
    return o
end

--------------------------------------------------------------------------------
-- File system + configs
--------------------------------------------------------------------------------
local hasFS = type(writefile) == "function" and type(readfile) == "function" and type(isfolder) == "function"
    and type(makefolder) == "function" and type(listfiles) == "function" and type(isfile) == "function" and type(delfile) == "function"

function Library:_ensureFolders()
    if not hasFS then return end
    pcall(function()
        if not isfolder(self.ConfigFolder) then makefolder(self.ConfigFolder) end
        if not isfolder(self.ConfigFolder .. "/configs") then makefolder(self.ConfigFolder .. "/configs") end
    end)
end
function Library:_saveSettings()
    if not hasFS then return end
    self:_ensureFolders()
    pcall(function() writefile(self.ConfigFolder .. "/settings.json", HttpService:JSONEncode(self.Settings)) end)
end
function Library:_loadSettings()
    if not hasFS then return end
    pcall(function()
        local p = self.ConfigFolder .. "/settings.json"
        if isfile(p) then for k, v in pairs(HttpService:JSONDecode(readfile(p))) do self.Settings[k] = v end end
    end)
    if Themes[self.Settings.Theme] then self.Theme, self.ThemeName = Themes[self.Settings.Theme], self.Settings.Theme end
end
function Library:Serialize()
    local flags = {}
    for k, o in pairs(self.Options) do if o.Serialize then flags[k] = o:Serialize() end end
    return flags
end
function Library:ListConfigs()
    local out = {}
    if hasFS then
        self:_ensureFolders()
        local ok, files = pcall(listfiles, self.ConfigFolder .. "/configs")
        if ok then
            for _, f in ipairs(files) do
                local name = f:match("([^/\\]+)%.json$")
                if name then
                    local meta = { name = name, time = 0, count = 0 }
                    pcall(function()
                        local d = HttpService:JSONDecode(readfile(f))
                        meta.time = d.time or 0
                        for _ in pairs(d.flags or {}) do meta.count = meta.count + 1 end
                    end)
                    table.insert(out, meta)
                end
            end
        end
    else
        for name, d in pairs(self._mem) do
            local c = 0
            for _ in pairs(d.flags) do c = c + 1 end
            table.insert(out, { name = name, time = d.time, count = c })
        end
    end
    table.sort(out, function(a, b)
        if a.name == "auto" then return true end
        if b.name == "auto" then return false end
        return a.time > b.time
    end)
    return out
end
function Library:SaveConfig(name)
    if not name or name == "" then return false end
    local data = { time = os.time(), flags = self:Serialize() }
    if hasFS then
        self:_ensureFolders()
        return pcall(writefile, self.ConfigFolder .. "/configs/" .. name .. ".json", HttpService:JSONEncode(data))
    end
    self._mem[name] = data
    return true
end
function Library:_applyFlags(flags)
    self._loading = true
    for k, v in pairs(flags or {}) do
        local o = self.Options[k]
        if o and o.Set then pcall(function() o:Set(v) end) end
    end
    self._loading = false
    self:_fire()
end
function Library:_readConfig(name)
    if hasFS then
        local p = self.ConfigFolder .. "/configs/" .. name .. ".json"
        if not isfile(p) then return nil end
        local ok, d = pcall(function() return HttpService:JSONDecode(readfile(p)) end)
        return ok and d or nil
    end
    return self._mem[name]
end
function Library:GetConfigCode(name)
    local d = self:_readConfig(name)
    if not d then return nil end
    return b64enc(HttpService:JSONEncode({ v = 1, flags = d.flags }))
end
function Library:LoadConfig(name)
    local data = self:_readConfig(name)
    if not data then return false end
    self:_applyFlags(data.flags)
    return true
end
function Library:DeleteConfig(name)
    if hasFS then pcall(delfile, self.ConfigFolder .. "/configs/" .. name .. ".json") else self._mem[name] = nil end
end
function Library:ImportCode(code)
    local ok, d = pcall(function() return HttpService:JSONDecode(b64dec(code)) end)
    if not ok or type(d) ~= "table" or type(d.flags) ~= "table" then return false end
    self:_applyFlags(d.flags)
    return true
end
function Library:LoadAutoConfig() return self:LoadConfig("auto") end
function Library:_autosave()
    if self._loading or not self.Settings.AutoSave then return end
    self._saveToken = self._saveToken + 1
    local token = self._saveToken
    task.delay(1.2, function() if token == self._saveToken and self.Settings.AutoSave then self:SaveConfig("auto") end end)
end
function Library:_fire()
    if self._firing then return end
    self._firing = true
    task.defer(function()
        self._firing = false
        for _, fn in ipairs(self._changeCbs) do pcall(fn) end
    end)
end
function Library:_changed(obj, cfg)
    if cfg.Flag then self.Flags[cfg.Flag] = obj.Value end
    for _, fn in ipairs(obj._l) do pcall(fn, obj.Value) end
    if cfg.Callback then task.spawn(cfg.Callback, obj.Value) end
    self:_fire()
    self:_autosave()
end
function Library:_register(obj, cfg)
    if cfg.Flag then self.Options[cfg.Flag] = obj self.Flags[cfg.Flag] = obj.Value end
end
function Library:TogglePin(obj)
    local idx
    for i, o in ipairs(self.Pinned) do if o == obj then idx = i end end
    if idx then table.remove(self.Pinned, idx) else table.insert(self.Pinned, obj) end
    for _, fn in ipairs(self._pinCbs) do pcall(fn) end
    self:Notify({ Title = idx and "Unpinned" or "Pinned", Content = obj.Name .. (idx and " removed from Pinned." or " added to Pinned."), Duration = 2 })
end

--------------------------------------------------------------------------------
-- Notifications (toast cards, top-right)
--------------------------------------------------------------------------------
function Library:_holder()
    if self._notifHolder and self._notifHolder.Parent then return self._notifHolder end
    local gui = New("ScreenGui", { Name = "AmethystNotify", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
    Mount(gui)
    self._notifGui = gui
    local h = New("Frame", { Parent = gui, BackgroundTransparency = 1, AnchorPoint = V2(1, 0), Position = U2(1, -14, 0, 14), Size = U2(0, 290, 1, -28) })
    List(h, 8, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Right)
    self._notifHolder = h
    return h
end

function Library:Notify(cfg)
    if type(cfg) == "string" then cfg = { Content = cfg } end
    cfg = cfg or {}
    local holder = self:_holder()
    local dur = cfg.Duration or 4
    local col = ({ info = "Accent", success = "Good", warn = "Warn", error = "Bad" })[cfg.Type or "info"] or "Accent"

    local wrap = New("Frame", { Parent = holder, BackgroundTransparency = 1, Size = U2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = math.floor(os.clock() * 1000) })
    local toast = Box(wrap, "Panel", 11, { Size = U2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = U2(1, 60, 0, 0), ClipsDescendants = true })
    Stroke(toast, col, 1.2, 0.35)
    local sheen = New("Frame", { Parent = toast, Size = U2(1, 0, 1, 0), BackgroundColor3 = WHITE, ZIndex = 0 })
    Library:Grad(sheen, "AccentDark", "Panel", 0, 0.72, 1)

    local inner = New("Frame", { Parent = toast, BackgroundTransparency = 1, Size = U2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y })
    Pad(inner, 12, 12, 12, 16)
    local ib = Box(inner, "AccentDark", 9, { Size = UDim2.fromOffset(32, 32), BackgroundTransparency = 0.45 })
    Stroke(ib, col, 1, 0.5)
    Icon(ib, cfg.Icon or Library.Icons.Bell, 15, "AccentLight")
    local body = New("Frame", { Parent = inner, BackgroundTransparency = 1, Position = U2(0, 42, 0, 0), Size = U2(1, -42, 0, 0), AutomaticSize = Enum.AutomaticSize.Y })
    List(body, 3)
    Lbl(body, cfg.Title or "Amethyst", 13, "White", Enum.Font.GothamBold, { AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Size = U2(1, 0, 0, 16) })
    if cfg.Content then
        Lbl(body, cfg.Content, 11, "SubText", Enum.Font.Gotham, { AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Size = U2(1, 0, 0, 14) })
    end
    local track = New("Frame", { Parent = toast, BackgroundTransparency = 1, Position = U2(0, 12, 1, -7), Size = U2(1, -24, 0, 3) })
    local barBase = Box(track, "Stroke", 2, { Size = U2(1, 0, 1, 0) })
    barBase.BackgroundTransparency = 0.5
    local bar = New("Frame", { Parent = track, Size = U2(1, 0, 1, 0), BackgroundColor3 = WHITE })
    Round(bar)
    Library:Grad(bar, "AccentDark", col == "Accent" and "AccentLight" or col, 0, 0, 0)

    Tween(toast, { Position = U2(0, 0, 0, 0) }, 0.32, Enum.EasingStyle.Back)
    local closed = false
    local function close()
        if closed then return end
        closed = true
        Tween(toast, { Position = U2(1, 60, 0, 0) }, 0.22)
        task.delay(0.24, function() wrap:Destroy() end)
    end
    if not Library.Settings.Performance then
        TweenService:Create(bar, TweenInfo.new(dur, Enum.EasingStyle.Linear), { Size = U2(0, 0, 1, 0) }):Play()
    end
    task.delay(dur, close)
    local hit = New("TextButton", { Parent = toast, BackgroundTransparency = 1, Text = "", Size = U2(1, 0, 1, 0), ZIndex = 5 })
    hit.MouseButton1Click:Connect(close)
end

--------------------------------------------------------------------------------
-- Elements
--------------------------------------------------------------------------------
local Elements = {}

local function BaseRow(container, cfg, ctx, reserve, minH)
    local row = Box(container, "Element", 9, { Size = U2(1, 0, 0, minH or 40), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = NextOrder(container) })
    local st = Stroke(row, "Stroke", 1, 0.6)
    local txt = New("Frame", { Parent = row, BackgroundTransparency = 1, Size = U2(1, -(reserve or 70), 0, 0), AutomaticSize = Enum.AutomaticSize.Y })
    Pad(txt, 14, 11, 0, 11)
    List(txt, 2)
    Lbl(txt, cfg.Name or "", 12, "Text", Enum.Font.GothamBold, { AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Size = U2(1, 0, 0, 15) })
    if cfg.Description then
        Lbl(txt, cfg.Description, 10, "SubText", Enum.Font.Gotham, { AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Size = U2(1, 0, 0, 13) })
    end
    if ctx and ctx.Tab then
        table.insert(Library.Registry, { Name = cfg.Name or "", Desc = cfg.Description or "", Row = row, Stroke = st, Tab = ctx.Tab, Section = ctx.SectionName, Window = ctx.Window })
    end
    return row
end

-- gradient switch (used by Toggle, Pinned rows and Quick Settings)
local function Switch(parent, obj, anchor, pos, w, h)
    w, h = w or 42, h or 22
    local track = New("Frame", { Parent = parent, AnchorPoint = anchor or V2(1, 0.5), Position = pos or U2(1, -12, 0.5, 0), Size = UDim2.fromOffset(w, h) })
    Round(track)
    Library:Themed(track, { BackgroundColor3 = "Background" })
    local st = New("UIStroke", { Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = track })
    local fill = New("Frame", { Parent = track, Size = U2(1, 0, 1, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 1 })
    Round(fill)
    Library:Grad(fill, "AccentDark", "Accent", 0, 0, 0)
    local kd = h - 8
    local knob = New("Frame", { Parent = track, AnchorPoint = V2(0, 0.5), Size = UDim2.fromOffset(kd, kd), Position = U2(0, 4, 0.5, 0), ZIndex = 2 })
    Round(knob)
    local function refresh(instant)
        local t, on = Library.Theme, obj.Value
        local d = instant and 0 or 0.18
        Tween(fill, { BackgroundTransparency = on and 0 or 1 }, d)
        Tween(st, { Color = on and t.AccentLight or t.Stroke }, d)
        Tween(knob, { Position = on and U2(1, -(kd + 4), 0.5, 0) or U2(0, 4, 0.5, 0), BackgroundColor3 = on and WHITE or t.Knob }, d, Enum.EasingStyle.Back)
    end
    refresh(true)
    table.insert(obj._l, function() refresh(false) end)
    Library:OnTheme(function() refresh(true) end)
    return track
end

function Elements.Toggle(container, cfg, ctx)
    local obj = { Type = "Toggle", Name = cfg.Name or "Toggle", Value = cfg.Default == true, _l = {} }
    local row = BaseRow(container, cfg, ctx, 70)
    Switch(row, obj)
    local hit = New("TextButton", { Parent = row, BackgroundTransparency = 1, Text = "", Size = U2(1, 0, 1, 0), ZIndex = 3 })
    function obj:Set(v)
        v = v and true or false
        if v == self.Value then return end
        self.Value = v
        Library:_changed(self, cfg)
    end
    function obj:Serialize() return self.Value end

    local holdFired, downAt = false, nil
    hit.MouseButton1Click:Connect(function()
        if holdFired then holdFired = false return end
        obj:Set(not obj.Value)
    end)
    hit.MouseButton2Click:Connect(function() if ctx and ctx.Tab then Library:TogglePin(obj) end end)
    hit.MouseButton1Down:Connect(function()
        if not (ctx and ctx.Tab) then return end
        local stamp = os.clock()
        downAt = stamp
        task.delay(0.6, function()
            if downAt == stamp and UIS.TouchEnabled and not UIS.MouseEnabled then holdFired = true Library:TogglePin(obj) end
        end)
    end)
    hit.MouseButton1Up:Connect(function() downAt = nil end)
    hit.MouseEnter:Connect(function() Tween(row, { BackgroundColor3 = Library.Theme.ElementHover }, 0.12) end)
    hit.MouseLeave:Connect(function() downAt = nil Tween(row, { BackgroundColor3 = Library.Theme.Element }, 0.12) end)

    if ctx and ctx.Tab then table.insert(Library.Toggles, obj) end
    Library:_register(obj, cfg)
    return obj
end

function Elements.Slider(container, cfg, ctx)
    local min, max, inc = cfg.Min or 0, cfg.Max or 100, cfg.Increment or 1
    local obj = { Type = "Slider", Name = cfg.Name or "Slider", Value = Snap(math.clamp(cfg.Default or min, min, max), inc), _l = {} }
    local row = BaseRow(container, cfg, ctx, 90, 64)
    local suffix = cfg.Suffix or ""

    local box = New("TextBox", { Parent = row, AnchorPoint = V2(1, 0), Position = U2(1, -14, 0, 10), Size = UDim2.fromOffset(60, 24), Font = Enum.Font.GothamBold, TextSize = 11, Text = "", BackgroundTransparency = 0 })
    Corner(box, 7)
    Library:Themed(box, { BackgroundColor3 = "Background", TextColor3 = "AccentLight" })
    Stroke(box, "Stroke", 1, 0.45)

    local track = Box(row, "Background", 4, { Position = U2(0, 14, 1, -22), Size = U2(1, -28, 0, 8) })
    Stroke(track, "Stroke", 1, 0.35)
    local fill = New("Frame", { Parent = track, BackgroundColor3 = WHITE, Size = U2(0, 0, 1, 0) })
    Round(fill)
    Library:Grad(fill, "AccentDark", "Accent", 0, 0, 0)
    local knob = New("Frame", { Parent = fill, AnchorPoint = V2(0.5, 0.5), Position = U2(1, 0, 0.5, 0), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = WHITE, ZIndex = 3 })
    Round(knob)
    local core = Box(knob, "Accent", nil, { AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0), Size = UDim2.fromOffset(8, 8), ZIndex = 4 })
    Round(core)
    local hit = New("TextButton", { Parent = row, BackgroundTransparency = 1, Text = "", Position = U2(0, 6, 1, -34), Size = U2(1, -12, 0, 32), ZIndex = 5 })

    local function visual()
        local a = (max == min) and 0 or (obj.Value - min) / (max - min)
        Tween(fill, { Size = U2(a, 0, 1, 0) }, 0.07)
        box.Text = tostring(obj.Value) .. suffix
    end
    function obj:Set(v)
        v = Snap(math.clamp(tonumber(v) or min, min, max), inc)
        if v == self.Value then visual() return end
        self.Value = v
        visual()
        Library:_changed(self, cfg)
    end
    function obj:Serialize() return self.Value end
    visual()

    local dragging, sf = false, nil
    local function update(x)
        obj:Set(min + (max - min) * math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1))
    end
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            sf = row:FindFirstAncestorWhichIsA("ScrollingFrame")
            if sf then sf.ScrollingEnabled = false end
            Tween(knob, { Size = UDim2.fromOffset(22, 22) }, 0.12, Enum.EasingStyle.Back)
            update(i.Position.X)
        end
    end)
    table.insert(Library._conns, UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then update(i.Position.X) end
    end))
    table.insert(Library._conns, UIS.InputEnded:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            if sf then sf.ScrollingEnabled = true end
            Tween(knob, { Size = UDim2.fromOffset(18, 18) }, 0.15)
        end
    end))
    box.FocusLost:Connect(function()
        local n = tonumber((box.Text:gsub("[^%d%.%-]", "")))
        if n then obj:Set(n) else visual() end
    end)
    Library:_register(obj, cfg)
    return obj
end

function Elements.Button(container, cfg, ctx)
    local obj = { Type = "Button", Name = cfg.Name or "Button", _l = {} }
    local row = BaseRow(container, cfg, ctx, 44)
    local ic = New("Frame", { Parent = row, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -14, 0.5, 0), Size = UDim2.fromOffset(16, 16) })
    Icon(ic, Library.Icons.Arrow, 16, "AccentLight")
    local hit = New("TextButton", { Parent = row, BackgroundTransparency = 1, Text = "", Size = U2(1, 0, 1, 0), ZIndex = 3 })
    hit.MouseEnter:Connect(function() Tween(row, { BackgroundColor3 = Library.Theme.ElementHover }, 0.12) end)
    hit.MouseLeave:Connect(function() Tween(row, { BackgroundColor3 = Library.Theme.Element }, 0.12) end)
    hit.MouseButton1Click:Connect(function() if cfg.Callback then task.spawn(cfg.Callback) end end)
    return obj
end

function Elements.Input(container, cfg, ctx)
    local obj = { Type = "Input", Name = cfg.Name or "Input", Value = tostring(cfg.Default or ""), _l = {} }
    local row = BaseRow(container, cfg, ctx, 160)
    local box = New("TextBox", { Parent = row, AnchorPoint = V2(1, 0.5), Position = U2(1, -14, 0.5, 0), Size = UDim2.fromOffset(136, 26), Font = Enum.Font.GothamBold, TextSize = 10, Text = obj.Value, PlaceholderText = cfg.Placeholder or "Type here...", BackgroundTransparency = 0, ClipsDescendants = true })
    Corner(box, 7)
    Library:Themed(box, { BackgroundColor3 = "Background", TextColor3 = "AccentLight", PlaceholderColor3 = "SubText" })
    Stroke(box, "Stroke", 1, 0.45)
    Pad(box, 8, 0, 8, 0)
    function obj:Set(v)
        v = tostring(v or "")
        if cfg.Numeric then v = v:gsub("[^%d%.%-]", "") end
        box.Text = v
        if v == self.Value then return end
        self.Value = v
        Library:_changed(self, cfg)
    end
    function obj:Serialize() return self.Value end
    box.FocusLost:Connect(function() obj:Set(box.Text) end)
    Library:_register(obj, cfg)
    return obj
end

function Elements.Keybind(container, cfg, ctx)
    local obj = { Type = "Keybind", Name = cfg.Name or "Keybind", _l = {} }
    local key = safeKey(cfg.Default)
    obj.Value = key and key.Name or "None"
    local row = BaseRow(container, cfg, ctx, 130)
    local btn = New("TextButton", { Parent = row, AnchorPoint = V2(1, 0.5), Position = U2(1, -14, 0.5, 0), Size = UDim2.fromOffset(104, 26), Font = Enum.Font.GothamBold, TextSize = 10, Text = obj.Value, BackgroundTransparency = 0 })
    Corner(btn, 7)
    Library:Themed(btn, { BackgroundColor3 = "Background", TextColor3 = "AccentLight" })
    Stroke(btn, "Stroke", 1, 0.45)
    local listening = false
    function obj:Set(v)
        local k = safeKey(v)
        key = k
        self.Value = k and k.Name or "None"
        btn.Text = self.Value
        if cfg.Flag then Library.Flags[cfg.Flag] = self.Value end
        if cfg.OnChanged then task.spawn(cfg.OnChanged, k) end
        Library:_autosave()
    end
    function obj:Serialize() return self.Value end
    btn.MouseButton1Click:Connect(function() listening = true btn.Text = "..." end)
    table.insert(Library._conns, UIS.InputBegan:Connect(function(i, gp)
        if listening and i.UserInputType == Enum.UserInputType.Keyboard then
            listening = false
            if i.KeyCode == Enum.KeyCode.Backspace or i.KeyCode == Enum.KeyCode.Escape then obj:Set(nil) else obj:Set(i.KeyCode) end
        elseif not gp and key and i.KeyCode == key and cfg.Callback then
            task.spawn(cfg.Callback)
        end
    end))
    Library:_register(obj, cfg)
    return obj
end

function Elements.Label(container, cfg)
    local l = Lbl(container, cfg.Text or cfg.Name or "", cfg.Size or 11, cfg.Color or "SubText", Enum.Font.GothamMedium, {
        AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Size = U2(1, 0, 0, 14), LayoutOrder = NextOrder(container), RichText = true,
    })
    Pad(l, 6, 2, 6, 2)
    return { SetText = function(_, t) l.Text = t end, Instance = l }
end

function Elements.Divider(container)
    local d = Box(container, "Stroke", nil, { Size = U2(1, 0, 0, 1), LayoutOrder = NextOrder(container) })
    d.BackgroundTransparency = 0.5
    return d
end

function Elements.Dropdown(container, cfg, ctx)
    local multi = cfg.Multi == true
    local obj = { Type = "Dropdown", Name = cfg.Name or "Dropdown", Options = cfg.Options or {}, _l = {} }
    if multi then
        obj.Value = {}
        for _, v in ipairs(cfg.Default or {}) do if has(obj.Options, v) then table.insert(obj.Value, v) end end
    else
        obj.Value = cfg.Default
        if obj.Value == nil then obj.Value = obj.Options[1] end
    end
    local row = BaseRow(container, cfg, ctx, 150)
    local btn = New("TextButton", { Parent = row, AnchorPoint = V2(1, 0.5), Position = U2(1, -14, 0.5, 0), Size = UDim2.fromOffset(128, 28), Font = Enum.Font.GothamBold, TextSize = 10, Text = "", BackgroundTransparency = 0, TextTruncate = Enum.TextTruncate.AtEnd })
    Corner(btn, 8)
    Library:Themed(btn, { BackgroundColor3 = "Background", TextColor3 = "AccentLight" })
    Stroke(btn, "Stroke", 1, 0.5)
    Pad(btn, 10, 0, 26, 0)
    local ar = New("Frame", { Parent = btn, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, 20, 0.5, 0), Size = UDim2.fromOffset(12, 12) })
    Icon(ar, Library.Icons.Down, 12, "SubText")
    btn.MouseEnter:Connect(function() Tween(btn, { BackgroundColor3 = Library.Theme.Panel }, 0.12) end)
    btn.MouseLeave:Connect(function() Tween(btn, { BackgroundColor3 = Library.Theme.Background }, 0.12) end)

    local function display()
        if multi then
            local n = #obj.Value
            btn.Text = n == 0 and "None" or (n == 1 and obj.Value[1] or (n .. " selected"))
        else
            btn.Text = tostring(obj.Value or "None")
        end
    end
    display()
    function obj:Set(v)
        if multi then
            local n = {}
            if type(v) == "table" then for _, x in ipairs(v) do if has(self.Options, x) and not has(n, x) then table.insert(n, x) end end end
            self.Value = n
        else
            if v ~= nil and not has(self.Options, v) then return end
            self.Value = v
        end
        display()
        Library:_changed(self, cfg)
    end
    function obj:Serialize() return self.Value end
    function obj:Refresh(opts, keep)
        self.Options = opts or {}
        if multi then
            local n = {}
            if keep then for _, x in ipairs(self.Value) do if has(self.Options, x) then table.insert(n, x) end end end
            self.Value = n
        elseif not (keep and has(self.Options, self.Value)) then
            self.Value = self.Options[1]
        end
        display()
    end
    btn.MouseButton1Click:Connect(function() ctx.Window:_openDropdown(obj, multi) end)
    Library:_register(obj, cfg)
    return obj
end

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------
function Library:CreateWindow(cfg)
    cfg = cfg or {}
    self.ConfigFolder = cfg.ConfigFolder or self.ConfigFolder
    self:_loadSettings()

    local Window = { Tabs = {}, Library = self, Title = cfg.Title or "Amethyst", Subtitle = cfg.Subtitle or "Script Hub", Visible = true, Minimized = false }
    local size = cfg.Size or V2(720, 410)
    local view = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or V2(1280, 720)
    Window.BaseScale = math.min(1, (view.X - 24) / size.X, (view.Y - 24) / size.Y)
    local function total() return Window.BaseScale * (Library.Settings.Scale or 1) end

    local Gui = New("ScreenGui", { Name = "Amethyst" .. HttpService:GenerateGUID(false):sub(1, 6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999, IgnoreGuiInset = true })
    Mount(Gui)
    Window.Gui = Gui
    table.insert(self.Windows, Window)

    local Root = New("Frame", { Parent = Gui, BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0), Size = UDim2.fromOffset(size.X * total(), size.Y * total()) })

    -- soft drop shadow
    if cfg.Shadow ~= false then
        New("ImageLabel", {
            Parent = Root, Image = "rbxassetid://6014261993", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = 0.35,
            ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(49, 49, 450, 450), AnchorPoint = V2(0.5, 0.5),
            Position = U2(0.5, 0, 0.5, 6), Size = U2(1, 60, 1, 60), ZIndex = 0,
        })
    end

    local Main = Box(Root, "Background", 14, { Size = UDim2.fromOffset(size.X, size.Y), ClipsDescendants = true })
    local UIScaleObj = New("UIScale", { Parent = Main, Scale = total() * 0.94 })
    GStroke(Main, "AccentLight", "AccentDark", 35, 1.4, 0.35)
    Window.Root, Window.Main = Root, Main

    -- ambient glows (top-left violet, bottom-right violet)
    local glowA = New("Frame", { Parent = Main, Size = U2(1, 0, 1, 0), BackgroundColor3 = WHITE, ZIndex = 0 })
    Library:Grad(glowA, "AccentDark", "Background", 35, 0.74, 1)
    local glowB = New("Frame", { Parent = Main, Size = U2(1, 0, 1, 0), BackgroundColor3 = WHITE, ZIndex = 0 })
    Library:Grad(glowB, "Background", "AccentDark", 35, 1, 0.82)

    function Window:ApplyScale()
        UIScaleObj.Scale = total()
        local h = self.Minimized and 50 or size.Y
        Root.Size = UDim2.fromOffset(size.X * total(), h * total())
    end

    ------------------------------------------------------------------ top bar
    local Top = New("Frame", { Parent = Main, BackgroundTransparency = 1, Size = U2(1, 0, 0, 52), ZIndex = 2 })
    local topLine = New("Frame", { Parent = Top, Position = U2(0, 0, 1, -1), Size = U2(1, 0, 0, 1), BackgroundColor3 = WHITE })
    Library:Grad(topLine, "Stroke", "Stroke", 0, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.3), NumberSequenceKeypoint.new(0.85, 0.3), NumberSequenceKeypoint.new(1, 1) }))

    Lbl(Top, Window.Title, 15, "White", Enum.Font.GothamBold, { Position = U2(0, 20, 0, 9), Size = UDim2.fromOffset(200, 20), TextTruncate = Enum.TextTruncate.AtEnd })
    local subL = Lbl(Top, Window.Subtitle, 10, "AccentLight", Enum.Font.GothamMedium, { Position = U2(0, 20, 0, 29), Size = UDim2.fromOffset(200, 14), TextTruncate = Enum.TextTruncate.AtEnd, RichText = true })
    Window.SubtitleLabel = subL
    Drag(Top, Root)

    local rightHolder = New("Frame", { Parent = Top, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(226, 32) })
    List(rightHolder, 6, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    local function TopBtn(glyph, order, plain, danger)
        local sz = plain and 24 or 32
        local b = New("TextButton", { Parent = rightHolder, Size = UDim2.fromOffset(sz, sz), Text = "", LayoutOrder = order, ZIndex = 3, BackgroundTransparency = plain and 1 or 0 })
        Library:Themed(b, { BackgroundColor3 = "Element" })
        if not plain then Corner(b, 9) Stroke(b, "Stroke", 1, 0.55) end
        local ic = Icon(b, glyph, plain and 14 or 16, plain and "SubText" or "AccentLight")
        b.MouseEnter:Connect(function()
            if plain then Tween(b, { BackgroundTransparency = 1 }, 0.1) else Tween(b, { BackgroundColor3 = Library.Theme.ElementHover }, 0.12) end
        end)
        b.MouseLeave:Connect(function() if not plain then Tween(b, { BackgroundColor3 = Library.Theme.Element }, 0.12) end end)
        return b
    end
    local bSearch  = TopBtn(Library.Icons.Search, 1)
    local bSave    = TopBtn(Library.Icons.Save, 2)
    local bPlayers = TopBtn(Library.Icons.Players, 3)
    local bSettings = TopBtn(Library.Icons.Settings, 4)
    local spacer = New("Frame", { Parent = rightHolder, BackgroundTransparency = 1, Size = UDim2.fromOffset(10, 1), LayoutOrder = 5 })
    local bMin   = TopBtn(Library.Icons.Min, 6, true)
    local bClose = TopBtn(Library.Icons.Close, 7, true, true)

    local tabHolder = New("ScrollingFrame", {
        Parent = Top, BackgroundTransparency = 1, Position = U2(0, 232, 0, 8), Size = U2(1, -232 - 246, 0, 36),
        ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = U2(0, 0, 0, 0),
    })
    List(tabHolder, 4, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    local searchBar = Box(Top, "Element", 10, { Position = U2(0, 232, 0, 10), Size = U2(1, -232 - 246, 0, 32), Visible = false })
    Stroke(searchBar, "Accent", 1.2, 0.3)
    local sIc = New("Frame", { Parent = searchBar, BackgroundTransparency = 1, Position = U2(0, 10, 0.5, 0), AnchorPoint = V2(0, 0.5), Size = UDim2.fromOffset(14, 14) })
    Icon(sIc, "search", 14, "AccentLight")
    local searchBox = New("TextBox", { Parent = searchBar, BackgroundTransparency = 1, Position = U2(0, 32, 0, 0), Size = U2(1, -90, 1, 0), Font = Enum.Font.GothamMedium, TextSize = 12, Text = "", PlaceholderText = "Search every control...", TextXAlignment = Enum.TextXAlignment.Left })
    Library:Themed(searchBox, { TextColor3 = "White", PlaceholderColor3 = "SubText" })
    local countBadge = Box(searchBar, "Accent", 9, { AnchorPoint = V2(1, 0.5), Position = U2(1, -34, 0.5, 0), Size = UDim2.fromOffset(24, 18), Visible = false })
    local countLbl = Lbl(countBadge, "0", 10, "White", Enum.Font.GothamBold, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
    local searchX = New("TextButton", { Parent = searchBar, BackgroundTransparency = 1, Text = "", AnchorPoint = V2(1, 0.5), Position = U2(1, -6, 0.5, 0), Size = UDim2.fromOffset(24, 24) })
    Icon(searchX, "close", 12, "SubText")

    ------------------------------------------------------------------ content
    local Content = New("Frame", { Parent = Main, BackgroundTransparency = 1, Position = U2(0, 12, 0, 62), Size = U2(1, -24, 1, -74) })
    Window.Content = Content
    local SearchPage = Scroller(Content, { Size = U2(1, 0, 1, 0), Visible = false }, 6)
    Pad(SearchPage, 0, 0, 4, 0)

    ------------------------------------------------------------------ modals
    local ModalLayer = New("Frame", { Parent = Main, BackgroundTransparency = 1, Size = U2(1, 0, 1, 0), ZIndex = 10, Visible = false })
    Window.ModalLayer = ModalLayer
    local function refreshLayer()
        local any = false
        for _, c in ipairs(ModalLayer:GetChildren()) do if c:IsA("GuiObject") and c.Visible then any = true end end
        ModalLayer.Visible = any
    end

    function Window:Modal(mc)
        local m = {}
        local backdrop = New("TextButton", { Parent = ModalLayer, Text = "", BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Size = U2(1, 0, 1, 0), Visible = not mc.Hidden })
        local panel = Box(backdrop, "Panel", 14, { AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0), Size = UDim2.fromOffset(mc.Width or 280, mc.Height or 260), Active = true, ClipsDescendants = true })
        GStroke(panel, "AccentLight", "AccentDark", 45, 1.3, 0.4)
        local sheen = New("Frame", { Parent = panel, Size = U2(1, 0, 0, 90), BackgroundColor3 = WHITE, ZIndex = 0 })
        Library:Grad(sheen, "AccentDark", "Panel", 90, 0.6, 1)
        local ib = Box(panel, "Element", 10, { Position = U2(0, 16, 0, 14), Size = UDim2.fromOffset(36, 36) })
        Stroke(ib, "Stroke", 1, 0.4)
        Icon(ib, mc.Icon or Library.Icons.Section, 16, "AccentLight")
        Lbl(panel, mc.Title or "", 15, "White", Enum.Font.GothamBold, { Position = U2(0, 64, 0, 15), Size = U2(1, -120, 0, 19), TextTruncate = Enum.TextTruncate.AtEnd })
        Lbl(panel, mc.Sub or "", 10, "SubText", Enum.Font.Gotham, { Position = U2(0, 64, 0, 35), Size = U2(1, -120, 0, 13), TextTruncate = Enum.TextTruncate.AtEnd })
        local x = New("TextButton", { Parent = panel, Text = "", AnchorPoint = V2(1, 0), Position = U2(1, -14, 0, 16), Size = UDim2.fromOffset(30, 30) })
        Library:Themed(x, { BackgroundColor3 = "Element" })
        Corner(x, 9)
        Stroke(x, "Stroke", 1, 0.5)
        Icon(x, "close", 12, "SubText")
        local line = New("Frame", { Parent = panel, Position = U2(0, 0, 0, 62), Size = U2(1, 0, 0, 1), BackgroundColor3 = WHITE })
        Library:Grad(line, "Stroke", "Stroke", 0, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.2), NumberSequenceKeypoint.new(0.8, 0.2), NumberSequenceKeypoint.new(1, 1) }))
        local content = New("Frame", { Parent = panel, BackgroundTransparency = 1, Position = U2(0, 14, 0, 72), Size = U2(1, -28, 1, -86) })
        m.Panel, m.Content, m.Backdrop = panel, content, backdrop

        function m:Open()
            backdrop.Visible = true
            backdrop.BackgroundTransparency = 1
            Tween(backdrop, { BackgroundTransparency = 0.4 }, 0.2)
            ModalLayer.Visible = true
            if mc.OnOpen then mc.OnOpen() end
        end
        function m:Close()
            if mc.Persistent then backdrop.Visible = false else backdrop:Destroy() end
            task.defer(refreshLayer)
        end
        backdrop.MouseButton1Click:Connect(function() m:Close() end)
        x.MouseButton1Click:Connect(function() m:Close() end)
        if not mc.Hidden then
            ModalLayer.Visible = true
            Tween(backdrop, { BackgroundTransparency = 0.4 }, 0.2)
        end
        return m
    end

    ------------------------------------------------------------------ tabs
    local function paintTab(t)
        local on = (Window.Active == t)
        Tween(t.Button, { BackgroundTransparency = on and 0.05 or 1 }, 0.15)
        Tween(t.Underline, { BackgroundTransparency = on and 0 or 1 }, 0.15)
        Tween(t.Label, { TextColor3 = on and WHITE or Library.Theme.Text }, 0.15)
    end
    function Window:SelectTab(t)
        self.Active = t
        SearchPage.Visible = false
        for _, o in ipairs(self.Tabs) do
            o.Page.Visible = (o == t)
            paintTab(o)
        end
    end
    Library:OnTheme(function() for _, t in ipairs(Window.Tabs) do paintTab(t) end end)

    local function closeSearch()
        searchBox.Text = ""
        searchBar.Visible = false
        tabHolder.Visible = true
        SearchPage.Visible = false
        if Window.Active then Window.Active.Page.Visible = true end
    end

    local function newTab(name, icon)
        local t = { Name = name, Window = Window }
        local b = New("TextButton", { Parent = tabHolder, Text = "", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 32), BackgroundColor3 = WHITE, BackgroundTransparency = 1, LayoutOrder = #Window.Tabs + 1 })
        Corner(b, 10)
        Library:Grad(b, "AccentDark", "Accent", 0, 0.1, 0.5)
        Pad(b, 12, 0, 12, 0)
        local inner = New("Frame", { Parent = b, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = U2(0, 0, 1, 0) })
        List(inner, 7, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
        if icon then
            local ic = New("Frame", { Parent = inner, BackgroundTransparency = 1, Size = UDim2.fromOffset(15, 15) })
            Icon(ic, icon, 15, "AccentLight")
        end
        local l = New("TextLabel", { Parent = inner, Text = name, Font = Enum.Font.GothamBold, TextSize = 12, AutomaticSize = Enum.AutomaticSize.X, Size = U2(0, 0, 1, 0), LayoutOrder = 2 })
        local ul = New("Frame", { Parent = b, AnchorPoint = V2(0.5, 1), Position = U2(0.5, 0, 1, -2), Size = UDim2.fromOffset(20, 2), BackgroundColor3 = WHITE, BackgroundTransparency = 1 })
        Round(ul)
        Library:Grad(ul, "AccentLight", "Accent", 0, 0, 0)
        t.Button, t.Label, t.Underline = b, l, ul
        t.Page = New("Frame", { Parent = Content, BackgroundTransparency = 1, Size = U2(1, 0, 1, 0), Visible = false })
        table.insert(Window.Tabs, t)
        b.MouseButton1Click:Connect(function()
            if searchBar.Visible then closeSearch() end
            Window:SelectTab(t)
        end)
        l.TextColor3 = Library.Theme.Text
        if not Window.Active then Window.Active = t end
        paintTab(t)
        return t
    end

    function Window:AddTab(tc)
        if type(tc) == "string" then tc = { Name = tc } end
        local t = newTab(tc.Name or "Tab", tc.Icon)
        local function col(x, w, px)
            local s = Scroller(t.Page, { Position = U2(x, px, 0, 0), Size = U2(w, -5, 1, 0) }, 10)
            Pad(s, 0, 0, 4, 10)
            return s
        end
        t.Left, t.Right, t._flip = col(0, 0.5, 0), col(0.5, 0.5, 5), false

        function t:AddSection(sc)
            if type(sc) == "string" then sc = { Name = sc } end
            local side = sc.Side
            if not side then side = self._flip and "Right" or "Left" self._flip = not self._flip end
            local colFrame = side == "Right" and self.Right or self.Left
            local frame = Box(colFrame, "Panel", 12, { Size = U2(1, 0, 0, 30), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = NextOrder(colFrame) })
            Stroke(frame, "Stroke", 1, 0.35)
            Pad(frame, 10, 10, 10, 12)
            List(frame, 7)
            local head = New("Frame", { Parent = frame, BackgroundTransparency = 1, Size = U2(1, 0, 0, 32), LayoutOrder = NextOrder(frame) })
            local ib = Box(head, "AccentDark", 8, { Position = U2(0, 0, 0, 0), Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 0.55 })
            Stroke(ib, "Accent", 1, 0.55)
            Icon(ib, sc.Icon or Library.Icons.Section, 13, "AccentLight")
            Lbl(head, sc.Name or "Section", 13, "White", Enum.Font.GothamBold, { Position = U2(0, 38, 0, 0), Size = U2(1, -38, 0, 26) })
            local ln = New("Frame", { Parent = head, Position = U2(0, 0, 1, -2), Size = U2(1, 0, 0, 2), BackgroundColor3 = WHITE })
            Library:Grad(ln, "Accent", "Accent", 0, 0, 1)

            local sec = { Frame = frame }
            local ctx = { Window = Window, Tab = t, SectionName = sc.Name or "Section" }
            for _, kind in ipairs({ "Toggle", "Slider", "Dropdown", "Button", "Input", "Keybind", "Label", "Divider" }) do
                sec["Add" .. kind] = function(_, c) return Elements[kind](frame, c or {}, ctx) end
            end
            sec.AddParagraph = function(_, c) return Elements.Label(frame, { Text = (c.Title and ("<b>" .. c.Title .. "</b>\n") or "") .. (c.Content or "") }, ctx) end
            return sec
        end
        if tc.Select or #Window.Tabs == 1 then Window:SelectTab(t) end
        return t
    end

    ------------------------------------------------------------------ search
    local function flash(entry)
        local st = entry.Stroke
        if not st then return end
        Tween(st, { Transparency = 0 }, 0.1)
        st.Color = Library.Theme.AccentLight
        task.delay(1.3, function()
            if st.Parent then Tween(st, { Transparency = 0.6 }, 0.4) st.Color = Library.Theme.Stroke end
        end)
    end

    local function runSearch(q)
        q = q:lower()
        for _, c in ipairs(SearchPage:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
        if q == "" then
            SearchPage.Visible = false
            countBadge.Visible = false
            if Window.Active then Window.Active.Page.Visible = true end
            return
        end
        for _, t in ipairs(Window.Tabs) do t.Page.Visible = false end
        SearchPage.Visible = true
        local n = 0
        for _, e in ipairs(Library.Registry) do
            if e.Window == Window and e.Row.Parent and (e.Name:lower():find(q, 1, true) or e.Desc:lower():find(q, 1, true)) then
                n = n + 1
                if n <= 40 then
                    local r = New("TextButton", { Parent = SearchPage, Text = "", Size = U2(1, 0, 0, 44), LayoutOrder = n })
                    Library:Themed(r, { BackgroundColor3 = "Element" })
                    Corner(r, 9)
                    Stroke(r, "Stroke", 1, 0.55)
                    Lbl(r, e.Name, 12, "Text", Enum.Font.GothamBold, { Position = U2(0, 14, 0, 7), Size = U2(1, -50, 0, 15) })
                    Lbl(r, e.Tab.Name .. "  ›  " .. (e.Section or ""), 10, "SubText", Enum.Font.Gotham, { Position = U2(0, 14, 0, 24), Size = U2(1, -50, 0, 13) })
                    local ic = New("Frame", { Parent = r, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -14, 0.5, 0), Size = UDim2.fromOffset(14, 14) })
                    Icon(ic, "chevR", 14, "AccentLight")
                    r.MouseEnter:Connect(function() Tween(r, { BackgroundColor3 = Library.Theme.ElementHover }, 0.1) end)
                    r.MouseLeave:Connect(function() Tween(r, { BackgroundColor3 = Library.Theme.Element }, 0.1) end)
                    r.MouseButton1Click:Connect(function()
                        closeSearch()
                        Window:SelectTab(e.Tab)
                        task.wait(0.06)
                        local sf = e.Row:FindFirstAncestorWhichIsA("ScrollingFrame")
                        if sf then
                            local y = (e.Row.AbsolutePosition.Y - sf.AbsolutePosition.Y) / math.max(UIScaleObj.Scale, 0.01) + sf.CanvasPosition.Y - 8
                            sf.CanvasPosition = V2(0, math.max(0, y))
                        end
                        flash(e)
                    end)
                end
            end
        end
        countBadge.Visible = true
        countLbl.Text = tostring(n)
    end
    searchBox:GetPropertyChangedSignal("Text"):Connect(function() runSearch(searchBox.Text) end)
    searchX.MouseButton1Click:Connect(closeSearch)
    bSearch.MouseButton1Click:Connect(function()
        if searchBar.Visible then closeSearch() return end
        tabHolder.Visible = false
        searchBar.Visible = true
        searchBox:CaptureFocus()
    end)

    ------------------------------------------------------------------ dropdown modal
    function Window:_openDropdown(obj, multi)
        local m = self:Modal({ Title = obj.Name, Sub = multi and "Choose any number of options" or "Choose one option", Icon = "list", Width = 290, Height = multi and 360 or 330 })
        local content = m.Content
        local search = New("TextBox", { Parent = content, Size = U2(1, 0, 0, 32), Font = Enum.Font.GothamMedium, TextSize = 11, Text = "", PlaceholderText = "Search options...", BackgroundTransparency = 0, TextXAlignment = Enum.TextXAlignment.Left })
        Library:Themed(search, { BackgroundColor3 = "Background", TextColor3 = "White", PlaceholderColor3 = "SubText" })
        Corner(search, 9)
        Stroke(search, "Stroke", 1, 0.4)
        Pad(search, 12, 0, 12, 0)
        local footerH = multi and 40 or 0
        local list = Scroller(content, { Position = U2(0, 0, 0, 40), Size = U2(1, 0, 1, -40 - footerH) }, 4)
        local btns = {}
        local function selected(o) if multi then return has(obj.Value, o) end return obj.Value == o end
        local function paint()
            local t = Library.Theme
            for o, b in pairs(btns) do
                local on = selected(o)
                Tween(b.btn, { BackgroundTransparency = on and 0.3 or 1 }, 0.12)
                b.mark.Visible = on
                if b.box then b.box.BackgroundColor3 = on and t.Accent or t.Background end
                b.lbl.TextColor3 = on and WHITE or t.Text
            end
        end
        local function build(filter)
            for _, c in ipairs(list:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
            btns = {}
            filter = (filter or ""):lower()
            for i, o in ipairs(obj.Options) do
                if filter == "" or tostring(o):lower():find(filter, 1, true) then
                    local b = New("TextButton", { Parent = list, Text = "", Size = U2(1, 0, 0, 32), LayoutOrder = i, BackgroundColor3 = Library.Theme.AccentDark, BackgroundTransparency = 1 })
                    Corner(b, 9)
                    local xoff, bx = 14, nil
                    if multi then
                        bx = New("Frame", { Parent = b, Position = U2(0, 10, 0.5, -9), Size = UDim2.fromOffset(18, 18) })
                        Corner(bx, 5)
                        Stroke(bx, "Stroke", 1.2, 0.2)
                        xoff = 38
                    end
                    local l = Lbl(b, tostring(o), 12, "Text", Enum.Font.GothamBold, { Position = U2(0, xoff, 0, 0), Size = U2(1, -xoff - 30, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
                    local mk = New("Frame", { Parent = b, BackgroundTransparency = 1, AnchorPoint = multi and V2(0, 0.5) or V2(1, 0.5), Position = multi and U2(0, 12, 0.5, 0) or U2(1, -12, 0.5, 0), Size = UDim2.fromOffset(14, 14), ZIndex = 3 })
                    Icon(mk, "check", 14, multi and "White" or "AccentLight")
                    btns[o] = { btn = b, mark = mk, box = bx, lbl = l }
                    b.MouseButton1Click:Connect(function()
                        if multi then
                            local n = copyArr(obj.Value)
                            local at
                            for k, v in ipairs(n) do if v == o then at = k end end
                            if at then table.remove(n, at) else table.insert(n, o) end
                            obj:Set(n)
                            paint()
                        else
                            obj:Set(o)
                            m:Close()
                        end
                    end)
                end
            end
            paint()
        end
        build()
        search:GetPropertyChangedSignal("Text"):Connect(function() build(search.Text) end)

        if multi then
            local foot = New("Frame", { Parent = content, BackgroundTransparency = 1, AnchorPoint = V2(0, 1), Position = U2(0, 0, 1, 0), Size = U2(1, 0, 0, 34) })
            List(foot, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
            local function fb(txt, primary, order)
                local b = New("TextButton", { Parent = foot, Text = txt, Font = Enum.Font.GothamBold, TextSize = 11, Size = UDim2.fromOffset(70, 30), LayoutOrder = order, BackgroundColor3 = WHITE })
                Corner(b, 9)
                if primary then Library:Grad(b, "AccentDark", "Accent", 0, 0, 0) b.TextColor3 = WHITE
                else Library:Themed(b, { BackgroundColor3 = "Element", TextColor3 = "SubText" }) Stroke(b, "Stroke", 1, 0.45) end
                return b
            end
            fb("Clear", false, 1).MouseButton1Click:Connect(function() obj:Set({}) paint() end)
            fb("Done", true, 2).MouseButton1Click:Connect(function() m:Close() end)
        end
    end

    ------------------------------------------------------------------ settings modal
    local settingsModal = Window:Modal({ Title = "Settings", Sub = "Interface, themes and performance", Icon = Library.Icons.Settings, Width = 350, Height = 360, Persistent = true, Hidden = true })
    do
        local list = Scroller(settingsModal.Content, { Size = U2(1, 0, 1, 0) }, 7)
        Pad(list, 0, 0, 5, 8)
        local sctx = { Window = Window }
        Lbl(list, "General", 12, "AccentLight", Enum.Font.GothamBold, { LayoutOrder = NextOrder(list) })
        Window._autoObj = Elements.Toggle(list, {
            Name = "Auto Save changes", Description = "Store your settings as you change them", Default = Library.Settings.AutoSave,
            Callback = function(v) Library.Settings.AutoSave = v Library:_saveSettings() end,
        }, sctx)
        Window._perfObj = Elements.Toggle(list, {
            Name = "Performance mode", Description = "Fewer effects and faster animations", Default = Library.Settings.Performance,
            Callback = function(v) Library.Settings.Performance = v Library:_saveSettings() end,
        }, sctx)
        Window._autoObj.Name, Window._perfObj.Name = "Auto Save", "Performance"
        Elements.Keybind(list, {
            Name = "UI Keybind", Description = "Press a key to show or hide the window", Default = Library.Settings.Key,
            OnChanged = function(k) Library.UIKey = k Library.Settings.Key = k and k.Name or "None" Library:_saveSettings() end,
        }, sctx)
        Elements.Slider(list, {
            Name = "UI Scale", Min = 50, Max = 120, Increment = 5, Default = math.floor((Library.Settings.Scale or 1) * 100 + 0.5), Suffix = "%",
            Callback = function(v) Library.Settings.Scale = v / 100 Window:ApplyScale() Library:_saveSettings() end,
        }, sctx)
        Lbl(list, "Theme Manager", 12, "AccentLight", Enum.Font.GothamBold, { LayoutOrder = NextOrder(list) })
        local themeBtns = {}
        for _, name in ipairs(ThemeList) do
            local r = Box(list, "Element", 9, { Size = U2(1, 0, 0, 38), LayoutOrder = NextOrder(list) })
            Stroke(r, "Stroke", 1, 0.6)
            local t = Themes[name]
            local dots = New("Frame", { Parent = r, BackgroundTransparency = 1, Position = U2(0, 14, 0.5, -7), Size = UDim2.fromOffset(40, 14) })
            for i, c in ipairs({ t.AccentLight, t.Accent, t.AccentDark }) do
                local d = New("Frame", { Parent = dots, BackgroundColor3 = c, Position = UDim2.fromOffset((i - 1) * 12, 0), Size = UDim2.fromOffset(14, 14) })
                Round(d)
            end
            Lbl(r, name, 12, "Text", Enum.Font.GothamBold, { Position = U2(0, 66, 0, 0), Size = U2(1, -140, 1, 0) })
            local ab = New("TextButton", { Parent = r, Text = "Apply", Font = Enum.Font.GothamBold, TextSize = 11, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -12, 0.5, 0), Size = UDim2.fromOffset(56, 22) })
            themeBtns[name] = ab
            ab.MouseButton1Click:Connect(function()
                Library:SetTheme(name)
                Library:Notify({ Title = "Theme Manager", Content = name .. " theme applied.", Duration = 2.5 })
            end)
        end
        local function paintThemes()
            for n, b in pairs(themeBtns) do
                local on = (Library.ThemeName == n)
                b.Text = on and "Active" or "Apply"
                b.TextColor3 = on and Library.Theme.Good or Library.Theme.SubText
            end
        end
        paintThemes()
        Library:OnTheme(paintThemes)
    end
    bSettings.MouseButton1Click:Connect(function() settingsModal:Open() end)

    ------------------------------------------------------------------ Home
    local hc = cfg.Home or {}
    if cfg.Home ~= false then
        local Home = newTab("Home", Library.Icons.Home)
        Window.HomeTab = Home
        local page = Home.Page

        local left = Scroller(page, { Size = U2(0, 214, 1, 0) }, 10)
        local right = Scroller(page, { Position = U2(0, 224, 0, 0), Size = U2(1, -224, 1, 0) }, 10)
        Pad(left, 0, 0, 4, 10)
        Pad(right, 0, 0, 4, 10)

        local function Card(parent, title, iconName, order)
            local c = Box(parent, "Panel", 12, { Size = U2(1, 0, 0, 30), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = order })
            Stroke(c, "Stroke", 1, 0.35)
            Pad(c, 12, 11, 12, 12)
            List(c, 8)
            local head = New("Frame", { Parent = c, BackgroundTransparency = 1, Size = U2(1, 0, 0, 20), LayoutOrder = 0 })
            local ic = New("Frame", { Parent = head, BackgroundTransparency = 1, Size = UDim2.fromOffset(16, 16), Position = U2(0, 0, 0, 2) })
            Icon(ic, iconName, 16, "AccentLight")
            Lbl(head, title, 13, "White", Enum.Font.GothamBold, { Position = U2(0, 26, 0, 0), Size = U2(1, -26, 1, 0) })
            return c, head
        end

        -- Player Info
        local pc, pHead = Card(left, "Player Info", "user", 1)
        local eye = New("TextButton", { Parent = pHead, Text = "", BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, 0, 0.5, 0), Size = UDim2.fromOffset(22, 22) })
        local eyeIc = Icon(eye, "eyeoff", 16, "SubText")
        local prow = New("Frame", { Parent = pc, BackgroundTransparency = 1, Size = U2(1, 0, 0, 70), LayoutOrder = 1 })
        local avatar = New("ImageLabel", { Parent = prow, Size = UDim2.fromOffset(64, 64), Position = U2(0, 0, 0, 3), BackgroundTransparency = 0 })
        Library:Themed(avatar, { BackgroundColor3 = "Element" })
        Corner(avatar, 18)
        Stroke(avatar, "Accent", 2, 0.1)
        task.spawn(function()
            local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end)
            if ok then avatar.Image = img end
        end)
        local hidden = true
        local nameL = Lbl(prow, "••••••••", 13, "White", Enum.Font.GothamBold, { Position = U2(0, 76, 0, 12), Size = U2(1, -100, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
        local chk = New("Frame", { Parent = prow, BackgroundTransparency = 1, AnchorPoint = V2(1, 0), Position = U2(1, 0, 0, 14), Size = UDim2.fromOffset(16, 16) })
        Icon(chk, "check", 14, "AccentLight")
        local crown = New("Frame", { Parent = prow, BackgroundTransparency = 1, Position = U2(0, 76, 0, 38), Size = UDim2.fromOffset(14, 14) })
        Icon(crown, "crown", 14, "AccentLight")
        Lbl(prow, hc.Role or "Member", 11, "Text", Enum.Font.GothamBold, { Position = U2(0, 96, 0, 37), Size = U2(1, -110, 0, 16) })
        local welcomeName
        eye.MouseButton1Click:Connect(function()
            hidden = not hidden
            nameL.Text = hidden and "••••••••" or LocalPlayer.DisplayName
            if welcomeName then welcomeName.Text = hidden and "••••••••" or LocalPlayer.DisplayName end
            for _, c in ipairs(eye:GetChildren()) do c:Destroy() end
            Icon(eye, hidden and "eyeoff" or "eye", 16, "SubText")
        end)
        local function infoRow(label, iconName, order)
            local r = New("Frame", { Parent = pc, BackgroundTransparency = 1, Size = U2(1, 0, 0, 22), LayoutOrder = order })
            local ic = New("Frame", { Parent = r, BackgroundTransparency = 1, Position = U2(0, 0, 0.5, -7), Size = UDim2.fromOffset(14, 14) })
            Icon(ic, iconName, 14, "AccentDark")
            Lbl(r, label, 11, "SubText", Enum.Font.GothamMedium, { Position = U2(0, 26, 0, 0), Size = U2(0.5, 0, 1, 0) })
            return Lbl(r, "", 11, "White", Enum.Font.GothamBold, { Position = U2(0.5, 0, 0, 0), Size = U2(0.5, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })
        end
        local playtime = infoRow("Playtime", "clock", 2)
        local status = infoRow("Status", "shield", 3)
        status.Text = "Ready"
        Library:Themed(status, { TextColor3 = "Good" })
        playtime.Text = "0m 0s"
        local startT = os.clock()

        -- Credits
        local cc = Card(left, "Credits", "users", 2)
        for i, c in ipairs(hc.Credits or {}) do
            local r = New("TextButton", { Parent = cc, Text = "", Size = U2(1, 0, 0, 46), LayoutOrder = i })
            Library:Themed(r, { BackgroundColor3 = "Element" })
            Corner(r, 10)
            local ic = Box(r, "AccentDark", 9, { Position = U2(0, 8, 0.5, -15), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 0.4 })
            Icon(ic, c.Icon or "globe", 15, "White")
            Lbl(r, c.Name or "Link", 12, "White", Enum.Font.GothamBold, { Position = U2(0, 50, 0, 7), Size = U2(1, -56, 0, 16) })
            Lbl(r, c.Sub or "", 10, "SubText", Enum.Font.Gotham, { Position = U2(0, 50, 0, 24), Size = U2(1, -56, 0, 13), TextTruncate = Enum.TextTruncate.AtEnd })
            r.MouseEnter:Connect(function() Tween(r, { BackgroundColor3 = Library.Theme.ElementHover }, 0.1) end)
            r.MouseLeave:Connect(function() Tween(r, { BackgroundColor3 = Library.Theme.Element }, 0.1) end)
            r.MouseButton1Click:Connect(function()
                if c.Callback then task.spawn(c.Callback) end
                if c.Link then
                    local ok = setClip(c.Link)
                    Library:Notify({ Title = c.Name, Content = ok and "Link copied to clipboard." or c.Link, Duration = 3 })
                end
            end)
        end
        Lbl(cc, hc.Footer or "", 10, "SubText", Enum.Font.Gotham, { Size = U2(1, 0, 0, 14), TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 99 })

        -- Banner
        local banner = New("Frame", { Parent = right, Size = U2(1, 0, 0, 112), LayoutOrder = 1, BackgroundColor3 = WHITE, ClipsDescendants = true })
        Corner(banner, 12)
        Library:Grad(banner, "AccentDark", "Panel", 0, 0.1, 0.05)
        Stroke(banner, "Accent", 1, 0.55)
        local titleL = New("TextLabel", { Parent = banner, Position = U2(0, 18, 0, 8), Size = U2(1, -140, 0, 38), TextSize = 30, TextXAlignment = Enum.TextXAlignment.Left, RichText = true, TextColor3 = WHITE })
        pcall(function() titleL.FontFace = Font.new(FAM, Enum.FontWeight.Black, Enum.FontStyle.Italic) end)
        local function paintTitle()
            local a = Library.Theme.AccentLight
            local hex = string.format("#%02x%02x%02x", math.floor(a.R * 255), math.floor(a.G * 255), math.floor(a.B * 255))
            local w1, w2 = (hc.Title or "NEXT GENERATION"):match("^(%S+)%s*(.*)$")
            titleL.Text = '<font color="' .. hex .. '">' .. (w1 or "") .. '</font> ' .. (w2 or "")
        end
        paintTitle()
        Library:OnTheme(paintTitle)
        Lbl(banner, "Welcome back,", 17, "White", Enum.Font.GothamBold, { Position = U2(0, 18, 0, 48), Size = U2(1, -140, 0, 22) })
        welcomeName = Lbl(banner, "••••••••", 13, "AccentLight", Enum.Font.GothamBold, { Position = U2(0, 18, 0, 70), Size = U2(1, -140, 0, 17) })
        Lbl(banner, hc.Tagline or (Window.Title), 10, "SubText", Enum.Font.GothamMedium, { Position = U2(0, 18, 0, 90), Size = U2(1, -140, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd })
        local bimg = New("ImageLabel", { Parent = banner, AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(88, 88), BackgroundTransparency = 0, ScaleType = Enum.ScaleType.Crop })
        Library:Themed(bimg, { BackgroundColor3 = "Background" })
        Corner(bimg, 16)
        Stroke(bimg, "AccentLight", 1.5, 0.25)
        if hc.Banner then
            bimg.Image = type(hc.Banner) == "number" and ("rbxassetid://" .. hc.Banner) or hc.Banner
        else
            task.spawn(function()
                local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end)
                if ok then bimg.Image = img end
            end)
        end

        -- Overview + Pinned/Quick
        local midRow = New("Frame", { Parent = right, BackgroundTransparency = 1, Size = U2(1, 0, 0, 196), LayoutOrder = 2 })
        local ov = Box(midRow, "Panel", 12, { Size = U2(0.63, -5, 1, 0) })
        Stroke(ov, "Stroke", 1, 0.35)
        local ovIc = New("Frame", { Parent = ov, BackgroundTransparency = 1, Position = U2(0, 12, 0, 13), Size = UDim2.fromOffset(16, 16) })
        Icon(ovIc, "grid", 16, "AccentLight")
        Lbl(ov, "System Overview", 13, "White", Enum.Font.GothamBold, { Position = U2(0, 38, 0, 11), Size = U2(1, -50, 0, 20) })
        Lbl(ov, "Server Players", 11, "SubText", Enum.Font.GothamMedium, { Position = U2(0, 14, 0, 44), Size = U2(0.5, 0, 0, 16) })
        local playersL = Lbl(ov, "", 12, "White", Enum.Font.GothamBold, { Position = U2(0.5, 0, 0, 44), Size = U2(0.5, -14, 0, 16), TextXAlignment = Enum.TextXAlignment.Right })
        local tiles = New("Frame", { Parent = ov, BackgroundTransparency = 1, Position = U2(0, 10, 0, 70), Size = U2(1, -20, 1, -80) })
        New("UIGridLayout", { Parent = tiles, CellSize = U2(0.25, -6, 1, 0), CellPadding = U2(0, 8, 0, 0), SortOrder = Enum.SortOrder.LayoutOrder })
        local function tile(cap, iconName, order, hot)
            local t = Box(tiles, hot and "AccentDark" or "Element", 10, { LayoutOrder = order, BackgroundTransparency = hot and 0.55 or 0 })
            Stroke(t, hot and "Accent" or "Stroke", 1, hot and 0.3 or 0.6)
            local ic = New("Frame", { Parent = t, BackgroundTransparency = 1, Position = U2(0, 9, 0, 9), Size = UDim2.fromOffset(12, 12) })
            Icon(ic, iconName, 12, "SubText")
            Lbl(t, cap, 10, "SubText", Enum.Font.GothamBold, { Position = U2(0, 26, 0, 7), Size = U2(1, -30, 0, 14) })
            local v = Lbl(t, "--", 21, "White", Enum.Font.GothamBlack, { Position = U2(0, 0, 0.5, -12), Size = U2(1, 0, 0, 26), TextXAlignment = Enum.TextXAlignment.Center })
            local s = Lbl(t, "", 10, "SubText", Enum.Font.GothamBold, { Position = U2(0, 0, 1, -22), Size = U2(1, 0, 0, 14), TextXAlignment = Enum.TextXAlignment.Center })
            return v, s
        end
        local fpsV, fpsS = tile("FPS", "gauge", 1, true)
        local pingV, pingS = tile("Ping", "wifi", 2)
        local regV, regS = tile("Region", "globe", 3)
        local exeV, exeS = tile("Executor", "cpu", 4)
        for _, v in ipairs({ pingV, regV, exeV }) do Library:Themed(v, { TextColor3 = "AccentLight" }) end
        regS.Text = "your region"
        exeV.TextSize = 12
        local exeName = "Unknown"
        pcall(function() if identifyexecutor then exeName = tostring((identifyexecutor())) end end)
        exeV.Text, exeS.Text = exeName, "executor"
        task.spawn(function()
            local ok, r = pcall(function() return LocalizationService:GetCountryRegionForPlayerAsync(LocalPlayer) end)
            regV.Text = ok and r or "--"
        end)

        local function rate(v, good, mid, inverse)
            if (not inverse and v >= good) or (inverse and v <= good) then return "Good", "EXCELLENT" end
            if (not inverse and v >= mid) or (inverse and v <= mid) then return "Warn", "GOOD" end
            return "Bad", "POOR"
        end
        local frames, acc = 0, 0
        table.insert(Library._conns, RunService.RenderStepped:Connect(function(dt)
            frames = frames + 1
            acc = acc + dt
            if acc >= 0.5 then
                local fps = math.floor(frames / acc + 0.5)
                frames, acc = 0, 0
                fpsV.Text = tostring(fps)
                local c, t = rate(fps, 55, 35, false)
                fpsS.Text, fpsS.TextColor3 = t, Library.Theme[c]
                local ping = 0
                pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
                pingV.Text = ping .. " ms"
                local c2, t2 = rate(ping, 100, 180, true)
                pingS.Text, pingS.TextColor3 = t2, Library.Theme[c2]
                playersL.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
                playtime.Text = fmtTime(os.clock() - startT)
            end
        end))

        local sideCol = New("Frame", { Parent = midRow, BackgroundTransparency = 1, AnchorPoint = V2(1, 0), Position = U2(1, 0, 0, 0), Size = U2(0.37, -5, 1, 0) })
        List(sideCol, 8)
        local pin = Box(sideCol, "Panel", 12, { Size = U2(1, 0, 0, 110), LayoutOrder = 1 })
        Stroke(pin, "Stroke", 1, 0.35)
        local pinIc = New("Frame", { Parent = pin, BackgroundTransparency = 1, Position = U2(0, 12, 0, 12), Size = UDim2.fromOffset(16, 16) })
        Icon(pinIc, "pin", 16, "AccentLight")
        Lbl(pin, "Pinned", 13, "White", Enum.Font.GothamBold, { Position = U2(0, 36, 0, 10), Size = U2(1, -80, 0, 20) })
        local pinBadge = Box(pin, "AccentDark", 10, { AnchorPoint = V2(1, 0), Position = U2(1, -12, 0, 12), Size = UDim2.fromOffset(26, 18) })
        Stroke(pinBadge, "Accent", 1, 0.3)
        local pinCount = Lbl(pinBadge, "0", 10, "White", Enum.Font.GothamBold, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
        local pinHint = Lbl(pin, "Hover or tap a control and press its pin, or right-click it, to pin it here.", 10, "SubText", Enum.Font.Gotham, { Position = U2(0, 12, 0, 38), Size = U2(1, -24, 1, -44), TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Top })
        local pinList = Scroller(pin, { Position = U2(0, 8, 0, 36), Size = U2(1, -16, 1, -42) }, 4)
        local function rebuildPins()
            for _, c in ipairs(pinList:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
            pinCount.Text = tostring(#Library.Pinned)
            pinHint.Visible = #Library.Pinned == 0
            for i, o in ipairs(Library.Pinned) do
                local r = New("TextButton", { Parent = pinList, Text = "", Size = U2(1, 0, 0, 30), LayoutOrder = i })
                Library:Themed(r, { BackgroundColor3 = "Element" })
                Corner(r, 8)
                Lbl(r, o.Name, 10, "Text", Enum.Font.GothamBold, { Position = U2(0, 9, 0, 0), Size = U2(1, -60, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
                Switch(r, o, V2(1, 0.5), U2(1, -8, 0.5, 0), 34, 18)
                r.MouseButton1Click:Connect(function() o:Set(not o.Value) end)
                r.MouseButton2Click:Connect(function() Library:TogglePin(o) end)
            end
        end
        Library:OnPin(rebuildPins)
        rebuildPins()

        local quick = Box(sideCol, "Panel", 12, { Size = U2(1, 0, 0, 78), LayoutOrder = 2 })
        Stroke(quick, "Stroke", 1, 0.35)
        Pad(quick, 8, 8, 8, 8)
        List(quick, 6)
        for i, o in ipairs({ Window._autoObj, Window._perfObj }) do
            local r = Box(quick, "Element", 9, { Size = U2(1, 0, 0, 28), LayoutOrder = i })
            Lbl(r, o.Name, 11, "Text", Enum.Font.GothamBold, { Position = U2(0, 10, 0, 0), Size = U2(1, -64, 1, 0) })
            Switch(r, o, V2(1, 0.5), U2(1, -8, 0.5, 0), 38, 20)
            local h = New("TextButton", { Parent = r, BackgroundTransparency = 1, Text = "", Size = U2(1, 0, 1, 0), ZIndex = 4 })
            h.MouseButton1Click:Connect(function() o:Set(not o.Value) end)
        end

        -- Active Functions
        local af, afHead = Card(right, "Active Functions", "pulse", 3)
        local afBadge = Box(afHead, "AccentDark", 10, { Position = U2(0, 172, 0, 1), Size = UDim2.fromOffset(26, 18) })
        Stroke(afBadge, "Accent", 1, 0.3)
        local afCount = Lbl(afBadge, "0", 10, "White", Enum.Font.GothamBold, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
        local viewAll = New("TextButton", { Parent = afHead, Text = "", BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, 0, 0.5, 0), Size = UDim2.fromOffset(84, 20) })
        Lbl(viewAll, "View all", 10, "SubText", Enum.Font.GothamBold, { Size = U2(1, -20, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })
        local vic = New("Frame", { Parent = viewAll, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, 0, 0.5, 0), Size = UDim2.fromOffset(14, 14) })
        Icon(vic, "expand", 14, "AccentLight")
        local grid = New("Frame", { Parent = af, BackgroundTransparency = 1, Size = U2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1 })
        New("UIGridLayout", { Parent = grid, CellSize = U2(0.3333, -6, 0, 30), CellPadding = U2(0, 8, 0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
        local function activeList()
            local a = {}
            for _, o in ipairs(Library.Toggles) do if o.Value then table.insert(a, o) end end
            return a
        end
        local function rebuildActive()
            for _, c in ipairs(grid:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
            local a = activeList()
            afCount.Text = tostring(#a)
            for i = 1, math.min(#a, 6) do
                local c = Box(grid, "Element", 8, { LayoutOrder = i })
                Lbl(c, a[i].Name, 10, "Text", Enum.Font.GothamBold, { Size = U2(1, -16, 1, 0), Position = U2(0, 10, 0, 0), TextTruncate = Enum.TextTruncate.AtEnd })
            end
            if #a > 6 then
                local c = Box(grid, "Element", 8, { LayoutOrder = 7 })
                Lbl(c, "+" .. (#a - 6) .. " more", 10, "AccentLight", Enum.Font.GothamBold, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
            end
            if #a == 0 then
                local c = Box(grid, "Element", 8, { LayoutOrder = 1 })
                Lbl(c, "Nothing enabled", 10, "SubText", Enum.Font.Gotham, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
            end
        end
        Library:OnChange(rebuildActive)
        rebuildActive()
        viewAll.MouseButton1Click:Connect(function()
            local m = Window:Modal({ Title = "Active Functions", Sub = "Everything currently enabled", Icon = "pulse", Width = 310, Height = 330 })
            local l = Scroller(m.Content, { Size = U2(1, 0, 1, 0) }, 5)
            local a = activeList()
            if #a == 0 then Lbl(l, "Nothing is enabled yet.", 11, "SubText", Enum.Font.Gotham, { TextXAlignment = Enum.TextXAlignment.Center, Size = U2(1, 0, 0, 24) }) end
            for i, o in ipairs(a) do
                local r = Box(l, "Element", 9, { Size = U2(1, 0, 0, 34), LayoutOrder = i })
                Lbl(r, o.Name, 11, "Text", Enum.Font.GothamBold, { Position = U2(0, 12, 0, 0), Size = U2(1, -70, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
                Switch(r, o, V2(1, 0.5), U2(1, -10, 0.5, 0), 38, 20)
            end
        end)
    end

    ------------------------------------------------------------------ Save manager
    local saveModal
    saveModal = Window:Modal({
        Title = "Save Manager", Sub = "Keep and restore your configurations", Icon = Library.Icons.Save,
        Width = 420, Height = 370, Persistent = true, Hidden = true,
        OnOpen = function() if saveModal and saveModal.Refresh then saveModal.Refresh() end end,
    })
    do
        local c = saveModal.Content
        Lbl(c, "Snapshots of every setting. Name one, load it any time, or share it as a code.", 10, "SubText", Enum.Font.Gotham, { Size = U2(1, 0, 0, 14) })
        local function fbox(placeholder, y, w)
            local b = New("TextBox", { Parent = c, Position = U2(0, 0, 0, y), Size = U2(1, -w - 8, 0, 32), Font = Enum.Font.GothamMedium, TextSize = 11, Text = "", PlaceholderText = placeholder, BackgroundTransparency = 0, ClipsDescendants = true, TextXAlignment = Enum.TextXAlignment.Left })
            Library:Themed(b, { BackgroundColor3 = "Element", TextColor3 = "White", PlaceholderColor3 = "SubText" })
            Corner(b, 9)
            Stroke(b, "Stroke", 1, 0.45)
            Pad(b, 12, 0, 12, 0)
            return b
        end
        local function fbtn(text, y, w)
            local b = New("TextButton", { Parent = c, Text = text, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = WHITE, AnchorPoint = V2(1, 0), Position = U2(1, 0, 0, y), Size = UDim2.fromOffset(w, 32), BackgroundColor3 = WHITE })
            Corner(b, 9)
            Library:Grad(b, "AccentDark", "Accent", 0, 0, 0)
            return b
        end
        local nameBox = fbox("Save name (optional)", 22, 100)
        local createBtn = fbtn("Create Save", 22, 100)
        local codeBox = fbox("Paste a config code to import", 60, 100)
        local importBtn = fbtn("Import", 60, 100)
        Lbl(c, "Saved configurations", 12, "White", Enum.Font.GothamBold, { Position = U2(0, 0, 0, 104), Size = U2(1, -40, 0, 16) })
        local badge = Box(c, "AccentDark", 10, { AnchorPoint = V2(1, 0), Position = U2(1, 0, 0, 103), Size = UDim2.fromOffset(26, 18) })
        Stroke(badge, "Accent", 1, 0.3)
        local badgeL = Lbl(badge, "0", 10, "White", Enum.Font.GothamBold, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
        local list = Scroller(c, { Position = U2(0, 0, 0, 128), Size = U2(1, 0, 1, -128) }, 6)

        function saveModal.Refresh()
            for _, ch in ipairs(list:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
            local cfgs = Library:ListConfigs()
            badgeL.Text = tostring(#cfgs)
            for i, m in ipairs(cfgs) do
                local r = Box(list, "Element", 10, { Size = U2(1, 0, 0, 50), LayoutOrder = i })
                Stroke(r, "Stroke", 1, 0.55)
                Lbl(r, (m.name == "auto") and "[Auto] AUTO" or m.name, 12, "White", Enum.Font.GothamBold, { Position = U2(0, 12, 0, 8), Size = U2(0.38, 0, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })
                Lbl(r, (m.time > 0 and os.date("%Y-%m-%d %H:%M", m.time) or "--") .. " · " .. m.count .. " settings", 9, "SubText", Enum.Font.Gotham, { Position = U2(0, 12, 0, 27), Size = U2(0.42, 0, 0, 13), TextTruncate = Enum.TextTruncate.AtEnd })
                local holder = New("Frame", { Parent = r, BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -8, 0.5, 0), Size = UDim2.fromOffset(210, 26) })
                List(holder, 5, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
                local function ab(txt, key, order, fn)
                    local b = New("TextButton", { Parent = holder, Text = txt, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = WHITE, Size = UDim2.fromOffset(48, 26), LayoutOrder = order })
                    Library:Themed(b, { BackgroundColor3 = key })
                    Corner(b, 7)
                    b.MouseButton1Click:Connect(fn)
                end
                ab("Load", "Accent", 1, function()
                    if Library:LoadConfig(m.name) then Library:Notify({ Title = "Save Manager", Content = "Loaded " .. m.name, Type = "success", Duration = 2.5 }) end
                end)
                ab("Update", "AccentDark", 2, function()
                    Library:SaveConfig(m.name)
                    Library:Notify({ Title = "Save Manager", Content = "Updated " .. m.name, Type = "success", Duration = 2.5 })
                    saveModal.Refresh()
                end)
                ab("Copy", "AccentDark", 3, function()
                    local code = Library:GetConfigCode(m.name)
                    local ok = code and setClip(code)
                    Library:Notify({ Title = "Save Manager", Content = ok and "Config code copied." or "Clipboard unavailable.", Duration = 2.5 })
                end)
                ab("Delete", "Bad", 4, function() Library:DeleteConfig(m.name) saveModal.Refresh() end)
            end
        end
        createBtn.MouseButton1Click:Connect(function()
            local n = nameBox.Text:gsub("[^%w%s%-_]", ""):gsub("^%s+", ""):gsub("%s+$", "")
            if n == "" then n = "Config " .. os.date("%H%M%S") end
            Library:SaveConfig(n)
            nameBox.Text = ""
            Library:Notify({ Title = "Save Manager", Content = "Created " .. n, Type = "success", Duration = 2.5 })
            saveModal.Refresh()
        end)
        importBtn.MouseButton1Click:Connect(function()
            local ok = Library:ImportCode(codeBox.Text)
            codeBox.Text = ""
            Library:Notify({ Title = "Save Manager", Content = ok and "Config imported." or "Invalid config code.", Type = ok and "success" or "error", Duration = 2.5 })
        end)
    end
    bSave.MouseButton1Click:Connect(function() saveModal:Open() end)

    ------------------------------------------------------------------ Players
    local playersModal
    playersModal = Window:Modal({
        Title = "Server Players", Sub = "Everyone in this server", Icon = Library.Icons.Players,
        Width = 310, Height = 340, Persistent = true, Hidden = true,
        OnOpen = function()
            local l = playersModal.List
            for _, ch in ipairs(l:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
            for i, p in ipairs(Players:GetPlayers()) do
                local r = Box(l, "Element", 9, { Size = U2(1, 0, 0, 42), LayoutOrder = i })
                Lbl(r, p.DisplayName .. (p == LocalPlayer and "  (you)" or ""), 12, "White", Enum.Font.GothamBold, { Position = U2(0, 12, 0, 6), Size = U2(1, -24, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })
                Lbl(r, "@" .. p.Name, 10, "SubText", Enum.Font.Gotham, { Position = U2(0, 12, 0, 23), Size = U2(1, -24, 0, 13) })
            end
        end,
    })
    playersModal.List = Scroller(playersModal.Content, { Size = U2(1, 0, 1, 0) }, 5)
    bPlayers.MouseButton1Click:Connect(function() playersModal:Open() end)

    ------------------------------------------------------------------ minimize / close / visibility
    function Window:SetMinimized(b)
        self.Minimized = b
        local h = b and 52 or size.Y
        Tween(Main, { Size = UDim2.fromOffset(size.X, h) }, 0.22)
        Tween(Root, { Size = UDim2.fromOffset(size.X * total(), h * total()) }, 0.22)
        Content.Visible = not b
        if b then ModalLayer.Visible = false else refreshLayer() end
    end
    bMin.MouseButton1Click:Connect(function() Window:SetMinimized(not Window.Minimized) end)

    function Window:SetVisible(v)
        self.Visible = v
        Root.Visible = v
        if v and not Library.Settings.Performance then
            UIScaleObj.Scale = total() * 0.94
            Tween(UIScaleObj, { Scale = total() }, 0.25, Enum.EasingStyle.Back)
        end
    end
    function Window:Toggle() self:SetVisible(not self.Visible) end

    bClose.MouseButton1Click:Connect(function()
        local m = Window:Modal({ Title = "Close " .. Window.Title .. "?", Sub = "This removes the interface", Icon = Library.Icons.Close, Width = 290, Height = 170 })
        Lbl(m.Content, "You will need to execute the script again to bring it back.", 11, "SubText", Enum.Font.Gotham, { Size = U2(1, 0, 0, 32), TextWrapped = true })
        local row = New("Frame", { Parent = m.Content, BackgroundTransparency = 1, AnchorPoint = V2(0, 1), Position = U2(0, 0, 1, 0), Size = U2(1, 0, 0, 34) })
        List(row, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
        local function b(txt, key, order, fn)
            local x = New("TextButton", { Parent = row, Text = txt, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = WHITE, Size = UDim2.fromOffset(84, 30), LayoutOrder = order })
            Library:Themed(x, { BackgroundColor3 = key })
            Corner(x, 9)
            x.MouseButton1Click:Connect(fn)
        end
        b("Cancel", "Element", 1, function() m:Close() end)
        b("Close", "Bad", 2, function() Library:Unload() end)
    end)

    -- floating open button (mobile friendly)
    if cfg.ToggleButton ~= false then
        local fb = New("TextButton", { Parent = Gui, Text = "", AnchorPoint = V2(0.5, 0.5), Position = U2(0, 36, 0.5, 0), Size = UDim2.fromOffset(48, 48), ZIndex = 20, BackgroundColor3 = WHITE })
        Round(fb)
        Library:Grad(fb, "Accent", "AccentDark", 45, 0, 0)
        GStroke(fb, "AccentLight", "AccentDark", 45, 2, 0.1)
        if cfg.Logo then
            local im = New("ImageLabel", { Parent = fb, Image = type(cfg.Logo) == "number" and ("rbxassetid://" .. cfg.Logo) or cfg.Logo, Size = U2(1, -8, 1, -8), Position = U2(0, 4, 0, 4) })
            Round(im)
        else
            Lbl(fb, Window.Title:sub(1, 1):upper(), 20, "White", Enum.Font.GothamBlack, { Size = U2(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
        end
        Drag(fb, fb, function() Window:Toggle() end)
    end

    Library.UIKey = safeKey(cfg.Keybind) or safeKey(Library.Settings.Key) or Enum.KeyCode.RightControl
    table.insert(self._conns, UIS.InputBegan:Connect(function(i, gp)
        if gp or not Library.UIKey then return end
        if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode == Library.UIKey then Window:Toggle() end
    end))

    Window.Notify = function(_, c) Library:Notify(c) end
    if Window.HomeTab then Window:SelectTab(Window.HomeTab) end
    Window:ApplyScale()
    if not Library.Settings.Performance then
        UIScaleObj.Scale = total() * 0.94
        Tween(UIScaleObj, { Scale = total() }, 0.35, Enum.EasingStyle.Back)
    end
    return Window
end

function Library:Unload()
    for _, c in ipairs(self._conns) do pcall(function() c:Disconnect() end) end
    for _, w in ipairs(self.Windows) do pcall(function() w.Gui:Destroy() end) end
    if self._notifGui then pcall(function() self._notifGui:Destroy() end) end
    self._conns, self.Windows, self.Registry, self.Toggles, self.Pinned, self._themed = {}, {}, {}, {}, {}, {}
end

return Library
