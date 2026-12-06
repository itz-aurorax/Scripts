local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local CONFIG_FILE = "YinHub_Config.json"
_G.G_FastAttack       = _G.G_FastAttack ~= true
_G.G_FastAttackMode   = _G.G_FastAttackMode or "模式2(部分账号失效用)"
_G.G_AttackMobs       = _G.G_AttackMobs ~= true
_G.G_AttackPlayers    = _G.G_AttackPlayers ~= true
_G.G_DragonGunM1      = _G.G_DragonGunM1 or false
_G.G_FruitM1          = _G.G_FruitM1 or false
_G.G_AutoHaki         = _G.G_AutoHaki or false
_G.G_AutoV3           = _G.G_AutoV3 or false
_G.G_AutoV4           = _G.G_AutoV4 or false
_G.G_AutoFlee         = _G.G_AutoFlee or false
_G.G_AutoFleeHP       = _G.G_AutoFleeHP or 30
_G.G_translateSpeed   = _G.G_translateSpeed or 50
_G.G_translateAccel   = _G.G_translateAccel or false
_G.G_jumpHeight       = _G.G_jumpHeight or 50
_G.G_jumpEnabled      = _G.G_jumpEnabled or false
_G.G_Fly              = _G.G_Fly or false
_G.G_ESPEnabled       = _G.G_ESPEnabled ~= false
_G.G_ESP_Name         = _G.G_ESP_Name ~= false
_G.G_ESP_Level        = _G.G_ESP_Level ~= false
_G.G_ESP_Bounty       = _G.G_ESP_Bounty ~= false
_G.G_ESP_Fruit        = _G.G_ESP_Fruit ~= false
_G.G_ESP_Distance     = _G.G_ESP_Distance ~= false
_G.G_ESP_HP           = _G.G_ESP_HP ~= false
_G.G_ESP_TextSize     = _G.G_ESP_TextSize or 14
_G.G_ESP_Highlight    = _G.G_ESP_Highlight or false
_G.G_ESP_HighlightColor = _G.G_ESP_HighlightColor or "FF0000"

-- Misc
_G.G_currentZoom      = _G.G_currentZoom or 0
_G.G_DodgeNoCooldown  = _G.G_DodgeNoCooldown or false
_G.G_DashLengthEnabled= _G.G_DashLengthEnabled or false
_G.G_DashLength       = _G.G_DashLength or 5
_G.G_RemoveLava       = _G.G_RemoveLava or false
_G.G_RemoveFog        = _G.G_RemoveFog or false
_G.G_RemoveAnim       = _G.G_RemoveAnim or false
_G.G_RemoveGhostShip  = _G.G_RemoveGhostShip or false
_G.G_WalkOnWater      = _G.G_WalkOnWater or false
_G.G_spinEnabled      = _G.G_spinEnabled or false
_G.G_spinSpeed        = _G.G_spinSpeed or 10
_G.G_AutoFpsLock      = _G.G_AutoFpsLock or false
_G.G_NoMove           = _G.G_NoMove or false

_G.G_TeleportOffsetX  = _G.G_TeleportOffsetX or 0
_G.G_TeleportOffsetY  = _G.G_TeleportOffsetY or 0
_G.G_TeleportOffsetZ  = _G.G_TeleportOffsetZ or 0
_G.G_SelectPly        = _G.G_SelectPly or ""
_G.G_TeleportPly      = _G.G_TeleportPly or false
_G.G_Teleport         = _G.G_Teleport or false
_G.G_Lock2            = _G.G_Lock2 or false
_G.G_TeleportPredict  = _G.G_TeleportPredict or false
_G.G_SpectatePlys     = _G.G_SpectatePlys or false

_G.G_ServerRegion       = _G.G_ServerRegion or "Singapore"

_G.G_SilentAimM1R   = _G.G_SilentAimM1R or false
_G.G_SilentAimSkill = _G.G_SilentAimSkill or false
_G.G_SilentAimShowFOV = _G.G_SilentAimShowFOV or false
_G.G_SilentAimFOV     = _G.G_SilentAimFOV or 100
_G.G_SilentAimPart    = _G.G_SilentAimPart or "Head"
_G.G_SilentAimFOVThickness = _G.G_SilentAimFOVThickness or 2
_G.G_SilentAimFOVTransparency = _G.G_SilentAimFOVTransparency or 1
_G.G_SilentAimTargetPlayers = _G.G_SilentAimTargetPlayers or false
_G.G_SilentAimTargetMobs    = _G.G_SilentAimTargetMobs or false
_G.G_SilentAimShowLine      = _G.G_SilentAimShowLine or false
_G.G_SilentAimFOVMode       = _G.G_SilentAimFOVMode or "跟随鼠标"
_G.G_SilentAimTeamCheck     = _G.G_SilentAimTeamCheck or false
_G.G_SilentAimMethod        = _G.G_SilentAimMethod or "鼠标最近的玩家"
_G.G_LockHotkey              = _G.G_LockHotkey or false
_G.G_LockHotkeyMode          = _G.G_LockHotkeyMode or "锁人1"

_G.G_AutoLoadConfig   = _G.G_AutoLoadConfig or false
_G.G_AutoSaveConfig   = _G.G_AutoSaveConfig or false
_G.G_Theme            = _G.G_Theme or "Yin"
_G.G_Language         = _G.G_Language or "中文"

local Translations = {
    ["中文"] = {},
    ["English"] = {
        -- 窗口
        ["人挤人中心"] = "Yin Hub",
        ["主要功能"] = "Main",
        ["杀戮光环"] = "Aura",
        ["ESP"] = "ESP",
        ["绘制"] = "Aimbot",
        ["传送"] = "Teleport",
        ["杂项"] = "Misc",
        ["服务器"] = "Server",
        ["设置"] = "Settings",
        ["FOV"] = "FOV",
        -- 杀戮光环
        ["开启快速攻击"] = "Enable Fast Attack",
        ["快速攻击模式"] = "Fast Attack Mode",
        ["攻击怪物(此页面所有功能)"] = "Attack Mobs (All features)",
        ["攻击玩家(此页面所有功能)"] = "Attack Players (All features)",
        ["枪械 m1"] = "Dragon Gun M1",
        ["果实m1"] = "Fruit M1",
        -- 主要功能
        ["移动速度"] = "Move Speed",
        ["加速开关"] = "Speed Boost",
        ["跳跃高度"] = "Jump Height",
        ["高跳开启"] = "High Jump",
        ["飞行"] = "Fly",
        ["自动武装色"] = "Auto Haki",
        ["自动 V3"] = "Auto V3",
        ["自动 V4"] = "Auto V4",
        ["自动逃跑"] = "Auto Flee",
        ["逃跑血量阈值(%)"] = "Flee HP Threshold (%)",
        -- ESP
        ["ESP 开关"] = "ESP Toggle",
        ["显示玩家名字"] = "Show Player Name",
        ["显示玩家等级"] = "Show Player Level",
        ["显示玩家赏金"] = "Show Bounty",
        ["显示恶魔果实"] = "Show Devil Fruit",
        ["显示距离"] = "Show Distance",
        ["显示血量"] = "Show HP",
        ["高亮显示玩家"] = "Highlight Players",
        ["高亮颜色"] = "Highlight Color",
        ["ESP 字体大小"] = "ESP Text Size",
        -- 杂项
        ["视角缩放距离"] = "Camera Zoom",
        ["冲刺无冷却"] = "Dodge No Cooldown",
        ["冲刺距离修改开关"] = "Dash Length Toggle",
        ["冲刺距离"] = "Dash Length",
        ["减画质"] = "Reduce Graphics",
        ["移除岩浆 (需重进恢复)"] = "Remove Lava (Rejoin to restore)",
        ["移除雾 (需重进恢复)"] = "Remove Fog (Rejoin to restore)",
        ["移除玩家动作 (僵直)"] = "Remove Player Anim (Stun)",
        ["移除鬼船 (保留传送点)"] = "Remove Ghost Ship (Keep TP)",
        ["水上行走"] = "Walk on Water",
        ["解帧数限制 (仅电脑)"] = "Unlock FPS (PC only)",
        ["自动血拳卡帧"] = "Auto Blood FPS Lock",
        ["旋转"] = "Spin",
        ["旋转速度"] = "Spin Speed",
        ["反移动(释放技能不移动)"] = "Anti-Move (Skill no move)",
        -- 服务器
        ["重进服务器"] = "Rejoin Server",
        ["选择服务器区域"] = "Select Server Region",
        ["跳服"] = "Server Hop",
        ["服务器id"] = "Server ID",
        ["输入服务器id"] = "Enter Server ID",
        ["加入服务器 id"] = "Join Server ID",
        -- 设置
        ["选择主题"] = "Select Theme",
        ["自动保存配置"] = "Auto Save Config",
        ["进游戏自动加载配置"] = "Auto Load Config",
        ["保存配置"] = "Save Config",
        ["加载配置"] = "Load Config",
        ["窗口切换键"] = "Toggle Window Key",
        -- 传送
        ["选择目标玩家"] = "Select Target Player",
        ["刷新玩家列表"] = "Refresh Player List",
        ["观战玩家"] = "Spectate Player",
        ["平滑传送至玩家"] = "Smooth TP to Player",
        ["直接传送至玩家"] = "Direct TP to Player",
        ["锁人2"] = "Lock 2",
        ["锁人预判 (对抗飞行)"] = "Lock Predict (Anti-Fly)",
        ["X轴偏移"] = "X Offset",
        ["Y轴偏移"] = "Y Offset",
        ["Z轴偏移"] = "Z Offset",
        -- 绘制/FOV
        ["自瞄范围设置"] = "Aimbot Range Settings",
        ["显示 FOV 范围"] = "Show FOV Range",
        ["FOV 位置"] = "FOV Position",
        ["FOV 半径大小"] = "FOV Radius",
        ["FOV 范围颜色"] = "FOV Range Color",
        ["自瞄设置"] = "Aimbot Settings",
        ["M1 自瞄"] = "M1 Aimbot",
        ["技能自瞄"] = "Skill Aimbot",
        ["瞄准玩家"] = "Target Players",
        ["瞄准 NPC"] = "Target NPCs",
        ["团队检测"] = "Team Check",
        ["显示锁定红线"] = "Show Lock Line",
        ["瞄准部位"] = "Target Part",
        ["静默瞄准方法"] = "Silent Aim Method",
        ["鼠标最近的玩家"] = "Closest to Mouse",
        ["最近的玩家"] = "Closest Player",
        ["选择玩家"] = "Selected Player",
        ["快捷键锁人(按键h)"] = "Hotkey Lock (Press H)",
        ["锁人模式"] = "Lock Mode",
        -- 描述
        ["跳服时搜索的服务器区域"] = "Server region for server hop",
        ["切换窗口显示状态"] = "Toggle window visibility",
        -- 通知
        ["区域设置"] = "Region Settings",
        ["已切换为: "] = "Switched to: ",
        ["准备跳服..."] = "Preparing server hop...",
        ["设置区域为: "] = "Region set to: ",
        ["自动跳服"] = "Auto Server Hop",
        ["跳服失败"] = "Server hop failed",
        ["请重新加入游戏"] = "Please rejoin the game",
        ["复制成功"] = "Copied",
        ["已复制当前服务器ID"] = "Current server ID copied",
        ["操作失败"] = "Operation Failed",
        ["请先输入服务器ID"] = "Please enter server ID first",
        ["已设置为"] = "Set to ",
        ["刷新玩家列表"] = "Refresh Player List",
        ["加载完成"] = "Loaded",
        ["保存配置"] = "Config Saved",
        ["加载配置"] = "Config Loaded",
        ["观战中断"] = "Spectate Interrupted",
        ["目标玩家不存在/角色消失"] = "Target player not found",
        ["传送开启"] = "Teleport Started",
        ["传送关闭"] = "Teleport Stopped",
        ["已停止传送目标玩家"] = "Stopped teleporting to target",
        ["Bypass关闭"] = "Bypass Off",
        ["已恢复目标玩家状态"] = "Target player state restored",
        ["传送中断"] = "Teleport Interrupted",
        ["目标/本地玩家角色异常"] = "Target/local character error",
        ["锁人2开启"] = "Lock 2 Started",
        ["自动选最近传送点接近，300米内直接锁定"] = "Auto nearest TP approach, direct lock within 300m",
        ["锁人2关闭"] = "Lock 2 Stopped",
        ["已停止锁定目标"] = "Stopped locking target",
        ["快捷传送点"] = "Quick TP Point",
        -- 语言切换
        ["语言"] = "Language",
        ["中文"] = "Chinese",
        ["语言已切换为: 中文"] = "Language switched to: Chinese",
        ["语言已切换为: English"] = "Language switched to: English",
        -- 其他
        ["正在锁人: "] = "Locking: ",
        ["正在锁人..."] = "Locking...",
    }
}

local function L(text)
    if _G.G_Language == "English" and Translations["English"][text] then
        return Translations["English"][text]
    end
    return text
end

local function CollectConfig()
    return {
        Attack = {
            FastAttack     = _G.G_FastAttack,
            FastAttackMode = _G.G_FastAttackMode,
            AttackMobs     = _G.G_AttackMobs,
            AttackPlayers  = _G.G_AttackPlayers,
            DragonGunM1    = _G.G_DragonGunM1,
            FruitM1        = _G.G_FruitM1,
        },
        Auto = {
            AutoHaki = _G.G_AutoHaki,
            AutoV3   = _G.G_AutoV3,
            AutoV4   = _G.G_AutoV4,
            AutoFlee = _G.G_AutoFlee,
            AutoFleeHP = _G.G_AutoFleeHP,
        },
        Main = {
            translateSpeed   = _G.G_translateSpeed,
            translateAccel   = _G.G_translateAccel,
            jumpHeight       = _G.G_jumpHeight,
            jumpEnabled      = _G.G_jumpEnabled,
            Fly              = _G.G_Fly,
        },
        ESP = {
            ESPEnabled   = _G.G_ESPEnabled,
            ESP_Name     = _G.G_ESP_Name,
            ESP_Level    = _G.G_ESP_Level,
            ESP_Bounty   = _G.G_ESP_Bounty,
            ESP_Fruit    = _G.G_ESP_Fruit,
            ESP_Distance = _G.G_ESP_Distance,
            ESP_HP       = _G.G_ESP_HP,
            ESP_TextSize = _G.G_ESP_TextSize,
            ESP_Highlight = _G.G_ESP_Highlight,
            ESP_HighlightColor = _G.G_ESP_HighlightColor,
        },
        Misc = {
            currentZoom         = _G.G_currentZoom,
            DodgeNoCooldown     = _G.G_DodgeNoCooldown,
            DashLengthEnabled   = _G.G_DashLengthEnabled,
            DashLength          = _G.G_DashLength,
            RemoveLava      = _G.G_RemoveLava,
            RemoveFog       = _G.G_RemoveFog,
            RemoveAnim      = _G.G_RemoveAnim,
            RemoveGhostShip = _G.G_RemoveGhostShip,
            WalkOnWater     = _G.G_WalkOnWater,
            spinEnabled     = _G.G_spinEnabled,
            spinSpeed       = _G.G_spinSpeed,
            AutoFpsLock     = _G.G_AutoFpsLock,
            NoMove          = _G.G_NoMove,
            TeleportOffsetX = _G.G_TeleportOffsetX,
            TeleportOffsetY = _G.G_TeleportOffsetY,
            TeleportOffsetZ = _G.G_TeleportOffsetZ,
            TeleportPredict = _G.G_TeleportPredict,
        },
        Server = {
            ServerRegion = _G.G_ServerRegion,
        },
        Drawing = {
            SilentAimM1R   = _G.G_SilentAimM1R,
            SilentAimSkill = _G.G_SilentAimSkill,
            SilentAimShowFOV = _G.G_SilentAimShowFOV,
            SilentAimFOV     = _G.G_SilentAimFOV,
            SilentAimPart    = _G.G_SilentAimPart,
            SilentAimFOVThickness = _G.G_SilentAimFOVThickness,
            SilentAimFOVTransparency = _G.G_SilentAimFOVTransparency,
            SilentAimTargetPlayers = _G.G_SilentAimTargetPlayers,
            SilentAimTargetMobs    = _G.G_SilentAimTargetMobs,
            SilentAimShowLine      = _G.G_SilentAimShowLine,
            SilentAimFOVMode       = _G.G_SilentAimFOVMode,
            SilentAimTeamCheck     = _G.G_SilentAimTeamCheck,
            SilentAimMethod        = _G.G_SilentAimMethod,
            LockHotkey             = _G.G_LockHotkey,
            LockHotkeyMode         = _G.G_LockHotkeyMode,
        },
        Setting = {
            AutoLoadConfig = _G.G_AutoLoadConfig,
            AutoSaveConfig = _G.G_AutoSaveConfig,
        },
        UI = {
            Theme = _G.G_Theme,
            Language = _G.G_Language
        }
    }
end
function SaveConfiguration()
    local data = CollectConfig()
    writefile(CONFIG_FILE, HttpService:JSONEncode(data))
end
function LoadConfiguration()
    if not isfile(CONFIG_FILE) then return end
    local data = HttpService:JSONDecode(readfile(CONFIG_FILE))
    for section, values in pairs(data) do
        for k, v in pairs(values) do
            _G["G_" .. k] = v
        end
    end
end
pcall(LoadConfiguration)
_G.FOVMode = _G.G_SilentAimFOVMode or "跟随鼠标"
-- =====================================================================
--  YIN HUB UI  (black / red card UI, WindUI-compatible API)
-- =====================================================================
local YinUI = {}
do
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")
    local CoreGui = game:GetService("CoreGui")
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer

    local BRAND = "Yin Hub"
    local LOGO = "rbxassetid://112912821686427"
    local GLOW = "rbxassetid://5028857084"
    local FAST = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local SLOW = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
    local AY = Enum.AutomaticSize.Y
    local LO = Enum.SortOrder.LayoutOrder

    ------------------------------------------------------------------
    -- Themes
    ------------------------------------------------------------------
    local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end

    local function makeTheme(accent)
        local black, white = rgb(10, 10, 10), rgb(255, 255, 255)
        return {
            Background = black:Lerp(accent, 0.035),
            CardBg = rgb(16, 16, 16):Lerp(accent, 0.05),
            SidebarActive = rgb(20, 20, 20):Lerp(accent, 0.13),
            Border = rgb(32, 32, 32):Lerp(accent, 0.10),
            BorderActive = rgb(30, 30, 30):Lerp(accent, 0.45),
            Accent = accent,
            AccentSoft = accent:Lerp(white, 0.4),
            AccentDark = accent:Lerp(black, 0.5),
            TextPrimary = rgb(235, 235, 235),
            TextMuted = rgb(120, 115, 118),
            TextDim = rgb(72, 68, 70),
            BadgeBg = rgb(24, 24, 24):Lerp(accent, 0.06),
            ToggleOff = rgb(34, 34, 34):Lerp(accent, 0.05),
            KnobOff = rgb(80, 76, 78),
            KnobOn = white,
            Popup = rgb(22, 22, 22):Lerp(accent, 0.06),
        }
    end

    local Themes = {
        Yin = {
            Background = rgb(12, 9, 11), CardBg = rgb(18, 13, 16), SidebarActive = rgb(27, 16, 19),
            Border = rgb(36, 24, 28), BorderActive = rgb(90, 36, 42), Accent = rgb(246, 92, 82),
            AccentSoft = rgb(255, 165, 155), AccentDark = rgb(130, 40, 42), TextPrimary = rgb(235, 235, 235),
            TextMuted = rgb(120, 110, 115), TextDim = rgb(72, 64, 68), BadgeBg = rgb(25, 18, 22),
            ToggleOff = rgb(36, 28, 32), KnobOff = rgb(78, 68, 73), KnobOn = rgb(255, 255, 255),
            Popup = rgb(24, 18, 20),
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
    -- Small helpers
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
        props.TextSize = props.TextSize or 12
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
        props.TextSize = props.TextSize or 12
        props.TextColor3 = props.TextColor3 or THEME.TextPrimary
        return new("TextButton", props, parent)
    end
    local function corner(o, r) return new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
    local function stroke(o, t, c)
        return new("UIStroke", {
            Thickness = t or 1, Color = c or THEME.Border,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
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

    ------------------------------------------------------------------
    -- Icons: WindUI (Lucide) icon set, with offline fallbacks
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

    local FallbackIcons = {
        ["zap"] = "rbxassetid://7733799901", ["sword"] = "rbxassetid://7734053426",
        ["eye"] = "rbxassetid://7733774602", ["pen-tool"] = "rbxassetid://7733720755",
        ["users"] = "rbxassetid://7733954760", ["list"] = "rbxassetid://7734056411",
        ["shopping-cart"] = "rbxassetid://7733942651", ["server"] = "rbxassetid://7733765307",
        ["settings"] = "rbxassetid://7733964719", ["chevron-down"] = "rbxassetid://7733717447",
        ["search"] = "rbxassetid://7733911828", ["user"] = "rbxassetid://7733954760",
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

    local function applyIcon(img, name)
        local r = resolveIcon(name)
        if not r then
            img.Visible = false
            return false
        end
        img.Image = r.Image
        if typeof(r.Size) == "Vector2" then
            img.ImageRectSize = r.Size
            img.ImageRectOffset = typeof(r.Pos) == "Vector2" and r.Pos or Vector2.zero
        end
        img.Visible = true
        return true
    end

    ------------------------------------------------------------------
    -- Root ScreenGui + notifications
    ------------------------------------------------------------------
    local function getParent()
        local ok, h = pcall(function() return gethui and gethui() end)
        if ok and h then return h end
        local ok2 = pcall(function() return CoreGui.Name end)
        if ok2 then return CoreGui end
        return LP:WaitForChild("PlayerGui")
    end
    local rootParent = getParent()
    pcall(function()
        local old = rootParent:FindFirstChild("YinHubUI")
        if old then old:Destroy() end
    end)
    local Gui = new("ScreenGui", {
        Name = "YinHubUI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 100,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    Gui.Parent = rootParent

    local NotifyHolder = new("Frame", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -14, 1, -14), Size = UDim2.new(0, 250, 1, -28), ZIndex = 50,
    }, Gui)
    new("UIListLayout", {
        Padding = UDim.new(0, 6), SortOrder = LO,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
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
            Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = THEME.Accent,
            TextWrapped = true, LayoutOrder = 1, ZIndex = 52,
        }, toast)
        local cl
        if o.Content and o.Content ~= "" then
            cl = T({
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Content),
                TextSize = 11, TextColor3 = THEME.TextMuted, TextWrapped = true, LayoutOrder = 2, ZIndex = 52,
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
    -- Cards / rows
    ------------------------------------------------------------------
    local Container = {}
    Container.__index = Container

    local function makeCard(tab, title)
        tab.PageOrder = tab.PageOrder + 1
        local card = { Order = 0, Tab = tab }
        local f = F({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, LayoutOrder = tab.PageOrder,
        }, tab.Page)
        corner(f, 8)
        local st = stroke(f, 0.8)
        pad(f, 10, 12, 12, 12)
        vlist(f, 8)
        local tl
        if title and title ~= "" then
            tl = T({
                Size = UDim2.new(1, 0, 0, 18), Text = tostring(title), Font = Enum.Font.GothamBold,
                TextSize = 13, LayoutOrder = 0,
            }, f)
        end
        card.Frame = f
        themed(function()
            f.BackgroundColor3 = THEME.CardBg
            st.Color = THEME.Border
            if tl then tl.TextColor3 = THEME.TextPrimary end
        end)
        tab.Cards[#tab.Cards + 1] = card
        return card
    end

    local function nextOrder(card)
        card.Order = card.Order + 1
        return card.Order
    end

    -- standard row: title/desc on the left, space reserved on the right for a control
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
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(title or ""),
            TextWrapped = true, Font = Enum.Font.GothamMedium, TextSize = 12, LayoutOrder = 1,
        }, texts)
        new("UISizeConstraint", { MinSize = Vector2.new(0, 22) }, t)
        local d
        if desc and desc ~= "" then
            d = T({
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(desc),
                TextWrapped = true, TextSize = 10, LayoutOrder = 2,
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
        if not tab._loose then tab._loose = makeCard(tab, nil) end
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
            Size = UDim2.new(1, 0, 0, 1), LayoutOrder = nextOrder(card), BackgroundColor3 = THEME.Border,
        }, card.Frame)
        themed(function() line.BackgroundColor3 = THEME.Border end)
    end

    -- slider-style track used by Slider + Colorpicker
    local function makeTrack(parent, order, page)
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
                if page then page.ScrollingEnabled = false end
                fromInput(i.Position)
            end
        end)
        Connections[#Connections + 1] = UserInputService.InputChanged:Connect(function(i)
            if dragging and isMove(i) then fromInput(i.Position) end
        end)
        Connections[#Connections + 1] = UserInputService.InputEnded:Connect(function(i)
            if dragging and isPress(i) then
                dragging = false
                if page then page.ScrollingEnabled = true end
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
        local row, head, _, hit = makeRow(card, o.Title, o.Desc, 44)
        local state = false
        if o.Value ~= nil then state = o.Value and true or false
        elseif o.Default ~= nil then state = o.Default and true or false end

        local sw = F({
            Size = UDim2.new(0, 34, 0, 18), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            BackgroundColor3 = THEME.ToggleOff,
        }, head)
        corner(sw, 9)
        local knob = F({
            Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = THEME.KnobOff,
        }, sw)
        corner(knob, 7)

        local obj = { Value = state }
        local function render(animate)
            setp(sw, { BackgroundColor3 = state and THEME.Accent or THEME.ToggleOff }, animate)
            setp(knob, {
                BackgroundColor3 = state and THEME.KnobOn or THEME.KnobOff,
                Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
            }, animate)
        end
        themed(function() render(false) end)

        hit.MouseButton1Click:Connect(function()
            state = not state
            obj.Value = state
            render(true)
            safe(o.Callback, state)
        end)
        function obj:Set(v)
            state = v and true or false
            obj.Value = state
            render(true)
        end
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
            TextXAlignment = Enum.TextXAlignment.Right, Font = Enum.Font.GothamBold, TextSize = 11,
            TextColor3 = THEME.Accent,
        }, head)
        local tr = makeTrack(row, 2, self.Tab.Page)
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
            Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = THEME.Popup, LayoutOrder = 1,
            Text = "", AutoButtonColor = false,
        }, row)
        corner(btn, 6)
        local st = stroke(btn, 0.8)
        local icon = new("ImageLabel", {
            Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 10, 0.5, -7), BackgroundTransparency = 1,
            ImageColor3 = THEME.Accent,
        }, btn)
        local hasIcon = o.Icon and applyIcon(icon, o.Icon)
        local lbl = T({
            Size = UDim2.new(1, hasIcon and -36 or -16, 1, 0), Position = UDim2.new(0, hasIcon and 32 or 8, 0, 0),
            Text = tostring(o.Title or ""), Font = Enum.Font.GothamMedium, TextSize = 12,
            TextXAlignment = hasIcon and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, btn)
        local d
        if o.Desc and o.Desc ~= "" then
            d = T({
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Desc), TextWrapped = true,
                TextSize = 10, LayoutOrder = 2,
            }, row)
        end
        themed(function()
            btn.BackgroundColor3 = THEME.Popup
            st.Color = THEME.Border
            icon.ImageColor3 = THEME.Accent
            lbl.TextColor3 = THEME.TextPrimary
            if d then d.TextColor3 = THEME.TextMuted end
        end)
        btn.MouseEnter:Connect(function() setp(st, { Color = THEME.BorderActive }, true) end)
        btn.MouseLeave:Connect(function() setp(st, { Color = THEME.Border }, true) end)
        btn.MouseButton1Click:Connect(function()
            btn.BackgroundColor3 = THEME.SidebarActive
            TweenService:Create(btn, SLOW, { BackgroundColor3 = THEME.Popup }):Play()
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
            Font = Enum.Font.GothamBold, TextSize = 12, TextWrapped = true, LayoutOrder = 1,
        }, row)
        local d = T({
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, Text = tostring(o.Desc or ""),
            TextSize = 10, TextWrapped = true, LayoutOrder = 2, TextSelectable = true,
        }, row)
        themed(function()
            t.TextColor3 = THEME.TextPrimary
            d.TextColor3 = THEME.TextMuted
        end)
        if type(o.Buttons) == "table" and #o.Buttons > 0 then
            local bar = F({
                Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = 3,
            }, row)
            new("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = LO,
            }, bar)
            for i, bd in ipairs(o.Buttons) do
                local b = B({
                    Size = UDim2.new(0, 80, 1, 0), BackgroundColor3 = THEME.Popup, Text = tostring(bd.Title or "Button"),
                    LayoutOrder = i, TextSize = 11,
                }, bar)
                corner(b, 6)
                local st = stroke(b, 0.8)
                themed(function()
                    b.BackgroundColor3 = THEME.Popup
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
            Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = THEME.Popup, BorderSizePixel = 0, LayoutOrder = 2,
            Text = tostring(o.Value or o.Default or ""), PlaceholderText = tostring(o.Placeholder or ""),
            ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = THEME.TextPrimary, PlaceholderColor3 = THEME.TextMuted,
        }, row)
        corner(box, 6)
        local st = stroke(box, 0.8)
        pad(box, 0, 0, 8, 8)
        themed(function()
            box.BackgroundColor3 = THEME.Popup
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

    function Container:Dropdown(o)
        o = o or {}
        local card = self:_card()
        local row, head, _, hit = makeRow(card, o.Title, o.Desc, 128)
        local values = o.Values or {}
        local value = o.Value
        local open = false

        local valLbl = T({
            Size = UDim2.new(0, 108, 0, 16), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -18, 0.5, 0),
            TextXAlignment = Enum.TextXAlignment.Right, Font = Enum.Font.GothamMedium, TextSize = 11,
            TextColor3 = THEME.Accent, TextTruncate = Enum.TextTruncate.AtEnd,
        }, head)
        local chev = new("ImageLabel", {
            Size = UDim2.new(0, 12, 0, 12), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
            BackgroundTransparency = 1, ImageColor3 = THEME.TextMuted,
        }, head)
        if not applyIcon(chev, "chevron-down") then
            valLbl.Position = UDim2.new(1, 0, 0.5, 0)
        end

        local list = new("ScrollingFrame", {
            Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2, Visible = false, BackgroundColor3 = THEME.Popup,
            BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarImageColor3 = THEME.Accent,
        }, row)
        corner(list, 6)
        local lst = stroke(list, 0.8)
        pad(list, 3, 3, 4, 4)
        vlist(list, 1)

        local function label()
            if value == nil or value == "" then
                valLbl.Text = "Select"
                valLbl.TextColor3 = THEME.TextMuted
            else
                valLbl.Text = tostring(value)
                valLbl.TextColor3 = THEME.Accent
            end
        end

        local obj = { Value = value }
        local rebuild
        local function setOpen(b)
            open = b
            list.Visible = b
            local n = #values
            list.Size = UDim2.new(1, 0, 0, math.clamp(n * 25 + 6, 32, 156))
            TweenService:Create(chev, FAST, { Rotation = b and 180 or 0 }):Play()
        end
        rebuild = function()
            for _, c in ipairs(list:GetChildren()) do
                if c:IsA("TextButton") then c:Destroy() end
            end
            for i, v in ipairs(values) do
                local opt = B({
                    Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = i,
                    Text = "  " .. tostring(v), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = (v == value) and THEME.Accent or THEME.TextPrimary,
                }, list)
                corner(opt, 5)
                opt.MouseEnter:Connect(function() opt.BackgroundTransparency = 0; opt.BackgroundColor3 = THEME.SidebarActive end)
                opt.MouseLeave:Connect(function() opt.BackgroundTransparency = 1 end)
                opt.MouseButton1Click:Connect(function()
                    value = v
                    obj.Value = v
                    label()
                    setOpen(false)
                    rebuild()
                    safe(o.Callback, v)
                end)
            end
            if open then setOpen(true) end
        end
        themed(function()
            list.BackgroundColor3 = THEME.Popup
            list.ScrollBarImageColor3 = THEME.Accent
            lst.Color = THEME.Border
            chev.ImageColor3 = THEME.TextMuted
            label()
        end)
        rebuild()
        hit.MouseButton1Click:Connect(function() setOpen(not open) end)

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
            rebuild()
        end
        function obj:SetValue(v)
            value = v
            obj.Value = v
            label()
            rebuild()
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
            local tr = makeTrack(line, 1, self.Tab.Page)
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
            BackgroundColor3 = THEME.BadgeBg, Text = key, Font = Enum.Font.GothamBold, TextSize = 10,
            TextColor3 = THEME.TextMuted,
        }, head)
        corner(btn, 5)
        local st = stroke(btn, 0.8)
        themed(function()
            btn.BackgroundColor3 = THEME.BadgeBg
            btn.TextColor3 = Listening and THEME.Accent or THEME.TextMuted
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
                btn.Text = key
                btn.TextColor3 = THEME.TextMuted
                conn:Disconnect()
                conn = nil
                task.delay(0.15, function() Listening = false end)
            end)
        end
        btn.MouseButton1Click:Connect(startListen)
        hit.MouseButton1Click:Connect(startListen)
        local obj = { Value = key }
        function obj:Set(k) key = tostring(k); btn.Text = key; obj.Value = key end
        obj.SetValue = obj.Set
        return obj
    end

    ------------------------------------------------------------------
    -- Window
    ------------------------------------------------------------------
    function YinUI:CreateWindow(opts)
        opts = opts or {}
        local brand = opts.Title or BRAND
        local logo = opts.Logo or LOGO
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local reqW = (opts.Size and opts.Size.X.Offset) or 640
        local reqH = (opts.Size and opts.Size.Y.Offset) or 420
        local W = math.max(300, math.min(reqW, vp.X - 24))
        local H = math.max(240, math.min(reqH, vp.Y - 24))
        local SIDE = math.min(150, math.floor(W * 0.3))

        local Window = {}
        local tabs = {}
        local activeTab = nil
        local toggleKey = opts.ToggleKey or Enum.KeyCode.G
        local visible = true

        local Main = F({
            Name = "MainFrame", Size = UDim2.new(0, W, 0, H), AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = THEME.Background,
        }, Gui)
        corner(Main, 12)
        local mainStroke = stroke(Main, 1.2)
        local scale = new("UIScale", { Scale = 1 }, Main)
        local glow = new("ImageLabel", {
            BackgroundTransparency = 1, Position = UDim2.new(0, -45, 0, -45), Size = UDim2.new(1, 90, 1, 90),
            ZIndex = 0, Image = GLOW, ImageTransparency = 0.83, ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(24, 24, 276, 276),
        }, Main)

        -- top bar ----------------------------------------------------
        local TopBar = F({ Size = UDim2.new(1, 0, 0, 54), BackgroundTransparency = 1, Active = true }, Main)

        local logoHolder = F({
            Size = UDim2.new(0, 38, 0, 38), Position = UDim2.new(0, 14, 0, 8), BackgroundTransparency = 1,
        }, TopBar)
        local halo = new("ImageLabel", {
            Size = UDim2.new(2.1, 0, 2.1, 0), Position = UDim2.new(-0.55, 0, -0.55, 0), BackgroundTransparency = 1,
            Image = GLOW, ImageTransparency = 0.6, ZIndex = 1,
        }, logoHolder)
        new("ImageLabel", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = logo,
            ScaleType = Enum.ScaleType.Fit, ZIndex = 2,
        }, logoHolder)

        local brandLbl = T({
            Size = UDim2.new(0, 76, 0, 38), Position = UDim2.new(0, 58, 0, 8), Text = brand,
            Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = Color3.new(1, 1, 1),
        }, TopBar)
        local brandGrad = new("UIGradient", {}, brandLbl)

        local searchBox = F({
            Size = UDim2.new(1, -(136 + 56), 0, 26), Position = UDim2.new(0, 136, 0, 14),
            BackgroundColor3 = THEME.CardBg,
        }, TopBar)
        new("UISizeConstraint", { MaxSize = Vector2.new(250, 26) }, searchBox)
        corner(searchBox, 6)
        local searchStroke = stroke(searchBox, 0.8)
        local searchIcon = new("ImageLabel", {
            Size = UDim2.new(0, 13, 0, 13), Position = UDim2.new(0, 9, 0.5, -6.5), BackgroundTransparency = 1,
            ImageColor3 = THEME.TextMuted,
        }, searchBox)
        applyIcon(searchIcon, "search")
        local searchInput = new("TextBox", {
            PlaceholderText = "Search something", Position = UDim2.new(0, 28, 0, 0), Size = UDim2.new(1, -34, 1, 0),
            BackgroundTransparency = 1, Text = "", ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = THEME.TextPrimary,
            PlaceholderColor3 = THEME.TextMuted,
        }, searchBox)

        local closeBtn = B({
            Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -38, 0, 14), BackgroundTransparency = 1,
            Text = "×", Font = Enum.Font.GothamBold, TextSize = 20, TextColor3 = THEME.TextMuted,
        }, TopBar)

        -- dragging (top bar only, mouse + touch)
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

        -- sidebar ----------------------------------------------------
        local Sidebar = new("ScrollingFrame", {
            Size = UDim2.new(0, SIDE, 1, -102), Position = UDim2.new(0, 12, 0, 56), BackgroundTransparency = 1,
            BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
        }, Main)
        vlist(Sidebar, 2)
        local sideOrder = 0

        local Footer = F({
            Size = UDim2.new(0, SIDE, 0, 28), Position = UDim2.new(0, 16, 1, -38), BackgroundTransparency = 1,
        }, Main)
        local userLbl = T({
            Size = UDim2.new(1, 0, 0, 13), Text = string.lower(LP.Name), Font = Enum.Font.GothamBold, TextSize = 10,
            TextColor3 = THEME.TextMuted, TextTruncate = Enum.TextTruncate.AtEnd,
        }, Footer)
        local subLbl = T({
            Size = UDim2.new(1, 0, 0, 11), Position = UDim2.new(0, 0, 0, 14), Text = string.lower(brand),
            TextSize = 8, TextColor3 = THEME.TextDim,
        }, Footer)

        -- content area -----------------------------------------------
        local Content = F({
            Size = UDim2.new(1, -(SIDE + 36), 1, -66), Position = UDim2.new(0, SIDE + 24, 0, 56),
            BackgroundTransparency = 1,
        }, Main)

        -- theming for window chrome
        themed(function()
            Main.BackgroundColor3 = THEME.Background
            mainStroke.Color = THEME.Border
            glow.ImageColor3 = THEME.AccentDark
            halo.ImageColor3 = THEME.Accent
            brandGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, THEME.AccentSoft), ColorSequenceKeypoint.new(1, THEME.Accent),
            })
            searchBox.BackgroundColor3 = THEME.CardBg
            searchStroke.Color = THEME.Border
            searchIcon.ImageColor3 = THEME.TextMuted
            searchInput.TextColor3 = THEME.TextPrimary
            searchInput.PlaceholderColor3 = THEME.TextMuted
            closeBtn.TextColor3 = THEME.TextMuted
            userLbl.TextColor3 = THEME.TextMuted
            subLbl.TextColor3 = THEME.TextDim
        end)

        -- visibility ---------------------------------------------------
        local function setVisible(b)
            visible = b
            if b then
                scale.Scale = 0.93
                Main.Visible = true
                TweenService:Create(scale, SLOW, { Scale = 1 }):Play()
            else
                TweenService:Create(scale, FAST, { Scale = 0.93 }):Play()
                task.delay(0.19, function()
                    if not visible then Main.Visible = false end
                end)
            end
        end
        function Window:Open() setVisible(true) end
        function Window:Close() setVisible(false) end
        function Window:Toggle() setVisible(not visible) end
        function Window:SetToggleKey(k) if typeof(k) == "EnumItem" then toggleKey = k end end
        function Window:Destroy()
            for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
            Main:Destroy()
            if Window._open then Window._open:Destroy() end
        end
        closeBtn.MouseButton1Click:Connect(function() Window:Close() end)
        closeBtn.MouseEnter:Connect(function() setp(closeBtn, { TextColor3 = THEME.Accent }, true) end)
        closeBtn.MouseLeave:Connect(function() setp(closeBtn, { TextColor3 = THEME.TextMuted }, true) end)

        Connections[#Connections + 1] = UserInputService.InputBegan:Connect(function(input, gp)
            if gp or Listening then return end
            if input.KeyCode == toggleKey then Window:Toggle() end
        end)

        -- floating logo button ------------------------------------------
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

        -- search filter --------------------------------------------------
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

        -- tabs -----------------------------------------------------------
        local function paint(tab, animate)
            local on = (activeTab == tab)
            setp(tab.Btn, {
                BackgroundTransparency = on and 0 or 1, BackgroundColor3 = THEME.SidebarActive,
            }, animate)
            setp(tab.BtnStroke, { Transparency = on and 0 or 1, Color = THEME.BorderActive }, animate)
            setp(tab.Icon, { ImageColor3 = on and THEME.Accent or THEME.TextMuted }, animate)
            setp(tab.Title, { TextColor3 = on and THEME.TextPrimary or THEME.TextMuted }, animate)
        end
        selectTab = function(tab)
            if activeTab == tab then return end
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
                Size = UDim2.new(1, 0, 0, 22), LayoutOrder = sideOrder, Text = "   " .. string.upper(tostring(title)),
                Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = THEME.TextDim,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, Sidebar)
            themed(function() lbl.TextColor3 = THEME.TextDim end)
        end

        local function addTab(o)
            o = o or {}
            sideOrder = sideOrder + 1
            local tab = setmetatable({ Rows = {}, Cards = {}, PageOrder = 0 }, Container)
            tab.Tab = tab

            local btn = B({
                Size = UDim2.new(1, -4, 0, 30), LayoutOrder = sideOrder, BackgroundTransparency = 1,
                BackgroundColor3 = THEME.SidebarActive, Text = "",
            }, Sidebar)
            corner(btn, 6)
            local bst = stroke(btn, 1, THEME.BorderActive)
            bst.Transparency = 1
            local icon = new("ImageLabel", {
                Size = UDim2.new(0, 15, 0, 15), Position = UDim2.new(0, 9, 0.5, -7.5), BackgroundTransparency = 1,
                ImageColor3 = THEME.TextMuted,
            }, btn)
            local hasIcon = applyIcon(icon, o.Icon)
            local title = T({
                Size = UDim2.new(1, hasIcon and -34 or -16, 1, 0), Position = UDim2.new(0, hasIcon and 31 or 10, 0, 0),
                Text = tostring(o.Title or "Tab"), Font = Enum.Font.GothamMedium, TextSize = 11,
                TextColor3 = THEME.TextMuted, TextTruncate = Enum.TextTruncate.AtEnd,
            }, btn)

            local page = new("ScrollingFrame", {
                Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
                ScrollBarThickness = 2, ScrollBarImageColor3 = THEME.Accent, CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
            }, Content)
            vlist(page, 10)
            pad(page, 0, 8, 0, 6)
            themed(function() page.ScrollBarImageColor3 = THEME.Accent end)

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
        scale.Scale = 0.93
        TweenService:Create(scale, SLOW, { Scale = 1 }):Play()

        return Window
    end
end


YinUI:SetTheme(_G.G_Theme)
local Window = YinUI:CreateWindow({
    Title = "Yin Hub",
    Logo = "rbxassetid://112912821686427",
    Size = UDim2.fromOffset(640, 420),
    ToggleKey = Enum.KeyCode.G,
})
    [L("主要功能")] = Window:Section({ Title = L("主要功能"), Opened = true }),
    [L("设置")] = Window:Section({ Title = L("设置"), Opened = true }),
}
local RJR = {
    [L("主要功能")] = Tabs[L("主要功能")]:Tab({ Title = L("主要功能"), Icon = "zap" }),
    [L("杀戮光环")] = Tabs[L("主要功能")]:Tab({ Title = L("杀戮光环"), Icon = "sword" }),
    ["ESP"]     = Tabs[L("主要功能")]:Tab({ Title = "ESP", Icon = "eye" }),
    [L("绘制")]     = Tabs[L("主要功能")]:Tab({ Title = L("FOV"), Icon = "pen-tool" }),
    [L("传送")]     = Tabs[L("主要功能")]:Tab({ Title = L("传送"), Icon = "users" }),
    [L("杂项")]     = Tabs[L("主要功能")]:Tab({ Title = L("杂项"), Icon = "list" }),
    [L("商店")]     = Tabs[L("主要功能")]:Tab({ Title = L("商店"), Icon = "shopping-cart" }),
    [L("服务器")]   = Tabs[L("设置")]:Tab({ Title = L("服务器"), Icon = "server" }),
    [L("设置")]     = Tabs[L("设置")]:Tab({ Title = L("设置"), Icon = "settings" }),
}
local function IsAlive(character)
    if not character then return false end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    return humanoid and humanoid.Health and humanoid.Health > 0
end
local function GetRandomValidPart(target)
    if not target then return nil end
    local hrp = target:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local parts = { target:FindFirstChild("Head"), target:FindFirstChild("UpperTorso"), target:FindFirstChild("LowerTorso"), target:FindFirstChild("Torso"), hrp }
    local validParts = {}
    for _, p in ipairs(parts) do
        if p and p:IsA("BasePart") then table.insert(validParts, p) end
    end
    if #validParts > 0 then return validParts[math.random(1, #validParts)] end
    return hrp
end
local M1_State = { consecutiveFailures = 0, maxConsecutiveFailures = 5, Remotes = nil, Net = nil, RegisterAttack = nil, RegisterHit = nil, Enemies = nil }
local function M1_CheckAndGetCoreComponents()
    if M1_State.Remotes and M1_State.Net and M1_State.RegisterAttack and M1_State.RegisterHit and M1_State.Enemies then
        return M1_State.Remotes, M1_State.Net, M1_State.RegisterAttack, M1_State.RegisterHit, M1_State.Enemies
    end
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local Modules = ReplicatedStorage:FindFirstChild("Modules")
    local Net = Modules and Modules:FindFirstChild("Net")
    local RegisterAttack = Net and (Net:FindFirstChild("RE/RegisterAttack") or Net:FindFirstChild("RegisterAttack"))
    local RegisterHit = Net and (Net:FindFirstChild("RE/RegisterHit") or Net:FindFirstChild("RegisterHit"))
    local Enemies = workspace:FindFirstChild("Enemies") or workspace:FindFirstChild("NPCs")
    if Remotes and Modules and Net and RegisterAttack and RegisterHit and Enemies then
        M1_State.Remotes = Remotes; M1_State.Net = Net; M1_State.RegisterAttack = RegisterAttack; M1_State.RegisterHit = RegisterHit; M1_State.Enemies = Enemies
        return Remotes, Net, RegisterAttack, RegisterHit, Enemies
    end
    return nil, nil, nil, nil, nil
end
local function M1_ProcessEnemies(OthersEnemies, Folder)
    if not Folder or not _G.G_AttackMobs then return nil end
    local BasePart = nil
    local myPos = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart and LocalPlayer.Character.PrimaryPart.Position
    if not myPos then return nil end
    for _, Enemy in ipairs(Folder:GetChildren()) do
        if Enemy == LocalPlayer.Character or not IsAlive(Enemy) then continue end
        local enemyRoot = Enemy:FindFirstChild("HumanoidRootPart")
        if not enemyRoot then continue end
        if (enemyRoot.Position - myPos).Magnitude < 500 then
             local foundPart = GetRandomValidPart(Enemy)
             if foundPart then
                table.insert(OthersEnemies, {Enemy, foundPart})
                BasePart = foundPart
             end
        end
    end
    return BasePart
end
local function M1_ProcessRealPlayers(OthersEnemies)
    if not _G.G_AttackPlayers then return nil end
    local BasePart = nil
    local myPos = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart and LocalPlayer.Character.PrimaryPart.Position
    if not myPos then return nil end
    for _, OtherPlayer in ipairs(Players:GetPlayers()) do
        if OtherPlayer == LocalPlayer then continue end
        local OtherChar = OtherPlayer.Character
        if not IsAlive(OtherChar) then continue end
        local foundPart = GetRandomValidPart(OtherChar)
        if foundPart and LocalPlayer:DistanceFromCharacter(foundPart.Position) < 500 then
            table.insert(OthersEnemies, {OtherChar, foundPart})
            BasePart = foundPart
        end
    end
    return BasePart
end
local function M1_Attack(BasePart, OthersEnemies)
    local _, Net, temp_RegisterAttack, temp_RegisterHit, _ = M1_CheckAndGetCoreComponents()
    if not (BasePart and OthersEnemies and #OthersEnemies > 0 and temp_RegisterAttack and temp_RegisterHit) then
        M1_State.consecutiveFailures = M1_State.consecutiveFailures + 1
        if M1_State.consecutiveFailures >= M1_State.maxConsecutiveFailures then
            M1_State.Remotes = nil; M1_State.Net = nil; M1_State.RegisterAttack = nil; M1_State.RegisterHit = nil; M1_State.Enemies = nil; M1_State.consecutiveFailures = 0
        end
        return
    end
    M1_State.consecutiveFailures = 0
    local success, _ = pcall(function()
        temp_RegisterAttack:FireServer(0.3)
        temp_RegisterHit:FireServer(BasePart, OthersEnemies)
    end)
    if not success then M1_State.RegisterAttack = nil; M1_State.RegisterHit = nil end
end
local function PerformAttackMode1()
    local _, _, _, _, Enemies = M1_CheckAndGetCoreComponents()
    if not Enemies then M1_State.Enemies = nil; return end
    local OthersEnemies = {}
    local Part1 = M1_ProcessEnemies(OthersEnemies, Enemies)
    local Part2 = M1_ProcessRealPlayers(OthersEnemies)
    if #OthersEnemies > 0 then M1_Attack(Part1 or Part2, OthersEnemies) end
end
local Settings = { Range = 5000, AttackSpeed = 0.05, AutoScanRemotes = true }
local Net = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
local RegisterAttack = Net:WaitForChild("RE/RegisterAttack")
local RegisterHit = Net:WaitForChild("RE/RegisterHit")
local RemoteSeed = Net:FindFirstChild("seed")
local State = { FoundRemote = nil, FoundRemoteId = nil, LastAttack = 0 }
if Settings.AutoScanRemotes then
    task.spawn(function()
        local folders = { ReplicatedStorage:FindFirstChild("Util"), ReplicatedStorage:FindFirstChild("Common"), ReplicatedStorage:FindFirstChild("Remotes"), ReplicatedStorage:FindFirstChild("Assets"), ReplicatedStorage:FindFirstChild("FX") }
        local function checkChild(child)
            if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
                State.FoundRemoteId = child:GetAttribute("Id")
                State.FoundRemote = child
            end
        end
        for _, folder in ipairs(folders) do
            if folder then
                for _, child in ipairs(folder:GetChildren()) do checkChild(child) end
                folder.ChildAdded:Connect(checkChild)
            end
        end
    end)
end
local function GetTargets()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return {} end
    local targets = {}
    local myPos = root.Position
    local folders = {workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Characters")}
    for _, folder in ipairs(folders) do
        if not folder then continue end
        for _, model in ipairs(folder:GetChildren()) do
            if model == char then continue end
            local tRoot = model:FindFirstChild("HumanoidRootPart")
            local tHum = model:FindFirstChild("Humanoid")
            if tRoot and tHum and tHum.Health > 0 then
                local dist = (tRoot.Position - myPos).Magnitude
                if dist <= Settings.Range then
                    table.insert(targets, { Model = model, Root = tRoot, Head = model:FindFirstChild("Head") or tRoot })
                end
            end
        end
    end
    return targets
end
local function PerformAttackMode2()
    local char = LocalPlayer.Character
    if not char then return end
    local hasTool = char:FindFirstChildOfClass("Tool") or char:FindFirstChild("EquippedWeapon")
    if not hasTool then return end
    local targets = GetTargets()
    if #targets == 0 then return end
    local mainTarget = targets[1]
    local hitList = {}
    for i, target in ipairs(targets) do table.insert(hitList, {target.Model, target.Root}) end
    RegisterAttack:FireServer()
    local fakeHash = tostring(LocalPlayer.UserId):sub(2,4) .. tostring(math.random(10000, 99999))
    pcall(function()
        RegisterHit:FireServer(mainTarget.Head, hitList, {}, fakeHash)
    end)
    if State.FoundRemote and State.FoundRemoteId then
        pcall(function()
            local seedValue = RemoteSeed and RemoteSeed:InvokeServer() or 1
            local encryptedId = bit32.bxor(State.FoundRemoteId + 909090, seedValue * 2)
            local rawName = "RE/RegisterHit"
            local timestamp = math.floor(workspace:GetServerTimeNow() / 10 % 10) + 1
            local encryptedName = string.gsub(rawName, ".", function(c) return string.char(bit32.bxor(string.byte(c), timestamp)) end)
            State.FoundRemote:FireServer(encryptedName, encryptedId, mainTarget.Head, hitList)
        end)
    end
end
local function PerformAttack()
    if not _G.G_FastAttack then return end
    if _G.G_FastAttackMode == "模式1" then
        local Character = LocalPlayer.Character
        local Equipped = Character and IsAlive(Character) and Character:FindFirstChildOfClass("Tool")
        if not Equipped or Equipped.ToolTip == "Gun" then return end
        PerformAttackMode1()
    else
        PerformAttackMode2()
    end
end
task.spawn(function()
    while true do
        local startTime = tick()
        pcall(PerformAttack)
        if _G.G_FastAttackMode == "模式1" then
             task.wait(0.3)
        else
             local elapsed = tick() - startTime
             local waitTime = math.max(0.05 - elapsed, 0.001)
             task.wait(waitTime)
        end
    end
end)
RJR[L("杀戮光环")]:Toggle({
    Title = L("开启快速攻击"),
    Value = _G.G_FastAttack,
    Callback = function(v)
        _G.G_FastAttack = v
        SaveConfiguration()
    end
})

RJR[L("杀戮光环")]:Dropdown({
    Title = L("快速攻击模式"),
    Values = {"模式1", "模式2(部分账号失效用)"},
    Value = _G.G_FastAttackMode,
    Callback = function(v)
        _G.G_FastAttackMode = v
        SaveConfiguration()
    end
})
RJR[L("杀戮光环")]:Toggle({
    Title = L("攻击怪物(此页面所有功能)"),
    Value = _G.G_AttackMobs,
    Callback = function(v) 
        _G.G_AttackMobs = v 
        SaveConfiguration()
    end
})
RJR[L("杀戮光环")]:Toggle({
    Title = L("攻击玩家(此页面所有功能)"),
    Value = _G.G_AttackPlayers,
    Callback = function(v) 
        _G.G_AttackPlayers = v 
        SaveConfiguration()
    end
})
task.spawn(function()
    local Modules = ReplicatedStorage:WaitForChild("Modules")
    local DragonNet = Modules:WaitForChild("Net")
    local ShootGunEvent = DragonNet:WaitForChild("RE/ShootGunEvent")
    local Validator2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Validator2")
    local getupval = debug.getupvalue or getupvalue
    local setupval = debug.setupvalue or setupvalue
    local getupvals = debug.getupvalues or getupvalues
    local ShootFunction
    local V_Idx = { v26 = 12, v22 = 13, v25 = 14, v21 = 15, v23 = 16, v24 = 17, v27 = 18 }
    local function InitDragonGun()
        local success, result = pcall(require, ReplicatedStorage:WaitForChild("Controllers"):WaitForChild("CombatController"))
        if success and type(result) == "table" and result.Attack then ShootFunction = getupval(result.Attack, 9) end
    end
    local function GetNextValidator()
        if not ShootFunction then InitDragonGun() end
        if not ShootFunction then return 0, 0 end
        local upvals = getupvals(ShootFunction)
        if not upvals then return 0, 0 end
        if upvals[V_Idx.v21] ~= 727595 then
            for i, v in pairs(upvals) do
                if v == 727595 then
                    local offset = i - 15
                    V_Idx.v21 = i; V_Idx.v22 = 13 + offset; V_Idx.v23 = 16 + offset; V_Idx.v24 = 17 + offset
                    V_Idx.v26 = 12 + offset; V_Idx.v25 = 14 + offset; V_Idx.v27 = 18 + offset
                    break
                end
            end
        end
        local v1 = getupval(ShootFunction, V_Idx.v21)
        local v2 = getupval(ShootFunction, V_Idx.v22)
        local v3 = getupval(ShootFunction, V_Idx.v23)
        local v4 = getupval(ShootFunction, V_Idx.v24)
        local v5 = getupval(ShootFunction, V_Idx.v25)
        local v6 = getupval(ShootFunction, V_Idx.v26)
        local v7 = getupval(ShootFunction, V_Idx.v27)
        if not (v1 and v2 and v3 and v4 and v5 and v6 and v7) then return 0, 0 end
        local v8 = v6 * v2
        local v9 = (v5 * v2 + v6 * v1) % v3
        v9 = (v9 * v3 + v8) % v4
        v5 = math.floor(v9 / v3)
        v6 = v9 - v5 * v3
        v7 = v7 + 1
        setupval(ShootFunction, V_Idx.v25, v5); setupval(ShootFunction, V_Idx.v26, v6); setupval(ShootFunction, V_Idx.v27, v7)
        return math.floor(v9 / v4 * 16777215), v7
    end
    local function GetClosestTarget()
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local closest, dist = nil, math.huge
        local myPos = root.Position
        if _G.G_AttackMobs then
            local enemiesFolder = workspace:FindFirstChild("Enemies")
            if enemiesFolder then
                for _, enemy in enemiesFolder:GetChildren() do
                    local eHum = enemy:FindFirstChildOfClass("Humanoid")
                    local eRoot = enemy:FindFirstChild("HumanoidRootPart")
                    if eHum and eHum.Health > 0 and eRoot then
                        local d = (eRoot.Position - myPos).Magnitude
                        if d < dist then dist = d; closest = eRoot end
                    end
                end
            end
        end
        if _G.G_AttackPlayers then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local pHum = player.Character:FindFirstChildOfClass("Humanoid")
                    local pRoot = player.Character:FindFirstChild("HumanoidRootPart")
                    if pHum and pHum.Health > 0 and pRoot then
                        local d = (pRoot.Position - myPos).Magnitude
                        if d < dist then dist = d; closest = pRoot end
                    end
                end
            end
        end
        return closest
    end
    while task.wait(0.085) do
        if not _G.G_DragonGunM1 then continue end
        pcall(function()
            local char = LocalPlayer.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if not tool or tool.ToolTip ~= "Gun" then return end
            local targetPart = GetClosestTarget()
            if not targetPart then return end
            local valCode, valCount = GetNextValidator()
            if valCode ~= 0 then Validator2:FireServer(valCode, valCount) end
            tool:SetAttribute("LocalOverheat", 0)
            tool:SetAttribute("LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1)
            ShootGunEvent:FireServer(targetPart.Position, { targetPart })
        end)
    end
end)
RJR[L("杀戮光环")]:Toggle({
    Title = L("枪械 m1"),
    Value = _G.G_DragonGunM1,
    Callback = function(v) 
        _G.G_DragonGunM1 = v 
        SaveConfiguration()
    end
})
local FruitAttackConnection = nil
local FruitAttack = false
local function GetPlayerFruit()
    local char = LocalPlayer.Character
    if not char then return nil end
    for _, tool in pairs(char:GetChildren()) do
        if tool:IsA("Tool") and tool.ToolTip == "Blox Fruit" then
            return tool
        end
    end
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if backpack then
        for _, tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and tool.ToolTip == "Blox Fruit" then
                return tool
            end
        end
    end
    return nil
end
local function SetFruitM1Enabled(enabled)
    FruitAttack = enabled
    if enabled then
        if FruitAttackConnection then
            task.cancel(FruitAttackConnection)
        end
        FruitAttackConnection = task.spawn(function()
            while FruitAttack do
                task.wait(0.1)
                local fruit = GetPlayerFruit()
                if not fruit then continue end
                local remote = fruit:FindFirstChild("LeftClickRemote")
                if not remote then continue end
                local char = LocalPlayer.Character
                local myHRP = char and char:FindFirstChild("HumanoidRootPart")
                if not myHRP then continue end
                if _G.G_AttackPlayers then
                    for _, player in pairs(game:GetService("Players"):GetPlayers()) do
                        if player ~= LocalPlayer and player.Character then
                            local targetHRP = player.Character:FindFirstChild("HumanoidRootPart")
                            local hum       = player.Character:FindFirstChild("Humanoid")
                            if targetHRP and hum and hum.Health > 0 then
                                  if (targetHRP.Position - myHRP.Position).Magnitude < 500 then
                                      local dir = (targetHRP.Position - myHRP.Position).Unit
                                    pcall(function() remote:FireServer(Vector3.new(dir.X, dir.Y, dir.Z), 1, true) end)
                                end
                            end
                        end
                    end
                end
                if _G.G_AttackMobs then
                    local enemiesFolder = workspace:FindFirstChild("Enemies")
                    if enemiesFolder then
                        for _, npc in pairs(enemiesFolder:GetChildren()) do
                            local targetHRP = npc:FindFirstChild("HumanoidRootPart")
                            local hum       = npc:FindFirstChild("Humanoid")
                              if targetHRP and hum and hum.Health > 0 then
                                  if (targetHRP.Position - myHRP.Position).Magnitude < 500 then
                                      local dir = (targetHRP.Position - myHRP.Position).Unit
                                      pcall(function() remote:FireServer(Vector3.new(dir.X, dir.Y, dir.Z), 1, true) end)
                                end
                            end
                        end
                    end
                end
            end
        end)
    else
        if FruitAttackConnection then
            task.cancel(FruitAttackConnection)
            FruitAttackConnection = nil
        end
    end
end
if _G.G_FruitM1 then
    SetFruitM1Enabled(true)
end
RJR[L("杀戮光环")]:Toggle({
    Title = L("果实m1"),
    Value = _G.G_FruitM1,
    Callback = function(vatt)
        _G.G_FruitM1 = vatt
        SetFruitM1Enabled(vatt)
        SaveConfiguration()
    end
})
local function startAutoHakiLoop()
    task.spawn(function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local remotes = ReplicatedStorage:WaitForChild("Remotes", 5)
        local commF = remotes and remotes:WaitForChild("CommF_", 5)
        while true do
            task.wait(2) 
            if _G.G_AutoHaki and commF then
                local Character = LocalPlayer.Character
                if Character and not Character:FindFirstChild("HasBuso") then
                    pcall(function()
                        commF:InvokeServer("Buso")
                    end)
                end
            end
        end
    end)
end
local function handleAbility(abilityType)
    task.spawn(function()
        while true do
            if (_G["G_Auto"..abilityType]) then
                if abilityType == "V4" then
                    local Awakening = LocalPlayer:FindFirstChild("Backpack") and LocalPlayer.Backpack:FindFirstChild("Awakening")
                    if Awakening and Awakening:FindFirstChild("RemoteFunction") then
                        pcall(function() Awakening.RemoteFunction:InvokeServer(true) end)
                    end
                elseif abilityType == "V3" then
                    local ReplicatedStorage = game:GetService("ReplicatedStorage")
                    local CommE = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("CommE")
                    if CommE then
                        pcall(function() CommE:FireServer("ActivateAbility") end)
                    end
                end
            end
            task.wait(1)
        end
    end)
end
startAutoHakiLoop()
handleAbility("V3")
handleAbility("V4")

local fleeConnection = nil
local function StartAutoFlee()
    if fleeConnection then return end
    fleeConnection = task.spawn(function()
        while _G.G_AutoFlee do
            task.wait(0.01)
            pcall(function()
                local char = LocalPlayer.Character
                local hum = char and char:FindFirstChild("Humanoid")
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hum or not hrp or hum.Health <= 0 then return end
                local hpPercent = (hum.Health / hum.MaxHealth) * 100
                if hpPercent <= _G.G_AutoFleeHP then
                    hrp.CFrame = hrp.CFrame + Vector3.new(0, 20, 0)
                end
            end)
        end
        fleeConnection = nil
    end)
end
local function StopAutoFlee()
    fleeConnection = nil
end
if _G.G_AutoFlee then StartAutoFlee() end
RJR[L("主要功能")]:Toggle({
    Title = L("自动武装色"),
    Value = _G.G_AutoHaki,
    Callback = function(v)
        _G.G_AutoHaki = v
        SaveConfiguration()
    end
})
RJR[L("主要功能")]:Toggle({
    Title = L("自动 V3"),
    Value = _G.G_AutoV3,
    Callback = function(v)
        _G.G_AutoV3 = v
        SaveConfiguration()
    end
})
RJR[L("主要功能")]:Toggle({
    Title = L("自动 V4"),
    Value = _G.G_AutoV4,
    Callback = function(v)
        _G.G_AutoV4 = v
        SaveConfiguration()
    end
})
RJR[L("主要功能")]:Toggle({
    Title = L("自动逃跑"),
    Value = _G.G_AutoFlee,
    Callback = function(v)
        _G.G_AutoFlee = v
        if v then StartAutoFlee() else StopAutoFlee() end
        SaveConfiguration()
    end
})
RJR[L("主要功能")]:Slider({
    Title = L("逃跑血量阈值(%)"),
    Value = {
        Min = 1,
        Max = 100,
        Default = _G.G_AutoFleeHP or 30
    },
    Callback = function(v)
        _G.G_AutoFleeHP = v
        SaveConfiguration()
    end
})
local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    if _G.G_SilentAimSkill and _G.G_SilentAimTargetPos and (method == "FireServer" or method == "InvokeServer") then
        local sName = tostring(self)
        if sName == "RemoteEvent" or sName == "CommE" or sName == "RemoteFunction" then
            for i, v in pairs(args) do
                if typeof(v) == "Vector3" then
                    args[i] = _G.G_SilentAimTargetPos
                end
            end
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)
setreadonly(mt, true)
local translateConnection
local function StartTranslateAccel()
    if translateConnection then return end
    translateConnection = RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local humanoid = char:FindFirstChild("Humanoid")
        if not humanoid or humanoid.Health <= 0 then return end
        if humanoid.MoveDirection.Magnitude > 0 then
             local speedMultiplier = _G.G_translateSpeed * 0.033 
             char:TranslateBy(humanoid.MoveDirection * speedMultiplier)
        end
    end)
end
local function StopTranslateAccel()
    if translateConnection then
        translateConnection:Disconnect()
        translateConnection = nil
    end
end
local stateConn
local function updateJumpPower(humanoid)
    if not humanoid then return end
    if humanoid.UseJumpPower then
        humanoid.JumpPower = _G.G_jumpEnabled and _G.G_jumpHeight or 50
    else
        humanoid.JumpHeight = _G.G_jumpEnabled and _G.G_jumpHeight or 7.2
    end
end
local function bindHumanoid(humanoid)
    if stateConn then
        stateConn:Disconnect()
        stateConn = nil
    end
    local prop = humanoid.UseJumpPower and "JumpPower" or "JumpHeight"
    stateConn = humanoid:GetPropertyChangedSignal(prop):Connect(function()
        if _G.G_jumpEnabled then
            updateJumpPower(humanoid)
        end
    end)
    updateJumpPower(humanoid)
end
LocalPlayer.CharacterAdded:Connect(function(character)
    local humanoid = character:WaitForChild("Humanoid", 5)
    if humanoid then
        bindHumanoid(humanoid)
    end
end)
if LocalPlayer.Character then
    local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
    if humanoid then
        bindHumanoid(humanoid)
    end
end
if _G.G_translateAccel then
    StartTranslateAccel()
end
local ESPRunning = false
local espObjects = {}
local espUpdateConnection = nil
local function getTeamInfo(player)
    if not player.Team then
        return "Unknown", Color3.fromRGB(255,255,255)
    end
    if player.Team.Name == "Marines" then
        return "海军", Color3.fromRGB(0,170,255)
    else
        return "海贼", Color3.fromRGB(255,70,70)
    end
end
local function hexToColor3(hex)
    local r = tonumber(hex:sub(1,2), 16) / 255 or 0
    local g = tonumber(hex:sub(3,4), 16) / 255 or 1
    local b = tonumber(hex:sub(5,6), 16) / 255 or 0
    return Color3.new(r, g, b)
end
local function removeESP(player)
    if espObjects[player] then
        pcall(function()
            espObjects[player].gui:Destroy()
            if espObjects[player].highlight then
                espObjects[player].highlight:Destroy()
            end
        end)
        espObjects[player] = nil
    end
end
local function createESP(player)
    if player:GetAttribute("IsAuthor") or 
       player.Name == "Mas_Yes" or 
       player.Name == "sjqgduf" or 
       player.Name == "huha123444" or 
       player.Name == "ksxrcm111" or
       player.Name == "Dddyy5" then 
        return 
    end
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    local team, color = getTeamInfo(player)
    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0,200,0,70)
    billboard.StudsOffset = Vector3.new(0,3,0)
    billboard.AlwaysOnTop = true
    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1,0,1,0)
    text.BackgroundTransparency = 1
    text.TextScaled = false
    text.TextSize = _G.G_ESP_TextSize
    text.RichText = true
    text.Font = Enum.Font.SourceSansBold
    text.TextStrokeTransparency = 0
    text.TextColor3 = color
    text.Parent = billboard
    billboard.Parent = head
    local highlight = nil
    if _G.G_ESP_Highlight then
        local hlColor = hexToColor3(_G.G_ESP_HighlightColor)
        highlight = Instance.new("Highlight")
        highlight.Name = "ESP_PlayerHighlight"
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.FillColor = hlColor
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = hlColor
        highlight.OutlineTransparency = 0
        highlight.Parent = char
    end
    espObjects[player] = {
        gui = billboard,
        label = text,
        char = char,
        highlight = highlight
    }
end
local lastESPUpdate = 0
local ESP_UPDATE_INTERVAL = 0.1
local playerCache = {}
local function getPlayerData(player)
    if not playerCache[player] then
        playerCache[player] = {
            level = "?",
            fruit = "None",
            bounty = 0,
            team = "Unknown",
            color = Color3.fromRGB(255, 255, 255),
            lastUpdate = 0
        }
    end
    local data = playerCache[player]
    local now = tick()
    if now - data.lastUpdate > 5 then
        pcall(function() data.level = player.Data.Level.Value end)
        pcall(function() data.fruit = player.Data.DevilFruit.Value end)
        pcall(function() data.bounty = player.leaderstats["Bounty/Honor"].Value end)
        data.team, data.color = getTeamInfo(player)
        data.lastUpdate = now
    end
    return data
end
local function updateESP()
    local now = tick()
    if now - lastESPUpdate < ESP_UPDATE_INTERVAL then return end
    lastESPUpdate = now
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local myPos = myRoot.Position
    for _,player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if player:GetAttribute("IsAuthor") or 
               player.Name == "Mas_Yes" or 
               player.Name == "sjqgdu6" or 
               player.Name == "huha124444" or 
               player.Name == "ksxrcn111" or
               player.Name == "Dddyy5" then 
                if espObjects[player] then
                    removeESP(player)
                end
                continue 
            end
            local char = player.Character
            local head = char and char:FindFirstChild("Head")
            local data = espObjects[player]
            if char and head then
                if not data or data.char ~= char or not data.gui.Parent then
                    removeESP(player)
                    createESP(player)
                    data = espObjects[player]
                end
            else
                if data then
                    removeESP(player)
                end
                continue
            end
            if not data then continue end
            if char then
                local hum = char:FindFirstChild("Humanoid")
                local root = char:FindFirstChild("HumanoidRootPart")
                if hum and root then
                    local distance = math.floor((root.Position - myPos).Magnitude)
                    local hp = math.floor((hum.Health/hum.MaxHealth)*100)
                    local pData = getPlayerData(player)
                    local level = pData.level
                    local fruit = pData.fruit
                    local bounty = pData.bounty
                    local team = pData.team
                    local color = pData.color
                    local warnTag = ""
                    if bounty > 10000000 then
                        warnTag = "⚠ "
                    end
                    local pvpState = "⚔ PVP已开启 "
                    local pvpIcon = "🔴 "
                    local isPvpDisabled = false
                    if player:GetAttribute("PvpDisabled") == true then
                        pvpState = "PvP已关闭 "
                        pvpIcon = "🟢 "
                        isPvpDisabled = true
                    end
                    data.label.TextColor3 = color
                    if data.label.TextSize ~= _G.G_ESP_TextSize then
                        data.label.TextSize = _G.G_ESP_TextSize
                    end
                    local parts = {}
                    if _G.G_ESP_Name then parts[#parts+1] = warnTag .. "[" .. team .. "] <font color=\"rgb(255,255,0)\">" .. player.Name .. "</font>" end
                    if _G.G_ESP_Level then parts[#parts+1] = " [Lv." .. level .. "]" end
                    if isPvpDisabled then
                        parts[#parts+1] = "\n<font color=\"rgb(0,255,0)\">" .. pvpIcon .. pvpState .. "</font>\n"
                    else
                        parts[#parts+1] = "\n" .. pvpIcon .. pvpState .. "\n"
                    end
                    if _G.G_ESP_Fruit then parts[#parts+1] = "水果: " .. fruit .. "\n" end
                    if _G.G_ESP_Bounty then parts[#parts+1] = "赏金: " .. math.floor(bounty/1000000) .. "M\n" end
                    if _G.G_ESP_Distance then parts[#parts+1] = distance .. "米 | " end
                    if _G.G_ESP_HP then parts[#parts+1] = "生命 " .. hp .. "%" end
                    data.label.Text = table.concat(parts)
            
                    if _G.G_ESP_Highlight then
                        local hlColor = hexToColor3(_G.G_ESP_HighlightColor)
                        pcall(function()
                            for _, child in ipairs(char:GetChildren()) do
                                if child:IsA("Highlight") and child.Name ~= "ESP_PlayerHighlight" then
                                    child.FillColor = hlColor
                                    child.OutlineColor = hlColor
                                    child.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                                end
                            end
                        end)
                        if not data.highlight or not data.highlight.Parent then
                            local hl = Instance.new("Highlight")
                            hl.Name = "ESP_PlayerHighlight"
                            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            hl.FillColor = hlColor
                            hl.FillTransparency = 0.5
                            hl.OutlineColor = hlColor
                            hl.OutlineTransparency = 0
                            hl.Parent = char
                            data.highlight = hl
                        else
                            data.highlight.FillColor = hlColor
                            data.highlight.OutlineColor = hlColor
                            data.highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        end
                    else
                        if data.highlight then
                            data.highlight:Destroy()
                            data.highlight = nil
                        end
                    end
                end
            end
        end
    end
end
function EnableESP()
    if ESPRunning then return end
    ESPRunning = true
    for _, player in ipairs(Players:GetPlayers()) do
        createESP(player)
    end
    espUpdateConnection = task.spawn(function()
        while ESPRunning do
            pcall(updateESP)
            task.wait(ESP_UPDATE_INTERVAL)
        end
    end)
end
function DisableESP()
    ESPRunning = false
    espUpdateConnection = nil
    for player, _ in pairs(espObjects) do
        removeESP(player)
    end
    espObjects = {}
end
if not _G.ESP_Initialized then
    _G.ESP_Initialized = true
    Players.PlayerRemoving:Connect(function(player)
        removeESP(player)
        playerCache[player] = nil
    end)
end
task.spawn(function()
    task.wait(1)
    if _G.G_ESPEnabled then
        EnableESP()
    end
end)

RJR[L("主要功能")]:Input({
    Title = L("移动速度"),
    Value = tostring(_G.G_translateSpeed),
    Placeholder = "1 - 2000",
    Callback = function(text)
        local v = tonumber(text)
        if v then
            _G.G_translateSpeed = math.clamp(v, 1, 2000)
            SaveConfiguration()
        end
    end
})

RJR[L("主要功能")]:Toggle({
    Title = L("加速开关"),
    Value = _G.G_translateAccel,
    Callback = function(state)
        _G.G_translateAccel = state
        if state then
            StartTranslateAccel()
        else
            StopTranslateAccel()
        end
        SaveConfiguration()
    end
})

RJR[L("主要功能")]:Input({
    Title = L("跳跃高度"),
    Value = tostring(_G.G_jumpHeight),
    Placeholder = "50 - 500",
    Callback = function(text)
        local v = tonumber(text)
        if v then
            _G.G_jumpHeight = math.clamp(v, 50, 500)
            if _G.G_jumpEnabled and LocalPlayer.Character then
                updateJumpPower(LocalPlayer.Character:FindFirstChild("Humanoid"))
            end
            SaveConfiguration()
        end
    end
})

RJR[L("主要功能")]:Toggle({
    Title = L("高跳开启"),
    Value = _G.G_jumpEnabled,
    Callback = function(state)
        _G.G_jumpEnabled = state
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
            if humanoid then
                if state then
                    bindHumanoid(humanoid) 
                else
                    if humanoid.UseJumpPower then
                        humanoid.JumpPower = 50
                    else
                        humanoid.JumpHeight = 7.2
                    end
                    if stateConn then
                        stateConn:Disconnect()
                        stateConn = nil
                    end
                end
            end
        end
        SaveConfiguration()
    end
})

RJR[L("主要功能")]:Button({
    Title = L("飞行"),
    Icon = "wind",
    Callback = function()
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/ttker951-dot/y1/refs/heads/main/fly"))()
        end)
    end
})
RJR["ESP"]:Toggle({
    Title = L("ESP 开关"),
    Value = _G.G_ESPEnabled,
    Callback = function(state)
        _G.G_ESPEnabled = state
        if state then EnableESP() else DisableESP() end
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("显示玩家名字"),
    Value = _G.G_ESP_Name,
    Callback = function(v)
        _G.G_ESP_Name = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("显示玩家等级"),
    Value = _G.G_ESP_Level,
    Callback = function(v)
        _G.G_ESP_Level = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("显示玩家赏金"),
    Value = _G.G_ESP_Bounty,
    Callback = function(v)
        _G.G_ESP_Bounty = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("显示恶魔果实"),
    Value = _G.G_ESP_Fruit,
    Callback = function(v)
        _G.G_ESP_Fruit = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("显示距离"),
    Value = _G.G_ESP_Distance,
    Callback = function(v)
        _G.G_ESP_Distance = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("显示血量"),
    Value = _G.G_ESP_HP,
    Callback = function(v)
        _G.G_ESP_HP = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Toggle({
    Title = L("高亮显示玩家"),
    Value = _G.G_ESP_Highlight,
    Callback = function(v)
        _G.G_ESP_Highlight = v
        SaveConfiguration()
    end
})
RJR["ESP"]:Colorpicker({
    Title = L("高亮颜色"),
    Default = hexToColor3(_G.G_ESP_HighlightColor),
    Transparency = 0,
    Callback = function(color)
        _G.G_ESP_HighlightColor = string.format("%02X%02X%02X",
            math.floor(color.R * 255 + 0.5),
            math.floor(color.G * 255 + 0.5),
            math.floor(color.B * 255 + 0.5))
        SaveConfiguration()
    end
})
RJR["ESP"]:Slider({
    Title = L("ESP 字体大小"),
    Value = {
        Min = 8,
        Max = 32,
        Default = _G.G_ESP_TextSize or 14
    },
    Callback = function(v)
        _G.G_ESP_TextSize = v
        SaveConfiguration()
    end
})



local function ApplyCameraZoom()
    if _G.G_currentZoom and _G.G_currentZoom > 0 then
        LocalPlayer.CameraMaxZoomDistance = _G.G_currentZoom
        LocalPlayer.CameraMinZoomDistance = 0.5
    else
        LocalPlayer.CameraMaxZoomDistance = 128
        LocalPlayer.CameraMinZoomDistance = 0.5
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    ApplyCameraZoom()
end)

task.spawn(function()
    task.wait(0.5)
    ApplyCameraZoom()
end)

local DodgeNoCooldownRunning = false
local function DodgeNoCooldown()
    if _G.G_DodgeNoCooldown and not DodgeNoCooldownRunning then
        DodgeNoCooldownRunning = true
        task.spawn(function()
            if not getgc or not getupvalues or not setupvalue then DodgeNoCooldownRunning = false; return end

            for i,v in next, getgc() do
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("Dodge") then
                    if typeof(v) == "function" and getfenv(v).script == char.Dodge then
                        for i2,v2 in next, getupvalues(v) do
                            if tostring(v2) == "0.4" then
                                task.spawn(function()
                                    repeat
                                        setupvalue(v,i2,0)
                                        task.wait(0.1)
                                    until not _G.G_DodgeNoCooldown
                                    DodgeNoCooldownRunning = false
                                end)
                            end
                        end
                    end
                end
            end
        end)
    end
end

if _G.G_DodgeNoCooldown then DodgeNoCooldown() end

LocalPlayer.CharacterAdded:Connect(function()
    if _G.G_DodgeNoCooldown then
        task.wait(1)
        DodgeNoCooldown()
    end
end)

local DashConnection = nil
local function ManageDashLength()
    if _G.G_DashLengthEnabled then
        if DashConnection then task.cancel(DashConnection) end
        DashConnection = task.spawn(function()
            while _G.G_DashLengthEnabled do
                task.wait(0.1)
                local character = LocalPlayer.Character
                if character then
                    local currentValue = character:GetAttribute("DashLength")
                    if currentValue ~= _G.G_DashLength then
                        character:SetAttribute("DashLength", _G.G_DashLength)
                        character:SetAttribute("DashLengthAir", _G.G_DashLength)
                    end
                end
            end
        end)
    else
        if DashConnection then
            local character = LocalPlayer.Character
            if character then
                character:SetAttribute("DashLength", 1)
                character:SetAttribute("DashLengthAir", 1)
            end
            task.cancel(DashConnection)
            DashConnection = nil
        end
    end
end
if _G.G_DashLengthEnabled then ManageDashLength() end

local lavaConnection = nil

local function CheckAndDestroyLava(v)
    if not v then return end
    local name = v.Name
    if name == "Lava" then
        pcall(function() v:Destroy() end)
    elseif name == "LavaParts" then
        local parent = v.Parent
        if parent then
            local pName = parent.Name
            if (pName == "CircleIsland" or pName == "GhostShipInterior") then
                 local grandParent = parent.Parent
                 if grandParent and grandParent.Name == "Map" then
                     pcall(function() v:Destroy() end)
                 end
            end
        end
    end
end

local function StartRemoveLava()
    pcall(function()
        for i, v in pairs(Workspace:GetDescendants()) do
            CheckAndDestroyLava(v)
        end
        for i, v in pairs(ReplicatedStorage:GetDescendants()) do
            CheckAndDestroyLava(v)
        end
    end)
end

local function StopRemoveLava()
    if lavaConnection then
        lavaConnection:Disconnect()
        lavaConnection = nil
    end
end

local function DoRemoveFog()
    pcall(function()
        local lightingService = game:GetService("Lighting")
        if lightingService:FindFirstChild("LightingLayers") then lightingService.LightingLayers:Destroy() end
        if lightingService:FindFirstChild("Sky") then lightingService.Sky:Destroy() end
        lightingService.FogEnd = 9000000000
    end)
end

if _G.G_RemoveLava then StartRemoveLava() end
if _G.G_RemoveFog then DoRemoveFog() end

local removeAnimCharConn = nil
local removeAnimTrackConn = nil

local function DisableAnimForChar(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    local animator = hum:WaitForChild("Animator", 5)
    if not animator then return end
    
    for _, t in pairs(animator:GetPlayingAnimationTracks()) do t:Stop() end
    
    if removeAnimTrackConn then removeAnimTrackConn:Disconnect() end
    removeAnimTrackConn = animator.AnimationPlayed:Connect(function(t)
        t:Stop()
    end)
end

local function StartRemoveAnim()
    if LocalPlayer.Character then
        DisableAnimForChar(LocalPlayer.Character)
    end
    
    if not removeAnimCharConn then
        removeAnimCharConn = LocalPlayer.CharacterAdded:Connect(function(char)
            task.wait(0.5) 
            if _G.G_RemoveAnim then
                DisableAnimForChar(char)
            end
        end)
    end
end

local function StopRemoveAnim()
    if removeAnimTrackConn then 
        removeAnimTrackConn:Disconnect() 
        removeAnimTrackConn = nil
    end
    if removeAnimCharConn then
        removeAnimCharConn:Disconnect()
        removeAnimCharConn = nil
    end
end

if _G.G_RemoveAnim then StartRemoveAnim() end

local ghostShipConnection = nil

local function RemoveGhostShipParts()
    local map = Workspace:FindFirstChild("Map")
    if not map then return end
    
    local interior = map:FindFirstChild("GhostShipInterior")
    if not interior then return end
    
    for _, v in pairs(interior:GetChildren()) do
        if v.Name ~= "Teleport" and v.Name ~= "TeleportSpawn" then
            pcall(function() v:Destroy() end)
        end
    end
end

local function StartRemoveGhostShip()
    RemoveGhostShipParts()
    
    if not ghostShipConnection then
        local map = Workspace:FindFirstChild("Map")
        if map then
            ghostShipConnection = map.ChildAdded:Connect(function(child)
                if child.Name == "GhostShipInterior" then
                    task.wait(0.1) 
                    RemoveGhostShipParts()
                end
            end)
        end
    end
end

local function StopRemoveGhostShip()
    if ghostShipConnection then
        ghostShipConnection:Disconnect()
        ghostShipConnection = nil
    end
end

if _G.G_RemoveGhostShip then StartRemoveGhostShip() end

local walkOnWaterConn = nil
local function StartWalkOnWater()
    if walkOnWaterConn then return end
    walkOnWaterConn = task.spawn(function()
        while task.wait(0.2) do
            if not _G.G_WalkOnWater then break end
            pcall(function()
                local waterBase = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("WaterBase-Plane")
                if waterBase then
                    waterBase.Size = Vector3.new(1000, 112, 1000)
                end
            end)
        end
    end)
end

local function StopWalkOnWater()
    _G.G_WalkOnWater = false
    pcall(function()
        local waterBase = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("WaterBase-Plane")
        if waterBase then
            waterBase.Size = Vector3.new(1000, 80, 1000)
        end
    end)
end

if _G.G_WalkOnWater then StartWalkOnWater() end


local autoFpsLockRunning = false
local autoFpsLockSignals = {}
local function StartAutoFpsLock()
    if autoFpsLockRunning then return end
    autoFpsLockRunning = true
    local isLocked = false
    local delayTask = nil
    task.spawn(function()
        while autoFpsLockRunning and task.wait(0.5) do
            pcall(function()
                local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
                if not playerGui then return end
                local main = playerGui:FindFirstChild("Main")
                if not main then return end
                local skills = main:FindFirstChild("Skills")
                if not skills then return end
                local sanguine = skills:FindFirstChild("Sanguine Art")
                if not sanguine then return end
                local zSkill = sanguine:FindFirstChild("Z")
                if not zSkill then return end
                local cooldown = zSkill:FindFirstChild("Cooldown")
                if cooldown and not cooldown:GetAttribute("AutoFpsBound") then
                    cooldown:SetAttribute("AutoFpsBound", true)
                    local fullCdSize = UDim2.new(1, 0, 1, -1)
                    if cooldown.Size == fullCdSize then
                        if not isLocked and setfpscap then
                            isLocked = true
                            setfpscap(22)
                        end
                    end
                    local conn = cooldown:GetPropertyChangedSignal("Size"):Connect(function()
                        if not autoFpsLockRunning then return end
                        if cooldown.Size == fullCdSize then
                            if delayTask then
                                delayTask = nil
                            end
                            if not isLocked and setfpscap then
                                isLocked = true
                                setfpscap(22)
                            end
                        else
                            if isLocked and not delayTask then
                                delayTask = true
                                task.spawn(function()
                                    task.wait(0.3)
                                    delayTask = nil
                                    if setfpscap then
                                        setfpscap(0)
                                    end
                                    isLocked = false
                                end)
                            end
                        end
                    end)
                    table.insert(autoFpsLockSignals, conn)
                end
            end)
        end
        isLocked = false
        if setfpscap then setfpscap(0) end
        autoFpsLockRunning = false
    end)
end

local function StopAutoFpsLock()
    autoFpsLockRunning = false

    for _, conn in ipairs(autoFpsLockSignals) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(autoFpsLockSignals)

    pcall(function()
        local sanguine = LocalPlayer:FindFirstChild("PlayerGui")
            and LocalPlayer.PlayerGui:FindFirstChild("Main")
            and LocalPlayer.PlayerGui.Main:FindFirstChild("Skills")
            and LocalPlayer.PlayerGui.Main.Skills:FindFirstChild("Sanguine Art")
        if sanguine then
            local zSkill = sanguine:FindFirstChild("Z")
            if zSkill then
                local cooldown = zSkill:FindFirstChild("Cooldown")
                if cooldown then
                    cooldown:SetAttribute("AutoFpsBound", nil)
                end
            end
        end
    end)
    if setfpscap then setfpscap(0) end
end

if _G.G_AutoFpsLock then StartAutoFpsLock() end

local spinConnection
local function StartSpin()
    if spinConnection then return end
    spinConnection = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(_G.G_spinSpeed), 0)
    end)
end

local function StopSpin()
    if spinConnection then
        spinConnection:Disconnect()
        spinConnection = nil

        local char = LocalPlayer.Character
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.AutoRotate = true
        end
    end
end

if _G.G_spinEnabled then StartSpin() end

local noMoveConnection = nil
local function StartNoMove()
    if noMoveConnection then return end
    local function apply(char)
        if not char:FindFirstChild("AntiMover") then
            Instance.new("Folder", char).Name = "AntiMover"
        end
    end
    if LocalPlayer.Character then
        apply(LocalPlayer.Character)
    end
    noMoveConnection = LocalPlayer.CharacterAdded:Connect(apply)
end

local function StopNoMove()
    if noMoveConnection then
        noMoveConnection:Disconnect()
        noMoveConnection = nil
    end
    pcall(function()
        if LocalPlayer.Character then
            local anti = LocalPlayer.Character:FindFirstChild("AntiMover")
            if anti then anti:Destroy() end
        end
    end)
end

if _G.G_NoMove then StartNoMove() end



RJR[L("杂项")]:Slider({
    Title = L("视角缩放距离"),
    Value = {
        Min = 1,
        Max = 10000,
        Default = _G.G_currentZoom or 128
    },
    Callback = function(value)
        _G.G_currentZoom = value
        ApplyCameraZoom()
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("冲刺无冷却"),
    Value = _G.G_DodgeNoCooldown,
    Callback = function(v)
        _G.G_DodgeNoCooldown = v
        if v then DodgeNoCooldown() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("冲刺距离修改开关"),
    Value = _G.G_DashLengthEnabled,
    Callback = function(state)
        _G.G_DashLengthEnabled = state
        ManageDashLength()
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Slider({
    Title = L("冲刺距离"),
    Value = {
        Min = 20,
        Max = 300,
        Default = _G.G_DashLength or 50
    },
    Callback = function(value)
        _G.G_DashLength = value
        if _G.G_DashLengthEnabled then ManageDashLength() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Button({
    Title = L("减画质"),
    Icon = "monitor",
    Callback = function()
        pcall(function()
            for _, descendant in pairs(game:GetDescendants()) do
                if descendant:IsA("Part") or descendant:IsA("Union") or descendant:IsA("CornerWedgePart") or descendant:IsA("TrussPart") then
                    descendant.Material = "Plastic"
                    descendant.Reflectance = 0
                elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                    descendant.Transparency = 1
                elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Lifetime = NumberRange.new(0)
                elseif descendant:IsA("Explosion") then
                    descendant.BlastPressure = 1
                    descendant.BlastRadius = 1
                elseif descendant:IsA("Fire") or descendant:IsA("SpotLight") or descendant:IsA("Smoke") then
                    descendant.Enabled = false
                end
            end
        end)
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("移除岩浆 (需重进恢复)"),
    Value = _G.G_RemoveLava,
    Callback = function(v)
        _G.G_RemoveLava = v
        if v then StartRemoveLava() else StopRemoveLava() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("移除雾 (需重进恢复)"),
    Value = _G.G_RemoveFog,
    Callback = function(v)
        _G.G_RemoveFog = v
        if v then DoRemoveFog() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("移除玩家动作 (僵直)"),
    Value = _G.G_RemoveAnim,
    Callback = function(v)
        _G.G_RemoveAnim = v
        if v then StartRemoveAnim() else StopRemoveAnim() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("移除鬼船 (保留传送点)"),
    Value = _G.G_RemoveGhostShip,
    Callback = function(v)
        _G.G_RemoveGhostShip = v
        if v then StartRemoveGhostShip() else StopRemoveGhostShip() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("水上行走"),
    Value = _G.G_WalkOnWater,
    Callback = function(v)
        _G.G_WalkOnWater = v
        if v then StartWalkOnWater() else StopWalkOnWater() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("解帧数限制 (仅电脑)"),
    Value = false,
    Callback = function(v)
        if v and setfpscap then
            setfpscap(999)
        end
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("自动血拳卡帧"),
    Value = _G.G_AutoFpsLock,
    Callback = function(v)
        _G.G_AutoFpsLock = v
        if v then
            StartAutoFpsLock()
        else
            StopAutoFpsLock()
        end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("旋转"),
    Value = _G.G_spinEnabled,
    Callback = function(v)
        _G.G_spinEnabled = v
        if v then StartSpin() else StopSpin() end
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Slider({
    Title = L("旋转速度"),
    Value = {
        Min = 1,
        Max = 100,
        Default = _G.G_spinSpeed
    },
    Callback = function(value)
        _G.G_spinSpeed = value
        SaveConfiguration()
    end
})

RJR[L("杂项")]:Toggle({
    Title = L("反移动(释放技能不移动)"),
    Value = _G.G_NoMove,
    Callback = function(v)
        _G.G_NoMove = v
        if v then StartNoMove() else StopNoMove() end
        SaveConfiguration()
    end
})



RJR[L("商店")]:Button({
    Title = L("重置数据"),
    Icon = "refresh-cw",
    Callback = function()
        local args = { 
            "BlackbeardReward", 
            "Refund", 
            "2"
        } 
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack(args))
    end
})
RJR[L("商店")]:Button({
    Title = L("重置种族"),
    Icon = "shuffle",
    Callback = function()
        local args = { 
            "BlackbeardReward", 
            "Reroll", 
            "2"
        } 
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack(args))
    end
})
RJR[L("商店")]:Button({
    Title = L("切换海盗"),
    Icon = "anchor",
    Callback = function()
        local args = {
            "SetTeam",
            "Pirates"
        }
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack(args))
    end
})
RJR[L("商店")]:Button({
    Title = L("切换海军"),
    Icon = "shield",
    Callback = function()
        local args = {
            "SetTeam",
            "Marines"
        }
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack(args))
    end
})
RJR[L("商店")]:Button({
    Title = L("更换吸血鬼"),
    Icon = "moon",
    Callback = function()
        local args = {"Ectoplasm", "Change", 4}
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack(args))
    end
})
RJR[L("商店")]:Button({
    Title = L("更换机器人"),
    Icon = "cpu",
    Callback = function()
        local args = {"CyborgTrainer", "Buy"}
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack(args))
    end
})


RJR[L("服务器")]:Button({
    Title = L("重进服务器"),
    Callback = function()
        local args = {
            "teleport",
            game.JobId
        }
        game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser"):InvokeServer(unpack(args))
    end
})

RJR[L("服务器")]:Dropdown({
    Title = L("选择服务器区域"),
    Desc = L("跳服时搜索的服务器区域"),
    Values = {"Oregon", "Florida", "Texas", "California", "Hong Kong", "Germany", "Brazil", "Singapore"},
    Value = _G.G_ServerRegion,
    Callback = function(v)
        _G.G_ServerRegion = v
        SaveConfiguration()
        YinUI:Notify({ Title = L("区域设置"), Content = L("已切换为: ") .. v, Duration = 2 })
    end
})

RJR[L("服务器")]:Button({
    Title = L("跳服"),
    Icon = "wind",
    Callback = function()
        if getgenv().IsServerHopping == true then return end 

        getgenv().IsServerHopping = true 
        getgenv().ShuttingDown = true 

        YinUI:Notify({ 
            Title = L("自动跳服"), 
            Content = L("准备跳服...") .. "\n\n" .. L("设置区域为: ") .. _G.G_ServerRegion, 
            Icon = "wind", 
            Duration = 10
        }) 

        local PlayerGui = LocalPlayer.PlayerGui 

        if not PlayerGui:FindFirstChild("ServerBrowser") then 
            getgenv().IsServerHopping = false 
            return 
        end 

        PlayerGui.ServerBrowser.Enabled = true 
        task.wait(0.1) 

        local Filters = PlayerGui.ServerBrowser.Frame:FindFirstChild("Filters") 
        local SearchRegion = Filters and Filters:FindFirstChild("SearchRegion") 
        local TextBox = SearchRegion and SearchRegion:FindFirstChild("TextBox") 

        if not TextBox then 
            getgenv().IsServerHopping = false 
            return 
        end 

        TextBox.Text = _G.G_ServerRegion 

        local ScrollingFrame = PlayerGui.ServerBrowser.Frame.ScrollingFrame 
        local FakeScroll = PlayerGui.ServerBrowser.Frame.FakeScroll 
        local Inside = FakeScroll.Inside 

        task.spawn(function() 
            while task.wait(0.3) do 
                ScrollingFrame.CanvasPosition = Vector2.new(0, math.random(100, 7000)) 
            end 
        end) 

        task.wait() 

        local currentJobId = game.JobId 
        local ServerBrowserRemote = game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser")

        while task.wait(3) do 
            for _, template in ipairs(Inside:GetChildren()) do 
                if template.Name == "Template" then 
                    local joinButton = template:FindFirstChild("Join") 
                    if joinButton then 
                        local job = joinButton:GetAttribute("Job") 
                        if job and tostring(job):find("-", 1, true) then 
                            job = tostring(job) 
                            
                            if job ~= currentJobId then 
                                local success, err = pcall(function() 
                                    ServerBrowserRemote:InvokeServer("teleport", job) 
                                end) 
                                if not success then 
                                    local success2, err2 = pcall(function() 
                                        ServerBrowserRemote:InvokeServer("teleport", job) 
                                    end) 
                                    if not success2 then 
                                        YinUI:Notify({ 
                                            Title = L("自动跳服"), 
                                            Content = L("跳服失败") .. "\n\n" .. L("请重新加入游戏"), 
                                            Icon = "wind", 
                                            Duration = 10
                                        }) 
                                    end 
                                end 
                                task.wait(0.3) 
                            end 
                        end 
                    end 
                end 
            end 
        end 
    end
})

RJR[L("服务器")]:Paragraph({
    Title = L("服务器id"),
    Desc = game.JobId,
    Buttons = {{
        Title = "Copy",
        Callback = function()
            setclipboard(game.JobId)
            YinUI:Notify({ Title = L("复制成功"), Content = L("已复制当前服务器ID"), Duration = 2 })
        end
    }}
})

RJR[L("服务器")]:Input({
    Title = L("输入服务器id"),
    Value = _G.G_JobId,
    Callback = function(value)
        _G.G_JobId = value
        SaveConfiguration()
    end
})

RJR[L("服务器")]:Button({
    Title = L("加入服务器 id"),
    Callback = function()
        if not _G.G_JobId or _G.G_JobId == "" then
            YinUI:Notify({ Title = L("操作失败"), Content = L("请先输入服务器ID"), Duration = 2 })
            return
        end
        local args = {
            "teleport",
            _G.G_JobId
        }
        pcall(function()
            game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser"):InvokeServer(unpack(args))
        end)
    end
})


local currentThemeName = YinUI:GetCurrentTheme()
local availableThemes = YinUI:GetThemes()
local themeList = {}
for themeName, _ in pairs(availableThemes) do
    table.insert(themeList, themeName)
end
table.sort(themeList)


RJR[L("设置")]:Keybind({
    Title = L("窗口切换键"),
    Desc = L("切换窗口显示状态"),
    Value = "G",
    Callback = function(v)
        Window:SetToggleKey(Enum.KeyCode[v])
    end
})

RJR[L("设置")]:Button({
    Title = L("语言") .. " (" .. _G.G_Language .. ")",
    Icon = "globe",
    Callback = function()
        if _G.G_Language == "中文" then
            _G.G_Language = "English"
        else
            _G.G_Language = "中文"
        end
        SaveConfiguration()
        YinUI:Notify({
            Title = L("语言"),
            Content = _G.G_Language == "English" and L("语言已切换为: English") or L("语言已切换为: 中文"),
            Duration = 3
        })
    end
})




local function GetPlayerList()
    local playerList = {}
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(playerList, player.Name)
        end
    end
    table.sort(playerList)
    return playerList
end

local function SetCollide()
    local character = LocalPlayer.Character
    if not character then return end
    for _, v in ipairs(character:GetChildren()) do
        if v:IsA("BasePart") then
            v.CanCollide = false
            v.CanTouch   = true
            v.CanQuery   = true
        end
    end
end

local function SetNoCollide()
    local character = LocalPlayer.Character
    if not character then return end
    for _, v in ipairs(character:GetChildren()) do
        if v:IsA("BasePart") then
            v.CanCollide = false
            v.CanTouch   = true
            v.CanQuery   = true
        end
    end
end

local ActiveTween = nil

local function topos(Pos)
    if not LocalPlayer or not LocalPlayer.Character then return end
    local HRP = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
    if not HRP or not Humanoid then return end

    HRP.AssemblyLinearVelocity  = Vector3.zero
    HRP.AssemblyAngularVelocity = Vector3.zero
    Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

    local Distance = (Pos.Position - HRP.Position).Magnitude
    
    local Speed = 300

    if ActiveTween then ActiveTween:Cancel() end

    ActiveTween = game:GetService("TweenService"):Create(
        HRP,
        TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear),
        {CFrame = Pos}
    )

    local isActive = true
    task.spawn(function()
        while isActive and ActiveTween and ActiveTween.PlaybackState == Enum.PlaybackState.Playing do
            SetNoCollide()
            task.wait(0.001)
        end
    end)

    ActiveTween:Play()

    ActiveTween.Completed:Connect(function()
        isActive = false
        if Humanoid then
            SetCollide()
            Humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end
    end)
    
    task.delay(0.05, function()
        if Humanoid then
            Humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end
    end)
end

local function StopTween()
    if ActiveTween then
        ActiveTween:Cancel()
        ActiveTween = nil
    end
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local bodyClip = LocalPlayer.Character.HumanoidRootPart:FindFirstChild("BodyClip")
        if bodyClip then bodyClip:Destroy() end
    end
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Highlight") then
        LocalPlayer.Character.Highlight:Destroy()
    end
end

local function validateOffset(val)
    local num = tonumber(val)
    if not num then return 0 end
    return math.clamp(num, -3000, 3000)
end

local PlayerDropdown = RJR[L("传送")]:Dropdown({
    Title = L("选择目标玩家"),
    Values = GetPlayerList(),
    Value = _G.G_SelectPly,
    Callback = function(selectedValue)
        if selectedValue and selectedValue ~= "" then
            _G.G_SelectPly = selectedValue
            YinUI:Notify({ Title = L("选择目标玩家"), Content = L("已设置为") .. selectedValue, Duration = 2 })
        else
            _G.G_SelectPly = ""
        end
    end
})

RJR[L("传送")]:Button({
    Title = L("刷新玩家列表"),
    Callback = function()
        local newPlayerList = GetPlayerList()
        if PlayerDropdown and PlayerDropdown.Refresh then
            PlayerDropdown:Refresh(newPlayerList, true) 
        end
        if _G.G_SelectPly ~= "" and PlayerDropdown and PlayerDropdown.SetValue then
            for _, name in ipairs(newPlayerList) do
                if name == _G.G_SelectPly then
                    pcall(function() PlayerDropdown:SetValue(_G.G_SelectPly) end)
                    break
                end
            end
        end
        YinUI:Notify({ Title = L("刷新玩家列表"), Content = L("加载完成"), Duration = 2 })
    end
})

RJR[L("传送")]:Toggle({
    Title = L("观战玩家"),
    Value = _G.G_SpectatePlys,
    Callback = function(value)
        _G.G_SpectatePlys = value
        if value and _G.G_SelectPly == "" then
            YinUI:Notify({ Title = L("操作失败"), Content = L("请先选择目标玩家"), Duration = 2 })
            _G.G_SpectatePlys = false
            return
        end
        task.spawn(function()
            local Camera = workspace.CurrentCamera
            repeat 
                task.wait(0.1)
                local TargetPlr = Players:FindFirstChild(_G.G_SelectPly)
                if not TargetPlr or not TargetPlr.Character or not TargetPlr.Character:FindFirstChildOfClass("Humanoid") then
                    YinUI:Notify({ Title = L("观战中断"), Content = L("目标玩家不存在/角色消失"), Duration = 2 })
                    _G.G_SpectatePlys = false
                    break
                end
                Camera.CameraSubject = TargetPlr.Character.Humanoid
            until _G.G_SpectatePlys == false 
            if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                Camera.CameraSubject = LocalPlayer.Character.Humanoid
                YinUI:Notify({ Title = L("观战结束"), Content = L("已恢复本地视角"), Duration = 2 })
            end
        end)
    end
})

local TeleportPlyConnection

RJR[L("传送")]:Toggle({
    Title = L("平滑传送至玩家"),
    Value = _G.G_TeleportPly,
    Callback = function(value)
        _G.G_TeleportPly = value
        if value and _G.G_SelectPly == "" then
            YinUI:Notify({ Title = L("操作失败"), Content = L("请先选择目标玩家"), Duration = 2 })
            _G.G_TeleportPly = false
            return
        end

        if TeleportPlyConnection then 
            TeleportPlyConnection:Disconnect()
            TeleportPlyConnection = nil
        end

        if value then
            YinUI:Notify({ 
                Title = L("传送开启"), 
                Content = L("已开始传送玩家（偏移X:")..(_G.G_TeleportOffsetX).." Y:"..(_G.G_TeleportOffsetY).." Z:"..(_G.G_TeleportOffsetZ).."）", 
                Duration = 2 
            })
            
            TeleportPlyConnection = RunService.Stepped:Connect(function()
                if not _G.G_TeleportPly then 
                    if TeleportPlyConnection then 
                        TeleportPlyConnection:Disconnect() 
                        TeleportPlyConnection = nil
                    end
                    return 
                end

                local TargetPlr = Players:FindFirstChild(_G.G_SelectPly)
                if not TargetPlr or not TargetPlr.Character or not TargetPlr.Character:FindFirstChild("HumanoidRootPart") then
                    return
                end

                local targetCFrame = TargetPlr.Character.HumanoidRootPart.CFrame + Vector3.new(_G.G_TeleportOffsetX, _G.G_TeleportOffsetY, _G.G_TeleportOffsetZ)
                topos(targetCFrame)
            end)
        else
            if TeleportPlyConnection then 
                TeleportPlyConnection:Disconnect() 
                TeleportPlyConnection = nil
            end
            StopTween()
            YinUI:Notify({ Title = L("传送关闭"), Content = L("已停止传送目标玩家"), Duration = 2 })
        end
    end
})


local PredictLastPos = {}
local PredictLastTick = {}
local function GetPredictedCFrame(hrp)
    local now = tick()
    local playerKey = hrp
    local baseCFrame = hrp.CFrame

    if not _G.G_TeleportPredict then
        PredictLastPos[playerKey] = hrp.Position
        PredictLastTick[playerKey] = now
        return baseCFrame
    end


    local velocity = hrp.AssemblyLinearVelocity
    if velocity.Magnitude < 0.1 then
        velocity = hrp.Velocity
    end


    local derivedVel = Vector3.zero
    local lastPos = PredictLastPos[playerKey]
    local lastTick = PredictLastTick[playerKey]
    if lastPos and lastTick then
        local dt = now - lastTick
        if dt > 0 and dt < 1 then
            derivedVel = (hrp.Position - lastPos) / dt
        end
    end
    PredictLastPos[playerKey] = hrp.Position
    PredictLastTick[playerKey] = now


    local finalVel = velocity
    if derivedVel.Magnitude > velocity.Magnitude then
        finalVel = derivedVel
    end

    local speed = finalVel.Magnitude
    local amount = 0.08 + speed * 0.0016
    if amount > 0.5 then amount = 0.5 end

    local predictedPos = hrp.Position + finalVel * amount
    return CFrame.new(predictedPos) * (baseCFrame - baseCFrame.Position)
end

RJR[L("传送")]:Toggle({
    Title = L("直接传送至玩家"),
    Value = _G.G_Teleport,
    Callback = function(bool)
        _G.G_Teleport = bool
        if bool and _G.G_SelectPly == "" then
            YinUI:Notify({ Title = L("操作失败"), Content = L("请先选择目标玩家"), Duration = 2 })
            _G.G_Teleport = false
            return
        end
        task.spawn(function()
            local VirtualUser = game:GetService("VirtualUser")
            if _G.G_Teleport == false then
                local TargetPlr = Players:FindFirstChild(_G.G_SelectPly)
                if TargetPlr and TargetPlr.Character and TargetPlr.Character:FindFirstChild("HumanoidRootPart") then
                    TargetPlr.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                end
                YinUI:Notify({ Title = L("Bypass关闭"), Content = L("已恢复目标玩家状态"), Duration = 2 })
                return
            end
            YinUI:Notify({ 
                Title = L("传送开启"), 
                Content = L("已开始传送（偏移X:").._G.G_TeleportOffsetX.." Y:".._G.G_TeleportOffsetY.." Z:".._G.G_TeleportOffsetZ.."）", 
                Duration = 2 
            })
            while _G.G_Teleport do task.wait()
                pcall(function()
                    local TargetPlr = Players:FindFirstChild(_G.G_SelectPly)
                    if not LocalPlayer.Character or not LocalPlayer.Character.HumanoidRootPart or not TargetPlr or not TargetPlr.Character or not TargetPlr.Character.HumanoidRootPart then
                        _G.G_Teleport = false
                        if TargetPlr and TargetPlr.Character and TargetPlr.Character.HumanoidRootPart then
                            TargetPlr.Character.HumanoidRootPart.Size = Vector3.new(2,2,1)
                        end
                        YinUI:Notify({ Title = L("传送中断"), Content = L("目标/本地玩家角色异常"), Duration = 2 })
                        return
                    end
                    local targetCFrame = GetPredictedCFrame(TargetPlr.Character.HumanoidRootPart) + Vector3.new(_G.G_TeleportOffsetX, _G.G_TeleportOffsetY, _G.G_TeleportOffsetZ)
                    LocalPlayer.Character.HumanoidRootPart.CFrame = targetCFrame
                    TargetPlr.Character.HumanoidRootPart.Size = Vector3.new(60,60,60)
                    VirtualUser:CaptureController()
                    VirtualUser:Button1Down(Vector2.new(1280, 672))
                end)
            end
        end)
    end
})

local function requestEntrance(pos)
    local args = {
        [1] = "requestEntrance",
        [2] = pos
    }
    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
end

local World2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
local World3 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089

local TeleportLocations = {}
if World2 then
    TeleportLocations = {
        ["豪宅"] = Vector3.new(-390, 332, 673),
        ["天鹅房间"] = Vector3.new(2285, 15, 905),
        ["鬼船"] = Vector3.new(923, 126, 32852),
        ["僵尸岛"] = Vector3.new(-6509, 83, -133),
    }
elseif World3 then
    TeleportLocations = {
        ["海洋城堡"] = Vector3.new(-12463.6, 376.26, -7566.08),
        ["海龟豪宅"] = Vector3.new(-5060.41, 316.43, -3192.30),
        ["司法"] = Vector3.new(-5096.48, 316.43, -3177.91),
        ["九头蛇"] = Vector3.new(-5027.03, 316.43, -3206.07),
        ["P2"] = Vector3.new(5650.94482, 1034.45056, -350.383636),
    }
end

local function GetNearestEntranceToTarget(targetPos, myPos)
    local bestName, bestPos = nil, nil
    local bestDist = (targetPos - myPos).Magnitude  
    for name, pos in pairs(TeleportLocations) do
        local d = (targetPos - pos).Magnitude
        if d < bestDist then
            bestDist = d
            bestName = name
            bestPos = pos
        end
    end
    return bestName, bestPos
end

local Lock2Connection
local Lock2LastEntrance = 0

RJR[L("传送")]:Toggle({
    Title = L("锁人2"),
    Value = _G.G_Lock2,
    Callback = function(value)
        _G.G_Lock2 = value
        if value and _G.G_SelectPly == "" then
            YinUI:Notify({ Title = L("操作失败"), Content = L("请先选择目标玩家"), Duration = 2 })
            _G.G_Lock2 = false
            return
        end

        if Lock2Connection then
            Lock2Connection:Disconnect()
            Lock2Connection = nil
        end

        if value then
            YinUI:Notify({ Title = L("锁人2开启"), Content = L("自动选最近传送点接近，300米内直接锁定"), Duration = 2 })
            Lock2LastEntrance = 0

            Lock2Connection = RunService.Stepped:Connect(function()
                if not _G.G_Lock2 then
                    if Lock2Connection then
                        Lock2Connection:Disconnect()
                        Lock2Connection = nil
                    end
                    return
                end

                local myChar = LocalPlayer.Character
                local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
                local TargetPlr = Players:FindFirstChild(_G.G_SelectPly)
                if not myHRP or not TargetPlr or not TargetPlr.Character or not TargetPlr.Character:FindFirstChild("HumanoidRootPart") then
                    return
                end
                local tHRP = TargetPlr.Character.HumanoidRootPart

                local targetCFrame = GetPredictedCFrame(tHRP) + Vector3.new(_G.G_TeleportOffsetX, _G.G_TeleportOffsetY, _G.G_TeleportOffsetZ)
                local targetPos = targetCFrame.Position
                local myPos = myHRP.Position
                local distance = (targetPos - myPos).Magnitude

    
                if math.abs(myPos.Y - targetPos.Y) > 0.5 then
                    myHRP.CFrame = CFrame.new(myPos.X, targetPos.Y, myPos.Z)
                end

            
                if distance > 1000 and tick() - Lock2LastEntrance > 3 then
                    local entName, entPos = GetNearestEntranceToTarget(targetPos, myPos)
                    if entName and entPos and entName ~= "P1" and entName ~= "P2" then
                        requestEntrance(entPos)
                        Lock2LastEntrance = tick()
                        return
                    end
                end
                if distance > 300 then
                    topos(targetCFrame)
                else             
                    StopTween()
                    myHRP.CFrame = targetCFrame
                end
            end)
        else
            if Lock2Connection then
                Lock2Connection:Disconnect()
                Lock2Connection = nil
            end
            StopTween()
            YinUI:Notify({ Title = L("锁人2关闭"), Content = L("已停止锁定目标"), Duration = 2 })
        end
    end
})

RJR[L("传送")]:Toggle({
    Title = L("锁人预判 (对抗飞行)"),
    Value = _G.G_TeleportPredict,
    Callback = function(v)
        _G.G_TeleportPredict = v
        SaveConfiguration()
    end
})

RJR[L("传送")]:Divider()

for name, pos in pairs(TeleportLocations) do
    RJR[L("传送")]:Button({
        Title = L(name),
        Icon = "map",
        Callback = function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                requestEntrance(pos)
                YinUI:Notify({
                    Title = L("快捷传送点"),
                    Content = L("已设置为 ") .. name,
                    Duration = 2
                })
            end
        end
    })
end

RJR[L("传送")]:Input({
    Title = L("X轴偏移"),
    Value = tostring(_G.G_TeleportOffsetX),
    Placeholder = "-3000 - 3000",
    Callback = function(inputVal)
        _G.G_TeleportOffsetX = validateOffset(inputVal)
        SaveConfiguration()
    end
})

RJR[L("传送")]:Input({
    Title = L("Y轴偏移"),
    Value = tostring(_G.G_TeleportOffsetY),
    Placeholder = "-3000 - 3000",
    Callback = function(inputVal)
        _G.G_TeleportOffsetY = validateOffset(inputVal)
        SaveConfiguration()
    end
})

RJR[L("传送")]:Input({
    Title = L("Z轴偏移"),
    Value = tostring(_G.G_TeleportOffsetZ),
    Placeholder = "-3000 - 3000",
    Callback = function(inputVal)
        _G.G_TeleportOffsetZ = validateOffset(inputVal)
        SaveConfiguration()
    end
})



RJR[L("设置")]:Dropdown({
    Title = L("选择主题"),
    Values = themeList,
    Value = YinUI:GetCurrentTheme(),
    Callback = function(v)
        _G.G_Theme = v
        YinUI:SetTheme(v)
        if _G.G_AutoSaveConfig then SaveConfiguration() end
    end
})

RJR[L("设置")]:Toggle({
    Title = L("自动保存配置"),
    Value = _G.G_AutoSaveConfig,
    Callback = function(v)
        _G.G_AutoSaveConfig = v
    end
})

RJR[L("设置")]:Toggle({
    Title = L("进游戏自动加载配置"),
    Value = _G.G_AutoLoadConfig,
    Callback = function(v)
        _G.G_AutoLoadConfig = v
    end
})

RJR[L("设置")]:Button({
    Title = L("保存配置"),
    Callback = function()
        SaveConfiguration()
        YinUI:Notify({ Title = L("保存配置"), Content = L("加载完成"), Duration = 2 })
    end
})

RJR[L("设置")]:Button({
    Title = L("加载配置"),
    Callback = function()
        LoadConfiguration()
        YinUI:Notify({ Title = L("加载配置"), Content = L("加载完成"), Duration = 2 })
    end
})




local function IsAlive(character)
    if not character then return false end
    local hum = character:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

local c = Drawing.new("Circle")
c.Visible = false                   -- 默认关闭，必须等开关打开才绘制
c.Color = Color3.fromRGB(255, 0, 0) -- 默认红色
c.Radius = 150                      -- 默认半径
c.Thickness = 2
c.Filled = false


local Line = Drawing.new("Line")
Line.Thickness = 2
Line.Color = Color3.fromRGB(255, 0, 0)
Line.Transparency = 1
Line.Visible = false

if _G.G_SilentAimShowFOV then c.Visible = true end
if _G.G_SilentAimFOV then c.Radius = _G.G_SilentAimFOV end

task.spawn(function()
    RunService.RenderStepped:Connect(function()
        if not c.Visible then return end

        local p
        if _G.FOVMode == "屏幕中心" then
            local v = workspace.CurrentCamera.ViewportSize
            p = Vector2.new(v.X / 2, v.Y / 2)
        else
            p = UIS:GetMouseLocation()
            if p.X <= 0 or p.Y <= 0 then
                local v = workspace.CurrentCamera.ViewportSize
                p = Vector2.new(v.X / 2, v.Y / 2)
            end
        end
        c.Position = p
    end)
end)

local currentSilentAimTarget = nil

local function IsSilentAimAlly(player)
    local main = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Main")
    local frame = main and main:FindFirstChild("Allies")
        and main.Allies:FindFirstChild("Container")
        and main.Allies.Container:FindFirstChild("Allies")
        and main.Allies.Container.Allies:FindFirstChild("ScrollingFrame")
        and main.Allies.Container.Allies.ScrollingFrame:FindFirstChild("Frame")
    if not frame then return false end
    return frame:FindFirstChild(player.Name) ~= nil
end

local function IsSilentAimEnemy(player)
    if not player or player == LocalPlayer then return false end
    if IsSilentAimAlly(player) then return false end
    local myTeam, targetTeam = LocalPlayer.Team, player.Team
    if myTeam and targetTeam and myTeam.Name == "Marines" and targetTeam.Name == "Marines" then
        return false
    end
    return true
end

local function GetSilentAimOrigin()
    local p = UIS:GetMouseLocation()
    if _G.FOVMode == "屏幕中心" or p.X <= 0 or p.Y <= 0 then
        local v = workspace.CurrentCamera.ViewportSize
        return Vector2.new(v.X / 2, v.Y / 2)
    end
    return p
end

local function GetClosestTargetToMouse()
    local method = _G.G_SilentAimMethod or "鼠标最近的玩家"

    if method == "选择玩家" then
        if not _G.G_SilentAimTargetPlayers then return nil end
        local name = _G.G_SilentAimSelectedPlayer
        if not name or name == "" then return nil end
        local player = Players:FindFirstChild(name)
        if not player or player == LocalPlayer then return nil end
        if _G.G_SilentAimTeamCheck and not IsSilentAimEnemy(player) then return nil end
        local character = player.Character
        if not IsAlive(character) then return nil end
        return character:FindFirstChild(_G.G_SilentAimPart) or character:FindFirstChild("HumanoidRootPart")
    end

    if method == "最近的玩家" then
        local myChar = LocalPlayer.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return nil end
        local closest, shortest = nil, math.huge
        local myPos = myRoot.Position

        local function checkNearest(character)
            if not IsAlive(character) then return end
            local part = character:FindFirstChild(_G.G_SilentAimPart) or character:FindFirstChild("HumanoidRootPart")
            if not part then return end
            local d = (part.Position - myPos).Magnitude
            if d < shortest then closest, shortest = part, d end
        end

        if _G.G_SilentAimTargetPlayers then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    if not _G.G_SilentAimTeamCheck or IsSilentAimEnemy(player) then
                        checkNearest(player.Character)
                    end
                end
            end
        end
        if _G.G_SilentAimTargetMobs and workspace:FindFirstChild("Enemies") then
            for _, enemy in ipairs(workspace.Enemies:GetChildren()) do
                checkNearest(enemy)
            end
        end
        return closest
    end

    -- 鼠标最近的玩家（当前默认方法，按 FOV 内屏幕距离）
    local origin = GetSilentAimOrigin()
    local closest, shortest = nil, c.Radius

    local function check(character)
        if not IsAlive(character) then return end
        local part = character:FindFirstChild(_G.G_SilentAimPart) or character:FindFirstChild("HumanoidRootPart")
        if not part then return end
        local pos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(part.Position)
        if onScreen then
            local dist = (Vector2.new(pos.X, pos.Y) - origin).Magnitude
            if dist < shortest then closest, shortest = part, dist end
        end
    end

    if _G.G_SilentAimTargetPlayers then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                if not _G.G_SilentAimTeamCheck or IsSilentAimEnemy(player) then
                    check(player.Character)
                end
            end
        end
    end
    if _G.G_SilentAimTargetMobs and workspace:FindFirstChild("Enemies") then
        for _, enemy in ipairs(workspace.Enemies:GetChildren()) do
            check(enemy)
        end
    end
    return closest
end

local MouseModuleInstance = ReplicatedStorage:FindFirstChild("Mouse")
local MouseModule = nil
if MouseModuleInstance then
    pcall(function() MouseModule = require(MouseModuleInstance) end)
end
if MouseModule and typeof(MouseModule) == "table" then
    pcall(function()
        local realStore = { Hit = rawget(MouseModule, "Hit"), Target = rawget(MouseModule, "Target") }
        local mmt = getrawmetatable(MouseModule)
        if mmt then setreadonly(mmt, false) else mmt = {}; setmetatable(MouseModule, mmt) end
        rawset(MouseModule, "Hit", nil); rawset(MouseModule, "Target", nil)
        mmt.__index = function(self, key)
            if key == "Hit" then
                if _G.G_SilentAimSkill and currentSilentAimTarget then return CFrame.new(currentSilentAimTarget.Position) end
                return realStore.Hit
            elseif key == "Target" then
                if _G.G_SilentAimSkill and currentSilentAimTarget then return currentSilentAimTarget end
                return realStore.Target
            end
        end
        mmt.__newindex = function(self, key, value)
            if key == "Hit" or key == "Target" then realStore[key] = value else rawset(self, key, value) end
        end
        setreadonly(mmt, true)
    end)
end


local mouse = LocalPlayer:GetMouse()
local oldIndex
pcall(function()
    oldIndex = hookmetamethod(game, "__index", function(self, key)
        if _G.G_SilentAimM1R and currentSilentAimTarget and not checkcaller() and self == mouse then
            local tp = currentSilentAimTarget.Position
            local cp = workspace.CurrentCamera.CFrame.Position
            if key == "Hit" then return CFrame.new(tp)
            elseif key == "Target" then return currentSilentAimTarget
            elseif key == "UnitRay" then return Ray.new(cp, (tp - cp).Unit)
            elseif key == "Origin" then return cp
            elseif key == "Direction" then return (tp - cp).Unit
            end
        end
        return oldIndex(self, key)
    end)
end)


RunService.RenderStepped:Connect(function()
    local p = UIS:GetMouseLocation()
    if _G.FOVMode == "屏幕中心" or p.X <= 0 or p.Y <= 0 then
        local v = workspace.CurrentCamera.ViewportSize
        p = Vector2.new(v.X / 2, v.Y / 2)
    end

    if _G.G_SilentAimM1R or _G.G_SilentAimSkill then
        currentSilentAimTarget = GetClosestTargetToMouse()
    else
        currentSilentAimTarget = nil
    end

    if _G.G_SilentAimShowLine and currentSilentAimTarget then
        local pos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(currentSilentAimTarget.Position)
        if onScreen then
            Line.Visible = true
            Line.From = p
            Line.To = Vector2.new(pos.X, pos.Y)
        else
            Line.Visible = false
        end
    else
        Line.Visible = false
    end
end)

local LockHotkeyLabel
local LockHotkeyConn
local LockHotkeyLoopConn
local lockHotkeyActive = false
local lockHotkeyTarget = nil
local Lock2EntranceTick = 0

local function LockHotkeyUpdateUI()
    if LockHotkeyLabel then
        if lockHotkeyActive and lockHotkeyTarget then
            LockHotkeyLabel.Text = L("正在锁人: ") .. lockHotkeyTarget.Name
            LockHotkeyLabel.Visible = true
        elseif lockHotkeyActive then
            LockHotkeyLabel.Text = L("正在锁人...")
            LockHotkeyLabel.Visible = true
        else
            LockHotkeyLabel.Visible = false
        end
    end
end

local function LockHotkeyStartLoop()
   
    lockHotkeyTarget = nil
    local firstTarget = GetClosestTargetToMouse()
    if firstTarget then
        local tc = firstTarget.Parent
        if tc and tc:IsA("Model") then
            lockHotkeyTarget = Players:GetPlayerFromCharacter(tc)
        end
    end
    if not lockHotkeyTarget then return end

    if LockHotkeyLoopConn then
        LockHotkeyLoopConn:Disconnect()
        LockHotkeyLoopConn = nil
    end

    lockHotkeyActive = true
    LockHotkeyUpdateUI()
    Lock2EntranceTick = 0
    local VirtualUser = game:GetService("VirtualUser")

    LockHotkeyLoopConn = RunService.Stepped:Connect(function()
        if not lockHotkeyActive then
            if LockHotkeyLoopConn then
                LockHotkeyLoopConn:Disconnect()
                LockHotkeyLoopConn = nil
            end
            return
        end

        pcall(function()
            local tPlayer = lockHotkeyTarget
            if not tPlayer or not tPlayer.Character then
                LockHotkeyStopLoop()
                return
            end
            local tHRP = tPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not tHRP then return end
            local myChar = LocalPlayer.Character
            local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if not myHRP then return end

            local targetCFrame = GetPredictedCFrame(tHRP) + Vector3.new(_G.G_TeleportOffsetX, _G.G_TeleportOffsetY, _G.G_TeleportOffsetZ)

            if _G.G_LockHotkeyMode == "锁人2" then
                local targetPos = targetCFrame.Position
                local myPos = myHRP.Position
                local distance = (targetPos - myPos).Magnitude
            
                if math.abs(myPos.Y - targetPos.Y) > 0.5 then
                    myHRP.CFrame = CFrame.new(myPos.X, targetPos.Y, myPos.Z)
                end
      
                if distance > 1000 and tick() - Lock2EntranceTick > 3 then
                    local entName, entPos = GetNearestEntranceToTarget(targetPos, myPos)
                    if entName and entPos then
                        requestEntrance(entPos)
                        Lock2EntranceTick = tick()
                        return
                    end
                end
                if distance > 300 then
                    topos(targetCFrame)
                else
                    StopTween()
                    myHRP.CFrame = targetCFrame
                end
            else
                myHRP.CFrame = targetCFrame
                VirtualUser:CaptureController()
                VirtualUser:Button1Down(Vector2.new(1280, 672))
            end
        end)
    end)
end

local function LockHotkeyStopLoop()
    lockHotkeyActive = false
    if LockHotkeyLoopConn then
        LockHotkeyLoopConn:Disconnect()
        LockHotkeyLoopConn = nil
    end
    StopTween()
    lockHotkeyTarget = nil
    LockHotkeyUpdateUI()
end

local function StartLockHotkey()
    if LockHotkeyConn then return end

    pcall(function()
        local old = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("LockHotkeyGui")
        if old then old:Destroy() end
    end)
    pcall(function()
        local old = game:GetService("CoreGui"):FindFirstChild("LockHotkeyGui")
        if old and old ~= LockHotkeyLabel then old:Destroy() end
    end)
    if not LockHotkeyLabel then
        local sgui = Instance.new("ScreenGui")
        sgui.Name = "LockHotkeyGui"
        sgui.Parent = LocalPlayer:FindFirstChild("PlayerGui") or game:GetService("CoreGui")
        LockHotkeyLabel = Instance.new("TextLabel")
        LockHotkeyLabel.Parent = sgui
        LockHotkeyLabel.AnchorPoint = Vector2.new(0.5, 0)
        LockHotkeyLabel.Position = UDim2.new(0.5, 0, 0, 5)
        LockHotkeyLabel.Size = UDim2.new(0, 300, 0, 30)
        LockHotkeyLabel.BackgroundTransparency = 1
        LockHotkeyLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
        LockHotkeyLabel.TextStrokeTransparency = 0
        LockHotkeyLabel.Font = Enum.Font.SourceSansBold
        LockHotkeyLabel.TextSize = 20
    end

    LockHotkeyConn = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if not _G.G_LockHotkey then return end
        if gameProcessed then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode.Name ~= "H" then return end
        if lockHotkeyActive then
            LockHotkeyStopLoop()
        else
            LockHotkeyStartLoop()
        end
    end)
end

local function StopLockHotkey()
    LockHotkeyStopLoop()
    if LockHotkeyConn then
        LockHotkeyConn:Disconnect()
        LockHotkeyConn = nil
    end
    if LockHotkeyLabel then
        LockHotkeyLabel.Visible = false
    end
end

RJR[L("绘制")]:Divider()
local FOVSection = RJR[L("绘制")]:Section({ Title = L("自瞄范围设置") })


FOVSection:Toggle({
    Title = L("显示 FOV 范围"),
    Value = _G.G_SilentAimShowFOV,
    Callback = function(v)
        c.Visible = v
        _G.G_SilentAimShowFOV = v
        SaveConfiguration()
    end
})

FOVSection:Dropdown({
    Title = L("FOV 位置"),
    Values = {"跟随鼠标", "屏幕中心"},
    Value = _G.FOVMode,
    Callback = function(v)
        _G.FOVMode = v
        _G.G_SilentAimFOVMode = v
        SaveConfiguration()
    end
})

FOVSection:Slider({
    Title = L("FOV 半径大小"),
    Value = {
        Min = 10,
        Max = 1500,
        Default = _G.G_SilentAimFOV or 150
    },
    Callback = function(value)
        c.Radius = value
        _G.G_SilentAimFOV = value
        SaveConfiguration()
    end
})

FOVSection:Colorpicker({
    Title = L("FOV 范围颜色"),
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(v)
        c.Color = v
    end
})

RJR[L("绘制")]:Divider()


local AimSection = RJR[L("绘制")]:Section({ Title = L("自瞄设置") })

AimSection:Toggle({
    Title = L("M1 R 自瞄"),
    Value = _G.G_SilentAimM1R,
    Callback = function(v) _G.G_SilentAimM1R = v; SaveConfiguration() end
})

AimSection:Toggle({
    Title = L("技能自瞄"),
    Value = _G.G_SilentAimSkill,
    Callback = function(v) _G.G_SilentAimSkill = v; SaveConfiguration() end
})

AimSection:Dropdown({
    Title = L("静默瞄准方法"),
    Values = {"鼠标最近的玩家", "最近的玩家", "选择玩家"},
    Value = _G.G_SilentAimMethod or "鼠标最近的玩家",
    Callback = function(v)
        _G.G_SilentAimMethod = v
        SaveConfiguration()
    end
})

AimSection:Toggle({
    Title = L("瞄准玩家"),
    Value = _G.G_SilentAimTargetPlayers,
    Callback = function(v) _G.G_SilentAimTargetPlayers = v; SaveConfiguration() end
})

AimSection:Toggle({
    Title = L("瞄准 NPC"),
    Value = _G.G_SilentAimTargetMobs,
    Callback = function(v) _G.G_SilentAimTargetMobs = v; SaveConfiguration() end
})

AimSection:Toggle({
    Title = L("团队检测"),
    Value = _G.G_SilentAimTeamCheck,
    Callback = function(v) _G.G_SilentAimTeamCheck = v; SaveConfiguration() end
})

AimSection:Toggle({
    Title = L("显示锁定红线"),
    Value = _G.G_SilentAimShowLine,
    Callback = function(v) _G.G_SilentAimShowLine = v; SaveConfiguration() end
})

AimSection:Dropdown({
    Title = L("瞄准部位"),
    Values = {"HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso"},
    Value = _G.G_SilentAimPart,
    Callback = function(v) _G.G_SilentAimPart = v; SaveConfiguration() end
})

RJR[L("绘制")]:Divider()

local SilentAimPlayerDropdown = RJR[L("绘制")]:Dropdown({
    Title = L("选择瞄准玩家"),
    Values = GetPlayerList(),
    Value = _G.G_SilentAimSelectedPlayer,
    Callback = function(v)
        _G.G_SilentAimSelectedPlayer = v or ""
        SaveConfiguration()
    end
})

RJR[L("绘制")]:Button({
    Title = L("刷新玩家列表"),
    Callback = function()
        local newPlayerList = GetPlayerList()
        if SilentAimPlayerDropdown and SilentAimPlayerDropdown.Refresh then
            SilentAimPlayerDropdown:Refresh(newPlayerList, true)
        end
        if _G.G_SilentAimSelectedPlayer ~= "" and SilentAimPlayerDropdown and SilentAimPlayerDropdown.SetValue then
            for _, name in ipairs(newPlayerList) do
                if name == _G.G_SilentAimSelectedPlayer then
                    pcall(function() SilentAimPlayerDropdown:SetValue(_G.G_SilentAimSelectedPlayer) end)
                    break
                end
            end
        end
    end
})

RJR[L("绘制")]:Toggle({
    Title = L("快捷键锁人(按键h)"),
    Value = _G.G_LockHotkey,
    Callback = function(v)
        _G.G_LockHotkey = v
        if v then
            StartLockHotkey()
        else
            StopLockHotkey()
        end
        SaveConfiguration()
    end
})

RJR[L("绘制")]:Dropdown({
    Title = L("锁人模式"),
    Values = {"锁人1", "锁人2"},
    Value = _G.G_LockHotkeyMode,
    Callback = function(v)
        _G.G_LockHotkeyMode = v
        SaveConfiguration()
    end
})

if _G.G_LockHotkey then StartLockHotkey() end
