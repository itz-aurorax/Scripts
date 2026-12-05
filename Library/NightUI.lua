--[[
    NightUI  -  black / red mobile friendly Roblox UI library
    Layout: header (logo + title + Home/Page/About pills), Home hub, searchable
    "Page" grid of tab cards, per-tab pages with elements, About page,
    draggable floating logo button, toast notifications.

    Usage:
        local NightUI = loadstring(readfile("NightUI.lua"))()   -- or paste / host it
        local Win = NightUI:CreateWindow({ Title = "NIGHT HUB", Subtitle = "BLOX FRUITS" })
        local Farm = Win:CreateTab({ Name = "Farm", Desc = "Level, material, mastery", Icon = "⚔" })
        Farm:Toggle({ Name = "Auto Farm", Flag = "AutoFarm", Callback = function(v) end })
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local Lib = { Flags = {}, Version = "1.0.0", _windows = {} }

------------------------------------------------------------------ theme
local Theme = {
    Bg = Color3.fromRGB(11, 8, 10),
    Panel = Color3.fromRGB(24, 14, 18),
    CardA = Color3.fromRGB(78, 10, 22),
    CardB = Color3.fromRGB(22, 10, 14),
    Accent = Color3.fromRGB(226, 24, 48),
    Stroke = Color3.fromRGB(150, 20, 36),
    Text = Color3.fromRGB(255, 255, 255),
    Sub = Color3.fromRGB(158, 146, 150),
    Off = Color3.fromRGB(46, 40, 44),
}

local FONT_PATH = "rbxasset://fonts/families/Montserrat.json"
local F = {
    Reg = Font.new(FONT_PATH, Enum.FontWeight.Regular),
    Med = Font.new(FONT_PATH, Enum.FontWeight.Medium),
    Bold = Font.new(FONT_PATH, Enum.FontWeight.Bold),
    Black = Font.new(FONT_PATH, Enum.FontWeight.ExtraBold),
}

------------------------------------------------------------------ helpers
local function new(class, props, kids)
    local o = Instance.new(class)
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
local function tween(o, props, t)
    TweenService:Create(o, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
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

-- gradient "card" skin used by every panel
local function skin(f, r)
    f.BackgroundColor3 = Color3.new(1, 1, 1)
    f.BackgroundTransparency = 0.08
    new("UIGradient", { Color = ColorSequence.new(Theme.CardA, Theme.CardB), Rotation = 20, Parent = f })
    corner(r or 12).Parent = f
    stroke(Theme.Stroke, 1, 0.35).Parent = f
    return f
end

local function iconBox(parent, icon, size, pos, anchor)
    icon = icon or "◆"
    if type(icon) == "number" then icon = "rbxassetid://" .. icon end
    local b = new("Frame", {
        Size = UDim2.fromOffset(size, size), Position = pos, AnchorPoint = anchor or Vector2.new(0, 0),
        BackgroundColor3 = Color3.fromRGB(60, 8, 18), Parent = parent,
    }, { corner(9), stroke(Theme.Accent, 1, 0.45) })
    if icon:find("rbxassetid") or icon:find("rbxasset://") then
        new("ImageLabel", { BackgroundTransparency = 1, Image = icon, Size = UDim2.new(1, -10, 1, -10), Position = UDim2.fromOffset(5, 5), ImageColor3 = Theme.Accent, Parent = b })
    else
        new("TextLabel", { BackgroundTransparency = 1, Text = icon, TextSize = math.floor(size * 0.5), TextColor3 = Theme.Accent, FontFace = F.Bold, Size = UDim2.fromScale(1, 1), Parent = b })
    end
    return b
end

local function fire(cb, ...)
    if not cb then return end
    local args = table.pack(...)
    task.spawn(function()
        local ok, err = pcall(cb, table.unpack(args, 1, args.n))
        if not ok then warn("[NightUI] callback error: " .. tostring(err)) end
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

------------------------------------------------------------------ window
function Lib:CreateWindow(cfg)
    cfg = cfg or {}
    if cfg.Accent then Theme.Accent = cfg.Accent end
    local home = cfg.Home or {}
    local title = cfg.Title or "NIGHT HUB"

    local Window = { Tabs = {}, Pages = {}, _conns = {}, Current = "Home" }
    table.insert(Lib._windows, Window)

    local function bind(signal, fn)
        local c = signal:Connect(fn)
        table.insert(Window._conns, c)
        return c
    end

    -- remove a previous copy
    local parentGui = getParent()
    local old = parentGui:FindFirstChild("NightUI_" .. title)
    if old then old:Destroy() end

    local gui = new("ScreenGui", {
        Name = "NightUI_" .. title, ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
    })
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    gui.Parent = parentGui
    Window.Gui = gui

    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(900, 450)
    local W = math.min(cfg.Width or 660, vp.X * 0.86)
    local H = math.min(cfg.Height or 360, vp.Y * 0.86)
    local cols = (W < 540) and 2 or 3

    ---------------------------------------------------------- main frame
    local main = new("Frame", {
        Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(W, H), BackgroundColor3 = Theme.Bg, BackgroundTransparency = 0.04,
        ClipsDescendants = true, Parent = gui,
    }, { corner(18), stroke(Theme.Stroke, 1, 0.5) })
    local scale = new("UIScale", { Scale = 1, Parent = main })

    -- soft red glow (stacked circles)
    local glow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = main })
    for i, tr in ipairs({ 0.94, 0.92, 0.9 }) do
        local d = 520 - i * 120
        new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.62, 0.55), Size = UDim2.fromOffset(d, d),
            BackgroundColor3 = Theme.Accent, BackgroundTransparency = tr, Parent = glow,
        }, { corner(d) })
    end

    ---------------------------------------------------------- header
    local header = new("Frame", { Name = "Header", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 56), Parent = main })

    local logoHolder = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(16, 11), Parent = header })
    if cfg.Logo and cfg.Logo ~= "" then
        new("ImageLabel", { BackgroundTransparency = 1, Image = tostring(cfg.Logo), Size = UDim2.fromScale(1, 1), Parent = logoHolder })
    else
        text(logoHolder, "N", 26, Theme.Accent, F.Black, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
    end
    text(header, title, 14, Theme.Text, F.Black, { Position = UDim2.fromOffset(58, 10), Size = UDim2.fromOffset(200, 18) })
    text(header, string.upper(cfg.Subtitle or ""), 8, Theme.Accent, F.Bold, { Position = UDim2.fromOffset(58, 29), Size = UDim2.fromOffset(200, 12) })

    -- close button
    local closeBtn = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(28, 28),
        BackgroundColor3 = Theme.Panel, Text = "×", TextSize = 18, TextColor3 = Theme.Text, FontFace = F.Bold,
        AutoButtonColor = false, Parent = header,
    }, { corner(14), stroke(Theme.Stroke, 1, 0.5) })

    -- nav pills
    local navNames = { "Home", "Page", "About" }
    local pill = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0),
        Size = UDim2.fromOffset(#navNames * 66 + 8, 32), BackgroundColor3 = Theme.Panel, BackgroundTransparency = 0.2, Parent = header,
    }, { corner(16), stroke(Theme.Stroke, 1, 0.6) })
    local navButtons = {}
    for i, n in ipairs(navNames) do
        navButtons[n] = new("TextButton", {
            Position = UDim2.fromOffset(4 + (i - 1) * 66, 4), Size = UDim2.fromOffset(62, 24),
            BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1, Text = n, TextSize = 10,
            TextColor3 = Theme.Sub, FontFace = F.Bold, AutoButtonColor = false, Parent = pill,
        }, { corner(12) })
    end

    local pagesHost = new("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1, 0, 1, -56), ClipsDescendants = true, Parent = main })

    local function newPage(name)
        local p = new("Frame", { Name = name, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Parent = pagesHost })
        Window.Pages[name] = p
        return p
    end

    local function show(name, nav)
        for k, p in pairs(Window.Pages) do p.Visible = (k == name) end
        Window.Current = name
        for k, b in pairs(navButtons) do
            local active = (k == nav)
            tween(b, { BackgroundTransparency = active and 0 or 1, TextColor3 = active and Theme.Text or Theme.Sub })
        end
    end

    local function listScroll(parent, pos, size, pad)
        local s = new("ScrollingFrame", {
            BackgroundTransparency = 1, BorderSizePixel = 0, Position = pos, Size = size,
            ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Accent, CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = parent,
        })
        new("UIListLayout", { Padding = UDim.new(0, pad or 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = s })
        return s
    end

    ---------------------------------------------------------- HOME
    local homePage = newPage("Home")
    -- big faded watermark
    text(homePage, string.upper(home.Watermark or (title:gsub("%s+HUB", ""):gsub("%s+", "") .. "Z")), 120, Theme.Accent, F.Black, {
        Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(1.5, 0, 0, 130), TextTransparency = 0.9, TextWrapped = false,
    })
    local homeScroll = listScroll(homePage, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), 6)
    padding(18, 4, 18, 14).Parent = homeScroll

    local order = 0
    local function nextO() order = order + 1 return order end

    text(homeScroll, "WELCOME TO", 8, Theme.Sub, F.Bold, { LayoutOrder = nextO(), Size = UDim2.new(1, 0, 0, 12) })
    text(homeScroll, home.Headline or (string.upper(title) .. ' <font color="rgb(226,24,48)">Z</font> SERIES'), 28, Theme.Text, F.Black, { LayoutOrder = nextO(), Size = UDim2.new(1, 0, 0, 38) })
    local tagRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = nextO(), Parent = homeScroll })
    new("Frame", { BackgroundColor3 = Theme.Accent, Size = UDim2.fromOffset(26, 2), Position = UDim2.new(0, 0, 0.5, 0), Parent = tagRow })
    text(tagRow, home.Tag or ("BEST ROBLOX SCRIPT IN " .. os.date("%Y")), 8, Theme.Text, F.Bold, { Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -38, 1, 0) })

    -- hero card
    local hero = skin(new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = nextO(), Parent = homeScroll }), 14)
    padding(16, 12, 16, 14).Parent = hero
    new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = hero })
    text(hero, string.upper(home.HeroEyebrow or cfg.Subtitle or ""), 8, Theme.Accent, F.Bold, { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 12) })
    text(hero, home.HeroTitle or "Everything. One Hub.", 20, Theme.Text, F.Black, { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 26) })
    text(hero, home.HeroSub or "Farm · Raid · Sea Events · Race V4 · Fruits", 9, Theme.Sub, F.Med, { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 14) })
    local chipRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 4, Parent = hero })
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom, Parent = chipRow })
    local chips = home.Chips or { "SEA 1 - 3", "AUTO SAVE", { Text = "LITE MODE", Accent = true } }
    for _, c in ipairs(chips) do
        local t = type(c) == "table" and c.Text or tostring(c)
        local acc = type(c) == "table" and c.Accent
        new("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), BackgroundColor3 = acc and Theme.Accent or Color3.fromRGB(30, 20, 24),
            Text = t, TextSize = 8, TextColor3 = Theme.Text, FontFace = F.Bold, Parent = chipRow,
        }, { corner(11), padding(10, 0, 10, 0) })
    end

    text(homeScroll, "QUICK TABS", 8, Theme.Sub, F.Bold, { LayoutOrder = nextO(), Size = UDim2.new(1, 0, 0, 14) })
    local quickRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 66), LayoutOrder = nextO(), Parent = homeScroll })
    new("UIGridLayout", { CellSize = UDim2.new(0.25, -6, 0, 66), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = quickRow })

    local function refreshQuick()
        for _, c in ipairs(quickRow:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
        for i = 1, math.min(4, #Window.Tabs) do
            local t = Window.Tabs[i]
            local card = skin(new("TextButton", { Text = "", AutoButtonColor = false, LayoutOrder = i, Parent = quickRow }), 12)
            text(card, string.upper(t.Name), 11, Theme.Text, F.Black, { Position = UDim2.fromOffset(12, 12), Size = UDim2.new(1, -44, 0, 14) })
            text(card, t.Desc, 7, Theme.Sub, F.Med, { Position = UDim2.fromOffset(12, 30), Size = UDim2.new(1, -34, 0, 26), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
            text(card, t.Icon, 14, Theme.Accent, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = UDim2.fromOffset(20, 20), TextXAlignment = Enum.TextXAlignment.Center })
            card.MouseButton1Click:Connect(function() show("tab:" .. t.Name, "Page") end)
        end
    end

    ---------------------------------------------------------- PAGE (all tabs grid + search)
    local pagePage = newPage("Page")
    local pageHead = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 56), Parent = pagePage })
    text(pageHead, "ALL TABS", 8, Theme.Accent, F.Bold, { Position = UDim2.fromOffset(18, 6), Size = UDim2.fromOffset(120, 12) })
    text(pageHead, cfg.PageTitle or "Page", 22, Theme.Text, F.Black, { Position = UDim2.fromOffset(18, 20), Size = UDim2.fromOffset(200, 28) })
    local searchBox = new("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -18, 0.5, 2), Size = UDim2.new(0, math.min(300, W * 0.45), 0, 32),
        BackgroundColor3 = Theme.Panel, Text = "", PlaceholderText = "Search any feature...", PlaceholderColor3 = Theme.Sub,
        TextColor3 = Theme.Text, TextSize = 10, FontFace = F.Med, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
        Parent = pageHead,
    }, { corner(16), stroke(Theme.Stroke, 1, 0.4), padding(14, 0, 12, 0) })

    local gridScroll = new("ScrollingFrame", {
        BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1, 0, 1, -56),
        ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Accent, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, Parent = pagePage,
    }, { padding(18, 4, 18, 14) })
    new("UIGridLayout", {
        CellSize = UDim2.new(1 / cols, -math.ceil(8 * (cols - 1) / cols), 0, 62), CellPadding = UDim2.fromOffset(8, 8),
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

    ---------------------------------------------------------- ABOUT
    local aboutPage = newPage("About")
    local aboutLeft = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0.42, 0, 1, 0), Parent = aboutPage })
    if cfg.Logo and cfg.Logo ~= "" then
        new("ImageLabel", {
            BackgroundTransparency = 1, Image = tostring(cfg.Logo), ImageTransparency = 0.8, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.45), Size = UDim2.fromOffset(150, 150), Parent = aboutLeft,
        })
    end
    local aboutScroll = listScroll(aboutPage, UDim2.fromScale(0.42, 0), UDim2.fromScale(0.58, 1), 8)
    padding(0, 4, 18, 14).Parent = aboutScroll

    function Window:SetAbout(a)
        a = a or {}
        for _, c in ipairs(aboutScroll:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
        local o = 0
        local function no() o = o + 1 return o end
        text(aboutScroll, "OWNER", 8, Theme.Accent, F.Bold, { LayoutOrder = no(), Size = UDim2.new(1, 0, 0, 12) })
        local nameRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = no(), Parent = aboutScroll })
        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Center, Parent = nameRow })
        new("TextLabel", { AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 30), BackgroundTransparency = 1, Text = a.Owner or "Owner", TextSize = 24, TextColor3 = Theme.Text, FontFace = F.Black, Parent = nameRow })
        if a.Version then
            new("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18), BackgroundColor3 = Color3.fromRGB(34, 28, 32),
                Text = a.Version, TextSize = 8, TextColor3 = Theme.Sub, FontFace = F.Bold, Parent = nameRow,
            }, { corner(9), padding(8, 0, 8, 0) })
        end
        text(aboutScroll, a.Description or "", 9, Theme.Sub, F.Med, { LayoutOrder = no(), Size = UDim2.new(1, 0, 0, 14) })

        local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)
        for _, c in ipairs(a.Cards or {}) do
            local h = c.Progress and 92 or 62
            local card = skin(new("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, h), LayoutOrder = no(), Parent = aboutScroll }), 12)
            iconBox(card, c.Icon or "◆", 34, UDim2.fromOffset(14, 14))
            text(card, string.upper(c.Label or ""), 7, Theme.Accent, F.Bold, { Position = UDim2.fromOffset(58, 12), Size = UDim2.new(1, -140, 0, 10) })
            text(card, c.Value or "", 13, Theme.Text, F.Bold, { Position = UDim2.fromOffset(58, 25), Size = UDim2.new(1, -72, 0, 20), TextTruncate = Enum.TextTruncate.AtEnd })
            if c.Badge then
                new("TextLabel", {
                    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = UDim2.fromOffset(46, 18),
                    BackgroundColor3 = Theme.Accent, Text = c.Badge, TextSize = 7, TextColor3 = Theme.Text, FontFace = F.Bold, Parent = card,
                }, { corner(9) })
            end
            if c.Progress then
                text(card, c.Footer or "", 7, Theme.Sub, F.Med, { Position = UDim2.fromOffset(14, 58), Size = UDim2.new(0.5, 0, 0, 10) })
                text(card, c.FooterRight or "", 7, Theme.Sub, F.Bold, { Position = UDim2.new(0.5, 0, 0, 58), Size = UDim2.new(0.5, -14, 0, 10), TextXAlignment = Enum.TextXAlignment.Right })
                local bar = new("Frame", { Position = UDim2.fromOffset(14, 76), Size = UDim2.new(1, -28, 0, 3), BackgroundColor3 = Color3.fromRGB(40, 30, 34), Parent = card }, { corner(2) })
                new("Frame", { Size = UDim2.fromScale(math.clamp(c.Progress, 0, 1), 1), BackgroundColor3 = Theme.Accent, Parent = bar }, { corner(2) })
            end
            if c.Copy then
                card.MouseButton1Click:Connect(function()
                    if clip then
                        pcall(clip, c.Value)
                        Window:Notify({ Title = "Copied", Content = tostring(c.Value), Duration = 2 })
                    end
                end)
            end
        end
    end
    Window:SetAbout(cfg.About or { Owner = "Owner", Version = "v1.0", Description = "Edit with Window:SetAbout({...})", Cards = {} })

    ---------------------------------------------------------- notifications
    local notifHolder = new("Frame", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12),
        Size = UDim2.fromOffset(260, 400), Parent = gui, ZIndex = 50,
    })
    new("UIListLayout", { Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Parent = notifHolder })

    function Window:Notify(o)
        o = o or {}
        local toast = new("CanvasGroup", {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Panel,
            GroupTransparency = 1, Parent = notifHolder,
        }, { corner(10), stroke(Theme.Accent, 1, 0.3), padding(14, 8, 12, 9) })
        new("UIListLayout", { Padding = UDim.new(0, 2), Parent = toast })
        text(toast, o.Title or "Notice", 11, Theme.Accent, F.Black, { Size = UDim2.new(1, 0, 0, 14) })
        text(toast, o.Content or "", 9, Theme.Text, F.Med, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
        tween(toast, { GroupTransparency = 0 }, 0.2)
        task.delay(o.Duration or 3, function()
            tween(toast, { GroupTransparency = 1 }, 0.25)
            task.wait(0.3)
            toast:Destroy()
        end)
    end

    ---------------------------------------------------------- tabs
    function Window:CreateTab(tcfg)
        if type(tcfg) == "string" then tcfg = { Name = tcfg } end
        tcfg = tcfg or {}
        local Tab = { Name = tcfg.Name or ("Tab " .. (#Window.Tabs + 1)), Desc = tcfg.Desc or "", Icon = tcfg.Icon or "◆", Features = {} }
        local idx = #Window.Tabs + 1
        Tab.Index = idx
        table.insert(Window.Tabs, Tab)

        -- card in the Page grid
        local card = skin(new("TextButton", { Text = "", AutoButtonColor = false, LayoutOrder = idx, Parent = gridScroll }), 12)
        iconBox(card, Tab.Icon, 34, UDim2.fromOffset(12, 14))
        text(card, string.upper(Tab.Name), 11, Theme.Text, F.Black, { Position = UDim2.fromOffset(56, 12), Size = UDim2.new(1, -86, 0, 14) })
        text(card, Tab.Desc, 7, Theme.Sub, F.Med, { Position = UDim2.fromOffset(56, 28), Size = UDim2.new(1, -66, 0, 26), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
        text(card, tostring(idx), 7, Theme.Sub, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 8), Size = UDim2.fromOffset(20, 10), TextXAlignment = Enum.TextXAlignment.Right })
        Tab._card = card

        -- the tab's own page
        local pname = "tab:" .. Tab.Name
        local page = newPage(pname)
        local back = new("TextButton", {
            Position = UDim2.fromOffset(18, 12), Size = UDim2.fromOffset(66, 28), BackgroundColor3 = Theme.Panel, Text = "‹  Page",
            TextSize = 10, TextColor3 = Theme.Text, FontFace = F.Bold, AutoButtonColor = false, Parent = page,
        }, { corner(14), stroke(Theme.Stroke, 1, 0.4) })
        text(page, Tab.Name, 16, Theme.Text, F.Black, { Position = UDim2.fromOffset(96, 8), Size = UDim2.new(1, -110, 0, 20) })
        text(page, Tab.Desc, 8, Theme.Sub, F.Med, { Position = UDim2.fromOffset(96, 28), Size = UDim2.new(1, -110, 0, 12) })
        back.MouseButton1Click:Connect(function() show("Page", "Page") end)

        local scroll = listScroll(page, UDim2.fromOffset(0, 50), UDim2.new(1, 0, 1, -50), 8)
        padding(18, 4, 18, 14).Parent = scroll
        local ord = 0
        local function row(h)
            ord = ord + 1
            return skin(new("Frame", { Size = UDim2.new(1, 0, 0, h), LayoutOrder = ord, Parent = scroll }), 10)
        end
        local function feature(name) if name then table.insert(Tab.Features, string.lower(name)) end end
        local function setFlag(o, v) if o.Flag then Lib.Flags[o.Flag] = v end end

        card.MouseButton1Click:Connect(function() show(pname, "Page") end)
        refreshQuick()

        ---------------- elements
        function Tab:Section(name)
            ord = ord + 1
            local s = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = ord, Parent = scroll })
            new("Frame", { BackgroundColor3 = Theme.Accent, Size = UDim2.fromOffset(3, 12), Position = UDim2.fromOffset(0, 4), Parent = s }, { corner(2) })
            text(s, string.upper(name or ""), 9, Theme.Accent, F.Black, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -10, 1, 0) })
        end

        function Tab:Label(str)
            ord = ord + 1
            local l = text(scroll, str, 9, Theme.Sub, F.Med, { LayoutOrder = ord, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })
            return { SetText = function(_, s) l.Text = s end }
        end

        function Tab:Button(o)
            o = o or {}
            feature(o.Name)
            local r = row(o.Desc and 52 or 42)
            text(r, o.Name or "Button", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(14, o.Desc and 8 or 0), Size = UDim2.new(1, -110, 0, o.Desc and 16 or 42) })
            if o.Desc then text(r, o.Desc, 8, Theme.Sub, F.Med, { Position = UDim2.fromOffset(14, 26), Size = UDim2.new(1, -110, 0, 14) }) end
            local pillBtn = new("TextLabel", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(64, 26),
                BackgroundColor3 = Theme.Accent, Text = o.ButtonText or "Run", TextSize = 9, TextColor3 = Theme.Text, FontFace = F.Bold, Parent = r,
            }, { corner(13) })
            local b = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), Parent = r })
            b.MouseButton1Click:Connect(function()
                pillBtn.BackgroundColor3 = Color3.fromRGB(255, 90, 110)
                tween(pillBtn, { BackgroundColor3 = Theme.Accent }, 0.3)
                fire(o.Callback)
            end)
        end

        function Tab:Toggle(o)
            o = o or {}
            feature(o.Name)
            local state = o.Default == true
            local r = row(o.Desc and 52 or 42)
            text(r, o.Name or "Toggle", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(14, o.Desc and 8 or 0), Size = UDim2.new(1, -80, 0, o.Desc and 16 or 42) })
            if o.Desc then text(r, o.Desc, 8, Theme.Sub, F.Med, { Position = UDim2.fromOffset(14, 26), Size = UDim2.new(1, -80, 0, 14) }) end
            local sw = new("Frame", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(40, 22),
                BackgroundColor3 = Theme.Off, Parent = r,
            }, { corner(11) })
            local knob = new("Frame", {
                AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(16, 16),
                BackgroundColor3 = Color3.new(1, 1, 1), Parent = sw,
            }, { corner(8) })
            local obj = {}
            local function render()
                tween(sw, { BackgroundColor3 = state and Theme.Accent or Theme.Off })
                tween(knob, { Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) })
            end
            function obj:Set(v, silent)
                state = v and true or false
                render()
                setFlag(o, state)
                if not silent then fire(o.Callback, state) end
            end
            function obj:Get() return state end
            local b = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), Parent = r })
            b.MouseButton1Click:Connect(function() obj:Set(not state) end)
            obj:Set(state, not o.CallOnLoad)
            return obj
        end

        function Tab:Slider(o)
            o = o or {}
            feature(o.Name)
            local min, max, inc = o.Min or 0, o.Max or 100, o.Increment or 1
            local dec = #(tostring(inc):match("%.(%d+)") or "")
            local value = math.clamp(o.Default or min, min, max)
            local r = row(56)
            text(r, o.Name or "Slider", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(14, 8), Size = UDim2.new(1, -110, 0, 16) })
            local valLbl = text(r, "", 10, Theme.Accent, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 8), Size = UDim2.fromOffset(90, 16), TextXAlignment = Enum.TextXAlignment.Right })
            local track = new("Frame", { Position = UDim2.fromOffset(14, 38), Size = UDim2.new(1, -28, 0, 6), BackgroundColor3 = Theme.Off, Parent = r }, { corner(3) })
            local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent, Parent = track }, { corner(3) })
            new("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(14, 14),
                BackgroundColor3 = Color3.new(1, 1, 1), Parent = fill,
            }, { corner(7), stroke(Theme.Accent, 2, 0) })
            local obj = {}
            function obj:Set(v, silent)
                v = math.clamp(v, min, max)
                v = math.floor((v - min) / inc + 0.5) * inc + min
                v = tonumber(string.format("%." .. dec .. "f", v))
                value = v
                tween(fill, { Size = UDim2.fromScale((v - min) / math.max(max - min, 1e-9), 1) }, 0.06)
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
            local hit = new("TextButton", { BackgroundTransparency = 1, Text = "", Position = UDim2.fromOffset(6, 26), Size = UDim2.new(1, -12, 0, 30), Parent = r })
            hit.InputBegan:Connect(function(i)
                if isPress(i) then
                    dragging = i
                    scroll.ScrollingEnabled = false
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
            local HEAD = 42
            local r = row(HEAD)
            r.ClipsDescendants = true
            text(r, o.Name or "Dropdown", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(14, 0), Size = UDim2.new(0.5, -14, 0, HEAD) })
            local valLbl = text(r, "", 9, Theme.Accent, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -34, 0, 0), Size = UDim2.new(0.5, -30, 0, HEAD), TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd })
            local arrow = text(r, "▼", 8, Theme.Sub, F.Bold, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = UDim2.fromOffset(16, HEAD), TextXAlignment = Enum.TextXAlignment.Center })
            local list = new("ScrollingFrame", {
                BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(10, HEAD), Size = UDim2.new(1, -20, 0, 0),
                CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.Accent, Parent = r,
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
                    tween(b, { BackgroundColor3 = on and Theme.Accent or Color3.fromRGB(38, 24, 30) })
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
                tween(r, { Size = UDim2.new(1, 0, 0, HEAD + (open and (listH() + 10) or 0)) }, 0.2)
                list.Size = UDim2.new(1, -20, 0, listH())
                tween(arrow, { Rotation = open and 180 or 0 }, 0.2)
            end
            local function build()
                for _, c in ipairs(list:GetChildren()) do
                    if c:IsA("TextButton") then c:Destroy() end
                end
                btns = {}
                for _, v in ipairs(opts) do
                    local b = new("TextButton", {
                        Size = UDim2.new(1, -6, 0, 30), BackgroundColor3 = Color3.fromRGB(38, 24, 30), Text = tostring(v),
                        TextSize = 10, TextColor3 = Theme.Text, FontFace = F.Med, AutoButtonColor = false, Parent = list,
                    }, { corner(8) })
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
            local head = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 0, HEAD), Parent = r })
            head.MouseButton1Click:Connect(function() setOpen(not open) end)
            build()
            if o.Default ~= nil then obj:Set(o.Default, true) end
            return obj
        end

        function Tab:Input(o)
            o = o or {}
            feature(o.Name)
            local r = row(42)
            text(r, o.Name or "Input", 11, Theme.Text, F.Bold, { Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -190, 0, 42) })
            local box = new("TextBox", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(156, 28),
                BackgroundColor3 = Color3.fromRGB(24, 14, 18), Text = o.Default or "", PlaceholderText = o.Placeholder or "Type here...",
                PlaceholderColor3 = Theme.Sub, TextColor3 = Theme.Text, TextSize = 10, FontFace = F.Med, ClearTextOnFocus = false, Parent = r,
            }, { corner(8), stroke(Theme.Stroke, 1, 0.4), padding(8, 0, 8, 0) })
            local obj = {}
            function obj:Set(s, silent)
                box.Text = tostring(s)
                setFlag(o, box.Text)
                if not silent then fire(o.Callback, box.Text) end
            end
            function obj:Get() return box.Text end
            box.FocusLost:Connect(function()
                setFlag(o, box.Text)
                fire(o.Callback, box.Text)
            end)
            setFlag(o, box.Text)
            return obj
        end

        return Tab
    end

    ---------------------------------------------------------- floating toggle button
    local floating = new("ImageButton", {
        Name = "Toggle", Position = UDim2.new(0, 14, 0.2, 0), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = Color3.fromRGB(8, 6, 8),
        AutoButtonColor = false, Parent = gui, ZIndex = 20,
    }, { corner(26), stroke(Theme.Accent, 2, 0.1) })
    if cfg.Logo and cfg.Logo ~= "" then
        new("ImageLabel", { BackgroundTransparency = 1, Image = tostring(cfg.Logo), Size = UDim2.new(1, -14, 1, -14), Position = UDim2.fromOffset(7, 7), ZIndex = 21, Parent = floating })
    else
        text(floating, "N", 24, Theme.Text, F.Black, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 21 })
    end

    local visible = true
    function Window:Toggle(state)
        if state == nil then state = not visible end
        visible = state
        if state then
            main.Visible = true
            scale.Scale = 0.92
            tween(scale, { Scale = 1 }, 0.18)
        else
            tween(scale, { Scale = 0.92 }, 0.15)
            task.delay(0.15, function() if not visible then main.Visible = false end end)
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
    makeDraggable(floating, floating, function() Window:Toggle() end)

    closeBtn.MouseButton1Click:Connect(function() Window:Toggle(false) end)
    for n, b in pairs(navButtons) do
        b.MouseButton1Click:Connect(function() show(n, n) end)
    end

    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightControl
    bind(UIS.InputBegan, function(i, gp)
        if not gp and i.KeyCode == toggleKey then Window:Toggle() end
    end)

    function Window:Select(name)
        if Window.Pages["tab:" .. name] then show("tab:" .. name, "Page") else show(name, name) end
    end

    function Window:Destroy()
        for _, c in ipairs(Window._conns) do pcall(function() c:Disconnect() end) end
        gui:Destroy()
    end

    show("Home", "Home")

    ---------------------------------------------------------- intro: gate opens with logo + brand name
    local function playIntro()
        main.Visible = false
        floating.Visible = false
        local brand = cfg.IntroTitle or title
        local messages = cfg.IntroMessages or { "Initializing", "Loading modules", "Preparing interface" }
        local loadTime = cfg.IntroTime or 1.6

        local overlay = new("Frame", { Name = "Gate", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 100, Parent = gui })
        local doors = {}
        for _, isLeft in ipairs({ true, false }) do
            local d = new("Frame", {
                AnchorPoint = Vector2.new(isLeft and 0 or 1, 0), Position = UDim2.fromScale(isLeft and 0 or 1, 0),
                Size = UDim2.fromScale(0.5, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
                Active = true, ZIndex = 100, Parent = overlay,
            })
            new("UIGradient", {
                Color = ColorSequence.new(Color3.fromRGB(6, 4, 6), Color3.fromRGB(52, 8, 18)),
                Rotation = isLeft and 0 or 180, Parent = d,
            })
            -- glowing seam line down the middle
            new("Frame", {
                AnchorPoint = Vector2.new(isLeft and 1 or 0, 0), Position = UDim2.fromScale(isLeft and 1 or 0, 0),
                Size = UDim2.new(0, 2, 1, 0), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 101, Parent = d,
            })
            -- a few faint vertical gate bars
            for k = 1, 4 do
                new("Frame", {
                    Position = UDim2.fromScale(k * 0.2 - 0.1, 0), Size = UDim2.new(0, 1, 1, 0),
                    BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 101, Parent = d,
                })
            end
            doors[isLeft and "L" or "R"] = d
        end

        -- centered content (fades as one unit)
        local center = new("CanvasGroup", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(320, 230),
            BackgroundTransparency = 1, GroupTransparency = 1, ZIndex = 110, Parent = overlay,
        })
        local cScale = new("UIScale", { Scale = 0.8, Parent = center })

        local ring = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(96, 96),
            BackgroundTransparency = 1, ZIndex = 111, Parent = center,
        }, { corner(48) })
        local ringStroke = new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 3, Parent = ring })
        local ringGrad = new("UIGradient", {
            Color = ColorSequence.new(Theme.Accent, Theme.Accent),
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.85), NumberSequenceKeypoint.new(1, 1) }),
            Parent = ringStroke,
        })
        local spin = TweenService:Create(ringGrad, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 })
        spin:Play()

        local logoBox = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(60, 60),
            BackgroundTransparency = 1, ZIndex = 112, Parent = ring,
        })
        if cfg.Logo and cfg.Logo ~= "" then
            new("ImageLabel", { BackgroundTransparency = 1, Image = tostring(cfg.Logo), Size = UDim2.fromScale(1, 1), ZIndex = 113, Parent = logoBox })
        else
            text(logoBox, "N", 40, Theme.Accent, F.Black, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 113 })
        end

        local nameLbl = text(center, "", 24, Theme.Text, F.Black, {
            Position = UDim2.fromOffset(0, 110), Size = UDim2.new(1, 0, 0, 30), TextXAlignment = Enum.TextXAlignment.Center,
            RichText = false, ZIndex = 111,
        })
        text(center, string.upper(cfg.Subtitle or ""), 9, Theme.Accent, F.Bold, {
            Position = UDim2.fromOffset(0, 142), Size = UDim2.new(1, 0, 0, 12), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 111,
        })
        local track = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 176), Size = UDim2.fromOffset(200, 4),
            BackgroundColor3 = Color3.fromRGB(40, 28, 32), BorderSizePixel = 0, ZIndex = 111, Parent = center,
        }, { corner(2) })
        local fill = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 112, Parent = track }, { corner(2) })
        local status = text(center, messages[1] or "", 8, Theme.Sub, F.Med, {
            Position = UDim2.fromOffset(0, 188), Size = UDim2.new(1, 0, 0, 12), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 111,
        })

        task.spawn(function()
            -- 1) logo + name appear
            tween(center, { GroupTransparency = 0 }, 0.45)
            TweenService:Create(cScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
            task.wait(0.35)
            -- typewriter brand name
            local step = math.min(0.06, 0.7 / math.max(#brand, 1))
            for i = 1, #brand do
                nameLbl.Text = brand:sub(1, i)
                task.wait(step)
            end
            -- 2) loading bar + status messages
            TweenService:Create(fill, TweenInfo.new(loadTime, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), { Size = UDim2.fromScale(1, 1) }):Play()
            for i, m in ipairs(messages) do
                status.Text = m .. "..."
                task.wait(loadTime / #messages)
            end
            status.Text = "Ready"
            -- 3) little pulse, then fade the content
            TweenService:Create(cScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.1 }):Play()
            task.wait(0.18)
            tween(center, { GroupTransparency = 1 }, 0.3)
            TweenService:Create(cScale, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.85 }):Play()
            task.wait(0.3)
            spin:Cancel()
            -- 4) the gate opens
            local open = TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
            TweenService:Create(doors.L, open, { Position = UDim2.fromScale(-0.5, 0) }):Play()
            TweenService:Create(doors.R, open, { Position = UDim2.fromScale(1.5, 0) }):Play()
            task.wait(0.35)
            floating.Visible = true
            Window:Toggle(true)
            task.wait(0.55)
            overlay:Destroy()
        end)
    end

    if cfg.Intro == false then
        Window:Toggle(true)
    else
        playIntro()
    end
    return Window
end

return Lib
