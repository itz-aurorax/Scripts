-- Example: how to build a hub with NightUI
local NightUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/itz-aurorax/Scripts/refs/heads/main/Library/NightUI.lua"))()

local Win = NightUI:CreateWindow({
    Title = "NIGHT HUB",
    Subtitle = "Blox Fruits",
    Logo = "",                       -- "rbxassetid://123456" for your logo (also used on the floating button)
    Accent = Color3.fromRGB(226, 24, 48),
    ToggleKey = Enum.KeyCode.RightControl,

    -- Intro: gates close, logo + brand name appear, loading bar fills, gates slide open
    Intro = true,                    -- set false to skip the intro
    IntroTitle = "NIGHT HUB",        -- brand name typed out under the logo (defaults to Title)
    IntroTime = 1.6,                 -- seconds the loading bar takes
    IntroMessages = { "Initializing", "Loading modules", "Preparing interface" },

    Home = {
        Headline = 'NIGHT <font color="rgb(226,24,48)">Z</font> SERIES',
        Tag = "BEST ROBLOX SCRIPT IN 2026",
        HeroEyebrow = "BLOX FRUITS",
        HeroTitle = "Everything. One Hub.",
        HeroSub = "Farm · Raid · Sea Events · Race V4 · Fruits",
        Chips = { "SEA 1 - 3", "AUTO SAVE", { Text = "LITE MODE", Accent = true } },
        Watermark = "NIGHTZ",
    },

    About = {
        Owner = "Night",
        Version = "Z 1.0",
        Description = "Blox Fruits auto farm",
        Cards = {
            { Icon = "♛", Label = "Subscription", Value = "Free", Badge = "ACTIVE", Progress = 0.1, Footer = "Expires in 0 days", FooterRight = "05 Dec 2026" },
            { Icon = "💬", Label = "Discord", Value = "discord.gg/yourinvite", Copy = true },   -- tap to copy
            { Icon = "🌐", Label = "Website", Value = "yoursite.com", Copy = true },
        },
    },
})

-- Tabs (the first 4 also appear as Quick Tabs on Home)
local Farm = Win:CreateTab({ Name = "Farm", Desc = "Level, material, mastery", Icon = "⚔" })
local Config = Win:CreateTab({ Name = "Config", Desc = "How the farm fights", Icon = "☰" })
local Quests = Win:CreateTab({ Name = "Quests", Desc = "Story, NPC and island quests", Icon = "✦" })
local Stats = Win:CreateTab({ Name = "Stats", Desc = "Auto stat points", Icon = "≡" })
local Sea = Win:CreateTab({ Name = "Sea", Desc = "Sea events, Leviathan", Icon = "◍" })
local Settings = Win:CreateTab({ Name = "Settings", Desc = "Language and support", Icon = "⚙" })

-- Farm
Farm:Section("Auto Farm")
Farm:Toggle({
    Name = "Auto Farm Level", Desc = "Farms the best quest for your level", Flag = "AutoFarm", Default = false,
    Callback = function(on) print("Auto Farm:", on) end,
})
Farm:Dropdown({
    Name = "Weapon", Options = { "Melee", "Sword", "Fruit", "Gun" }, Default = "Melee", Flag = "Weapon",
    Callback = function(v) print("Weapon:", v) end,
})
Farm:Slider({
    Name = "Farm Distance", Min = 5, Max = 50, Default = 20, Increment = 1, Suffix = " studs", Flag = "Dist",
    Callback = function(v) print("Distance:", v) end,
})

-- Config
Config:Section("Combat")
Config:Dropdown({ Name = "Skills", Options = { "Z", "X", "C", "V", "F" }, Multi = true, Default = { "Z", "X" }, Flag = "Skills" })
Config:Input({ Name = "Webhook URL", Placeholder = "https://discord.com/api/webhooks/...", Flag = "Webhook" })
Config:Button({ Name = "Reset Config", ButtonText = "Reset", Callback = function()
    Win:Notify({ Title = "Config", Content = "Settings reset.", Duration = 3 })
end })

-- Settings
Settings:Label("Press RightControl on PC, or tap the floating logo on mobile.")
Settings:Button({ Name = "Unload UI", ButtonText = "Unload", Callback = function() Win:Destroy() end })

Win:Notify({ Title = "NightUI", Content = "Loaded successfully.", Duration = 3 })

-- Read any value anywhere:  NightUI.Flags.AutoFarm
