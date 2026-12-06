-- =====================================================================
--  YIN HUB UI  (notmine-style black / red UI, WindUI-compatible API)
-- =====================================================================
local YinUI = {}
do
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local Stats = game:GetService("Stats")
    local CoreGui = game:GetService("CoreGui")
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer

    local BRAND = "Yin Hub"
    local LOGO = "rbxassetid://112912821686427"
    local GLOW = "rbxassetid://5028857084"
    local FAST = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local SLOW = TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
    local AY = Enum.AutomaticSize.Y
    local LO = Enum.SortOrder.LayoutOrder

    local ICONS = {
        Search = "rbxassetid://7733911828", Chevron = "rbxassetid://7733717447",
        More = "rbxassetid://7734021300", Menu = "rbxassetid://7733993211",
        User = "rbxassetid://7733954760", Chart = "rbxassetid://7733749837",
        Clock = "rbxassetid://7733734762", Compass = "rbxassetid://7733720755",
        Signal = "rbxassetid://7734058495", Radar = "rbxassetid://7734053426",
        Speed = "rbxassetid://7733799901",
    }

    ------------------------------------------------------------------
    -- Themes
    ------------------------------------------------------------------
    local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end

    local function makeTheme(accent)
        local black, white = rgb(10, 10, 10), rgb(255, 255, 255)
        return {
            Background = black:Lerp(accent, 0.035),
            CardBg = rgb(16, 16, 16):Lerp(accent, 0.05),
            PillBg = rgb(14, 14, 14):Lerp(accent, 0.05),
            SidebarActive = rgb(20, 20, 20):Lerp(accent, 0.13),
            Border = rgb(32, 32, 32):Lerp(accent, 0.10),
            BorderActive = rgb(30, 30, 30):Lerp(accent, 0.45),
            Accent = accent,
            AccentSoft = accent:Lerp(white, 0.4),
            AccentDark = accent:Lerp(black, 0.5),
            TextPrimary = rgb(235, 235, 235),
            TextMuted = rgb(120, 115, 118),
            TextDim = rgb(72, 68, 70),
            Divider = rgb(44, 44, 44):Lerp(accent, 0.10),
            BadgeBg = rgb(24, 24, 24):Lerp(accent, 0.06),
            ToggleOff = rgb(34, 34, 34):Lerp(accent, 0.05),
            KnobOff = rgb(80, 76, 78),
            KnobOn = white,
            Popup = rgb(22, 22, 22):Lerp(accent, 0.06),
        }
    end

    local Themes = {
        Yin = {
            Background = rgb(12, 9, 11), CardBg = rgb(18, 13, 16), PillBg = rgb(16, 12, 14),
            SidebarActive = rgb(27, 16, 19), Border = rgb(36, 24, 28), BorderActive = rgb(90, 36, 42),
            Accent = rgb(246, 92, 82), AccentSoft = rgb(255, 165, 155), AccentDark = rgb(130, 40, 42),
            TextPrimary = rgb(235, 235, 235), TextMuted = rgb(120, 110, 115), TextDim = rgb(72, 64, 68),
            Divider = rgb(48, 36, 40), BadgeBg = rgb(25, 18, 22), ToggleOff = rgb(36, 28, 32),
            KnobOff = rgb(78, 68, 73), KnobOn = rgb(255, 255, 255), Popup = rgb(24, 18, 20),
        },
        Crimson = makeTheme(rgb(220, 38, 70)),
        Violet = makeTheme(rgb(150, 100, 255)),
        Ocean = makeTheme(rgb(70, 150, 255)),
        Emerald = makeTheme(rgb(60, 200, 130)),
        Gold = makeTheme(rgb(240, 180, 60)),
        Mono = makeTheme(rgb(230, 230, 230)),
    }

    local THEME = {}
    local currentTheme = "Yin"
    for k, v in pairs(Themes.Yin) do THEME[k] = v end

    local refreshers = {}
    local function themed(fn)
        refreshers[#refreshers + 1] = fn
        fn()
    end

    function YinUI:SetTheme(name)
        if not Themes[name] then name = "Yin" end
        currentTheme = name
        for k, v in pairs(Themes[name]) do THEME[k] = v end
        for _, fn in ipairs(refreshers) do pcall(fn) end
    end
    function YinUI:GetCurrentTheme() return currentTheme end
    function YinUI:GetThemes() return Themes end

    ------------------------------------------------------------------
    -- Helpers
    ------------------------------------------------------------------
    local Connections = {}
    local Listening = false

    local function new(class, props, parent)
        local o = Instance.new(class)
        for k, v in pairs(props) do o[k] = v end
        if parent then o.Parent = parent end
        return o
    end
    local function F(props, parent)
        props.BorderSizePixel = 0
        if props.BackgroundColor3 == nil and props.BackgroundTransparency == nil then
            props.BackgroundColor3 = THEME.CardBg
        end
        return new("Frame", props, parent)
    end
    local function T(props, parent)
        props.BackgroundTransparency = 1
        props.Font = props.Font or Enum.Font.Gotham
        props.TextSize = props.TextSize or 11
        props.TextColor3 = props.TextColor3 or THEME.TextPrimary
        props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
        props.TextYAlignment = props.TextYAlignment or Enum.TextYAlignment.Center
        return new("TextLabel", props, parent)
    end
    local function B(props, parent)
        props.Text = props.Text or ""
        props.AutoButtonColor = false
        props.BorderSizePixel = 0
        props.Font = props.Font or Enum.Font.GothamMedium
        props.TextSize = props.TextSize or 11
        props.TextColor3 = props.TextColor3 or THEME.TextPrimary
        return new("TextButton", props, parent)
    end
    local function corner(o, r) return new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
    local function stroke(o, t, c)
        return new("UIStroke", {
            Thickness = t or 1, Color = c or THEME.Border, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, o)
    end
    local function pad(o, t, b, l, r)
        return new("UIPadding", {
            PaddingTop = UDim.new(0, t), PaddingBottom = UDim.new(0, b),
            PaddingLeft = UDim.new(0, l), PaddingRight = UDim.new(0, r),
        }, o)
    end
    local function vlist(o, gap)
        return new("UIListLayout", { Padding = UDim.new(0, gap or 0), SortOrder = LO }, o)
    end
    local function setp(o, props, animate)
        if animate then
            TweenService:Create(o, FAST, props):Play()
        else
            for k, v in pairs(props) do o[k] = v end
        end
    end
    local function safe(fn, ...)
        if type(fn) ~= "function" then return end
        local args = table.pack(...)
        task.spawn(function()
            local ok, err = pcall(fn, table.unpack(args, 1, args.n))
            if not ok then warn("[Yin Hub] " .. tostring(err)) end
        end)
    end
    local function isPress(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
    end
    local function isMove(i)
        return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
    end
    local KeyShort = {
        LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl",
        LeftAlt = "LAlt", RightAlt = "RAlt", Backspace = "Bksp", Return = "Enter",
    }
    local function shortKey(n) return KeyShort[n] or n end

    ------------------------------------------------------------------
    -- Icons: WindUI (Lucide) icon set loaded in background, with fallbacks
    ------------------------------------------------------------------
    local function httpGet(url)
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok and type(res) == "string" and #res > 0 then return res end
        local req = request or http_request or (syn and syn.request)
        if req then
            local ok2, r = pcall(req, { Url = url })
            if ok2 and r and r.Body then return r.Body end
        end
        return nil
    end

    local WindIcon
    local iconTargets = {}
    local applyIcon
    task.spawn(function()
        pcall(function()
            local body = httpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua")
            if not body then return end
            local lib = loadstring(body)()
            local candidates = {
                function() return lib.Creator.Icon end,
                function() return lib.Icons.Icon end,
                function() return lib.Icon end,
            }
            for _, get in ipairs(candidates) do
                local ok, fn = pcall(get)
                if ok and type(fn) == "function" then
                    WindIcon = fn
                    break
                end
            end
        end)
        if WindIcon then
            for _, t in ipairs(iconTargets) do
                if t.img and t.img.Parent and applyIcon then pcall(applyIcon, t.img, t.name, true) end
            end
        end
    end)

    local FallbackIcons = {
        ["zap"] = "rbxassetid://7733799901", ["sword"] = "rbxassetid://7734053426",
        ["eye"] = "rbxassetid://7733774602", ["pen-tool"] = "rbxassetid://7733720755",
        ["users"] = "rbxassetid://7733954760", ["list"] = "rbxassetid://7734056411",
        ["shopping-cart"] = "rbxassetid://7733942651", ["server"] = "rbxassetid://7733765307",
        ["settings"] = "rbxassetid://7733964719", ["chevron-down"] = ICONS.Chevron,
        ["search"] = ICONS.Search, ["user"] = ICONS.User,
    }

    local function resolveIcon(name)
        if type(name) ~= "string" or name == "" then return nil end
        if name:find("rbxassetid://", 1, true) then return { Image = name } end
        if tonumber(name) then return { Image = "rbxassetid://" .. name } end
        if WindIcon then
            local ok, a, b = pcall(WindIcon, name)
            if ok and a then
                if type(a) == "string" then
                    local data = type(b) == "table" and b or nil
                    return {
                        Image = a,
                        Size = data and (data.ImageRectSize or data.Size),
                        Pos = data and (data.ImageRectPosition or data.ImageRectOffset or data.Position),
                    }
                elseif type(a) == "table" then
                    local data = type(a[2]) == "table" and a[2] or a
                    local img = a.Image or a[1]
                    if type(img) == "string" then
                        return {
                            Image = img,
                            Size = data.ImageRectSize or data.Size,
                            Pos = data.ImageRectPosition or data.ImageRectOffset or data.Position,
                        }
                    end
                end
            end
        end
        if FallbackIcons[name] then return { Image = FallbackIcons[name] } end
        return nil
    end

    applyIcon = function(img, name, noRegister)
        if not noRegister then iconTargets[#iconTargets + 1] = { img = img, name = name } end
        local r = resolveIcon(name)
        if not r then
            img.Visible = false
            return false
        end
        img.Image = r.Image
        if typeof(r.Size) == "Vector2" then
            img.ImageRectSize = r.Size
            img.ImageRectOffset = typeof(r.Pos) == "Vector2" and r.Pos or Vector2.zero
        else
            img.ImageRectSize = Vector2.zero
            img.ImageRectOffset = Vector2.zero
        end
        img.Visible = true
        return true
    end

    ------------------------------------------------------------------
    -- Root ScreenGui (same parent logic as notmine)
    ------------------------------------------------------------------
    local rootParent = (gethui and gethui()) or (run_secure and CoreGui) or LP:WaitForChild("PlayerGui")
    pcall(function()
        local old = rootParent:FindFirstChild("YinHubUI")
        if old then old:Destroy() end
    end)
    local Gui = new("ScreenGui", {
        Name = "YinHubUI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 100,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    Gui.Parent = rootParent

    ------------------------------------------------------------------
    -- Notifications
    ------------------------------------------------------------------
    local NotifyHolder = new("Frame", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -14, 1, -14), Size = UDim2.new(0, 250, 1, -28), ZIndex = 50,
    }, Gui)
    new("UIListLayout", {
        Padding = UDim.new(0, 6), SortOrder = LO, VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
    }, NotifyHolder)
    local notifyN = 0

    function YinUI:Notify(o)
        o = o or {}
        notifyN = notifyN + 1
        local toast = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundColor3 = THEME.CardBg,
            LayoutOrder = notifyN, ZIndex = 51,
        }, NotifyHolder)
        corner(toast, 8)
        local st = stroke(toast, 1, THEME.BorderActive)
        pad(toast, 9, 10, 12, 12)
        vlist(toast, 2)
        local tl = T({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Title or BRAND),
            Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = THEME.Accent, TextWrapped = true,
            LayoutOrder = 1, ZIndex = 52,
        }, toast)
        local cl
        if o.Content and o.Content ~= "" then
            cl = T({
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Content), TextSize = 11,
                TextColor3 = THEME.TextMuted, TextWrapped = true, LayoutOrder = 2, ZIndex = 52,
            }, toast)
        end
        task.delay(o.Duration or 3, function()
            if not toast.Parent then return end
            TweenService:Create(toast, FAST, { BackgroundTransparency = 1 }):Play()
            TweenService:Create(st, FAST, { Transparency = 1 }):Play()
            TweenService:Create(tl, FAST, { TextTransparency = 1 }):Play()
            if cl then TweenService:Create(cl, FAST, { TextTransparency = 1 }):Play() end
            task.delay(0.22, function() toast:Destroy() end)
        end)
    end

    ------------------------------------------------------------------
    -- Popup menu (same look as notmine's "..." dropdown), used for all dropdowns
    ------------------------------------------------------------------
    local ActivePopup = nil
    local function closePopup()
        if ActivePopup then
            pcall(function() ActivePopup.Blocker:Destroy() end)
            pcall(function() ActivePopup.Frame:Destroy() end)
            ActivePopup = nil
        end
    end

    local function showPopup(anchor, options, current, onPick, width)
        local same = ActivePopup and ActivePopup.Anchor == anchor
        closePopup()
        if same then return end
        local n = #options
        if n == 0 then return end
        width = width or 120
        local h = math.min(n * 25 + 8, 190)

        local blocker = B({
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 199,
        }, Gui)
        blocker.MouseButton1Click:Connect(closePopup)

        local abs, asz = anchor.AbsolutePosition, anchor.AbsoluteSize
        local vp = Gui.AbsoluteSize
        local x = math.clamp(abs.X + asz.X - width, 4, math.max(4, vp.X - width - 4))
        local y = abs.Y + asz.Y + 3
        if y + h > vp.Y - 4 then y = math.max(4, abs.Y - h - 3) end

        local frame = new("ScrollingFrame", {
            Size = UDim2.new(0, width, 0, h), Position = UDim2.fromOffset(x, y), BackgroundColor3 = THEME.Popup,
            BorderSizePixel = 0, ZIndex = 200, ScrollBarThickness = 2, ScrollBarImageColor3 = THEME.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = AY,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        }, Gui)
        corner(frame, 6)
        stroke(frame, 1)
        pad(frame, 3, 3, 5, 5)
        vlist(frame, 1)

        for i, opt in ipairs(options) do
            local selected = (opt == current)
            local btn = B({
                Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = i, ZIndex = 201,
                Text = " " .. tostring(opt), TextSize = 10.5, TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = selected and THEME.Accent or THEME.TextPrimary, TextTruncate = Enum.TextTruncate.AtEnd,
            }, frame)
            btn.MouseEnter:Connect(function() btn.TextColor3 = THEME.Accent end)
            btn.MouseLeave:Connect(function()
                btn.TextColor3 = selected and THEME.Accent or THEME.TextPrimary
            end)
            btn.MouseButton1Click:Connect(function()
                closePopup()
                safe(onPick, opt)
            end)
        end
        ActivePopup = { Anchor = anchor, Frame = frame, Blocker = blocker }
    end

    ------------------------------------------------------------------
    -- Cards / rows
    ------------------------------------------------------------------
    local Container = {}
    Container.__index = Container

    local function lockScroll(tab, on)
        if tab.Col1 then tab.Col1.ScrollingEnabled = not on end
        if tab.Col2 then tab.Col2.ScrollingEnabled = not on end
    end

    local function makeCard(tab, title)
        local idx = (tab.ColRows[1] <= tab.ColRows[2]) and 1 or 2
        local col = (idx == 1) and tab.Col1 or tab.Col2
        tab.ColRows[idx] = tab.ColRows[idx] + 2
        tab.ColOrder[idx] = tab.ColOrder[idx] + 1

        local card = { Order = 0, Tab = tab, Col = idx }
        local f = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, LayoutOrder = tab.ColOrder[idx],
        }, col)
        corner(f, 8)
        local st = stroke(f, 0.8)
        pad(f, 11, 13, 12, 12)
        vlist(f, 10)
        local tl, chev
        if title and title ~= "" then
            local header = F({ Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = 0 }, f)
            tl = T({
                Size = UDim2.new(1, -20, 1, 0), Text = tostring(title), Font = Enum.Font.GothamBold, TextSize = 12,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, header)
            chev = new("ImageLabel", {
                Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(1, -12, 0.5, -6), BackgroundTransparency = 1,
                Image = ICONS.Chevron, ImageColor3 = THEME.Accent,
            }, header)
        end
        card.Frame = f
        themed(function()
            f.BackgroundColor3 = THEME.CardBg
            st.Color = THEME.Border
            if tl then tl.TextColor3 = THEME.TextPrimary end
            if chev then chev.ImageColor3 = THEME.Accent end
        end)
        tab.Cards[#tab.Cards + 1] = card
        return card
    end

    local function nextOrder(card)
        card.Order = card.Order + 1
        card.Tab.ColRows[card.Col] = card.Tab.ColRows[card.Col] + 1
        return card.Order
    end

    local function makeRow(card, title, desc, rightW)
        local row = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1,
            LayoutOrder = nextOrder(card),
        }, card.Frame)
        vlist(row, 6)
        local head = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1, LayoutOrder = 1,
        }, row)
        local hit = B({ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, head)
        local texts = F({
            Size = UDim2.new(1, -((rightW or 0) + 8), 0, 0), AutomaticSize = AY, BackgroundTransparency = 1,
        }, head)
        vlist(texts, 1)
        local t = T({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(title or ""), TextWrapped = true,
            Font = Enum.Font.GothamMedium, TextSize = 11, LayoutOrder = 1,
        }, texts)
        new("UISizeConstraint", { MinSize = Vector2.new(0, 21) }, t)
        local d
        if desc and desc ~= "" then
            d = T({
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(desc), TextWrapped = true,
                TextSize = 9, LayoutOrder = 2,
            }, texts)
        end
        themed(function()
            t.TextColor3 = THEME.TextPrimary
            if d then d.TextColor3 = THEME.TextMuted end
        end)
        local tab = card.Tab
        tab.Rows[#tab.Rows + 1] = {
            Frame = row, Card = card, Name = (tostring(title or "") .. " " .. tostring(desc or "")):lower(),
        }
        return row, head, t, hit
    end

    function Container:_card()
        if self.IsSection then return self.Card end
        local tab = self.Tab
        if tab._loose and tab._loose.Order >= 8 then tab._loose = nil end
        if not tab._loose then
            tab._looseCount = tab._looseCount + 1
            tab._loose = makeCard(tab, tab._looseCount == 1 and tab.TitleText or nil)
        end
        return tab._loose
    end

    function Container:Section(o)
        if self.IsSection then return self end
        o = o or {}
        local card = makeCard(self.Tab, o.Title)
        self.Tab._loose = nil
        return setmetatable({ IsSection = true, Card = card, Tab = self.Tab }, Container)
    end

    function Container:Divider()
        if not self.IsSection then
            self.Tab._loose = nil
            return
        end
        local card = self.Card
        local line = F({
            Size = UDim2.new(1, 0, 0, 1), LayoutOrder = nextOrder(card), BackgroundColor3 = THEME.Divider,
        }, card.Frame)
        themed(function() line.BackgroundColor3 = THEME.Divider end)
    end

    local function makeTrack(parent, order, tab)
        local hit = B({ Size = UDim2.new(1, 0, 0, 18), LayoutOrder = order, BackgroundTransparency = 1 }, parent)
        local bar = F({
            Size = UDim2.new(1, 0, 0, 5), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
            BackgroundColor3 = THEME.ToggleOff,
        }, hit)
        corner(bar, 3)
        local fill = F({ Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = THEME.Accent }, bar)
        corner(fill, 3)
        local knob = F({
            Size = UDim2.new(0, 12, 0, 12), AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = THEME.KnobOn,
        }, bar)
        corner(knob, 6)
        local t = { Hit = hit, Alpha = 0 }
        function t:SetAlpha(a)
            a = math.clamp(a, 0, 1)
            t.Alpha = a
            fill.Size = UDim2.new(a, 0, 1, 0)
            knob.Position = UDim2.new(a, 0, 0.5, 0)
        end
        themed(function()
            bar.BackgroundColor3 = THEME.ToggleOff
            fill.BackgroundColor3 = THEME.Accent
        end)
        local dragging = false
        local function fromInput(pos)
            local w = bar.AbsoluteSize.X
            if w <= 0 then return end
            local a = math.clamp((pos.X - bar.AbsolutePosition.X) / w, 0, 1)
            if t.OnChange then t.OnChange(a) end
        end
        hit.InputBegan:Connect(function(i)
            if isPress(i) then
                dragging = true
                lockScroll(tab, true)
                fromInput(i.Position)
            end
        end)
        Connections[#Connections + 1] = UserInputService.InputChanged:Connect(function(i)
            if dragging and isMove(i) then fromInput(i.Position) end
        end)
        Connections[#Connections + 1] = UserInputService.InputEnded:Connect(function(i)
            if dragging and isPress(i) then
                dragging = false
                lockScroll(tab, false)
            end
        end)
        return t
    end

    ------------------------------------------------------------------
    -- Elements
    ------------------------------------------------------------------
    function Container:Toggle(o)
        o = o or {}
        local card = self:_card()
        local row, head, _, hit = makeRow(card, o.Title, o.Desc, 84)
        hit:Destroy()

        local state = false
        if o.Value ~= nil then state = o.Value and true or false
        elseif o.Default ~= nil then state = o.Default and true or false end
        local boundKey = nil
        if type(o.Key) == "string" then pcall(function() boundKey = Enum.KeyCode[o.Key] end) end

        local badge = new("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 18, 0, 14), AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -58, 0.5, 0), BackgroundColor3 = THEME.BadgeBg, BorderSizePixel = 0,
            Text = boundKey and shortKey(boundKey.Name) or "", Visible = (boundKey ~= nil),
            Font = Enum.Font.GothamBold, TextSize = 8.5, TextColor3 = THEME.TextMuted,
        }, head)
        corner(badge, 3)
        local bs = stroke(badge, 0.8)
        pad(badge, 0, 0, 4, 4)

        local optBtn = new("ImageButton", {
            Size = UDim2.new(0, 13, 0, 13), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -39, 0.5, 0),
            BackgroundTransparency = 1, Image = ICONS.More, ImageColor3 = THEME.TextDim,
        }, head)

        local sw = B({
            Size = UDim2.new(0, 32, 0, 16), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            BackgroundColor3 = THEME.ToggleOff,
        }, head)
        corner(sw, 8)
        local knob = F({
            Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(0, 2, 0.5, -6), BackgroundColor3 = THEME.KnobOff,
        }, sw)
        corner(knob, 6)

        local obj = { Value = state }
        local function render(animate)
            setp(sw, { BackgroundColor3 = state and THEME.Accent or THEME.ToggleOff }, animate)
            setp(knob, {
                BackgroundColor3 = state and THEME.KnobOn or THEME.KnobOff,
                Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
            }, animate)
        end
        themed(function()
            render(false)
            badge.BackgroundColor3 = THEME.BadgeBg
            badge.TextColor3 = THEME.TextMuted
            bs.Color = THEME.Border
            optBtn.ImageColor3 = THEME.TextDim
        end)
        local function setState(v, fire)
            state = v and true or false
            obj.Value = state
            render(true)
            if fire then safe(o.Callback, state) end
        end
        sw.MouseButton1Click:Connect(function() setState(not state, true) end)

        optBtn.MouseEnter:Connect(function() setp(optBtn, { ImageColor3 = THEME.TextPrimary }, true) end)
        optBtn.MouseLeave:Connect(function() setp(optBtn, { ImageColor3 = THEME.TextDim }, true) end)

        local conn
        local function startBind()
            if conn then conn:Disconnect() conn = nil end
            Listening = true
            badge.Visible = true
            badge.Text = "..."
            badge.TextColor3 = THEME.Accent
            conn = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
                if input.KeyCode == Enum.KeyCode.Escape then
                    boundKey = nil
                    badge.Text = "-"
                else
                    boundKey = input.KeyCode
                    badge.Text = shortKey(input.KeyCode.Name)
                end
                badge.TextColor3 = THEME.TextMuted
                conn:Disconnect()
                conn = nil
                task.delay(0.15, function() Listening = false end)
            end)
        end
        optBtn.MouseButton1Click:Connect(function()
            badge.Visible = true
            showPopup(optBtn, { "Bind Key", "Reset Value" }, nil, function(choice)
                if choice == "Bind Key" then
                    startBind()
                else
                    boundKey = nil
                    badge.Text = "-"
                end
            end, 115)
        end)
        Connections[#Connections + 1] = UserInputService.InputBegan:Connect(function(input, gp)
            if gp or Listening or not boundKey then return end
            if input.KeyCode == boundKey then setState(not state, true) end
        end)

        function obj:Set(v) setState(v, false) end
        obj.SetValue = obj.Set
        return obj
    end

    function Container:Slider(o)
        o = o or {}
        local card = self:_card()
        local min, max, def, step = 0, 100, 0, 1
        local v = o.Value
        if type(v) == "table" then
            min, max = v.Min or 0, v.Max or 100
            def = v.Default or min
            step = v.Step or o.Step or 1
        else
            min, max = o.Min or 0, o.Max or 100
            def = tonumber(v) or o.Default or min
            step = o.Step or 1
        end
        if step <= 0 then step = 1 end
        local value = math.clamp(def, min, max)

        local row, head = makeRow(card, o.Title, o.Desc, 58)
        local valLbl = T({
            Size = UDim2.new(0, 54, 0, 16), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            TextXAlignment = Enum.TextXAlignment.Right, Font = Enum.Font.GothamBold, TextSize = 10.5,
            TextColor3 = THEME.Accent,
        }, head)
        local tr = makeTrack(row, 2, self.Tab)
        themed(function() valLbl.TextColor3 = THEME.Accent end)

        local function display()
            if step % 1 == 0 then
                valLbl.Text = tostring(math.floor(value + 0.5))
            else
                valLbl.Text = string.format("%.2f", value)
            end
            tr:SetAlpha(max > min and (value - min) / (max - min) or 0)
        end
        display()

        tr.OnChange = function(a)
            local raw = min + a * (max - min)
            local snapped = math.floor(raw / step + 0.5) * step
            snapped = math.clamp(snapped, min, max)
            if step % 1 ~= 0 then snapped = tonumber(string.format("%.4f", snapped)) end
            if snapped ~= value then
                value = snapped
                display()
                safe(o.Callback, value)
            end
        end

        local obj = { Value = value }
        function obj:Set(x)
            value = math.clamp(tonumber(x) or min, min, max)
            obj.Value = value
            display()
        end
        obj.SetValue = obj.Set
        return obj
    end

    function Container:Button(o)
        o = o or {}
        local card = self:_card()
        local row = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1,
            LayoutOrder = nextOrder(card),
        }, card.Frame)
        vlist(row, 3)
        local tab = card.Tab
        tab.Rows[#tab.Rows + 1] = {
            Frame = row, Card = card, Name = (tostring(o.Title or "") .. " " .. tostring(o.Desc or "")):lower(),
        }
        local btn = B({
            Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = THEME.BadgeBg, LayoutOrder = 1,
        }, row)
        corner(btn, 6)
        local st = stroke(btn, 0.8)
        local icon = new("ImageLabel", {
            Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 10, 0.5, -7), BackgroundTransparency = 1,
            ImageColor3 = THEME.Accent,
        }, btn)
        local hasIcon = o.Icon and applyIcon(icon, o.Icon)
        if not hasIcon then icon.Visible = false end
        local lbl = T({
            Size = UDim2.new(1, hasIcon and -36 or -16, 1, 0), Position = UDim2.new(0, hasIcon and 32 or 8, 0, 0),
            Text = tostring(o.Title or ""), Font = Enum.Font.GothamMedium, TextSize = 11,
            TextXAlignment = hasIcon and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, btn)
        local d
        if o.Desc and o.Desc ~= "" then
            d = T({
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Desc), TextWrapped = true,
                TextSize = 9, LayoutOrder = 2,
            }, row)
        end
        themed(function()
            btn.BackgroundColor3 = THEME.BadgeBg
            st.Color = THEME.Border
            icon.ImageColor3 = THEME.Accent
            lbl.TextColor3 = THEME.TextPrimary
            if d then d.TextColor3 = THEME.TextMuted end
        end)
        btn.MouseEnter:Connect(function() setp(st, { Color = THEME.BorderActive }, true) end)
        btn.MouseLeave:Connect(function() setp(st, { Color = THEME.Border }, true) end)
        btn.MouseButton1Click:Connect(function()
            btn.BackgroundColor3 = THEME.SidebarActive
            TweenService:Create(btn, SLOW, { BackgroundColor3 = THEME.BadgeBg }):Play()
            safe(o.Callback)
        end)
        local obj = {}
        function obj:SetTitle(s) lbl.Text = tostring(s) end
        function obj:SetDesc(s) if d then d.Text = tostring(s) end end
        return obj
    end

    function Container:Paragraph(o)
        o = o or {}
        local card = self:_card()
        local row = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1,
            LayoutOrder = nextOrder(card),
        }, card.Frame)
        vlist(row, 5)
        local tab = card.Tab
        tab.Rows[#tab.Rows + 1] = {
            Frame = row, Card = card, Name = (tostring(o.Title or "") .. " " .. tostring(o.Desc or "")):lower(),
        }
        local t = T({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Title or ""),
            Font = Enum.Font.GothamBold, TextSize = 11, TextWrapped = true, LayoutOrder = 1,
        }, row)
        local d = T({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Desc or ""), TextSize = 9,
            TextWrapped = true, LayoutOrder = 2, TextSelectable = true,
        }, row)
        themed(function()
            t.TextColor3 = THEME.TextPrimary
            d.TextColor3 = THEME.TextMuted
        end)
        if type(o.Buttons) == "table" and #o.Buttons > 0 then
            local bar = F({ Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, LayoutOrder = 3 }, row)
            new("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = LO,
            }, bar)
            for i, bd in ipairs(o.Buttons) do
                local b = B({
                    Size = UDim2.new(0, 70, 1, 0), BackgroundColor3 = THEME.BadgeBg,
                    Text = tostring(bd.Title or "Button"), LayoutOrder = i, TextSize = 10.5,
                }, bar)
                corner(b, 6)
                local st = stroke(b, 0.8)
                themed(function()
                    b.BackgroundColor3 = THEME.BadgeBg
                    b.TextColor3 = THEME.TextPrimary
                    st.Color = THEME.Border
                end)
                b.MouseButton1Click:Connect(function() safe(bd.Callback) end)
            end
        end
        local obj = {}
        function obj:SetTitle(s) t.Text = tostring(s) end
        function obj:SetDesc(s) d.Text = tostring(s) end
        return obj
    end

    function Container:Input(o)
        o = o or {}
        local card = self:_card()
        local row = makeRow(card, o.Title, o.Desc, 0)
        local box = new("TextBox", {
            Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = THEME.BadgeBg, BorderSizePixel = 0, LayoutOrder = 2,
            Text = tostring(o.Value or o.Default or ""), PlaceholderText = tostring(o.Placeholder or ""),
            ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = THEME.TextPrimary, PlaceholderColor3 = THEME.TextMuted,
        }, row)
        corner(box, 6)
        local st = stroke(box, 0.8)
        pad(box, 0, 0, 8, 8)
        themed(function()
            box.BackgroundColor3 = THEME.BadgeBg
            box.TextColor3 = THEME.TextPrimary
            box.PlaceholderColor3 = THEME.TextMuted
            st.Color = THEME.Border
        end)
        box.Focused:Connect(function() setp(st, { Color = THEME.Accent }, true) end)
        box.FocusLost:Connect(function()
            setp(st, { Color = THEME.Border }, true)
            safe(o.Callback, box.Text)
        end)
        local obj = { Value = box.Text }
        function obj:Set(s) box.Text = tostring(s or "") end
        obj.SetValue = obj.Set
        return obj
    end

    -- Dropdown: value button + notmine-style popup menu
    function Container:Dropdown(o)
        o = o or {}
        local card = self:_card()
        local row, head, _, hit = makeRow(card, o.Title, o.Desc, 124)
        hit:Destroy()
        local values = o.Values or {}
        local value = o.Value

        local btn = B({
            Size = UDim2.new(0, 118, 0, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            BackgroundColor3 = THEME.BadgeBg,
        }, head)
        corner(btn, 5)
        local st = stroke(btn, 0.8)
        local valLbl = T({
            Size = UDim2.new(1, -24, 1, 0), Position = UDim2.new(0, 8, 0, 0), Font = Enum.Font.GothamMedium,
            TextSize = 10.5, TextTruncate = Enum.TextTruncate.AtEnd,
        }, btn)
        local chev = new("ImageLabel", {
            Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(1, -16, 0.5, -5), BackgroundTransparency = 1,
            ImageColor3 = THEME.TextMuted,
        }, btn)
        applyIcon(chev, "chevron-down")

        local obj = { Value = value }
        local function label()
            if value == nil or value == "" then
                valLbl.Text = "Select"
                valLbl.TextColor3 = THEME.TextMuted
            else
                valLbl.Text = tostring(value)
                valLbl.TextColor3 = THEME.Accent
            end
        end
        themed(function()
            btn.BackgroundColor3 = THEME.BadgeBg
            st.Color = THEME.Border
            chev.ImageColor3 = THEME.TextMuted
            label()
        end)
        btn.MouseEnter:Connect(function() setp(st, { Color = THEME.BorderActive }, true) end)
        btn.MouseLeave:Connect(function() setp(st, { Color = THEME.Border }, true) end)
        btn.MouseButton1Click:Connect(function()
            showPopup(btn, values, value, function(v)
                value = v
                obj.Value = v
                label()
                safe(o.Callback, v)
            end, math.max(btn.AbsoluteSize.X, 130))
        end)

        function obj:Refresh(newValues, keep)
            values = newValues or {}
            if keep ~= true then
                value = nil
            else
                local found = false
                for _, v in ipairs(values) do if v == value then found = true break end end
                if not found then value = nil end
            end
            obj.Value = value
            label()
        end
        function obj:SetValue(v)
            value = v
            obj.Value = v
            label()
        end
        obj.Select = obj.SetValue
        obj.Set = obj.SetValue
        return obj
    end

    function Container:Colorpicker(o)
        o = o or {}
        local card = self:_card()
        local color = o.Default or o.Value or Color3.new(1, 1, 1)
        local h, s, v = color:ToHSV()
        local row, head, _, hit = makeRow(card, o.Title, o.Desc, 44)
        local swatch = F({
            Size = UDim2.new(0, 34, 0, 18), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            BackgroundColor3 = color,
        }, head)
        corner(swatch, 5)
        local sst = stroke(swatch, 1)
        themed(function() sst.Color = THEME.Border end)

        local panel = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1, LayoutOrder = 2,
            Visible = false,
        }, row)
        vlist(panel, 6)

        local tracks = {}
        local names = { "H", "S", "V" }
        local function push(fire)
            color = Color3.fromHSV(h, s, v)
            swatch.BackgroundColor3 = color
            if fire then safe(o.Callback, color) end
        end
        for i, nm in ipairs(names) do
            local line = F({ Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = i }, panel)
            local lb = T({
                Size = UDim2.new(0, 14, 1, 0), Text = nm, Font = Enum.Font.GothamBold, TextSize = 10,
                TextColor3 = THEME.TextMuted,
            }, line)
            themed(function() lb.TextColor3 = THEME.TextMuted end)
            local tr = makeTrack(line, 1, self.Tab)
            tr.Hit.Position = UDim2.new(0, 20, 0, 0)
            tr.Hit.Size = UDim2.new(1, -20, 1, 0)
            tracks[i] = tr
            tr.OnChange = function(a)
                if i == 1 then h = a elseif i == 2 then s = a else v = a end
                tr:SetAlpha(a)
                push(true)
            end
        end
        local function syncTracks()
            tracks[1]:SetAlpha(h)
            tracks[2]:SetAlpha(s)
            tracks[3]:SetAlpha(v)
        end
        syncTracks()
        hit.MouseButton1Click:Connect(function() panel.Visible = not panel.Visible end)

        local obj = { Value = color }
        function obj:Set(c)
            if typeof(c) ~= "Color3" then return end
            h, s, v = c:ToHSV()
            syncTracks()
            push(false)
            obj.Value = c
        end
        obj.SetValue = obj.Set
        return obj
    end

    function Container:Keybind(o)
        o = o or {}
        local card = self:_card()
        local key = tostring(o.Value or o.Default or "None")
        local row, head, _, hit = makeRow(card, o.Title, o.Desc, 74)
        local btn = B({
            Size = UDim2.new(0, 66, 0, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            BackgroundColor3 = THEME.BadgeBg, Text = shortKey(key), Font = Enum.Font.GothamBold, TextSize = 10,
            TextColor3 = THEME.TextMuted,
        }, head)
        corner(btn, 5)
        local st = stroke(btn, 0.8)
        themed(function()
            btn.BackgroundColor3 = THEME.BadgeBg
            btn.TextColor3 = THEME.TextMuted
            st.Color = THEME.Border
        end)
        local conn
        local function startListen()
            if conn then return end
            Listening = true
            btn.Text = "..."
            btn.TextColor3 = THEME.Accent
            conn = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
                if input.KeyCode ~= Enum.KeyCode.Escape then
                    key = input.KeyCode.Name
                    safe(o.Callback, key)
                end
                btn.Text = shortKey(key)
                btn.TextColor3 = THEME.TextMuted
                conn:Disconnect()
                conn = nil
                task.delay(0.15, function() Listening = false end)
            end)
        end
        btn.MouseButton1Click:Connect(startListen)
        hit.MouseButton1Click:Connect(startListen)
        local obj = { Value = key }
        function obj:Set(k) key = tostring(k); btn.Text = shortKey(key); obj.Value = key end
        obj.SetValue = obj.Set
        return obj
    end

    ------------------------------------------------------------------
    -- HUD watermark (notmine)
    ------------------------------------------------------------------
    local function buildHud(brand, logo)
        local Hud = new("Frame", {
            Name = "HudContainer", Size = UDim2.new(0, 600, 0, 50), Position = UDim2.new(0, 16, 0, 48),
            BackgroundTransparency = 1,
        }, Gui)
        new("UIListLayout", { SortOrder = LO, Padding = UDim.new(0, 4) }, Hud)

        local function hudRow(name, order)
            local r = new("Frame", {
                Name = name, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = order,
            }, Hud)
            new("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal, SortOrder = LO,
                VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 5),
            }, r)
            return r
        end
        local TopRow, BottomRow = hudRow("TopRow", 1), hudRow("BottomRow", 2)

        local function pill(parent, order)
            local p = new("Frame", {
                AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = THEME.PillBg,
                BorderSizePixel = 0, LayoutOrder = order,
            }, parent)
            corner(p, 5)
            local st = stroke(p, 1)
            new("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, p)
            new("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal, SortOrder = LO,
                VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 5),
            }, p)
            themed(function()
                p.BackgroundColor3 = THEME.PillBg
                st.Color = THEME.Border
            end)
            return p
        end
        local function divider(parent, order)
            local d = new("Frame", {
                Size = UDim2.new(0, 1, 0, 10), BackgroundColor3 = THEME.Divider, BorderSizePixel = 0, LayoutOrder = order,
            }, parent)
            themed(function() d.BackgroundColor3 = THEME.Divider end)
        end
        local function text(parent, str, order)
            return new("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), BackgroundTransparency = 1,
                Text = str, Font = Enum.Font.GothamMedium, TextSize = 10.5, TextColor3 = THEME.TextPrimary,
                LayoutOrder = order,
            }, parent)
        end
        local function smallIcon(parent, id, order)
            local i = new("ImageLabel", {
                Size = UDim2.new(0, 11, 0, 11), BackgroundTransparency = 1, Image = id,
                ScaleType = Enum.ScaleType.Fit, ImageColor3 = THEME.Accent, LayoutOrder = order,
            }, parent)
            themed(function() i.ImageColor3 = THEME.Accent end)
            return i
        end

        -- brand pill
        local bp = pill(TopRow, 1)
        local wrap = new("Frame", {
            Size = UDim2.new(0, 20, 0, 20), BackgroundTransparency = 1, LayoutOrder = 1,
        }, bp)
        local hg = new("ImageLabel", {
            Size = UDim2.new(2, 0, 2, 0), Position = UDim2.new(-0.5, 0, -0.5, 0), BackgroundTransparency = 1,
            Image = GLOW, ImageTransparency = 0.65, ZIndex = 1,
        }, wrap)
        local hl = new("ImageLabel", {
            Size = UDim2.new(1.35, 0, 1.35, 0), Position = UDim2.new(-0.175, 0, -0.175, 0), BackgroundTransparency = 1,
            Image = logo, ScaleType = Enum.ScaleType.Fit, ZIndex = 2,
        }, wrap)
        divider(bp, 2)
        local bt = text(bp, string.lower(brand), 3)
        local btg = new("UIGradient", {}, bt)
        themed(function()
            hg.ImageColor3 = THEME.Accent
            btg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, THEME.AccentSoft), ColorSequenceKeypoint.new(1, THEME.Accent),
            })
        end)

        -- stats pill
        local sp = pill(TopRow, 2)
        smallIcon(sp, ICONS.User, 1)
        text(sp, string.lower(LP.Name), 2)
        divider(sp, 3)
        smallIcon(sp, ICONS.Chart, 4)
        local fpsLbl = text(sp, "0 Fps", 5)
        divider(sp, 6)
        smallIcon(sp, ICONS.Clock, 7)
        local timeLbl = text(sp, "00:00:00", 8)

        local function mini(order, icon, str)
            local p = pill(BottomRow, order)
            smallIcon(p, icon, 1)
            divider(p, 2)
            return text(p, str, 3)
        end
        local posLbl = mini(1, ICONS.Compass, "0, 0, 0")
        local pingLbl = mini(2, ICONS.Signal, "0 Ping")
        mini(3, ICONS.Radar, "20.0 Ticks")
        local speedLbl = mini(4, ICONS.Speed, "0.0 Bps")

        local fpsCounter, lastCheck = 0, os.clock()
        local lastPos, lastT = Vector3.zero, os.clock()
        Connections[#Connections + 1] = RunService.RenderStepped:Connect(function()
            fpsCounter = fpsCounter + 1
            local now = os.clock()
            if now - lastCheck >= 1 then
                fpsLbl.Text = string.format("%d Fps", fpsCounter)
                fpsCounter = 0
                lastCheck = now
            end
            timeLbl.Text = os.date("%H:%M:%S")
            local okp, ping = pcall(function()
                return math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            if okp then pingLbl.Text = string.format("%d Ping", ping) end
            local ch = LP.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            if hrp then
                local p = hrp.Position
                posLbl.Text = string.format("%d, %d, %d", math.floor(p.X), math.floor(p.Y), math.floor(p.Z))
                local dt = now - lastT
                if dt >= 0.1 then
                    local dist = (Vector3.new(p.X, 0, p.Z) - Vector3.new(lastPos.X, 0, lastPos.Z)).Magnitude
                    speedLbl.Text = string.format("%.1f Bps", dist / dt)
                    lastPos, lastT = p, now
                end
            else
                posLbl.Text = "0, 0, 0"
                speedLbl.Text = "0.0 Bps"
            end
        end)
        return Hud
    end

    ------------------------------------------------------------------
    -- Window (790x490, notmine layout)
    ------------------------------------------------------------------
    function YinUI:CreateWindow(opts)
        opts = opts or {}
        local brand = opts.Title or BRAND
        local logo = opts.Logo or LOGO
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local baseScale = math.clamp(math.min((vp.X - 16) / 790, (vp.Y - 16) / 490), 0.45, 1)

        local Window = {}
        local tabs = {}
        local activeTab = nil
        local toggleKey = opts.ToggleKey or Enum.KeyCode.G
        local visible = true

        pcall(buildHud, brand, logo)

        local Main = F({
            Name = "MainFrame", Size = UDim2.new(0, 790, 0, 490), AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = THEME.Background,
        }, Gui)
        corner(Main, 12)
        local mainStroke = stroke(Main, 1.2)
        local scale = new("UIScale", { Scale = baseScale }, Main)
        local glow = new("ImageLabel", {
            Name = "GlowBackdrop", BackgroundTransparency = 1, Position = UDim2.new(0, -45, 0, -45),
            Size = UDim2.new(1, 90, 1, 90), ZIndex = 0, Image = GLOW, ImageTransparency = 0.83,
            ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(24, 24, 276, 276),
        }, Main)

        -- top bar
        local TopBar = F({ Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, Active = true }, Main)

        local logoHolder = F({
            Name = "LogoHolder", Size = UDim2.new(0, 64, 0, 64), Position = UDim2.new(0, 52, 0, -4),
            BackgroundTransparency = 1,
        }, TopBar)
        local halo = new("ImageLabel", {
            Size = UDim2.new(2.1, 0, 2.1, 0), Position = UDim2.new(-0.55, 0, -0.55, 0), BackgroundTransparency = 1,
            Image = GLOW, ImageTransparency = 0.58, ZIndex = 1,
        }, logoHolder)
        new("ImageLabel", {
            Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 2, 0, 2), BackgroundTransparency = 1, Image = logo,
            ScaleType = Enum.ScaleType.Fit, ImageColor3 = Color3.fromRGB(50, 10, 14), ImageTransparency = 0.2,
            ZIndex = 2,
        }, logoHolder)
        local logoMain = new("ImageLabel", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = logo, ScaleType = Enum.ScaleType.Fit,
            ImageColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 3,
        }, logoHolder)
        new("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 175, 165)),
                ColorSequenceKeypoint.new(0.45, Color3.fromRGB(246, 92, 82)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 32, 42)),
            }),
            Rotation = -35,
        }, logoMain)

        local searchBox = F({
            Size = UDim2.new(0, 250, 0, 26), Position = UDim2.new(0, 185, 0, 15), BackgroundColor3 = THEME.CardBg,
        }, TopBar)
        corner(searchBox, 6)
        local searchStroke = stroke(searchBox, 0.8)
        local searchIcon = new("ImageLabel", {
            Size = UDim2.new(0, 13, 0, 13), Position = UDim2.new(0, 9, 0.5, -6.5), BackgroundTransparency = 1,
            Image = ICONS.Search, ImageColor3 = THEME.TextMuted,
        }, searchBox)
        local searchInput = new("TextBox", {
            PlaceholderText = "Search something", Position = UDim2.new(0, 30, 0, 0), Size = UDim2.new(1, -36, 1, 0),
            BackgroundTransparency = 1, Text = "", ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = THEME.TextPrimary,
            PlaceholderColor3 = THEME.TextMuted,
        }, searchBox)

        local menuBtn = new("ImageButton", {
            Size = UDim2.new(0, 17, 0, 17), Position = UDim2.new(1, -32, 0.5, -8.5), BackgroundTransparency = 1,
            Image = ICONS.Menu, ImageColor3 = THEME.TextMuted,
        }, TopBar)
        menuBtn.MouseEnter:Connect(function() setp(menuBtn, { ImageColor3 = THEME.TextPrimary }, true) end)
        menuBtn.MouseLeave:Connect(function() setp(menuBtn, { ImageColor3 = THEME.TextMuted }, true) end)

        -- dragging (top bar, mouse + touch)
        do
            local dragging, dragStart, startPos = false, nil, nil
            TopBar.InputBegan:Connect(function(i)
                if isPress(i) then
                    dragging = true
                    dragStart = i.Position
                    startPos = Main.Position
                end
            end)
            Connections[#Connections + 1] = UserInputService.InputChanged:Connect(function(i)
                if dragging and isMove(i) then
                    local d = i.Position - dragStart
                    Main.Position = UDim2.new(
                        startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y
                    )
                end
            end)
            Connections[#Connections + 1] = UserInputService.InputEnded:Connect(function(i)
                if dragging and isPress(i) then dragging = false end
            end)
        end

        -- sidebar
        local Sidebar = new("ScrollingFrame", {
            Size = UDim2.new(0, 155, 1, -98), Position = UDim2.new(0, 14, 0, 54), BackgroundTransparency = 1,
            BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = AY, ScrollingDirection = Enum.ScrollingDirection.Y,
        }, Main)
        vlist(Sidebar, 2)
        local sideOrder = 0

        local Footer = F({
            Size = UDim2.new(0, 160, 0, 28), Position = UDim2.new(0, 18, 1, -38), BackgroundTransparency = 1,
        }, Main)
        local userLbl = T({
            Size = UDim2.new(1, 0, 0, 13), Text = string.lower(LP.Name), Font = Enum.Font.GothamBold, TextSize = 10,
            TextColor3 = THEME.TextMuted, TextTruncate = Enum.TextTruncate.AtEnd,
        }, Footer)
        local subLbl = T({
            Size = UDim2.new(1, 0, 0, 11), Position = UDim2.new(0, 0, 0, 13), Text = string.lower(brand),
            TextSize = 7.5, TextColor3 = THEME.TextDim,
        }, Footer)

        local Content = F({
            Size = UDim2.new(1, -195, 1, -62), Position = UDim2.new(0, 182, 0, 54), BackgroundTransparency = 1,
        }, Main)

        themed(function()
            Main.BackgroundColor3 = THEME.Background
            mainStroke.Color = THEME.Border
            glow.ImageColor3 = THEME.AccentDark
            halo.ImageColor3 = THEME.Accent
            searchBox.BackgroundColor3 = THEME.CardBg
            searchStroke.Color = THEME.Border
            searchIcon.ImageColor3 = THEME.TextMuted
            searchInput.TextColor3 = THEME.TextPrimary
            searchInput.PlaceholderColor3 = THEME.TextMuted
            menuBtn.ImageColor3 = THEME.TextMuted
            userLbl.TextColor3 = THEME.TextMuted
            subLbl.TextColor3 = THEME.TextDim
        end)

        -- visibility
        local function setVisible(b)
            visible = b
            closePopup()
            if b then
                scale.Scale = baseScale * 0.93
                Main.Visible = true
                TweenService:Create(scale, SLOW, { Scale = baseScale }):Play()
            else
                TweenService:Create(scale, FAST, { Scale = baseScale * 0.93 }):Play()
                task.delay(0.2, function()
                    if not visible then Main.Visible = false end
                end)
            end
        end
        function Window:Open() setVisible(true) end
        function Window:Close() setVisible(false) end
        function Window:Toggle() setVisible(not visible) end
        function Window:SetToggleKey(k) if typeof(k) == "EnumItem" then toggleKey = k end end
        function Window:Destroy()
            closePopup()
            for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
            Main:Destroy()
            if Window._open then Window._open:Destroy() end
        end
        menuBtn.MouseButton1Click:Connect(function() Window:Close() end)

        Connections[#Connections + 1] = UserInputService.InputBegan:Connect(function(input, gp)
            if gp or Listening then return end
            if input.KeyCode == toggleKey or input.KeyCode == Enum.KeyCode.RightShift then
                Window:Toggle()
            end
        end)

        -- floating logo button
        local ob = opts.OpenButton
        if ob == nil or ob.Enabled ~= false then
            local btn = new("ImageButton", {
                Size = UDim2.new(0, 46, 0, 46), Position = UDim2.new(0, 14, 0.35, 0), BackgroundColor3 = THEME.CardBg,
                BorderSizePixel = 0, AutoButtonColor = false, Image = "",
            }, Gui)
            corner(btn, 23)
            local bst = stroke(btn, 2, THEME.Accent)
            new("ImageLabel", {
                Size = UDim2.new(0.72, 0, 0.72, 0), Position = UDim2.new(0.14, 0, 0.14, 0), BackgroundTransparency = 1,
                Image = logo, ScaleType = Enum.ScaleType.Fit,
            }, btn)
            themed(function()
                btn.BackgroundColor3 = THEME.CardBg
                bst.Color = THEME.Accent
            end)
            local dragging, moved, startIn, startPos = false, false, nil, nil
            btn.InputBegan:Connect(function(i)
                if isPress(i) then
                    dragging, moved = true, false
                    startIn = i.Position
                    startPos = btn.Position
                end
            end)
            Connections[#Connections + 1] = UserInputService.InputChanged:Connect(function(i)
                if dragging and isMove(i) then
                    local d = i.Position - startIn
                    if d.Magnitude > 6 then moved = true end
                    if moved then
                        btn.Position = UDim2.new(
                            startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y
                        )
                    end
                end
            end)
            Connections[#Connections + 1] = UserInputService.InputEnded:Connect(function(i)
                if dragging and isPress(i) then
                    dragging = false
                    if not moved then Window:Toggle() end
                end
            end)
            Window._open = btn
        end

        -- search filter
        local selectTab
        local function applyFilter()
            local q = searchInput.Text:lower()
            for _, tab in ipairs(tabs) do
                for _, card in ipairs(tab.Cards) do card._vis = false end
                tab._hits = 0
                for _, r in ipairs(tab.Rows) do
                    local show = (q == "") or (r.Name:find(q, 1, true) ~= nil)
                    r.Frame.Visible = show
                    if show then
                        r.Card._vis = true
                        tab._hits = tab._hits + 1
                    end
                end
                for _, card in ipairs(tab.Cards) do card.Frame.Visible = (q == "") or card._vis end
            end
            if q ~= "" and activeTab and activeTab._hits == 0 then
                for _, tab in ipairs(tabs) do
                    if tab._hits > 0 then selectTab(tab) break end
                end
            end
        end
        searchInput:GetPropertyChangedSignal("Text"):Connect(applyFilter)

        -- tabs
        local function paint(tab, animate)
            local on = (activeTab == tab)
            setp(tab.Btn, { BackgroundTransparency = on and 0 or 1, BackgroundColor3 = THEME.SidebarActive }, animate)
            setp(tab.BtnStroke, { Transparency = on and 0 or 1, Color = THEME.BorderActive }, animate)
            setp(tab.Icon, { ImageColor3 = on and THEME.Accent or THEME.TextMuted }, animate)
            setp(tab.Title, { TextColor3 = on and THEME.TextPrimary or THEME.TextMuted }, animate)
        end
        selectTab = function(tab)
            if activeTab == tab then return end
            closePopup()
            local prev = activeTab
            activeTab = tab
            if prev then
                prev.Page.Visible = false
                paint(prev, true)
            end
            tab.Page.Visible = true
            paint(tab, true)
        end

        local function addCategory(title)
            sideOrder = sideOrder + 1
            local lbl = T({
                Size = UDim2.new(1, 0, 0, 20), LayoutOrder = sideOrder, Text = "   " .. string.upper(tostring(title)),
                Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = THEME.TextDim,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, Sidebar)
            themed(function() lbl.TextColor3 = THEME.TextDim end)
        end

        local function addTab(o)
            o = o or {}
            sideOrder = sideOrder + 1
            local tab = setmetatable({
                Rows = {}, Cards = {}, ColRows = { 0, 0 }, ColOrder = { 0, 0 }, _looseCount = 0,
                TitleText = tostring(o.Title or "Tab"),
            }, Container)
            tab.Tab = tab

            local btn = B({
                Size = UDim2.new(1, -4, 0, 29), LayoutOrder = sideOrder, BackgroundTransparency = 1,
                BackgroundColor3 = THEME.SidebarActive,
            }, Sidebar)
            corner(btn, 6)
            local bst = stroke(btn, 1, THEME.BorderActive)
            bst.Transparency = 1
            local icon = new("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 9, 0.5, -7), BackgroundTransparency = 1,
                ImageColor3 = THEME.TextMuted,
            }, btn)
            local hasIcon = applyIcon(icon, o.Icon)
            local title = T({
                Size = UDim2.new(1, hasIcon and -32 or -14, 1, 0), Position = UDim2.new(0, hasIcon and 30 or 10, 0, 0),
                Text = tab.TitleText, Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = THEME.TextMuted,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, btn)

            local page = F({ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false }, Content)
            local function mkCol(xScale)
                local col = new("ScrollingFrame", {
                    Size = UDim2.new(0.485, 0, 1, 0), Position = UDim2.new(xScale, 0, 0, 0), BackgroundTransparency = 1,
                    BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0),
                    AutomaticCanvasSize = AY, ScrollingDirection = Enum.ScrollingDirection.Y,
                }, page)
                vlist(col, 12)
                pad(col, 0, 10, 0, 0)
                return col
            end
            tab.Col1 = mkCol(0)
            tab.Col2 = mkCol(0.515)

            tab.Btn, tab.BtnStroke, tab.Icon, tab.Title, tab.Page = btn, bst, icon, title, page
            tabs[#tabs + 1] = tab
            themed(function() paint(tab, false) end)

            btn.MouseEnter:Connect(function()
                if activeTab ~= tab then
                    setp(title, { TextColor3 = THEME.TextPrimary }, true)
                    setp(icon, { ImageColor3 = THEME.TextPrimary }, true)
                end
            end)
            btn.MouseLeave:Connect(function()
                if activeTab ~= tab then
                    setp(title, { TextColor3 = THEME.TextMuted }, true)
                    setp(icon, { ImageColor3 = THEME.TextMuted }, true)
                end
            end)
            btn.MouseButton1Click:Connect(function() selectTab(tab) end)

            if not activeTab then selectTab(tab) end
            return tab
        end

        function Window:Section(o)
            o = o or {}
            addCategory(o.Title or "")
            local sec = {}
            function sec:Tab(t) return addTab(t) end
            return sec
        end
        function Window:Tab(o) return addTab(o) end

        -- intro
        scale.Scale = baseScale * 0.93
        TweenService:Create(scale, SLOW, { Scale = baseScale }):Play()

        return Window
    end
end

