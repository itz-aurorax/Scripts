-- Language: Luau | File: UniversalHub.lua | Runtime: Roblox LocalScript
-- WindUI Universal Hub - Build 02
-- UI foundation with toggle controls. Feature callbacks are UI/config hooks;
-- implement gameplay/debug behavior only in an experience you own.

local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local Window = WindUI:CreateWindow({
    Title = "Universal Hub",
    Author = "by Aizen",
    Icon = "crosshair",
    Folder = "UniversalHub",
    Theme = "Dark",
    Size = UDim2.fromOffset(570, 430),
    MinSize = Vector2.new(500, 350),
    ToggleKey = Enum.KeyCode.RightShift,
    Resizable = true,
    SideBarWidth = 175,
})

Window:Tag({
    Title = "UNIVERSAL",
    Color = Color3.fromRGB(190, 35, 35),
})

local function makeTab(title, icon)
    return Window:Tab({
        Title = title,
        Icon = icon,
    })
end

local Combat = makeTab("Combat", "crosshair")
local Visuals = makeTab("Visuals", "eye")
local Movement = makeTab("Movement", "move")
local PlayerTab = makeTab("Player", "user")
local Misc = makeTab("Misc", "layers")
local Settings = makeTab("Settings", "settings")

-- Shared toggle helper: every listed feature is a real WindUI toggle.
-- The callback is deliberately a hook for your own game's implementation.
local function addToggle(tab, title, description)
    tab:Toggle({
        Title = title,
        Desc = description or "",
        Default = false,
        Callback = function(enabled)
            print(("[Universal Hub] %s: %s"):format(
                title,
                enabled and "ON" or "OFF"
            ))
        end,
    })
end

local function addSection(tab, title)
    tab:Section({ Title = title })
end

-- COMBAT
addSection(Combat, "Combat Configuration")
addToggle(Combat, "Aim Assist", "Practice-only setting hook for your own experience.")
addToggle(Combat, "Show FOV Circle", "Toggle the FOV indicator setting.")
addToggle(Combat, "Team Check", "Exclude teammates in your own game's targeting logic.")
addToggle(Combat, "Target Visibility Check", "Setting hook for line-of-sight checks.")

Combat:Slider({
    Title = "Aim FOV",
    Value = { Min = 50, Max = 500, Default = 150 },
    Callback = function(value)
        print("[Universal Hub] Aim FOV:", value)
    end,
})

Combat:Slider({
    Title = "Aim Smoothing",
    Value = { Min = 1, Max = 20, Default = 5 },
    Callback = function(value)
        print("[Universal Hub] Aim Smoothing:", value)
    end,
})

-- VISUALS
addSection(Visuals, "Visual Debug Settings")
addToggle(Visuals, "Player Name Labels", "Debug overlay setting for your own experience.")
addToggle(Visuals, "Distance Labels", "Debug overlay setting for your own experience.")
addToggle(Visuals, "Health Labels", "Debug overlay setting for your own experience.")
addToggle(Visuals, "Bounding Boxes", "Debug overlay setting for your own experience.")
addToggle(Visuals, "Skeleton Display", "Debug overlay setting for your own experience.")
addToggle(Visuals, "Tracer Lines", "Debug overlay setting for your own experience.")
addToggle(Visuals, "Team Colors", "Color debug setting for your own experience.")

-- MOVEMENT
addSection(Movement, "Movement Options")
addToggle(Movement, "Sprint", "Movement setting hook for your own experience.")
addToggle(Movement, "Flight Mode", "Movement setting hook for your own experience.")
addToggle(Movement, "Noclip Mode", "Collision debug setting for your own experience.")
addToggle(Movement, "Infinite Jump", "Jump setting hook for your own experience.")

Movement:Slider({
    Title = "WalkSpeed Setting",
    Value = { Min = 8, Max = 32, Default = 16 },
    Callback = function(value)
        print("[Universal Hub] WalkSpeed setting:", value)
    end,
})

Movement:Slider({
    Title = "Jump Power Setting",
    Value = { Min = 25, Max = 100, Default = 50 },
    Callback = function(value)
        print("[Universal Hub] Jump Power setting:", value)
    end,
})

-- PLAYER
addSection(PlayerTab, "Player Utilities")
addToggle(PlayerTab, "Show Player Information", "Show local player information in the UI.")
addToggle(PlayerTab, "Spectator List", "Spectator-list setting hook for your own experience.")

PlayerTab:Paragraph({
    Title = "Local Player",
    Desc = "Username: " .. Player.Name
        .. "\nDisplay Name: " .. Player.DisplayName
        .. "\nUser ID: " .. tostring(Player.UserId),
})

-- MISC
addSection(Misc, "Visual & Utility Options")
addToggle(Misc, "Fullbright", "Lighting debug setting hook.")
addToggle(Misc, "Crosshair", "Crosshair display setting hook.")
addToggle(Misc, "FPS Display", "Performance display setting hook.")
addToggle(Misc, "Ping Display", "Network display setting hook.")

-- SETTINGS
addSection(Settings, "Interface")
addToggle(Settings, "Show Notifications", "Toggle notification preference.")
addToggle(Settings, "Compact Interface", "Compact layout preference.")

Settings:Paragraph({
    Title = "Universal Hub",
    Desc = "Build 02\nWindUI interface\nRightShift to toggle the window",
})

Settings:Button({
    Title = "Test Notification",
    Icon = "bell",
    Callback = function()
        WindUI:Notify({
            Title = "Universal Hub",
            Content = "Interface is working.",
            Duration = 3,
        })
    end,
})

WindUI:Notify({
    Title = "Universal Hub",
    Content = "Build 02 loaded. Press RightShift to toggle.",
    Duration = 5,
})
