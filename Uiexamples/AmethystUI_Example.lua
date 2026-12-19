-- Example usage of AmethystUI v2
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/itz-aurorax/Scripts/refs/heads/main/Library/AmethystUI_v2.lua"
))()

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------
local Window = Library:CreateWindow({
    Title        = "Amethyst",
    Subtitle     = "Example Hub",
    ConfigFolder = "AmethystExample", -- folder used for saved configs
    Size         = Vector2.new(720, 410),
})

--------------------------------------------------------------------------------
-- Tabs (the first tab is selected automatically)
--------------------------------------------------------------------------------
local Main     = Window:AddTab({ Name = "Main",     Icon = "home" })
local Visuals  = Window:AddTab({ Name = "Visuals",  Icon = "eye"  })
local Settings = Window:AddTab({ Name = "Settings", Icon = "gear" })

--------------------------------------------------------------------------------
-- Main tab
--------------------------------------------------------------------------------
local Player = Main:AddSection({ Name = "Player" })        -- auto-placed left/right

Player:AddToggle({
    Name     = "Speed Boost",
    Desc     = "Raises your walk speed",       -- shown in search
    Flag     = "SpeedBoost",                   -- saved in configs + Library.Flags
    Default  = false,
    Callback = function(state)
        local hum = game.Players.LocalPlayer.Character
            and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = state and (Library.Flags.SpeedValue or 32) or 16
        end
    end,
})

Player:AddSlider({
    Name      = "Speed Value",
    Flag      = "SpeedValue",
    Min       = 16,
    Max       = 100,
    Default   = 32,
    Increment = 1,
    Suffix    = " sp",
    Callback  = function(value)
        if Library.Flags.SpeedBoost then
            local hum = game.Players.LocalPlayer.Character
                and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = value end
        end
    end,
})

Player:AddDivider()

Player:AddButton({
    Name     = "Reset Character",
    Callback = function()
        local hum = game.Players.LocalPlayer.Character
            and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
        Library:Notify({ Title = "Character", Content = "Reset requested.", Type = "info" })
    end,
})

local Misc = Main:AddSection({ Name = "Misc" })

Misc:AddDropdown({
    Name     = "Team",
    Flag     = "TeamPick",
    Options  = { "Red", "Blue", "Green" },
    Default  = "Red",
    Callback = function(choice)
        print("Selected team:", choice)
    end,
})

Misc:AddDropdown({
    Name     = "Targets",
    Flag     = "Targets",
    Multi    = true,                          -- multi-select
    Options  = { "Players", "NPCs", "Bosses", "Chests" },
    Default  = { "Players" },
    Callback = function(list)                 -- table of selected options
        print("Targets:", table.concat(list, ", "))
    end,
})

Misc:AddInput({
    Name        = "Custom Message",
    Flag        = "CustomMsg",
    Placeholder = "Type here...",
    Default     = "",
    Callback    = function(text)
        Library:Notify({ Title = "Input", Content = text, Type = "success", Duration = 3 })
    end,
})

Misc:AddKeybind({
    Name     = "Quick Action",
    Flag     = "QuickKey",
    Default  = Enum.KeyCode.F,
    Callback = function()                     -- fires when the key is pressed
        Library:Notify({ Title = "Keybind", Content = "Quick action triggered!", Type = "warn" })
    end,
})

--------------------------------------------------------------------------------
-- Visuals tab
--------------------------------------------------------------------------------
local Lighting = Visuals:AddSection({ Name = "Lighting", Side = "Left" })

Lighting:AddToggle({
    Name     = "Fullbright",
    Flag     = "Fullbright",
    Callback = function(on)
        game:GetService("Lighting").Brightness = on and 3 or 1
    end,
})

Lighting:AddSlider({
    Name     = "Field of View",
    Flag     = "FOV",
    Min      = 40,
    Max      = 120,
    Default  = 70,
    Callback = function(v)
        workspace.CurrentCamera.FieldOfView = v
    end,
})

local Info = Visuals:AddSection({ Name = "Info", Side = "Right" })
Info:AddParagraph({
    Title   = "About",
    Content = "Right-click (or long-press on mobile) a toggle to pin it to the Home dashboard.",
})
Info:AddLabel({ Text = "Library version: " .. Library.Version })

--------------------------------------------------------------------------------
-- Settings tab
--------------------------------------------------------------------------------
local Cfg = Settings:AddSection({ Name = "Configuration" })

Cfg:AddButton({
    Name     = "Save Config",
    Callback = function()
        Library:SaveConfig("example")
        Library:Notify({ Title = "Config", Content = "Saved 'example'.", Type = "success" })
    end,
})

Cfg:AddButton({
    Name     = "Load Config",
    Callback = function()
        Library:LoadConfig("example")
        Library:Notify({ Title = "Config", Content = "Loaded 'example'.", Type = "info" })
    end,
})

Cfg:AddDropdown({
    Name     = "Theme",
    Options  = { "Amethyst", "Violet", "Crimson", "Ocean", "Emerald", "Sunset" },
    Default  = "Amethyst",
    Callback = function(name) Library:SetTheme(name) end,
})

Cfg:AddButton({
    Name     = "Unload UI",
    Callback = function() Library:Unload() end,
})

--------------------------------------------------------------------------------
-- Welcome toast
--------------------------------------------------------------------------------
Library:Notify({
    Title    = "Amethyst Loaded",
    Content  = "Press RightControl to toggle the menu.",
    Type     = "success",
    Duration = 5,
})
