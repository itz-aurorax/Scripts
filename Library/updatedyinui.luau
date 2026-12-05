--[[
    YIN HUB UI  (file: NightUI.lua)  -  black, mobile friendly Roblox UI library  v2.0

    * Black / monochrome theme, yin-yang default logo (or pass your own Logo asset)
    * Gate intro with logo + brand name, animated page transitions, sliding nav pill,
      staggered card entrances, hover / press effects, animated toggles, toasts
    * Vector icons drawn with frames (no emoji, no font glyphs, no asset ids needed)

    Built-in icon names (use in Icon = "..."):
      sword swords sliders flag bars globe crown eye fish user pin server pulse gear
      home grid info chat search close back right down dot bolt check
    Tabs auto-pick an icon from their name (Farm, Config, Quests, Stats, Sea, ...).
    You can also pass Icon = "rbxassetid://123" for your own image icons.

    Usage:
        local UI  = loadstring(game:HttpGet("<raw url>"))()
        local Win = UI:CreateWindow({ Title = "YIN HUB", Subtitle = "Blox Fruits" })
        local Farm = Win:CreateTab({ Name = "Farm", Desc = "Level, material, mastery" })
        Farm:Toggle({ Name = "Auto Farm", Flag = "AutoFarm", Callback = function(v) end })
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local Lib = { Flags = {}, Version = "2.0.0", _windows = {} }

------------------------------------------------------------------ theme (black)
local Theme = {
    Bg = Color3.fromRGB(7, 7, 8),
    Panel = Color3.fromRGB(18, 18, 20),
    Dark = Color3.fromRGB(14, 14, 16),
    CardA = Color3.fromRGB(38, 38, 43),
    CardB = Color3.fromRGB(13, 13, 15),
    Accent = Color3.fromRGB(255, 255, 255),
    OnAccent = Color3.fromRGB(8, 8, 9),
    Stroke = Color3.fromRGB(62, 62, 69),
    StrokeHi = Color3.fromRGB(175, 175, 184),
    Text = Color3.fromRGB(255, 255, 255),
    Sub = Color3.fromRGB(142, 142, 151),
    Off = Color3.fromRGB(46, 46, 51),
    Item = Color3.fromRGB(32, 32, 36),
}

local FONT_PATH = "rbxasset://fonts/families/Montserrat.json"
local F = {
    Reg = Font.new(FONT_PATH, Enum.FontWeight.Regular),
    Med = Font.new(FONT_PATH, Enum.FontWeight.Medium),
    Bold = Font.new(FONT_PATH, Enum.FontWeight.Bold),
    Black = Font.new(FONT_PATH, Enum.FontWeight.ExtraBold),
}

local CSK, NSK = ColorSequenceKeypoint.new, NumberSequenceKeypoint.new
local Back, Quint, Quad, Sine, Linear = Enum.EasingStyle.Back, Enum.EasingStyle.Quint, Enum.EasingStyle.Quad, Enum.EasingStyle.Sine, Enum.EasingStyle.Linear

------------------------------------------------------------------ helpers
local function new(class, props, kids)
    local o = Instance.new(class)
    if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
    local parent
    for k, v in pairs(props or {}) do
        if k == "Parent" then parent = v else o[k] = v end
    end
    for _, c in ipairs(kids or {}) do c.Parent = o end
    if parent then o.Parent = parent end
    return o
end

local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function stroke(c, t, tr)
    return new("UIStroke", { Color = c, Thickness = t or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
local function padding(l, t, r, b)
    return new("UIPadding", { PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r), PaddingBottom = UDim.new(0, b) })
end
local function tween(o, props, t, style, dir)
    local tw = TweenService:Create(o, TweenInfo.new(t or 0.18, style or Quad, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function text(parent, str, size, color, font, extra)
    local t = new("TextLabel", {
        BackgroundTransparency = 1, Text = str or "", TextSize = size, TextColor3 = color or Theme.Text,
        FontFace = font or F.Reg, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center, Size = UDim2.new(1, 0, 0, size + 4), RichText = true,
    })
    for k, v in pairs(extra or {}) do t[k] = v end
    t.Parent = parent
    return t
end

-- gradient card skin
local function skin(f, r)
    f.BackgroundColor3 = Color3.new(1, 1, 1)
    f.BackgroundTransparency = 0
    new("UIGradient", { Color = ColorSequence.new(Theme.CardA, Theme.CardB), Rotation = 20, Parent = f })
    corner(r or 12).Parent = f
    stroke(Theme.Stroke, 1, 0.35).Parent = f
    return f
end

local function fire(cb, ...)
    if not cb then return end
    local args = table.pack(...)
    task.spawn(function()
        local ok, err = pcall(cb, table.unpack(args, 1, args.n))
        if not ok then warn("[YinHub UI] callback error: " .. tostring(err)) end
    end)
end

local function getParent()
    local ok, ui = pcall(function() return gethui and gethui() end)
    if ok and ui then return ui end
    ok, ui = pcall(function() return game:GetService("CoreGui") end)
    if ok and ui then
        local probe = Instance.new("Folder")
        local writable = pcall(function() probe.Parent = ui end)
        probe:Destroy()
        if writable then return ui end
    end
    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function isPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

------------------------------------------------------------------ vector icons (24x24 grid)
local Icons = {
    sword = function(L, C, R)
        L(19, 5, 9, 15); L(6, 12, 12, 18); L(8, 16, 4.5, 19.5); C(4.5, 19.5, 1.1, "fill")
    end,
    swords = function(L, C, R)
        L(19, 5, 9, 15); L(6, 12, 12, 18); L(8, 16, 4.5, 19.5)
        L(5, 5, 15, 15); L(18, 12, 12, 18); L(16, 16, 19.5, 19.5)
    end,
    sliders = function(L, C, R)
        L(4, 6, 20, 6); L(4, 12, 20, 12); L(4, 18, 20, 18)
        C(8, 6, 2.3, "knob"); C(16, 12, 2.3, "knob"); C(10, 18, 2.3, "knob")
    end,
    flag = function(L, C, R) L(6, 3, 6, 21); R(6, 4, 12, 9, 2) end,
    bars = function(L, C, R)
        R(4, 12, 4, 8, 1.2, true); R(10, 5, 4, 15, 1.2, true); R(16, 9, 4, 11, 1.2, true)
    end,
    globe = function(L, C, R) C(12, 12, 8.5); R(8, 3.5, 8, 17, 4); L(3.5, 12, 20.5, 12) end,
    crown = function(L, C, R)
        L(4, 18, 20, 18); L(4, 18, 4, 8); L(4, 8, 9, 12.5); L(9, 12.5, 12, 6)
        L(12, 6, 15, 12.5); L(15, 12.5, 20, 8); L(20, 8, 20, 18)
    end,
    eye = function(L, C, R) R(2.5, 7, 19, 10, 5); C(12, 12, 2.6, "fill") end,
    fish = function(L, C, R)
        R(3, 8, 13, 8, 4); L(16, 12, 21, 8); L(16, 12, 21, 16); L(21, 8, 21, 16); C(7, 11, 0.9, "fill")
    end,
    user = function(L, C, R) C(12, 8, 3.8); R(5, 14.5, 14, 12, 7) end,
    pin = function(L, C, R) C(12, 10, 6); C(12, 10, 2, "fill"); L(8, 14.5, 12, 21); L(16, 14.5, 12, 21) end,
    server = function(L, C, R)
        R(4, 4, 16, 7, 3); R(4, 13, 16, 7, 3); C(8, 7.5, 1, "fill"); C(8, 16.5, 1, "fill")
    end,
    pulse = function(L, C, R)
        L(3, 12, 8, 12); L(8, 12, 10.5, 5.5); L(10.5, 5.5, 14, 18.5); L(14, 18.5, 16, 12); L(16, 12, 21, 12)
    end,
    gear = function(L, C, R)
        C(12, 12, 6.5); C(12, 12, 2.5)
        for k = 0, 7 do
            local a = math.rad(k * 45)
            local c, s = math.cos(a), math.sin(a)
            L(12 + 8.2 * c, 12 + 8.2 * s, 12 + 10.4 * c, 12 + 10.4 * s)
        end
    end,
    home = function(L, C, R)
        L(3.5, 11.5, 12, 4.5); L(12, 4.5, 20.5, 11.5); R(6, 11, 12, 9, 2); R(10.3, 14.5, 3.4, 5.5, 1)
    end,
    grid = function(L, C, R)
        R(4, 4, 6.5, 6.5, 2); R(13.5, 4, 6.5, 6.5, 2); R(4, 13.5, 6.5, 6.5, 2); R(13.5, 13.5, 6.5, 6.5, 2)
    end,
    info = function(L, C, R) C(12, 12, 8.5); C(12, 8, 1, "fill"); L(12, 11.5, 12, 16.5) end,
    chat = function(L, C, R) R(3.5, 5, 17, 11.5, 4); L(8.5, 16.5, 7.5, 20.5); L(7.5, 20.5, 12.5, 16.5) end,
    search = function(L, C, R) C(10.5, 10.5, 5.5); L(14.5, 14.5, 20, 20) end,
    close = function(L, C, R) L(6, 6, 18, 18); L(18, 6, 6, 18) end,
    back = function(L, C, R) L(15, 5, 8, 12); L(8, 12, 15, 19) end,
    right = function(L, C, R) L(9, 5, 16, 12); L(16, 12, 9, 19) end,
    down = function(L, C, R) L(5, 9, 12, 16); L(12, 16, 19, 9) end,
    dot = function(L, C, R) C(12, 12, 3, "fill") end,
    bolt = function(L, C, R)
        L(13, 3, 6, 13); L(6, 13, 11, 13); L(11, 13, 10, 21); L(10, 21, 18, 10); L(18, 10, 13, 10); L(13, 10, 13, 3)
    end,
    check = function(L, C, R) L(5, 12.5, 10, 17.5); L(10, 17.5, 19, 7) end,
}
Lib.Icons = Icons

local ICON_ALIAS = {
    farm = "sword", config = "sliders", quests = "flag", stats = "bars", sea = "globe", prehistoric = "crown",
    event = "eye", fishing = "fish", player = "user", ["player & pvp"] = "user", pvp = "swords", travel = "pin",
    teleport = "pin", ["hop server"] = "server", status = "pulse", settings = "gear", home = "home",
    page = "grid", about = "info", discord = "chat", webhook = "chat", website = "globe", subscription = "crown",
    raid = "swords", combat = "swords", fruits = "bolt", fruit = "bolt", visuals = "eye", misc = "grid",
}

local function drawIcon(parent, name, px, color)
    color = color or Theme.Accent
    local holder = new("Frame", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(px, px), ClipsDescendants = true, Parent = parent,
    })
    local u = px / 24
    local th = math.max(1.4, 1.9 * u)
    local function L(x1, y1, x2, y2)
        local dx, dy = (x2 - x1) * u, (y2 - y1) * u
        local len = math.sqrt(dx * dx + dy * dy)
        new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset((x1 + x2) / 2 * u, (y1 + y2) / 2 * u),
            Size = UDim2.fromOffset(len + th * 0.6, th), Rotation = math.deg(math.atan2(dy, dx)),
            BackgroundColor3 = color, Parent = holder,
        }, { corner(th / 2) })
    end
    local function C(cx, cy, r, mode)
        local d = r * 2 * u
        local f = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(cx * u, cy * u), Size = UDim2.fromOffset(d, d),
            BackgroundColor3 = (mode == "knob") and Theme.Dark or color, BackgroundTransparency = (mode == nil) and 1 or 0,
            Parent = holder,
        }, { corner(999) })
        if mode ~= "fill" then stroke(color, th).Parent = f end
    end
    local function R(x, y, w, h, rad, filled)
        local f = new("Frame", {
            Position = UDim2.fromOffset(x * u, y * u), Size = UDim2.fromOffset(w * u, h * u),
            BackgroundColor3 = color, BackgroundTransparency = filled and 0 or 1, Parent = holder,
        }, { corner((rad or 0) * u) })
        if not filled then stroke(color, th).Parent = f end
    end
    local fn = Icons[name]
    if fn then fn(L, C, R) end
    return holder
end

-- icon inside a rounded box (cards)
local function iconBox(parent, icon, size, pos, anchor)
    icon = icon or "dot"
    if type(icon) == "number" then icon = "rbxassetid://" .. icon end
    local b = new("Frame", {
        Size = UDim2.fromOffset(size, size), Position = pos, AnchorPoint = anchor or Vector2.new(0, 0),
        BackgroundColor3 = Color3.fromRGB(26, 26, 30), Parent = parent,
    }, { corner(10), stroke(Theme.Stroke, 1, 0.3) })
    if icon:find("rbxassetid") or icon:find("rbxasset://") then
        new("ImageLabel", { BackgroundTransparency = 1, Image = icon, Size = UDim2.new(1, -12, 1, -12), Position = UDim2.fromOffset(6, 6), ImageColor3 = Theme.Accent, Parent = b })
    elseif Icons[icon] then
        drawIcon(b, icon, math.floor(size * 0.52))
    else
        text(b, icon, math.floor(size * 0.5), Theme.Accent, F.Bold, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
    end
    return b
end

-- default brand logo: yin-yang (CanvasGroup so rounded clipping works), or your own image
local function makeLogo(parent, px, logo)
    if logo and logo ~= "" then
        return new("ImageLabel", {
            BackgroundTransparency = 1, Image = tostring(logo), Size = UDim2.fromOffset(px, px),
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent,
        })
    end
    local WHITE, BLACK = Color3.fromRGB(240, 240, 243), Color3.fromRGB(10, 10, 12)
    local g = new("CanvasGroup", {
        BackgroundColor3 = WHITE, Size = UDim2.fromOffset(px, px), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), Parent = parent,
    }, { corner(999) })
    local c5 = Vector2.new(0.5, 0.5)
    new("Frame", { BackgroundColor3 = BLACK, Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromScale(0.5, 1), Parent = g })
    new("Frame", { BackgroundColor3 = WHITE, AnchorPoint = c5, Position = UDim2.fromScale(0.5, 0.25), Size = UDim2.fromScale(0.5, 0.5), Parent = g }, { corner(999) })
    new("Frame", { BackgroundColor3 = BLACK, AnchorPoint = c5, Position = UDim2.fromScale(0.5, 0.75), Size = UDim2.fromScale(0.5, 0.5), Parent = g }, { corner(999) })
    new("Frame", { BackgroundColor3 = BLACK, AnchorPoint = c5, Position = UDim2.fromScale(0.5, 0.25), Size = UDim2.fromScale(0.14, 0.14), Parent = g }, { corner(999) })
    new("Frame", { BackgroundColor3 = WHITE, AnchorPoint = c5, Position = UDim2.fromScale(0.5, 0.75), Size = UDim2.fromScale(0.14, 0.14), Parent = g }, { corner(999) })
    return g
end

local function setLogoTransparency(logo, a)
    if logo:IsA("CanvasGroup") then logo.GroupTransparency = a else logo.ImageTransparency = a end
end

-- hover + press feedback for a clickable overlay button on a card
local function attach(btn, card)
    local s = card:FindFirstChild("S")
    local st = card:FindFirstChildOfClass("UIStroke")
    btn.MouseEnter:Connect(function()
        if st then tween(st, { Transparency = 0, Color = Theme.StrokeHi }, 0.15) end
    end)
    btn.MouseLeave:Connect(function()
        if st then tween(st, { Transparency = 0.35, Color = Theme.Stroke }, 0.2) end
        if s then tween(s, { Scale = 1 }, 0.15) end
    end)
    btn.MouseButton1Down:Connect(function() if s then tween(s, { Scale = 0.97 }, 0.08) end end)
    btn.MouseButton1Up:Connect(function() if s then tween(s, { Scale = 1 }, 0.3, Back) end end)
end

-- staggered entrance for a list of CanvasGroup cards that own a UIScale named "S"
local function stagger(list, step)
    for i, c in ipairs(list) do
        if c.Parent and c.Visible then
            local s = c:FindFirstChild("S")
            c.GroupTransparency = 1
            if s then s.Scale = 0.92 end
            task.delay((i - 1) * (step or 0.03), function()
                if not c.Parent then return end
                tween(c, { GroupTransparency = 0 }, 0.28)
                if s then tween(s, { Scale = 1 }, 0.4, Back) end
            end)
        end
    end
end

------------------------------------------------------------------ window
function Lib:CreateWindow(cfg)
    cfg = cfg or {}
    if cfg.Accent then Theme.Accent = cfg.Accent end
    if cfg.OnAccent then Theme.OnAccent = cfg.OnAccent end
    local home = cfg.Home or {}
    local title = cfg.Title or "YIN HUB"
    local logoAsset = cfg.Logo

    local Window = { Tabs = {}, Pages = {}, _conns = {}, _tweens = {}, _onShow = {}, _cards = {}, _quick = {}, _aboutRows = {}, Current = "Home" }
    table.insert(Lib._windows, Window)

    local function bind(signal, fn)
        local c = signal:Connect(fn)
        table.insert(Window._conns, c)
        return c
    end
    local function loop(inst, props, info)
        local tw = TweenService:Create(inst, info, props)
        tw:Play()
        table.insert(Window._tweens, tw)
        return tw
    end

    local parentGui = getParent()
    local old = parentGui:FindFirstChild("YinUI_" .. title)
    if old then old:Destroy() end

    local gui = new("ScreenGui", {
        Name = "YinUI_" .. title, ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
    })
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    gui.Parent = parentGui
    Window.Gui = gui

    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(900, 450)
    local W = math.min(cfg.Width or 680, vp.X * 0.86)
    local H = math.min(cfg.Height or 372, vp.Y * 0.86)
    local cols = (W < 540) and 2 or 3

    ---------------------------------------------------------- main frame
    local main = new("CanvasGroup", {
        Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H),
        BackgroundColor3 = Color3.new(1, 1, 1), GroupTransparency = 1, Visible = false, Parent = gui,
    })
    new("UIGradient", { Color = ColorSequence.new(Color3.fromRGB(23, 23, 26), Color3.fromRGB(6, 6, 7)), Rotation = 90, Parent = main })
    corner(18).Parent = main
    local scale = new("UIScale", { Scale = 1, Parent = main })

    -- soft sheen + giant faint rotating brand mark behind everything
    for i, tr in ipairs({ 0.972, 0.955 }) do
        local d = 560 - i * 150
        new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.78, 0.6), Size = UDim2.fromOffset(d, d),
            BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = tr, Parent = main,
        }, { corner(999) })
    end
    local wm = makeLogo(main, 270, logoAsset)
    wm.Position = UDim2.fromScale(0.8, 0.62)
    setLogoTransparency(wm, 0.94)
    loop(wm, { Rotation = 360 }, TweenInfo.new(70, Linear, Enum.EasingDirection.Out, -1))

    ---------------------------------------------------------- header
    local header = new("Frame", { Name = "Header", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 60), Parent = main })

    local logoHolder = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(18, 13), Parent = header })
    local headLogo = makeLogo(logoHolder, 32, logoAsset)
    loop(headLogo, { Rotation = 360 }, TweenInfo.new(14, Linear, Enum.EasingDirection.Out, -1))
    text(header, title, 14, Theme.Text, F.Black, { Position = UDim2.fromOffset(62, 12), Size = UDim2.fromOffset(220, 18) })
    text(header, string.upper(cfg.Subtitle or ""), 8, Theme.Sub, F.Bold, { Position = UDim2.fromOffset(62, 31), Size = UDim2.fromOffset(220, 12) })

    -- close button
    local closeBtn = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(32, 32),
        BackgroundColor3 = Theme.Panel, Parent = header,
    }, { corner(999), stroke(Theme.Stroke, 1, 0.4) })
    local closeIcon = drawIcon(closeBtn, "close", 14, Theme.Text)
    local closeHit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), Parent = closeBtn })
    closeHit.MouseEnter:Connect(function() tween(closeBtn, { BackgroundColor3 = Theme.Item }, 0.15); tween(closeIcon, { Rotation = 90 }, 0.25, Back) end)
    closeHit.MouseLeave:Connect(function() tween(closeBtn, { BackgroundColor3 = Theme.Panel }, 0.15); tween(closeIcon, { Rotation = 0 }, 0.25, Back) end)

    -- nav pill with a sliding indicator
    local navNames = { "Home", "Page", "About" }
    local navIndex = { Home = 1, Page = 2, About = 3 }
    local pill = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -58, 0.5, 0),
        Size = UDim2.fromOffset(#navNames * 70 + 8, 34), BackgroundColor3 = Theme.Panel, Parent = header,
    }, { corner(999), stroke(Theme.Stroke, 1, 0.45) })
    local indicator = new("Frame", {
        BackgroundColor3 = Theme.Accent, Size = UDim2.fromOffset(66, 26), Position = UDim2.fromOffset(4, 4), Parent = pill,
    }, { corner(999) })
    local navButtons = {}
    for i, n in ipairs(navNames) do
        navButtons[n] = new("TextButton", {
            Position = UDim2.fromOffset(4 + (i - 1) * 70, 4), Size = UDim2.fromOffset(66, 26), BackgroundTransparency = 1,
            Text = n, TextSize = 10, TextColor3 = Theme.Sub, FontFace = F.Bold, AutoButtonColor = false, Parent = pill,
        })
    end

    local pagesHost = new("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 60), Size = UDim2.new(1, 0, 1, -60), ClipsDescendants = true, Parent = main })

    local function newPage(name)
        local p = new("CanvasGroup", { Name = name, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Parent = pagesHost })
        Window.Pages[name] = p
        return p
    end

    local function show(name, nav)
        local page = Window.Pages[name]
        for k, p in pairs(Window.Pages) do
            if k ~= name then p.Visible = false end
        end
        if page and not page.Visible then
            page.Visible = true
            page.GroupTransparency = 1
            page.Position = UDim2.fromOffset(0, 16)
            tween(page, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) }, 0.32, Quint)
        end
        Window.Current = name
        local fn = Window._onShow[name]
        if fn then fn() end
        local i = navIndex[nav] or 1
        tween(indicator, { Position = UDim2.fromOffset(4 + (i - 1) * 70, 4) }, 0.4, Back)
        for k, b in pairs(navButtons) do
            tween(b, { TextColor3 = (k == nav) and Theme.OnAccent or Theme.Sub }, 0.2)
        end
    end

    local function listScroll(parent, pos, size, pad)
        local s = new("ScrollingFrame", {
            BackgroundTransparency = 1, Position = pos, Size = size, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.StrokeHi,
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = parent,
        })
        new("UIListLayout", { Padding = UDim.new(0, pad or 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = s })
        return s
    end

    local function animCard(card)
        new("UIScale", { Name = "S", Parent = card })
        return card
    end

    ---------------------------------------------------------- HOME
    local homePage = newPage("Home")
    local homeScroll = listScroll(homePage, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), 7)
    padding(20, 2, 20, 16).Parent = homeScroll

    local order = 0
    local function nextO() order = order + 1 return order end

    text(homeScroll, "WELCOME TO", 8, Theme.Sub, F.Bold, { LayoutOrder = nextO(), Size = UDim2.new(1, 0, 0, 12) })
    text(homeScroll, home.Headline or string.upper(title), 28, Theme.Text, F.Black, { LayoutOrder = nextO(), Size = UDim2.new(1, 0, 0, 38) })

    local tagRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = nextO(), Parent = homeScroll })
    new("Frame", { BackgroundColor3 = Theme.Accent, Size = UDim2.fromOffset(26, 2), Position = UDim2.new(0, 0, 0.5, -1), Parent = tagRow }, { corner(1) })
    text(tagRow, home.Tag or ("BEST ROBLOX SCRIPT IN " .. os.date("%Y")), 8, Theme.Text, F.Bold, { Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -120, 1, 0) })
    local liveDot = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = Theme.Accent, Parent = tagRow }, { corner(999) })
    text(tagRow, "ONLINE", 8, Theme.Sub, F.Bold, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(44, 12) })
    loop(liveDot, { BackgroundTransparency = 0.75 }, TweenInfo.new(0.9, Sine, Enum.EasingDirection.InOut, -1, true))

    -- hero card
    local hero = skin(animCard(new("CanvasGroup", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = nextO(), Parent = homeScroll })), 14)
    padding(18, 14, 18, 16).Parent = hero
    new("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = hero })
    text(hero, string.upper(home.HeroEyebrow or cfg.Subtitle or ""), 8, Theme.Sub, F.Bold, { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 12) })
    text(hero, home.HeroTitle or "Everything. One Hub.", 21, Theme.Text, F.Black, { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 28) })
    text(hero, home.HeroSub or "Farm · Raid · Sea Events · Race V4 · Fruits", 9, Theme.Sub, F.Med, { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 14) })
    local chipRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 4, Parent = hero })
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom, Parent = chipRow })
    for _, c in ipairs(home.Chips or { "SEA 1 - 3", "AUTO SAVE", { Text = "LITE MODE", Accent = true } }) do
        local t = type(c) == "table" and c.Text or tostring(c)
        local acc = type(c) == "table" and c.Accent
        new("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24), BackgroundColor3 = acc and Theme.Accent or Color3.fromRGB(30, 30, 34),
            Text = t, TextSize = 8, TextColor3 = acc and Theme.OnAccent or Theme.Text, FontFace = F.Bold, Parent = chipRow,
        }, { corner(999), padding(12, 0, 12, 0) })
    end
    -- slow moving light across the hero card
    local heroGrad = hero:FindFirstChildOfClass("UIGradient")
    heroGrad.Offset = Vector2.new(-0.4, 0)
    loop(heroGrad, { Offset = Vector2.new(0.4, 0) }, TweenInfo.new(4, Sine, Enum.EasingDirection.InOut, -1, true))

    text(homeScroll, "QUICK TABS", 8, Theme.Sub, F.Bold, { LayoutOrder = nextO(), Size = UDim2.new(1, 0, 0, 14) })
    local quickRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 68), LayoutOrder = nextO(), Parent = homeScroll })
    new("UIGridLayout", { CellSize = UDim2.new(0.25, -6, 0, 68), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = quickRow })

    local function refreshQuick()
        for _, c in ipairs(quickRow:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
        Window._quick = {}
        for i = 1, math.min(4, #Window.Tabs) do
            local t = Window.Tabs[i]
            local card = skin(animCard(new("CanvasGroup", { LayoutOrder = i, Parent = quickRow })), 12)
            text(card, string.upper(t.Name), 11, Theme.Text, F.Black, { Position = UDim2.fromOffset(13, 13), Size = UDim2.new(1, -50, 0, 14) })
            text(card, t.Desc, 7, Theme.Sub, F.Med, { Position = UDim2.fromOffset(13, 31), Size = UDim2.new(1, -30, 0, 24), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
            local ib = iconBox(card, t.Icon, 26, UDim2.new(1, -11, 0, 11), Vector2.new(1, 0))
            local hit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = card })
            attach(hit, card)
            hit.MouseButton1Click:Connect(function() show("tab:" .. t.Name, "Page") end)
            table.insert(Window._quick, card)
        end
    end

    Window._onShow["Home"] = function()
        local list = { hero }
        for _, c in ipairs(Window._quick) do list[#list + 1] = c end
        stagger(list, 0.05)
    end

    ---------------------------------------------------------- PAGE (all tabs + search)
    local pagePage = newPage("Page")
    local pageHead = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 58), Parent = pagePage })
    text(pageHead, "ALL TABS", 8, Theme.Sub, F.Bold, { Position = UDim2.fromOffset(20, 6), Size = UDim2.fromOffset(120, 12) })
    text(pageHead, cfg.PageTitle or "Page", 22, Theme.Text, F.Black, { Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(200, 28) })

    local searchWrap = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -20, 0.5, 2), Size = UDim2.fromOffset(math.min(300, W * 0.45), 34),
        BackgroundColor3 = Theme.Panel, Parent = pageHead,
    }, { corner(999) })
    local searchStroke = stroke(Theme.Stroke, 1, 0.4)
    searchStroke.Parent = searchWrap
    local sIcon = new("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 9), Size = UDim2.fromOffset(16, 16), Parent = searchWrap })
    drawIcon(sIcon, "search", 14, Theme.Sub)
    local searchBox = new("TextBox", {
        Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -46, 1, 0), BackgroundTransparency = 1, Text = "",
        PlaceholderText = "Search any feature...", PlaceholderColor3 = Theme.Sub, TextColor3 = Theme.Text, TextSize = 10,
        FontFace = F.Med, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, Parent = searchWrap,
    })
    searchBox.Focused:Connect(function() tween(searchStroke, { Color = Theme.StrokeHi, Transparency = 0 }, 0.15) end)
    searchBox.FocusLost:Connect(function() tween(searchStroke, { Color = Theme.Stroke, Transparency = 0.4 }, 0.2) end)

    local gridScroll = new("ScrollingFrame", {
        BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 58), Size = UDim2.new(1, 0, 1, -58), ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.StrokeHi, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, Parent = pagePage,
    }, { padding(20, 4, 20, 16) })
    new("UIGridLayout", {
        CellSize = UDim2.new(1 / cols, -math.ceil(8 * (cols - 1) / cols), 0, 64), CellPadding = UDim2.fromOffset(8, 8),
        SortOrder = Enum.SortOrder.LayoutOrder, Parent = gridScroll,
    })

    local function applySearch(q)
        q = string.lower(q or "")
        for _, t in ipairs(Window.Tabs) do
            local match = q == "" or t.Name:lower():find(q, 1, true) ~= nil or t.Desc:lower():find(q, 1, true) ~= nil
            if not match then
                for _, f in ipairs(t.Features) do
                    if f:find(q, 1, true) then match = true break end
                end
            end
            t._card.Visible = match
        end
    end
    bind(searchBox:GetPropertyChangedSignal("Text"), function() applySearch(searchBox.Text) end)
    Window._onShow["Page"] = function() stagger(Window._cards, 0.03) end

    ---------------------------------------------------------- ABOUT
    local aboutPage = newPage("About")
    local aboutLeft = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0.42, 0, 1, 0), Parent = aboutPage })
    local aLogoHolder = new("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.42), Size = UDim2.fromOffset(110, 110), Parent = aboutLeft })
    local aLogo = makeLogo(aLogoHolder, 104, logoAsset)
    loop(aLogo, { Rotation = 360 }, TweenInfo.new(24, Linear, Enum.EasingDirection.Out, -1))
    text(aboutLeft, title, 12, Theme.Text, F.Black, { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.42, 66), Size = UDim2.new(1, 0, 0, 16), TextXAlignment = Enum.TextXAlignment.Center })

    local aboutScroll = listScroll(aboutPage, UDim2.fromScale(0.42, 0), UDim2.fromScale(0.58, 1), 8)
    padding(0, 4, 20, 16).Parent = aboutScroll

    function Window:SetAbout(a)
        a = a or {}
        for _, c in ipairs(aboutScroll:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
        Window._aboutRows = {}
        local o = 0
        local function no() o = o + 1 return o end
        text(aboutScroll, "OWNER", 8, Theme.Sub, F.Bold, { LayoutOrder = no(), Size = UDim2.new(1, 0, 0, 12) })
        local nameRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = no(), Parent = aboutScroll })
        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Center, Parent = nameRow })
        new("TextLabel", { AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 30), BackgroundTransparency = 1, Text = a.Owner or "Owner", TextSize = 24, TextColor3 = Theme.Text, FontFace = F.Black, Parent = nameRow })
        if a.Version then
            new("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18), BackgroundColor3 = Theme.Item,
                Text = a.Version, TextSize = 8, TextColor3 = Theme.Sub, FontFace = F.Bold, Parent = nameRow,
            }, { corner(999), padding(9, 0, 9, 0) })
        end
        text(aboutScroll, a.Description or "", 9, Theme.Sub, F.Med, { LayoutOrder = no(), Size = UDim2.new(1, 0, 0, 14) })

        local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)
        for _, c in ipairs(a.Cards or {}) do
            local h = c.Progress and 94 or 64
            local card = skin(animCard(new("CanvasGroup", { Size = UDim2.new(1, 0, 0, h), LayoutOrder = no(), Parent = aboutScroll })), 12)
            iconBox(card, c.Icon or "dot", 36, UDim2.fromOffset(14, 14))
            text(card, string.upper(c.Label or ""), 7, Theme.Sub, F.Bold, { Position = UDim2.fromOffset(60, 14), Size = UDim2.new(1, -140, 0, 10) })
            text(card, c.Value or "", 13, Theme.Text, F.Bold, { Position = UDim2.fromOffset(60, 27), Size = UDim2.new(1, -74, 0, 20), TextTruncate = Enum.TextTruncate.AtEnd })
            if c.Badge then
                new("TextLabel", {
                    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = UDim2.fromOffset(48, 18),
                    BackgroundColor3 = Theme.Accent, Text = c.Badge, TextSize = 7, TextColor3 = Theme.OnAccent, FontFace = F.Bold, Parent = card,
                }, { corner(999) })
            end
            if c.Progress then
                text(card, c.Footer or "", 7, Theme.Sub, F.Med, { Position = UDim2.fromOffset(14, 60), Size = UDim2.new(0.5, 0, 0, 10) })
                text(card, c.FooterRight or "", 7, Theme.Sub, F.Bold, { Position = UDim2.new(0.5, 0, 0, 60), Size = UDim2.new(0.5, -14, 0, 10), TextXAlignment = Enum.TextXAlignment.Right })
                local bar = new("Frame", { Position = UDim2.fromOffset(14, 78), Size = UDim2.new(1, -28, 0, 3), BackgroundColor3 = Theme.Off, Parent = card }, { corner(2) })
                new("Frame", { Size = UDim2.fromScale(math.clamp(c.Progress, 0, 1), 1), BackgroundColor3 = Theme.Accent, Parent = bar }, { corner(2) })
            end
            local hit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = card })
            attach(hit, card)
            if c.Copy then
                hit.MouseButton1Click:Connect(function()
                    if clip then
                        pcall(clip, c.Value)
                        Window:Notify({ Title = "Copied", Content = tostring(c.Value), Duration = 2 })
                    end
                end)
            end
            table.insert(Window._aboutRows, card)
        end
    end
    Window._onShow["About"] = function() stagger(Window._aboutRows, 0.06) end
    Window:SetAbout(cfg.About or { Owner = "Owner", Version = "v1.0", Description = "Edit with Window:SetAbout({...})", Cards = {} })

    ---------------------------------------------------------- notifications
    local notifHolder = new("Frame", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12),
        Size = UDim2.fromOffset(270, 400), Parent = gui, ZIndex = 50,
    })
    new("UIListLayout", { Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Parent = notifHolder })

    function Window:Notify(o)
        o = o or {}
        local toast = new("CanvasGroup", {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Panel,
            GroupTransparency = 1, Parent = notifHolder,
        }, { corner(12), stroke(Theme.StrokeHi, 1, 0.3), padding(14, 9, 14, 10) })
        local ts = new("UIScale", { Scale = 0.9, Parent = toast })
        new("UIListLayout", { Padding = UDim.new(0, 2), Parent = toast })
        text(toast, o.Title or "Notice", 11, Theme.Text, F.Black, { Size = UDim2.new(1, 0, 0, 14) })
        text(toast, o.Content or "", 9, Theme.Sub, F.Med, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
        tween(toast, { GroupTransparency = 0 }, 0.25)
        tween(ts, { Scale = 1 }, 0.4, Back)
        task.delay(o.Duration or 3, function()
            tween(toast, { GroupTransparency = 1 }, 0.25)
            tween(ts, { Scale = 0.92 }, 0.25)
            task.wait(0.3)
            toast:Destroy()
        end)
    end

    ---------------------------------------------------------- tabs
    function Window:CreateTab(tcfg)
        if type(tcfg) == "string" then tcfg = { Name = tcfg } end
        tcfg = tcfg or {}
        local name = tcfg.Name or ("Tab " .. (#Window.Tabs + 1))
        local Tab = {
            Name = name, Desc = tcfg.Desc or "", Features = {}, _rows = {},
            Icon = tcfg.Icon or ICON_ALIAS[string.lower(name)] or "grid",
        }
        local idx = #Window.Tabs + 1
        Tab.Index = idx
        table.insert(Window.Tabs, Tab)

        -- card in the Page grid
        local card = skin(animCard(new("CanvasGroup", { LayoutOrder = idx, Parent = gridScroll })), 12)
        iconBox(card, Tab.Icon, 36, UDim2.fromOffset(12, 14))
        text(card, string.upper(Tab.Name), 11, Theme.Text, F.Black, { Position = UDim2.fromOffset(58, 13), Size = UDim2.new(1, -88, 0, 14) })
        text(card, Tab.Desc, 7, Theme.Sub, F.Med, { Position = UDim2.fromOffset(58, 29), Size = UDim2.new(1, -68, 0, 26), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
        text(card, tostring(idx), 7, Theme.Sub, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 8), Size = UDim2.fromOffset(20, 10), TextXAlignment = Enum.TextXAlignment.Right })
        local hit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = card })
        attach(hit, card)
        Tab._card = card
        table.insert(Window._cards, card)

        -- the tab's own page
        local pname = "tab:" .. Tab.Name
        local page = newPage(pname)
        local back = new("Frame", {
            Position = UDim2.fromOffset(20, 12), Size = UDim2.fromOffset(76, 30), BackgroundColor3 = Theme.Panel, Parent = page,
        }, { corner(999), stroke(Theme.Stroke, 1, 0.4) })
        local bIcon = new("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(16, 16), Parent = back })
        drawIcon(bIcon, "back", 13, Theme.Text)
        text(back, "Page", 10, Theme.Text, F.Bold, { Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -30, 1, 0) })
        local backHit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), Parent = back })
        backHit.MouseEnter:Connect(function() tween(back, { BackgroundColor3 = Theme.Item }, 0.15) end)
        backHit.MouseLeave:Connect(function() tween(back, { BackgroundColor3 = Theme.Panel }, 0.15) end)
        backHit.MouseButton1Click:Connect(function() show("Page", "Page") end)
        text(page, Tab.Name, 16, Theme.Text, F.Black, { Position = UDim2.fromOffset(110, 10), Size = UDim2.new(1, -130, 0, 20) })
        text(page, Tab.Desc, 8, Theme.Sub, F.Med, { Position = UDim2.fromOffset(110, 30), Size = UDim2.new(1, -130, 0, 12) })

        local scroll = listScroll(page, UDim2.fromOffset(0, 54), UDim2.new(1, 0, 1, -54), 8)
        padding(20, 4, 20, 16).Parent = scroll
        local ord = 0
        local function row(h)
            ord = ord + 1
            local r = skin(animCard(new("CanvasGroup", { Size = UDim2.new(1, 0, 0, h), LayoutOrder = ord, Parent = scroll })), 11)
            table.insert(Tab._rows, r)
            return r
        end
        local function feature(n) if n then table.insert(Tab.Features, string.lower(n)) end end
        local function setFlag(o, v) if o.Flag then Lib.Flags[o.Flag] = v end end
        local function overlay(r)
            local b = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = r })
            attach(b, r)
            return b
        end

        hit.MouseButton1Click:Connect(function() show(pname, "Page") end)
        Window._onShow[pname] = function() stagger(Tab._rows, 0.035) end
        refreshQuick()

        ---------------- elements
        function Tab:Section(n)
            ord = ord + 1
            local s = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = ord, Parent = scroll })
            new("Frame", { BackgroundColor3 = Theme.Accent, Size = UDim2.fromOffset(3, 12), Position = UDim2.fromOffset(0, 4), Parent = s }, { corner(2) })
            text(s, string.upper(n or ""), 9, Theme.Text, F.Black, { Position = UDim2.fromOffset(11, 0), Size = UDim2.new(1, -11, 1, 0) })
        end

        function Tab:Label(str)
            ord = ord + 1
            local l = text(scroll, str, 9, Theme.Sub, F.Med, { LayoutOrder = ord, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
            return { SetText = function(_, s) l.Text = s end }
        end

        function Tab:Button(o)
            o = o or {}
            feature(o.Name)
            local r = row(o.Desc and 54 or 44)
            text(r, o.Name or "Button", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(15, o.Desc and 9 or 0), Size = UDim2.new(1, -120, 0, o.Desc and 16 or 44) })
            if o.Desc then text(r, o.Desc, 8, Theme.Sub, F.Med, { Position = UDim2.fromOffset(15, 27), Size = UDim2.new(1, -120, 0, 14) }) end
            local pillBtn = new("TextLabel", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(66, 28),
                BackgroundColor3 = Theme.Accent, Text = o.ButtonText or "Run", TextSize = 9, TextColor3 = Theme.OnAccent, FontFace = F.Bold, Parent = r,
            }, { corner(999) })
            local ps = new("UIScale", { Parent = pillBtn })
            local b = overlay(r)
            b.MouseButton1Click:Connect(function()
                ps.Scale = 0.85
                tween(ps, { Scale = 1 }, 0.35, Back)
                pillBtn.BackgroundColor3 = Theme.StrokeHi
                tween(pillBtn, { BackgroundColor3 = Theme.Accent }, 0.35)
                fire(o.Callback)
            end)
        end

        function Tab:Toggle(o)
            o = o or {}
            feature(o.Name)
            local state = o.Default == true
            local r = row(o.Desc and 54 or 44)
            text(r, o.Name or "Toggle", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(15, o.Desc and 9 or 0), Size = UDim2.new(1, -84, 0, o.Desc and 16 or 44) })
            if o.Desc then text(r, o.Desc, 8, Theme.Sub, F.Med, { Position = UDim2.fromOffset(15, 27), Size = UDim2.new(1, -84, 0, 14) }) end
            local sw = new("Frame", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(42, 24),
                BackgroundColor3 = Theme.Off, Parent = r,
            }, { corner(999) })
            local knob = new("Frame", {
                AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(18, 18),
                BackgroundColor3 = Color3.fromRGB(205, 205, 210), Parent = sw,
            }, { corner(999) })
            local obj = {}
            local function render()
                tween(sw, { BackgroundColor3 = state and Theme.Accent or Theme.Off }, 0.25)
                tween(knob, {
                    Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
                    BackgroundColor3 = state and Theme.OnAccent or Color3.fromRGB(205, 205, 210),
                }, 0.35, Back)
            end
            function obj:Set(v, silent)
                state = v and true or false
                render()
                setFlag(o, state)
                if not silent then fire(o.Callback, state) end
            end
            function obj:Get() return state end
            overlay(r).MouseButton1Click:Connect(function() obj:Set(not state) end)
            obj:Set(state, not o.CallOnLoad)
            return obj
        end

        function Tab:Slider(o)
            o = o or {}
            feature(o.Name)
            local min, max, inc = o.Min or 0, o.Max or 100, o.Increment or 1
            local dec = #(tostring(inc):match("%.(%d+)") or "")
            local value = math.clamp(o.Default or min, min, max)
            local r = row(58)
            text(r, o.Name or "Slider", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(15, 9), Size = UDim2.new(1, -110, 0, 16) })
            local valLbl = text(r, "", 10, Theme.Text, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -15, 0, 9), Size = UDim2.fromOffset(90, 16), TextXAlignment = Enum.TextXAlignment.Right })
            local track = new("Frame", { Position = UDim2.fromOffset(15, 40), Size = UDim2.new(1, -30, 0, 6), BackgroundColor3 = Theme.Off, Parent = r }, { corner(3) })
            local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent, Parent = track }, { corner(3) })
            local knob = new("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(14, 14),
                BackgroundColor3 = Theme.Accent, Parent = fill,
            }, { corner(999), stroke(Theme.Bg, 2, 0) })
            local obj = {}
            function obj:Set(v, silent)
                v = math.clamp(v, min, max)
                v = math.floor((v - min) / inc + 0.5) * inc + min
                v = tonumber(string.format("%." .. dec .. "f", v))
                value = v
                tween(fill, { Size = UDim2.fromScale((v - min) / math.max(max - min, 1e-9), 1) }, 0.08)
                valLbl.Text = tostring(v) .. (o.Suffix or "")
                setFlag(o, v)
                if not silent then fire(o.Callback, v) end
            end
            function obj:Get() return value end
            local dragging
            local function fromInput(pos)
                local a = math.clamp((pos.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
                obj:Set(min + (max - min) * a)
            end
            local hitS = new("TextButton", { BackgroundTransparency = 1, Text = "", Position = UDim2.fromOffset(6, 28), Size = UDim2.new(1, -12, 0, 30), ZIndex = 5, Parent = r })
            hitS.InputBegan:Connect(function(i)
                if isPress(i) then
                    dragging = i
                    scroll.ScrollingEnabled = false
                    tween(knob, { Size = UDim2.fromOffset(19, 19) }, 0.15, Back)
                    fromInput(i.Position)
                end
            end)
            bind(UIS.InputChanged, function(i)
                if dragging and (i == dragging or i.UserInputType == Enum.UserInputType.MouseMovement) then fromInput(i.Position) end
            end)
            bind(UIS.InputEnded, function(i)
                if dragging and (i == dragging or i.UserInputType == Enum.UserInputType.MouseButton1) then
                    dragging = nil
                    scroll.ScrollingEnabled = true
                    tween(knob, { Size = UDim2.fromOffset(14, 14) }, 0.2, Back)
                end
            end)
            obj:Set(value, not o.CallOnLoad)
            return obj
        end

        function Tab:Dropdown(o)
            o = o or {}
            feature(o.Name)
            local opts = o.Options or {}
            local multi = o.Multi == true
            local selected, current = {}, nil
            local HEAD = 44
            local r = row(HEAD)
            text(r, o.Name or "Dropdown", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(15, 0), Size = UDim2.new(0.5, -15, 0, HEAD) })
            local valLbl = text(r, "", 9, Theme.Sub, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -38, 0, 0), Size = UDim2.new(0.5, -30, 0, HEAD), TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd })
            local arrow = new("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, (HEAD - 18) / 2), Size = UDim2.fromOffset(18, 18), Parent = r })
            drawIcon(arrow, "down", 14, Theme.Text)
            local list = new("ScrollingFrame", {
                BackgroundTransparency = 1, Position = UDim2.fromOffset(10, HEAD), Size = UDim2.new(1, -20, 0, 0),
                CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.StrokeHi, Parent = r,
            })
            new("UIListLayout", { Padding = UDim.new(0, 4), Parent = list })
            local btns, open = {}, false
            local function listH()
                local n = math.min(#opts, 5)
                return n == 0 and 0 or (n * 30 + (n - 1) * 4)
            end
            local obj = {}
            local function refresh()
                if multi then
                    local t = {}
                    for _, v in ipairs(opts) do if selected[v] then t[#t + 1] = tostring(v) end end
                    valLbl.Text = #t > 0 and table.concat(t, ", ") or "None"
                else
                    valLbl.Text = current ~= nil and tostring(current) or "Select"
                end
                for v, b in pairs(btns) do
                    local on = multi and selected[v] or (not multi and current == v)
                    tween(b, { BackgroundColor3 = on and Theme.Accent or Theme.Item, TextColor3 = on and Theme.OnAccent or Theme.Text }, 0.2)
                end
            end
            local function result()
                if not multi then return current end
                local t = {}
                for _, v in ipairs(opts) do if selected[v] then t[#t + 1] = v end end
                return t
            end
            local function setOpen(v)
                open = v
                tween(r, { Size = UDim2.new(1, 0, 0, HEAD + (open and (listH() + 10) or 0)) }, 0.3, Quint)
                list.Size = UDim2.new(1, -20, 0, listH())
                tween(arrow, { Rotation = open and 180 or 0 }, 0.3, Back)
            end
            local function build()
                for _, c in ipairs(list:GetChildren()) do
                    if c:IsA("TextButton") then c:Destroy() end
                end
                btns = {}
                for _, v in ipairs(opts) do
                    local b = new("TextButton", {
                        Size = UDim2.new(1, -6, 0, 30), BackgroundColor3 = Theme.Item, Text = tostring(v),
                        TextSize = 10, TextColor3 = Theme.Text, FontFace = F.Med, AutoButtonColor = false, Parent = list,
                    }, { corner(9) })
                    btns[v] = b
                    b.MouseButton1Click:Connect(function()
                        if multi then
                            selected[v] = not selected[v] or nil
                        else
                            current = v
                            setOpen(false)
                        end
                        refresh()
                        setFlag(o, result())
                        fire(o.Callback, result())
                    end)
                end
                refresh()
            end
            function obj:Set(v, silent)
                if multi then
                    selected = {}
                    for _, x in ipairs(type(v) == "table" and v or { v }) do selected[x] = true end
                else
                    current = v
                end
                refresh()
                setFlag(o, result())
                if not silent then fire(o.Callback, result()) end
            end
            function obj:Get() return result() end
            function obj:Refresh(newOpts, keep)
                opts = newOpts or {}
                if not keep then selected, current = {}, nil end
                build()
                if open then setOpen(true) end
            end
            local head = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 0, HEAD), ZIndex = 5, Parent = r })
            attach(head, r)
            head.MouseButton1Click:Connect(function() setOpen(not open) end)
            build()
            if o.Default ~= nil then obj:Set(o.Default, true) end
            return obj
        end

        function Tab:Input(o)
            o = o or {}
            feature(o.Name)
            local r = row(44)
            text(r, o.Name or "Input", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(15, 0), Size = UDim2.new(1, -195, 0, 44) })
            local boxWrap = new("Frame", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(158, 28),
                BackgroundColor3 = Theme.Dark, Parent = r,
            }, { corner(9) })
            local bs = stroke(Theme.Stroke, 1, 0.3)
            bs.Parent = boxWrap
            local box = new("TextBox", {
                Position = UDim2.fromOffset(9, 0), Size = UDim2.new(1, -18, 1, 0), BackgroundTransparency = 1, Text = o.Default or "",
                PlaceholderText = o.Placeholder or "Type here...", PlaceholderColor3 = Theme.Sub, TextColor3 = Theme.Text, TextSize = 10,
                FontFace = F.Med, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, Parent = boxWrap,
            })
            box.Focused:Connect(function() tween(bs, { Color = Theme.StrokeHi, Transparency = 0 }, 0.15) end)
            local obj = {}
            function obj:Set(s, silent)
                box.Text = tostring(s)
                setFlag(o, box.Text)
                if not silent then fire(o.Callback, box.Text) end
            end
            function obj:Get() return box.Text end
            box.FocusLost:Connect(function()
                tween(bs, { Color = Theme.Stroke, Transparency = 0.3 }, 0.2)
                setFlag(o, box.Text)
                fire(o.Callback, box.Text)
            end)
            setFlag(o, box.Text)
            return obj
        end

        return Tab
    end

    ---------------------------------------------------------- floating logo button
    local floating = new("Frame", {
        Name = "Toggle", Position = UDim2.new(0, 14, 0.2, 0), Size = UDim2.fromOffset(54, 54), BackgroundColor3 = Theme.Bg,
        Visible = false, Parent = gui, ZIndex = 20,
    }, { corner(999), stroke(Theme.StrokeHi, 2, 0.25) })
    local fs = new("UIScale", { Parent = floating })
    local fLogo = makeLogo(floating, 36, logoAsset)
    loop(fLogo, { Rotation = 360 }, TweenInfo.new(12, Linear, Enum.EasingDirection.Out, -1))
    local fHit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 25, Parent = floating })
    fHit.MouseEnter:Connect(function() tween(fs, { Scale = 1.08 }, 0.2, Back) end)
    fHit.MouseLeave:Connect(function() tween(fs, { Scale = 1 }, 0.2) end)

    local visible = true
    function Window:Toggle(state)
        if state == nil then state = not visible end
        visible = state
        if state then
            main.Visible = true
            main.GroupTransparency = 1
            scale.Scale = 0.88
            tween(main, { GroupTransparency = 0 }, 0.25)
            tween(scale, { Scale = 1 }, 0.5, Back)
            local fn = Window._onShow[Window.Current]
            if fn then fn() end
        else
            tween(main, { GroupTransparency = 1 }, 0.2)
            tween(scale, { Scale = 0.92 }, 0.2)
            task.delay(0.2, function() if not visible then main.Visible = false end end)
        end
    end

    -- drag helper (window header + floating button)
    local function makeDraggable(handle, target, onClick)
        local dragging, startPos, startMouse, moved
        handle.InputBegan:Connect(function(i)
            if isPress(i) then
                dragging, moved = i, false
                startMouse, startPos = i.Position, target.Position
                local c
                c = i.Changed:Connect(function()
                    if i.UserInputState == Enum.UserInputState.End then
                        c:Disconnect()
                        if dragging == i then
                            dragging = nil
                            if not moved and onClick then onClick() end
                        end
                    end
                end)
            end
        end)
        bind(UIS.InputChanged, function(i)
            if dragging and (i == dragging or i.UserInputType == Enum.UserInputType.MouseMovement) then
                local d = i.Position - startMouse
                if d.Magnitude > 6 then moved = true end
                if moved then
                    target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
                end
            end
        end)
    end
    makeDraggable(header, main)
    makeDraggable(fHit, floating, function()
        fs.Scale = 0.85
        tween(fs, { Scale = 1 }, 0.4, Back)
        Window:Toggle()
    end)

    closeHit.MouseButton1Click:Connect(function() Window:Toggle(false) end)
    for n, b in pairs(navButtons) do
        b.MouseButton1Click:Connect(function() show(n, n) end)
    end

    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightControl
    bind(UIS.InputBegan, function(i, gp)
        if not gp and i.KeyCode == toggleKey then Window:Toggle() end
    end)

    function Window:Select(n)
        if Window.Pages["tab:" .. n] then show("tab:" .. n, "Page") else show(n, n) end
    end

    function Window:Destroy()
        for _, c in ipairs(Window._conns) do pcall(function() c:Disconnect() end) end
        for _, t in ipairs(Window._tweens) do pcall(function() t:Cancel() end) end
        gui:Destroy()
    end

    -- initial state without animation on the indicator
    indicator.Position = UDim2.fromOffset(4, 4)
    navButtons.Home.TextColor3 = Theme.OnAccent
    show("Home", "Home")

    ---------------------------------------------------------- intro: gate opens with logo + brand name
    local function playIntro()
        floating.Visible = false
        local brand = cfg.IntroTitle or title
        local messages = cfg.IntroMessages or { "Initializing", "Loading modules", "Preparing interface" }
        local loadTime = cfg.IntroTime or 1.6

        local gate = new("Frame", { Name = "Gate", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 100, Parent = gui })
        local doors = {}
        for _, isLeft in ipairs({ true, false }) do
            local d = new("Frame", {
                AnchorPoint = Vector2.new(isLeft and 0 or 1, 0), Position = UDim2.fromScale(isLeft and 0 or 1, 0),
                Size = UDim2.fromScale(0.5, 1), BackgroundColor3 = Color3.new(1, 1, 1), Active = true, ZIndex = 100, Parent = gate,
            })
            new("UIGradient", {
                Color = ColorSequence.new(Color3.fromRGB(3, 3, 4), Color3.fromRGB(34, 34, 38)),
                Rotation = isLeft and 0 or 180, Parent = d,
            })
            -- seam: soft glow + sharp line
            new("Frame", {
                AnchorPoint = Vector2.new(isLeft and 1 or 0, 0), Position = UDim2.fromScale(isLeft and 1 or 0, 0),
                Size = UDim2.new(0, 8, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, ZIndex = 101, Parent = d,
            })
            new("Frame", {
                AnchorPoint = Vector2.new(isLeft and 1 or 0, 0), Position = UDim2.fromScale(isLeft and 1 or 0, 0),
                Size = UDim2.new(0, 2, 1, 0), BackgroundColor3 = Theme.Accent, ZIndex = 102, Parent = d,
            })
            for k = 1, 4 do
                new("Frame", {
                    Position = UDim2.fromScale(k * 0.2 - 0.1, 0), Size = UDim2.new(0, 1, 1, 0),
                    BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.94, ZIndex = 101, Parent = d,
                })
            end
            doors[isLeft and "L" or "R"] = d
        end

        local center = new("CanvasGroup", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(320, 240),
            BackgroundTransparency = 1, GroupTransparency = 1, ZIndex = 110, Parent = gate,
        })
        local cScale = new("UIScale", { Scale = 0.8, Parent = center })

        local ring = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(100, 100),
            BackgroundTransparency = 1, ZIndex = 111, Parent = center,
        }, { corner(999) })
        local ringStroke = new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 3, Parent = ring })
        local ringGrad = new("UIGradient", {
            Transparency = NumberSequence.new({ NSK(0, 0), NSK(0.55, 0.9), NSK(1, 1) }), Parent = ringStroke,
        })
        local spin = TweenService:Create(ringGrad, TweenInfo.new(1, Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 })
        spin:Play()
        local introLogo = makeLogo(ring, 64, logoAsset)
        local logoSpin = TweenService:Create(introLogo, TweenInfo.new(3, Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 })
        logoSpin:Play()

        local nameLbl = text(center, "", 24, Theme.Text, F.Black, {
            Position = UDim2.fromOffset(0, 118), Size = UDim2.new(1, 0, 0, 30), TextXAlignment = Enum.TextXAlignment.Center, RichText = false, ZIndex = 111,
        })
        text(center, string.upper(cfg.Subtitle or ""), 9, Theme.Sub, F.Bold, {
            Position = UDim2.fromOffset(0, 150), Size = UDim2.new(1, 0, 0, 12), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 111,
        })
        local track = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 184), Size = UDim2.fromOffset(200, 4),
            BackgroundColor3 = Theme.Off, ZIndex = 111, Parent = center,
        }, { corner(2) })
        local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent, ZIndex = 112, Parent = track }, { corner(2) })
        local status = text(center, messages[1] or "", 8, Theme.Sub, F.Med, {
            Position = UDim2.fromOffset(0, 196), Size = UDim2.new(1, 0, 0, 12), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 111,
        })

        task.spawn(function()
            tween(center, { GroupTransparency = 0 }, 0.45)
            tween(cScale, { Scale = 1 }, 0.55, Back)
            task.wait(0.35)
            local step = math.min(0.06, 0.7 / math.max(#brand, 1))
            for i = 1, #brand do
                nameLbl.Text = brand:sub(1, i)
                task.wait(step)
            end
            tween(fill, { Size = UDim2.fromScale(1, 1) }, loadTime, Quad, Enum.EasingDirection.InOut)
            for _, m in ipairs(messages) do
                status.Text = m .. "..."
                task.wait(loadTime / #messages)
            end
            status.Text = "Ready"
            tween(cScale, { Scale = 1.1 }, 0.15)
            task.wait(0.18)
            tween(center, { GroupTransparency = 1 }, 0.3)
            tween(cScale, { Scale = 0.85 }, 0.3, Quad, Enum.EasingDirection.In)
            task.wait(0.3)
            spin:Cancel()
            logoSpin:Cancel()
            local open = TweenInfo.new(0.85, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
            TweenService:Create(doors.L, open, { Position = UDim2.fromScale(-0.5, 0) }):Play()
            TweenService:Create(doors.R, open, { Position = UDim2.fromScale(1.5, 0) }):Play()
            task.wait(0.35)
            floating.Visible = true
            Window:Toggle(true)
            task.wait(0.55)
            gate:Destroy()
        end)
    end

    if cfg.Intro == false then
        floating.Visible = true
        Window:Toggle(true)
    else
        playIntro()
    end
    return Window
end

return Lib
