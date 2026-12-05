--[[
    YIN HUB - DEMO
    Uses the uploaded updatedyinui.luau library.
    This is a UI-only showcase: controls demonstrate callbacks and notifications.
    It does not automate gameplay or modify the game.
]]

local LibraryURL = "https://raw.githubusercontent.com/itz-aurorax/Scripts/refs/heads/main/Library/updatedyinui.luau"

local success, UI = pcall(function()
    local Source = game:HttpGet(LibraryURL)

    -- Override the library's built-in black palette with a bright light theme.
    local replacements = {
        ["Bg = Color3.fromRGB(7, 7, 8)"] = "Bg = Color3.fromRGB(242, 244, 249)",
        ["Panel = Color3.fromRGB(18, 18, 20)"] = "Panel = Color3.fromRGB(255, 255, 255)",
        ["Dark = Color3.fromRGB(14, 14, 16)"] = "Dark = Color3.fromRGB(232, 235, 242)",
        ["CardA = Color3.fromRGB(38, 38, 43)"] = "CardA = Color3.fromRGB(255, 255, 255)",
        ["CardB = Color3.fromRGB(13, 13, 15)"] = "CardB = Color3.fromRGB(239, 242, 248)",
        ["Accent = Color3.fromRGB(255, 255, 255)"] = "Accent = Color3.fromRGB(224, 60, 82)",
        ["OnAccent = Color3.fromRGB(8, 8, 9)"] = "OnAccent = Color3.fromRGB(255, 255, 255)",
        ["Stroke = Color3.fromRGB(62, 62, 69)"] = "Stroke = Color3.fromRGB(213, 218, 229)",
        ["StrokeHi = Color3.fromRGB(175, 175, 184)"] = "StrokeHi = Color3.fromRGB(153, 163, 183)",
        ["Text = Color3.fromRGB(255, 255, 255)"] = "Text = Color3.fromRGB(35, 42, 58)",
        ["Sub = Color3.fromRGB(142, 142, 151)"] = "Sub = Color3.fromRGB(111, 121, 141)",
        ["Off = Color3.fromRGB(46, 46, 51)"] = "Off = Color3.fromRGB(218, 223, 233)",
        ["Item = Color3.fromRGB(32, 32, 36)"] = "Item = Color3.fromRGB(244, 246, 250)",
        ["Color3.fromRGB(26, 26, 30)"] = "Color3.fromRGB(246, 247, 251)",
        ["Color3.fromRGB(23, 23, 26), Color3.fromRGB(6, 6, 7)"] = "Color3.fromRGB(255, 255, 255), Color3.fromRGB(235, 239, 247)",
        ["Color3.fromRGB(30, 30, 34)"] = "Color3.fromRGB(239, 242, 248)",
        ["Color3.fromRGB(3, 3, 4), Color3.fromRGB(34, 34, 38)"] = "Color3.fromRGB(255, 255, 255), Color3.fromRGB(232, 236, 245)",
    }

    for original, replacement in pairs(replacements) do
        Source = Source:gsub(original:gsub("([%(%)%.%+%-%*%?%[%]%^%$%%])", "%%%1"), replacement)
    end

    local loader = loadstring(Source)
    assert(loader, "Could not compile the YIN UI library")
    return loader()
end)

if not success or type(UI) ~= "table" or type(UI.CreateWindow) ~= "function" then
    warn("[YIN DEMO] Failed to load the UI library:", UI)
    return
end

local Window = UI:CreateWindow({
    Title = "YIN HUB",
    Subtitle = "DEMO INTERFACE",
    Width = 620,
    Height = 390,
    ToggleKey = Enum.KeyCode.RightControl,
    IntroTitle = "YIN HUB",
    IntroTime = 1.5,
    IntroMessages = {
        "Loading interface",
        "Preparing demo controls",
        "Almost ready"
    },
    About = {
        Owner = "Demo Project",
        Version = "v1.0",
        Description = "A sample hub interface built with the YIN UI library.",
        Cards = {
            { Label = "Interface", Value = "YIN UI v2.0", Icon = "grid", Badge = "READY" },
            { Label = "Mode", Value = "UI demonstration only", Icon = "info" },
            { Label = "Controls", Value = "Buttons, toggles, sliders and dropdowns", Icon = "sliders" }
        }
    }
})

-- HOME TAB
local Home = Window:CreateTab({
    Name = "Home",
    Desc = "Welcome and quick information",
    Icon = "home"
})

Home:Section("WELCOME")
Home:Label("Welcome to YIN HUB Demo. This is a sample interface to show how the library controls and callbacks work.")
Home:Button({
    Name = "Show Welcome Notification",
    Desc = "Displays a sample notification.",
    ButtonText = "SHOW",
    Callback = function()
        Window:Notify({
            Title = "YIN HUB",
            Content = "The demo interface is working correctly.",
            Duration = 3
        })
    end
})

Home:Button({
    Name = "Open Demo Page",
    Desc = "Switches to the controls page.",
    ButtonText = "OPEN",
    Callback = function()
        Window:Select("Demo")
    end
})

-- DEMO TAB
local Demo = Window:CreateTab({
    Name = "Demo",
    Desc = "Try the sample UI components",
    Icon = "sliders"
})

Demo:Section("TOGGLES")
Demo:Toggle({
    Name = "Example Toggle",
    Desc = "A visual-only toggle example.",
    Flag = "ExampleToggle",
    Default = false,
    Callback = function(value)
        Window:Notify({
            Title = "Toggle Changed",
            Content = "Example Toggle: " .. (value and "ON" or "OFF"),
            Duration = 2
        })
    end
})

Demo:Toggle({
    Name = "Second Example Toggle",
    Desc = "Another independent demo toggle.",
    Flag = "SecondExampleToggle",
    Default = true,
    Callback = function(value)
        print("[YIN DEMO] Second toggle:", value)
    end
})

Demo:Section("SLIDER")
Demo:Slider({
    Name = "Demo Amount",
    Min = 0,
    Max = 100,
    Increment = 5,
    Default = 50,
    Suffix = "%",
    Flag = "DemoAmount",
    Callback = function(value)
        print("[YIN DEMO] Slider value:", value)
    end
})

Demo:Section("DROPDOWN")
Demo:Dropdown({
    Name = "Choose a Demo Option",
    Options = { "Option A", "Option B", "Option C" },
    Default = "Option A",
    Flag = "DemoDropdown",
    Callback = function(value)
        Window:Notify({
            Title = "Selected",
            Content = "You selected " .. tostring(value),
            Duration = 2
        })
    end
})

Demo:Dropdown({
    Name = "Multi Select Example",
    Options = { "Alpha", "Bravo", "Charlie" },
    Multi = true,
    Default = { "Alpha" },
    Flag = "DemoMultiSelect",
    Callback = function(values)
        print("[YIN DEMO] Selected items:", table.concat(values, ", "))
    end
})

Demo:Section("TEXT INPUT")
Demo:Input({
    Name = "Your Display Text",
    Placeholder = "Type something...",
    Default = "",
    Flag = "DemoInput",
    Callback = function(value)
        print("[YIN DEMO] Input:", value)
    end
})

Demo:Button({
    Name = "Test Button",
    Desc = "Runs a harmless sample callback.",
    ButtonText = "TEST",
    Callback = function()
        Window:Notify({
            Title = "Button Pressed",
            Content = "Your demo button callback ran successfully.",
            Duration = 2.5
        })
    end
})

-- SETTINGS TAB
local Settings = Window:CreateTab({
    Name = "Settings",
    Desc = "Basic interface preferences",
    Icon = "gear"
})

Settings:Section("INTERFACE")
Settings:Label("Use the close button to minimize the window. The floating YIN icon restores it. RightControl also toggles the interface.")
Settings:Button({
    Name = "Show Current Demo Flags",
    Desc = "Prints the current example values to the output.",
    ButtonText = "PRINT",
    Callback = function()
        print("ExampleToggle:", tostring(UI.Flags.ExampleToggle))
        print("SecondExampleToggle:", tostring(UI.Flags.SecondExampleToggle))
        print("DemoAmount:", tostring(UI.Flags.DemoAmount))
        print("DemoDropdown:", tostring(UI.Flags.DemoDropdown))
    end
})

Settings:Button({
    Name = "Demo Reminder",
    Desc = "Shows a reminder that these controls are examples only.",
    ButtonText = "INFO",
    Callback = function()
        Window:Notify({
            Title = "Demo",
            Content = "This hub demonstrates UI callbacks only; it does not change gameplay.",
            Duration = 2
        })
    end
})

Window:Notify({
    Title = "YIN HUB",
    Content = "Demo loaded. Explore the Demo tab to test each component.",
    Duration = 4
})
