-- Recovered Luau source by ZeroVector
local v, fn, v2, v3, v4, v5, v6, v7, v8, v9

do
    loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()
    -- UI: Sakura library, wrapped so every feature below keeps its original code
    local lib = (function()
        local Sakura = loadstring(game:HttpGet("https://raw.githubusercontent.com/ghimireaniket31-max/Scripts/refs/heads/main/Library/Sakuraui"))()

        -- callbacks run in their own thread so looping features never stall the UI
        local function async(cb)
            return function(...)
                if cb then
                    task.spawn(cb, ...)
                end
            end
        end

        local function text(s)
            if s and s ~= "" then
                return s
            end
        end

        local function section(box)
            local s = {}

            function s:Button(o)
                return box:Button({Name = o.Name, Desc = text(o.Desc), Callback = async(o.Callback)})
            end

            function s:Toggle(o)
                return box:Toggle({
                    Name = o.Name,
                    Desc = text(o.Desc),
                    Default = o.Default or o.Value or false,
                    Callback = async(o.Callback),
                })
            end

            function s:Dropdown(o)
                local control = box:Dropdown({
                    Name = o.Name,
                    Desc = text(o.Desc),
                    Options = o.Items or {},
                    Default = o.Default,
                    Multi = o.Multi,
                    AllowNone = o.Multi == true,
                    Callback = async(o.Callback),
                })
                if o.Default ~= nil then
                    async(o.Callback)(o.Default)
                end
                return control
            end

            function s:Slider(o)
                local control = box:Slider({
                    Name = o.Name,
                    Tooltip = text(o.Desc),
                    Min = o.Min,
                    Max = o.Max,
                    Default = o.Default,
                    Callback = async(o.Callback),
                })
                if o.Default ~= nil then
                    async(o.Callback)(o.Default)
                end
                return control
            end

            function s:Textbox(o)
                return box:Input({Name = o.Name, Placeholder = o.Placeholder, Callback = async(o.Callback)})
            end

            function s:Label(value)
                local label = box:Label(value)
                return {
                    SetText = function(_, new)
                        label:Set(new)
                    end,
                    SetVisibility = function(_, shown)
                        label:SetVisible(shown)
                    end,
                }
            end

            function s:Status(title, value)
                local card = box:Paragraph({Name = title, Content = value})
                return {
                    SetDesc = function(_, new)
                        card:Set(tostring(new or ""))
                    end,
                }
            end

            return s
        end

        return {
            Window = function(_, o)
                local window = Sakura:Window({Title = o.Name, Subtitle = o.SubName, Icon = o.Logo})

                return {
                    Page = function(_, p)
                        local tab = window:Tab({Name = p.Name, Icon = p.Icon})
                        return {
                            Section = function(_, g)
                                return section(tab:Groupbox({Name = g.Name, Side = g.Side}))
                            end,
                        }
                    end,
                    Notify = function(_, n)
                        window:Notify(n)
                    end,
                    SetUIScale = function(_, scale)
                        window:SetUIScale(scale)
                    end,
                }
            end,
        }
    end)()

    v = lib:Window({
        Name = "Tidal Hub",
        SubName = "Blox Fruits",
        Logo = "rbxassetid://88200002004979",
    })

    fn = function(box, title, value)
        return box:Status(title, value or "")
    end

    local function fn2(scale)
        if v and scale then
            v:SetUIScale(scale)
        end
    end

    local v10 = v:Page({
        Name = "Info And Status",
        Icon = "info",
    })

    local v11 = v:Page({Name = "Farming", Icon = "swords"})
    local v12 = v:Page({Name = "Setting", Icon = "settings"})
    local v13 = v:Page({Name = "Fishing", Icon = "fish"})
    local v14 = v:Page({Name = "Quest And Item", Icon = "scroll-text"})
    local v15 = v:Page({Name = "Sea Event", Icon = "waves"})
    v2 = v:Page({Name = "Volcano Event", Icon = "flame"})

    v3 = v:Page({
        Name = "Mirage And Race",
        Icon = "moon",
    })

    v4 = v:Page({Name = "Stats And Esp", Icon = "activity"})
    v5 = v:Page({Name = "Fruit And Raid", Icon = "apple"})
    v6 = v:Page({Name = "Local Player", Icon = "user"})
    v7 = v:Page({Name = "Teleport", Icon = "map-pin"})
    v8 = v:Page({Name = "Shopping", Icon = "shopping-cart"})
    v9 = v:Page({Name = "Miscellaneous", Icon = "layers"})
    local v16 = v11:Section({Name = "Weapon And UI", Side = "Left"})
    local v17 = v14:Section({Name = "Sea Quests", Side = "Left"})
    local v18 = v15:Section({Name = "Ship", Side = "Left"})
    local v19 = v10:Section({Name = "Server", Side = "Left"})

    v19:Button({
        Name = "Discord Community",
        Desc = "Copy link discord community",
        Callback = function()
            setclipboard("https://discord.gg/SE3Fg6nfWD")

            game:GetService("StarterGui"):SetCore("SendNotification", {
                Name = "Discord Community",
                Text = "Link discord copied successfully!",
                Duration = 5,
            })
        end,
    })

    local gameTime = fn(v19, "Game Time", "")

    UpdateGameTime = function()
        local n = math.floor(workspace.DistributedGameTime + 0.5)
        local n2 = math.floor(n / 3600) % 24
        local n3 = math.floor(n / 60) % 60
        local n4 = math.floor(n / 1) % 60
        gameTime:SetDesc(n2 .. " Hour (h) " .. n3 .. " Minute (m) " .. n4 .. " Second (s)")
    end

    spawn(function()
        while true do
            UpdateGameTime()
            wait(1)
        end
    end)

    v19 = v10:Section({Name = "Islands", Side = "Right"})

    local mirageIsland = fn(v19, "Mirage Island", "Status: ")
    local str = ""

    spawn(function()
        pcall(function()
            while true do
                wait(1)
                local flag = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil
                local status = flag and "✅" or "❌"

                if status ~= str then
                    mirageIsland:SetDesc("Status: " .. status)
                    str = status
                end
            end
        end)
    end)

    local kitsuneIsland = fn(v19, "Kitsune Island", "Status: ")
    local str2 = ""

    spawn(function()
        while task.wait(1) do
            pcall(function()
                local kitsuneIsland2 = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland")
                local status = kitsuneIsland2 and "✅" or "❌"

                if status ~= str2 then
                    kitsuneIsland:SetDesc("Status: " .. status)
                    str2 = status
                end
            end)
        end
    end)

    local prehistoricIsland = fn(v19, "Prehistoric Island", "Status: ")
    local str3 = ""

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local prehistoricIsland2 = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island")
                local status = prehistoricIsland2 and "✅" or "❌"

                if status ~= str3 then
                    prehistoricIsland:SetDesc("Status: " .. status)
                    str3 = status
                end
            end)
        end
    end)

    local frozenDimension = fn(v19, "Frozen Dimension", "Status: ")
    local str4 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local frozenDimension2 = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")
                local status = frozenDimension2 and "✅" or "❌"

                if status ~= str4 then
                    frozenDimension:SetDesc("Status: " .. status)
                    str4 = status
                end
            end)
        end
    end)

    v19 = v10:Section({Name = "Bosses", Side = "Left"})

    local ripIndra = fn(v19, "Rip Indra", "Status: ")
    local str5 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local ripIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form")
                local status = (ripIndraTrueForm or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

                if status ~= str5 then
                    ripIndra:SetDesc("Status: " .. status)
                    str5 = status
                end
            end)
        end
    end)

    local doughKing = fn(v19, "Dough King", "Status: ")
    local str6 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local doughKing2 = game:GetService("ReplicatedStorage"):FindFirstChild("Dough King")
                local status = (doughKing2 or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

                if status ~= str6 then
                    doughKing:SetDesc("Status: " .. status)
                    str6 = status
                end
            end)
        end
    end)

    v19 = v10:Section({Name = "World And Items", Side = "Right"})

    local fullMoon = fn(v19, "Full Moon", "")

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
                local str7 = "Moon: 0/5"

                if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
                    str7 = "Moon: 5/5 (Full Moon) ✅"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
                    str7 = "Moon: 4/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
                    str7 = "Moon: 3/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
                    str7 = "Moon: 2/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
                    str7 = "Moon: 1/5"
                end

                fullMoon:SetDesc(str7)
            end)
        end
    end)

    local legendarySword = fn(v19, "Legendary Sword", "Status: ")

    spawn(function()
        while wait(5) do
            pcall(function()
                local tbl = {}

                for i, v20 in ipairs({"Shizu", "Saishi", "Oroshi"}) do
                    if GetWP(v20) then
                        table.insert(tbl, v20 .. " ✅")
                    end
                end

                local setDesc = legendarySword.SetDesc
                local str7 = #tbl > 0 and table.concat(tbl, ", ") or "Not Found"
                setDesc(legendarySword, str7)
            end)
        end
    end)

    local cakePrince = fn(v19, "Cake Prince", "")

    spawn(function()
        while wait(1) do
            local ok, result = pcall(function()
                return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
            end)

            local str7 = "Cake Prince: ✅"

            if ok and type(result) == "string" and string.len(result) >= 86 then
                str7 = "Killed: " .. string.sub(result, 39, 41)
            end

            cakePrince:SetDesc(str7)
        end
    end)

    local bone = fn(v19, "Bone", "")

    spawn(function()
        while wait(1) do
            pcall(function()
                local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                bone:SetDesc("You Have: " .. tostring(response) .. " Bones")
            end)
        end
    end)

    local rfSubmarineWorkerSpeak = replicated.Modules.Net["RF/SubmarineWorkerSpeak"]

    local v20 = v16:Dropdown({
        Name = "Select Weapon",
        Items = {"Melee", "Sword", "Blox Fruit", "Gun"},
        Default = "Melee",
        Callback = function(chooseWP)
            _G.ChooseWP = chooseWP
        end,
    })

    WeaponDropdown = v20

    v16:Dropdown({
        Name = "UI Scale",
        Items = {"Small", "Normal", "Big"},
        Default = "Normal",
        Callback = function(arg)
            fn2(({Small = 0.8, Normal = 1, Big = 1.2})[arg])
        end,
    })

    local v21 = v11:Section({Name = "Farming", Side = "Right"})

    local v22 = v21:Toggle({
        Name = "Auto Farm Level",
        Desc = "",
        Default = false,
        Callback = function(level)
            _G.Level = level

            if not level then
                alreadyTeleported = false
                teleporting = false
            end
        end,
    })

    FarmLevel = v22

    local v23 = v21:Toggle({
        Name = "Auto Farm Nearest",
        Desc = "",
        Default = false,
        Callback = function(autoFarmNear)
            _G.AutoFarmNear = autoFarmNear
        end,
    })

    ClosetMons = v23

    local v24 = v21:Toggle({
        Name = "Auto Factory Raid",
        Desc = "",
        Default = false,
        Callback = function(autoFactory)
            _G.AutoFactory = autoFactory
        end,
    })

    FactoryRaids = v24

    local v25 = v21:Toggle({
        Name = "Auto Pirate Raid",
        Desc = "",
        Default = false,
        Callback = function(autoRaidCastle)
            _G.AutoRaidCastle = autoRaidCastle
        end,
    })

    CastleRaids = v25

    local v26 = v21:Toggle({
        Name = "Auto Farm Ectoplasm",
        Desc = "",
        Default = false,
        Callback = function(autoEctoplasm)
            _G.AutoEctoplasm = autoEctoplasm
        end,
    })

    Ecto = v26
    local v27 = v11:Section({Name = "Chest", Side = "Left"})

    local v28 = v27:Toggle({
        Name = "Auto Farm Chest",
        Desc = "",
        Default = false,
        Callback = function(autoFarmChest)
            _G.AutoFarmChest = autoFarmChest
        end,
    })

    ChestTW = v28

    local v29 = v27:Toggle({
        Name = "Auto Chest Bypass",
        Desc = "",
        Default = false,
        Callback = function(autoChestBP)
            _G.AutoChestBP = autoChestBP

            if autoChestBP then
                local localPlayer = game:GetService("Players").LocalPlayer
                local flag = false
                local tbl = {}
                local flag2 = true

                local function fn3()
                    if not localPlayer.Character then
                        localPlayer.CharacterAdded:Wait()
                    end

                    localPlayer.Character:WaitForChild("HumanoidRootPart")
                    return localPlayer.Character
                end

                local function fn4()
                    if flag2 then
                        flag2 = false

                        for k, descendant in pairs(game:GetDescendants()) do
                            if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
                                table.insert(tbl, descendant)
                            end
                        end
                    end

                    local tbl2 = {}

                    for k, v29 in pairs(tbl) do
                        if v29:FindFirstChild("TouchInterest") then
                            table.insert(tbl2, v29)
                        end
                    end

                    local lowerTorso = fn3().LowerTorso

                    table.sort(tbl2, function(arg, arg2)
                        local flag3 = (lowerTorso.Position - arg.Position).Magnitude < (lowerTorso.Position - arg2.Position).Magnitude
                        return flag3
                    end)

                    return tbl2
                end

                local function fn5()
                    if flag then
                        return
                    end
                    flag = true

                    task.spawn(function()
                        while _G.AutoChestBP and localPlayer.Character and localPlayer.Character.Parent do
                            local v29 = fn4()

                            if #v29 > 0 then
                                fn3().HumanoidRootPart.CFrame = v29[1].CFrame
                            end

                            task.wait(0.1)
                        end

                        flag = false
                    end)
                end

                localPlayer.CharacterAdded:Connect(function()
                    fn3()
                    task.wait(0.5)

                    if _G.AutoChestBP then
                        fn5()
                    end
                end)

                fn5()
            end
        end,
    })

    ChestBP = v29

    local v30 = v27:Toggle({
        Name = "Stop Farm for FOD & Chalice",
        Desc = "",
        Default = true,
        Callback = function(stopWhenChalice)
            _G.StopWhenChalice = stopWhenChalice
        end,
    })

    StopI = v30
    local v31 = v11:Section({Name = "Berry", Side = "Right"})

    local v32 = v31:Toggle({
        Name = "Auto Farm Berry",
        Desc = "",
        Default = false,
        Callback = function(autoBerry)
            _G.AutoBerry = autoBerry
        end,
    })

    Berry = v32

    local v33 = v31:Toggle({
        Name = "Auto Farm Berry + Hop",
        Desc = "",
        Default = false,
        Callback = function(autoBerryH)
            _G.AutoBerryH = autoBerryH
        end,
    })

    BerryH = v33
    local v34 = v11:Section({Name = "Farm Mob", Side = "Left"})

    if World1 then
        v34:Dropdown({
            Name = "Select Mob",
            Default = Bandit,
            Items = {
                "Bandit",
                "Monkey",
                "Gorilla",
                "Pirate",
                "Brute",
                "Desert Bandit",
                "Desert Officer",
                "Snow Bandit",
                "Snowman",
                "Chief Petty Officer",
                "Sky Bandit",
                "Dark Master",
                "Toga Warrior",
                "Gladiator",
                "Military Soldier",
                "Military Spy",
                "Fishman Warrior",
                "Fishman Commando",
                "God's Guard",
                "Shanda",
                "Royal Squad",
                "Royal Soldier",
                "Galley Pirate",
                "Galley Captain",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    if World2 then
        v34:Dropdown({
            Name = "Select Mob",
            Default = Raider,
            Items = {
                "Raider",
                "Mercenary",
                "Swan Pirate",
                "Factory Staff",
                "Marine Lieutenant",
                "Marine Captain",
                "Zombie",
                "Vampire",
                "Snow Trooper",
                "Winter Warrior",
                "Lab Subordinate",
                "Horned Warrior",
                "Magma Ninja",
                "Lava Pirate",
                "Ship Deckhand",
                "Ship Engineer",
                "Ship Steward",
                "Ship Officer",
                "Arctic Warrior",
                "Snow Lurker",
                "Sea Soldier",
                "Water Fighter",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    if World3 then
        v34:Dropdown({
            Name = "Select Mob",
            Items = {
                "Pirate Millionaire",
                "Dragon Crew Warrior",
                "Dragon Crew Archer",
                "Female Islander",
                "Giant Islander",
                "Marine Commodore",
                "Marine Rear Admiral",
                "Fishman Raider",
                "Fishman Captain",
                "Forest Pirate",
                "Mythological Pirate",
                "Jungle Pirate",
                "Musketeer Pirate",
                "Reborn Skeleton",
                "Living Zombie",
                "Demonic Soul",
                "Posessed Mummy",
                "Peanut Scout",
                "Peanut President",
                "Ice Cream Chef",
                "Ice Cream Commander",
                "Cookie Crafter",
                "Cake Guard",
                "Baking Staff",
                "Head Baker",
                "Cocoa Warrior",
                "Chocolate Bar Battler",
                "Sweet Thief",
                "Candy Rebel",
                "Candy Pirate",
                "Snow Demon",
                "Isle Outlaw",
                "Island Boy",
                "Sun-kissed Warrior",
                "Isle Champion",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    v34:Toggle({
        Name = "Auto Farm Mob",
        Default = false,
        Callback = function(autoKillMob)
            _G.AutoKillMob = autoKillMob
        end,
    })

    local v35 = v11:Section({Name = "Farm Island", Side = "Right"})

    v35:Dropdown({
        Name = "Select Island",
        Items = (function()
            local tbl = {}
            local v36 = pairs
            local island = Core.Island
            local tbl2 = island or {}

            for k in v36(tbl2) do
                table.insert(tbl, k)
            end

            table.sort(tbl)
            return tbl
        end)(),
        Callback = function(selectIsland)
            _G.SelectIsland = selectIsland
        end,
    })

    rfSubmarineWorkerSpeak = Core.Island

    v35:Toggle({
        Name = "Auto Farm Island",
        Default = false,
        Callback = function(autoFarmIsland)
            _G.AutoFarmIsland = autoFarmIsland
        end,
    })

    local v36 = v11:Section({Name = "Elite Hunter", Side = "Left"})
    local eliteHunter = fn(v36, "Elite Hunter", "Status: ❌ | Killed: 0")

    spawn(function()
        while wait(1) do
            local diablo = game:GetService("ReplicatedStorage"):FindFirstChild("Diablo")
            local str7 = (diablo or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"

            local ok, result = pcall(function()
                return replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            end)

            local v37 = tostring
            local n = ok and result or 0
            local v38 = v37(n)
            eliteHunter:SetDesc("Status: " .. str7 .. " | Killed: " .. v38)
        end
    end)

    local v37 = v36:Toggle({
        Name = "Auto Farm Elite Hunter",
        Desc = "",
        Default = false,
        Callback = function(farmEliteHunt)
            _G.FarmEliteHunt = farmEliteHunt
        end,
    })

    EliteQ = v37

    local v38 = v36:Toggle({
        Name = "Auto Farm Elite Hunter + Hop",
        Desc = "",
        Default = false,
        Callback = function(farmEliteH)
            _G.FarmEliteH = farmEliteH
        end,
    })

    EliteH = v38
    local v39 = v11:Section({Name = "Rip Indra", Side = "Right"})

    v39:Toggle({
        Name = "Auto Farm Rip Indra",
        Desc = "",
        Default = false,
        Callback = function(autoRipIngay)
            _G.AutoRipIngay = autoRipIngay
        end,
    })

    v39:Toggle({
        Name = "Auto Unlocked Haki",
        Desc = "",
        Default = false,
        Callback = function(autoUnHaki)
            _G.AutoUnHaki = autoUnHaki
        end,
    })

    local v40 = v11:Section({Name = "Cake Prince", Side = "Right"})
    local cakePrinces = fn(v40, "Cake Princes", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v41 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

                if v41 then
                    local setDesc = cakePrinces.SetDesc
                    local n = 500 - tonumber(v41)
                    local killed = n or 0
                    setDesc(cakePrinces, "Killed : " .. killed)
                end
            end)
        end
    end)

    local v41 = v40:Toggle({
        Name = "Auto Farm Cake Prince",
        Desc = "",
        Default = false,
        Callback = function(autoCakePrince)
            _G.Auto_Cake_Prince = autoCakePrince
        end,
    })

    Cake = v41

    local v42 = v40:Toggle({
        Name = "Accept Quests",
        Desc = "",
        Default = false,
        Callback = function(acceptQuestC)
            _G.AcceptQuestC = acceptQuestC
        end,
    })

    CakeQ = v42

    local v43 = v40:Toggle({
        Name = "Auto Summon Cake Prince",
        Desc = "",
        Default = false,
        Callback = function(autoSpawnCP)
            _G.AutoSpawnCP = autoSpawnCP
        end,
    })

    CakeSM = v43

    v40:Toggle({
        Name = "Auto Farm Dough King",
        Default = false,
        Callback = function(autoAttackDoughKing)
            _G.AutoAttackDoughKing = autoAttackDoughKing
        end,
    })

    v40:Toggle({
        Name = "Auto Farm Dough King Fully",
        Default = false,
        Callback = function(autoDoughKing)
            _G.AutoDoughKing = autoDoughKing
        end,
    })

    v40:Toggle({
        Name = "Auto Farm Dough King + Hop",
        Default = false,
        Callback = function(autoHopDough)
            _G.AutoHop_Dough = autoHopDough
        end,
    })

    local v44 = v11:Section({Name = "Bone", Side = "Left"})
    local bones = fn(v44, "Bones", "")

    spawn(function()
        while wait(1) do
            pcall(function()
                local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                bones:SetDesc("Bones : " .. tostring(response))
            end)
        end
    end)

    v44:Toggle({
        Name = "Auto Farm Bone",
        Desc = "",
        Default = false,
        Callback = function(autoFarmBone)
            _G.AutoFarm_Bone = autoFarmBone
        end,
    })

    local v45 = v44:Toggle({
        Name = "Accept Quests",
        Desc = "",
        Default = false,
        Callback = function(acceptQuestB)
            _G.AcceptQuestB = acceptQuestB
        end,
    })

    BoneQ = v45

    local v46 = v44:Toggle({
        Name = "Auto Random Bones",
        Desc = "",
        Default = false,
        Callback = function(autoRandomBone)
            _G.Auto_Random_Bone = autoRandomBone
        end,
    })

    RanBone = v46

    v44:Toggle({
        Name = "Auto Soul Reaper",
        Desc = "",
        Default = false,
        Callback = function(autoHytHallow)
            _G.AutoHytHallow = autoHytHallow
        end,
    })

    local v47 = v44:Toggle({
        Name = "Auto Try Luck Gravestone",
        Desc = "",
        Default = false,
        Callback = function(tryLucky)
            _G.TryLucky = tryLucky
        end,
    })

    Lucky = v47

    local v48 = v44:Toggle({
        Name = "Auto Pray Gravestone",
        Desc = "",
        Default = false,
        Callback = function(praying)
            _G.Praying = praying
        end,
    })

    Pray = v48
    local v49 = v11:Section({Name = "Tyrant of the Skies", Side = "Right"})
    local bossSpawn = fn(v49, "Boss Spawn", "")

    spawn(function()
        pcall(function()
            while wait(1) do
                if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                    bossSpawn:SetDesc("✅")
                else
                    bossSpawn:SetDesc("❌")
                end
            end
        end)
    end)

    local checkStatusEyes = fn(v49, "Check Status Eyes", "")

    task.spawn(function()
        local flag = false

        while task.wait(1) do
            local ok, result, result2 = pcall(Check_Eye)

            if ok then
                checkStatusEyes:SetDesc("Eyes: " .. result .. "/4")

                if result2 and not flag then
                    flag = true
                elseif not result2 then
                    flag = false
                end
            end
        end
    end)

    local v50 = v49:Toggle({
        Name = "Auto Farm Tyrant of the Skies",
        Desc = "",
        Default = false,
        Callback = function(farmTyrant)
            _G.FarmTyrant = farmTyrant
        end,
    })

    FarmTyrant = v50

    local v51 = v49:Toggle({
        Name = "Auto Summon Tyrant of the Skies",
        Desc = "",
        Default = false,
        Callback = function(farmPhaBinh)
            _G.FarmPhaBinh = farmPhaBinh
        end,
    })

    FarmPhaBinh = v51
    local v52 = v11:Section({Name = "Material", Side = "Left"})

    local v53 = v52:Dropdown({
        Name = "Select Material",
        Desc = "",
        Items = MaterialList,
        Callback = function(selectMaterial)
            getgenv().SelectMaterial = selectMaterial
        end,
    })

    Test = v53

    local v54 = v52:Toggle({
        Name = "Auto Farm Material",
        Desc = "",
        Default = false,
        Callback = function(autoMaterial)
            getgenv().AutoMaterial = autoMaterial
        end,
    })

    Toggle = v54
    local v55 = v11:Section({Name = "Boss", Side = "Left"})

    local v56 = v55:Dropdown({
        Name = "Select Boss",
        Desc = "",
        Items = BossList,
        Callback = function(findBoss)
            _G.FindBoss = findBoss
        end,
    })

    BossDropdown = v56

    local v57 = v55:Toggle({
        Name = "Auto Farm Boss",
        Desc = "",
        Default = false,
        Callback = function(farmBoss)
            _G.FarmBoss = farmBoss
        end,
    })

    FarmBoss = v57

    local v58 = v55:Toggle({
        Name = "Accept Quests",
        Desc = "",
        Default = true,
        Callback = function(acceptQuestBoss)
            _G.AcceptQuestBoss = acceptQuestBoss
        end,
    })

    BossQ = v58

    local v59 = v55:Toggle({
        Name = "Auto Farm All Boss",
        Default = false,
        Callback = function(autoFarmAllBoss)
            _G.AutoFarmAllBoss = autoFarmAllBoss
        end,
    })

    FarmAllBoss = v59
    local v60 = v11:Section({Name = "Mastery", Side = "Right"})

    v60:Dropdown({
        Name = "Choose Island",
        Desc = "",
        Items = {"Cake", "Bone"},
        Default = Bone,
        Callback = function(arg)
            SelectIsland = arg
        end,
    })

    v60:Slider({
        Name = "NPC Health % Switch to Weapon",
        Desc = "Switches to mastery weapon moves when NPC HP drops below this percent",
        Min = 10,
        Max = 95,
        Default = 70,
        Callback = function(masteryHealthPct)
            _G.MasteryHealthPct = masteryHealthPct
        end,
    })

    v60:Dropdown({
        Name = "Select Skills",
        Desc = "Select which skills to spam (locked skills are auto-skipped)",
        Items = {"Z", "X", "C", "V", "F", "Y"},
        Default = {"Z", "X", "C", "V", "F"},
        Multi = true,
        Callback = function(selectedMasterySkills)
            _G.SelectedMasterySkills = selectedMasterySkills
        end,
    })

    v60:Toggle({
        Name = "Auto Mastery Fruits",
        Desc = "",
        Default = false,
        Callback = function(farmMasteryDev)
            _G.FarmMastery_Dev = farmMasteryDev
        end,
    })

    v60:Toggle({
        Name = "Auto Mastery Gun",
        Desc = "",
        Default = false,
        Callback = function(farmMasteryG)
            _G.FarmMastery_G = farmMasteryG
        end,
    })

    v60:Toggle({
        Name = "Auto Mastery All Sword",
        Desc = "",
        Default = false,
        Callback = function(farmMasteryS)
            _G.FarmMastery_S = farmMasteryS
        end,
    })

    local v61 = v12:Section({Name = "Combat", Side = "Left"})

    local v62 = v61:Toggle({
        Name = "Fast Attack",
        Desc = "",
        Default = true,
        Callback = function(seriality)
            _G.Seriality = seriality
        end,
    })

    Initialize = v62

    local v63 = v61:Toggle({
        Name = "Bring Mobs",
        Desc = "",
        Default = true,
        Callback = function(arg)
            _B = arg
        end,
    })

    Bringmob = v63

    v61 = v12:Section({Name = "Server Hop", Side = "Right"})

    v61:Toggle({
        Name = "Auto Hop Server with time",
        Default = false,
        Callback = function(autoHopServer)
            _G.AutoHopServer = autoHopServer

            if not autoHopServer then
                _G.HopTimer = nil
            end
        end,
    })

    v61:Slider({
        Name = "Hop Delay (Minutes)",
        Min = 5,
        Max = 120,
        Default = 30,
        Decimals = 0,
        Callback = function(arg)
            _G.HopDelay = arg * 60
        end,
    })

    v61 = v12:Section({Name = "Auto Abilities", Side = "Left"})

    v61:Toggle({
        Name = "Auto Set Spawn Point",
        Default = false,
        Callback = function(set)
            getgenv().Set = set

            if set then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
                end)
            end
        end,
    })

    local v64 = v61:Toggle({
        Name = "Auto Turn on Buso",
        Desc = "",
        Default = true,
        Callback = function(arg)
            Boud = arg
        end,
    })

    BusuAura = v64

    v61:Toggle({
        Name = "Auto Haki Observation",
        Default = false,
        Callback = function(observation)
            getgenv().Observation = observation
        end,
    })

    local v65 = v61:Toggle({
        Name = "Auto Turn on Race V3",
        Desc = "",
        Default = false,
        Flag = "AutoTurnonRaceV3",
        Callback = function(raceClickAutov3)
            _G.RaceClickAutov3 = raceClickAutov3
        end,
    })

    RaceV3Aura = v65

    local v66 = v61:Toggle({
        Name = "Auto Turn on Race V4",
        Desc = "",
        Default = false,
        Callback = function(raceClickAutov4)
            _G.RaceClickAutov4 = raceClickAutov4
        end,
    })

    RaceV4Aura = v66

    local v67 = v61:Toggle({
        Name = "Auto Turn on Spin  xyz",
        Desc = "",
        Default = false,
        Callback = function(arg)
            RandomCFrame = arg
        end,
    })

    RandomAround = v67

    v61 = v12:Section({Name = "Safety And Visuals", Side = "Right"})

    local v68 = v61:Toggle({
        Name = "Safe Mode",
        Desc = "",
        Default = false,
        Callback = function(safemode)
            _G.Safemode = safemode
        end,
    })

    SafeModes = v68

    local v69 = v61:Toggle({
        Name = "Remove Hit VFX",
        Desc = "Removes slash and sword visual effects for better visibility",
        Default = false,
        Callback = function(destroyHit)
            _G.DestroyHit = destroyHit
        end,
    })

    DisableHitVFX = v69
    rfSubmarineWorkerSpeak = {"SlashHit", "CurvedRing", "SwordSlash", "SlashTail"}

    local v70 = v61:Toggle({
        Name = "Remove Death & Respawned VFX",
        Desc = "",
        Default = false,
        Callback = function(arg)
            RDeath = arg
        end,
    })

    RmvVFX = v70

    local v71 = v61:Toggle({
        Name = "Disable Notify",
        Desc = "",
        Default = false,
        Callback = function(arg)
            RemoveDamage = arg
        end,
    })

    DisblesNotify = v71

    v61 = v12:Section({Name = "Utility", Side = "Right"})

    v61:Toggle({
        Name = "Anti AFK",
        Default = true,
        Callback = function(arg)
            if arg then
                local VirtualUser = game:GetService("VirtualUser")

                repeat
                    wait()
                until game:IsLoaded()

                game:GetService("Players").LocalPlayer.Idled:Connect(function()
                    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    wait(1)
                    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                end)
            end
        end,
    })

    v61:Toggle({
        Name = "Auto Anti - Admin Join Server",
        Desc = "",
        Default = true,
        Callback = function(hopServerAdmin)
            getgenv().HopServerAdmin = hopServerAdmin
        end,
    })

    v61:Toggle({
        Name = "No Clip",
        Default = false,
        Callback = function(noClip)
            getgenv().NoClip = noClip
        end,
    })

    local v72 = v13:Section({Name = "Setup", Side = "Left"})

    v72:Dropdown({
        Name = "Select Fishing Rod",
        Desc = "",
        Items = {
            "Fishing Rod",
            "Gold Rod",
            "Shark Rod",
            "Shell Rod",
            "Treasure Rod",
        },
        Default = "Fishing Rod",
        Callback = function(selectedRod)
            _G.SelectedRod = selectedRod
        end,
    })

    local v73 = v72:Dropdown({
        Name = "Select Bait",
        Desc = "",
        Items = {
            "Basic Bait",
            "Kelp Bait",
            "Good Bait",
            "Abyssal Bait",
            "Frozen Bait",
            "Epic Bait",
            "Carnivore Bait",
        },
        Default = "Basic Bait",
        Callback = function(selectedBait)
            _G.SelectedBait = selectedBait

            if _G.AutoBuyBait then
                pcall(function()
                    Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                end)
            end
        end,
    })

    BaitDropdown = v73

    local v74 = v72:Toggle({
        Name = "Auto Buy Bait",
        Desc = "",
        Default = false,
        Callback = function(autoBuyBait)
            _G.AutoBuyBait = autoBuyBait

            if autoBuyBait then
                pcall(function()
                    Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                end)
            end
        end,
    })

    BuyBaitToggle = v74

    v72 = v13:Section({Name = "Auto Fishing", Side = "Right"})

    local v75 = v72:Toggle({
        Name = "Auto Fishing",
        Desc = "",
        Default = false,
        Callback = function(autoFishing)
            _G.AutoFishing = autoFishing
        end,
    })

    FishingToggle = v75

    local v76 = v72:Toggle({
        Name = "Auto Sell Fish",
        Desc = "",
        Default = false,
        Callback = function(autoSellFish)
            _G.AutoSellFish = autoSellFish

            if autoSellFish then
                pcall(function()
                    Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
                end)
            end
        end,
    })

    SellFishToggle = v76

    v72 = v13:Section({Name = "Quests And Skills", Side = "Right"})

    local v77 = v72:Toggle({
        Name = "Auto Quest Fishing",
        Desc = "",
        Default = false,
        Callback = function(autoFishingQuest)
            _G.AutoFishingQuest = autoFishingQuest
        end,
    })

    FishingQ = v77

    local v78 = v72:Toggle({
        Name = "Auto Complete Quest",
        Desc = "",
        Default = false,
        Callback = function(autoQuestComplete)
            _G.AutoQuestComplete = autoQuestComplete

            if autoQuestComplete then
                pcall(function()
                    Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
                end)
            end
        end,
    })

    QuestToggle = v78

    local v79 = v72:Toggle({
        Name = "Auto Spam Skill Z",
        Desc = "",
        Default = false,
        Callback = function(autoSkillZ)
            _G.AutoSkillZ = autoSkillZ
        end,
    })

    SpamSkillZ = v79

    local v80 = v17:Toggle({
        Name = "Auto Quest Sea 2",
        Desc = "",
        Default = false,
        Callback = function(travelDres)
            _G.TravelDres = travelDres
        end,
    })

    TravelDress = v80

    local v81 = v17:Toggle({
        Name = "Auto Quest Sea 3",
        Desc = "",
        Default = false,
        Callback = function(autoZou)
            _G.AutoZou = autoZou
        end,
    })

    Zou = v81
    local v82 = v14:Section({Name = "Tushita + Yama", Side = "Right"})

    local v83 = v82:Toggle({
        Name = "Auto Tushita Sword",
        Desc = "",
        Default = false,
        Callback = function(autoTushita)
            _G.Auto_Tushita = autoTushita
        end,
    })

    Q = v83

    local v84 = v82:Toggle({
        Name = "Auto Yama Sword",
        Desc = "",
        Default = false,
        Callback = function(autoYama)
            _G.Auto_Yama = autoYama
        end,
    })

    Q = v84
    local v85 = v14:Section({Name = "Skull Guitar", Side = "Left"})
    local skullGuitarQuests = fn(v85, "Skull Guitar Quests", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                if Quest1 == true then
                    skullGuitarQuests:SetDesc("Quest Number : Quest1")
                elseif Quest2 == true then
                    skullGuitarQuests:SetDesc("Quest Number : Quest2")
                elseif Quest3 == true then
                    skullGuitarQuests:SetDesc("Quest Number : Quest3")
                elseif Quest4 == true then
                    skullGuitarQuests:SetDesc("Quest Number : Quest4")
                elseif GetWP("Skull Guitar") then
                    skullGuitarQuests:SetDesc("Quest Number : Collect!!")
                else
                    skullGuitarQuests:SetDesc("Quest Number : No Quest!!")
                end
            end)
        end
    end)

    v85:Toggle({
        Name = "Auto Skull Guitar",
        Desc = "",
        Default = false,
        Callback = function(autoSoulGuitar)
            _G.Auto_Soul_Guitar = autoSoulGuitar
        end,
    })

    v85:Toggle({
        Name = "Auto Farm Material Skull Guitar",
        Desc = "",
        Default = false,
        Callback = function(autoMatSoul)
            _G.AutoMatSoul = autoMatSoul
        end,
    })

    local v86 = v14:Section({Name = "Cursed Dual Katana", Side = "Right"})
    local v87 = fn(v86, "Number Cursed Dual Katana quests", "Quest Numbers :")

    spawn(function()
        while wait(0.2) do
            if QuestYama_1 == true then
                v87:SetDesc("Quest Numbers : yama quest 1")
            elseif QuestYama_2 == true then
                v87:SetDesc("Quest Numbers : yama quest 2")
            elseif QuestYama_3 == true then
                v87:SetDesc("Quest Numbers : yama quest 3")
            elseif QuestTushita_1 == true then
                v87:SetDesc("Quest Numbers : tushita quest 1")
            elseif QuestTushita_2 == true then
                v87:SetDesc("Quest Numbers : tushita quest 2")
            elseif GetWP("Cursed Dual Katana") then
                v87:SetDesc("Quest Numbers : CDK done!!")
            end
        end
    end)

    local v88 = v86:Toggle({
        Name = "Auto Get CDK Last Quest",
        Desc = "",
        Default = false,
        Callback = function(cdk)
            _G.CDK = cdk
        end,
    })

    Q = v88

    local v89 = v86:Toggle({
        Name = "Auto Yama CDK",
        Desc = "",
        Default = false,
        Callback = function(cdkYm)
            _G.CDK_YM = cdkYm
        end,
    })

    Q = v89

    local v90 = v86:Toggle({
        Name = "Auto Tushita CDK",
        Desc = "",
        Default = false,
        Callback = function(cdkTs)
            _G.CDK_TS = cdkTs
        end,
    })

    Q = v90
    local v91 = v14:Section({Name = "True Triple Katana", Side = "Left"})

    v91:Button({
        Name = "Buy Legendary Sword",
        Desc = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
        end,
    })

    v91:Button({
        Name = "Buy True Triple Katana Sword",
        Desc = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
        end,
    })

    local v92 = v91:Toggle({
        Name = "Tween to Legendary Sword Dealer",
        Desc = "",
        Default = false,
        Callback = function(tpLgS)
            _G.Tp_LgS = tpLgS
        end,
    })

    Q = v92
    local v93 = v14:Section({Name = "Rengoku", Side = "Right"})

    local v94 = v93:Toggle({
        Name = "Auto Rengoku Sword",
        Desc = "",
        Default = false,
        Callback = function(iceBossRen)
            _G.IceBossRen = iceBossRen
        end,
    })

    Q = v94

    local v95 = v93:Toggle({
        Name = "Auto Key Rengoku",
        Desc = "",
        Default = false,
        Callback = function(keysRen)
            _G.KeysRen = keysRen
        end,
    })

    Q = v95
    local v96 = v14:Section({Name = "Sword", Side = "Right"})

    local v97 = v96:Toggle({
        Name = "Auto Pole V1",
        Desc = "",
        Default = false,
        Callback = function(autoPole)
            _G.AutoPole = autoPole
        end,
    })

    Q = v97

    local v98 = v96:Toggle({
        Name = "Auto Pole V2",
        Desc = "",
        Default = false,
        Callback = function(autoPoleV2)
            _G.AutoPoleV2 = autoPoleV2
        end,
    })

    Q = v98

    v96:Toggle({
        Name = "Auto Saw Sword",
        Desc = "",
        Default = false,
        Callback = function(autoSaw)
            _G.AutoSaw = autoSaw
        end,
    })

    local v99 = v96:Toggle({
        Name = "Auto Saber Sword",
        Desc = "",
        Default = false,
        Callback = function(autoSaber)
            _G.AutoSaber = autoSaber
        end,
    })

    Q = v99

    local v100 = v96:Toggle({
        Name = "Auto Warden Sword",
        Desc = "",
        Default = false,
        Callback = function(wardenBoss)
            _G.WardenBoss = wardenBoss
        end,
    })

    Q = v100

    local v101 = v96:Toggle({
        Name = "Auto Long Sword",
        Desc = "",
        Default = false,
        Callback = function(longsWord)
            _G.LongsWord = longsWord
        end,
    })

    Q = v101

    local v102 = v96:Toggle({
        Name = "Auto Canvendish Sword",
        Desc = "",
        Default = false,
        Callback = function(autoCavender)
            _G.Auto_Cavender = autoCavender
        end,
    })

    Q = v102

    local v103 = v96:Toggle({
        Name = "Auto Twin Hooks",
        Desc = "",
        Default = false,
        Callback = function(twinHook)
            _G.TwinHook = twinHook
        end,
    })

    Q = v103

    local v104 = v96:Toggle({
        Name = "Auto Bigmom",
        Desc = "",
        Default = false,
        Callback = function(autoBigmom)
            _G.AutoBigmom = autoBigmom
        end,
    })

    Q = v104

    local v105 = v96:Toggle({
        Name = "Auto Midnight Blade",
        Desc = "",
        Default = false,
        Callback = function(autoEcBoss)
            _G.AutoEcBoss = autoEcBoss
        end,
    })

    Q = v105

    local v106 = v96:Toggle({
        Name = "Auto Black Spikey",
        Desc = "",
        Default = false,
        Callback = function(blackSpikey)
            _G.BlackSpikey = blackSpikey
        end,
    })

    Q = v106

    local v107 = v96:Toggle({
        Name = "Auto Dragon Trident",
        Desc = "",
        Default = false,
        Callback = function(autoTridentW2)
            _G.AutoTridentW2 = autoTridentW2
        end,
    })

    Q = v107

    local v108 = v96:Toggle({
        Name = "Auto Bisento V2",
        Desc = "",
        Default = false,
        Callback = function(greybeard)
            _G.Greybeard = greybeard
        end,
    })

    Q = v108

    local v109 = v96:Toggle({
        Name = "Auto Dark Blade V3",
        Desc = "",
        Default = false,
        Callback = function(darkBladev3)
            _G.DarkBladev3 = darkBladev3
        end,
    })

    Q = v109
    local v110 = v14:Section({Name = "Accessories", Side = "Left"})

    local v111 = v110:Toggle({
        Name = "Auto Usoap's Hat",
        Desc = "",
        Default = false,
        Callback = function(autoGetUsoap)
            _G.AutoGetUsoap = autoGetUsoap
        end,
    })

    Q = v111

    local v112 = v110:Toggle({
        Name = "Auto Marine Coat",
        Desc = "",
        Default = false,
        Callback = function(marinesCoat)
            _G.MarinesCoat = marinesCoat
        end,
    })

    Q = v112

    local v113 = v110:Toggle({
        Name = "Auto Swan Coat",
        Desc = "",
        Default = false,
        Callback = function(swanCoat)
            _G.SwanCoat = swanCoat
        end,
    })

    Q = v113

    local v114 = v110:Toggle({
        Name = "Auto Swan Glasses",
        Desc = "",
        Default = false,
        Callback = function(autoSwanGG)
            _G.Auto_SwanGG = autoSwanGG
        end,
    })

    Q = v114

    local v115 = v110:Toggle({
        Name = "Auto Lei Accessory",
        Desc = "",
        Default = false,
        Callback = function(autoKilo)
            _G.AutoKilo = autoKilo
        end,
    })

    Q = v115

    local v116 = v14:Section({Name = "Gun", Side = "Left"}):Toggle({
        Name = "Auto Serpent Bow",
        Desc = "",
        Default = false,
        Callback = function(autoSerpentBow)
            _G.AutoSerpentBow = autoSerpentBow
        end,
    })

    Q = v116
    local v117 = v14:Section({Name = "Other", Side = "Left"})

    local v118 = v117:Toggle({
        Name = "Auto Cybrog",
        Desc = "",
        Default = false,
        Callback = function(autoColShad)
            _G.AutoColShad = autoColShad
        end,
    })

    Q = v118

    local v119 = v117:Toggle({
        Name = "Auto Darkbeard",
        Desc = "",
        Default = false,
        Callback = function(autoDefDarkCoat)
            _G.Auto_Def_DarkCoat = autoDefDarkCoat
        end,
    })

    Q = v119

    local v120 = v117:Toggle({
        Name = "Auto Unlocked DonSwan",
        Desc = "",
        Default = false,
        Callback = function(autoDonAcces)
            _G.Auto_DonAcces = autoDonAcces
        end,
    })

    Q = v120

    local v121 = v117:Toggle({
        Name = "Auto Done Bartilo Quest",
        Desc = "",
        Default = false,
        Callback = function(bartiloQuest)
            _G.Bartilo_Quest = bartiloQuest
        end,
    })

    Bartilo = v121

    local v122 = v117:Toggle({
        Name = "Auto Done Citizen Quest",
        Desc = "",
        Default = false,
        Callback = function(citizenQuest)
            _G.CitizenQuest = citizenQuest
        end,
    })

    CitizenQ = v122

    local v123 = v117:Toggle({
        Name = "Auto Training Dummy",
        Desc = "",
        Default = false,
        Callback = function(dummyMan)
            _G.DummyMan = dummyMan
        end,
    })

    Q = v123
    local v124 = v14:Section({Name = "Haki Color", Side = "Right"})

    v124:Button({
        Name = "Buy Buso Colors",
        Desc = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
        end,
    })

    local v125 = v124:Toggle({
        Name = "Auto Rainbow Haki",
        Desc = "",
        Default = false,
        Callback = function(autoRainbowHaki)
            _G.Auto_Rainbow_Haki = autoRainbowHaki
        end,
    })

    Q = v125

    local v126 = v124:Toggle({
        Name = "Accept Rainbow Haki Quest",
        Desc = "",
        Default = false,
        Callback = function(getQFast)
            _G.GetQFast = getQFast
        end,
    })

    Q = v126

    local v127 = v124:Toggle({
        Name = "Auto Teleport Barista Cousin",
        Desc = "",
        Default = false,
        Callback = function(tpMasterA)
            _G.Tp_MasterA = tpMasterA
        end,
    })

    Q = v127
    local v128 = v14:Section({Name = "Observation", Side = "Left"})

    local v129 = v128:Toggle({
        Name = "Auto Farm Observation",
        Desc = "",
        Default = false,
        Callback = function(obsFarm)
            _G.obsFarm = obsFarm
        end,
    })

    Q = v129

    local v130 = v128:Toggle({
        Name = "Auto Observation V2",
        Desc = "",
        Default = false,
        Callback = function(autoKenVTWO)
            _G.AutoKenVTWO = autoKenVTWO
        end,
    })

    Q = v130
    local v131 = v14:Section({Name = "Fighting Style", Side = "Left"})

    local v132 = v131:Toggle({
        Name = "Auto Superhuman",
        Desc = "",
        Default = false,
        Callback = function(autoSuperHuman)
            _G.Auto_SuperHuman = autoSuperHuman
        end,
    })

    SuperHuman = v132

    local v133 = v131:Toggle({
        Name = "Auto DeathStep",
        Desc = "",
        Default = false,
        Callback = function(autoDeathStep)
            _G.AutoDeathStep = autoDeathStep
        end,
    })

    DeathStep = v133

    local v134 = v131:Toggle({
        Name = "Auto Sharkman Karate",
        Desc = "",
        Default = false,
        Callback = function(autoSharkManKarate)
            _G.Auto_SharkMan_Karate = autoSharkManKarate
        end,
    })

    SharkManV2 = v134

    local v135 = v131:Toggle({
        Name = "Auto ElectricClaw",
        Desc = "",
        Default = false,
        Callback = function(autoElectricClaw)
            _G.Auto_Electric_Claw = autoElectricClaw
        end,
    })

    ElectricClaw = v135

    local v136 = v131:Toggle({
        Name = "Auto DragonTalon",
        Desc = "",
        Default = false,
        Callback = function(autoDragonTalon)
            _G.AutoDragonTalon = autoDragonTalon
        end,
    })

    DragonTalon = v136

    local v137 = v131:Toggle({
        Name = "Auto Godhuman",
        Desc = "",
        Default = false,
        Callback = function(autoGodHuman)
            _G.Auto_God_Human = autoGodHuman
        end,
    })

    Godhuman = v137

    local v138 = v131:Toggle({
        Name = "Auto SanguineArt",
        Desc = "",
        Default = false,
        Callback = function(snaguine)
            _G.Snaguine = snaguine
        end,
    })

    SanguineArt = v138

    v18:Button({
        Name = "Remove Lighting Effect",
        Callback = function()
            game:GetService("Lighting").BaseAtmosphere:Destroy()
        end,
    })

    v18:Toggle({
        Name = "Ship Speed Modifier",
        Default = false,
        Callback = function(speedBoat)
            getgenv().SpeedBoat = speedBoat
        end,
    })

    game:GetService("RunService").RenderStepped:Connect(function()
        if getgenv().SpeedBoat then
            local localPlayer = game:GetService("Players").LocalPlayer

            if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Sit then
                for k, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                    local vehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

                    if vehicleSeat then
                        vehicleSeat.MaxSpeed = SetSpeedBoat
                    end
                end
            end
        end
    end)

    v18:Slider({
        Name = "Ship Speed",
        Min = 0,
        Max = 1000,
        Decimals = 0,
        Default = 300,
        Callback = function(arg)
            SetSpeedBoat = arg
        end,
    })

    v18:Toggle({
        Name = "Auto Press W",
        Default = false,
        Callback = function(autoPressW)
            getgenv().AutoPressW = autoPressW
        end,
    })

    v18:Toggle({
        Name = "No Clip Ship",
        Default = false,
        Callback = function(noClipShip)
            getgenv().NoClipShip = noClipShip
        end,
    })

    local v139 = v15:Section({Name = "Sea Event", Side = "Right"})

    local v140 = v139:Dropdown({
        Name = "Select Boats",
        Items = ListSeaBoat,
        Callback = function(selectedBoat)
            _G.SelectedBoat = selectedBoat
        end,
    })

    Q = v140

    v139:Button({
        Name = "Buy Boats",
        Desc = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
        end,
    })

    local v141 = v139:Dropdown({
        Name = "Select Sea Level",
        Items = ListSeaZone,
        Callback = function(dangerSc)
            _G.DangerSc = dangerSc
        end,
    })

    Q = v141

    local v142 = v139:Toggle({
        Name = "Auto Sail Boat",
        Desc = "",
        Default = false,
        Callback = function(sailBoats)
            _G.SailBoats = sailBoats
        end,
    })

    Q = v142
    local v143 = v15:Section({Name = "Sea Event Entity", Side = "Right"})

    v143:Toggle({
        Name = "Auto Shark",
        Desc = "",
        Default = false,
        Callback = function(shark)
            _G.Shark = shark
        end,
    })

    v143:Toggle({
        Name = "Auto Piranha",
        Desc = "",
        Default = false,
        Callback = function(piranha)
            _G.Piranha = piranha
        end,
    })

    v143:Toggle({
        Name = "Auto Terror Shark",
        Desc = "",
        Default = false,
        Callback = function(terrorShark)
            _G.TerrorShark = terrorShark
        end,
    })

    v143:Toggle({
        Name = "Auto Fish Crew Member",
        Desc = "",
        Default = false,
        Callback = function(mobCrew)
            _G.MobCrew = mobCrew
        end,
    })

    v143:Toggle({
        Name = "Auto Haunted Crew Member",
        Desc = "",
        Default = false,
        Callback = function(hcm)
            _G.HCM = hcm
        end,
    })

    v143:Toggle({
        Name = "Auto Attack PirateGrandBrigade",
        Desc = "",
        Default = false,
        Callback = function(pgb)
            _G.PGB = pgb
        end,
    })

    v143:Toggle({
        Name = "Auto Attack Fish Boat",
        Desc = "",
        Default = false,
        Callback = function(fishBoat)
            _G.FishBoat = fishBoat
        end,
    })

    v143:Toggle({
        Name = "Auto Attack Sea Beast",
        Desc = "",
        Default = false,
        Callback = function(seaBeast1)
            _G.SeaBeast1 = seaBeast1
        end,
    })

    local v144 = v15:Section({Name = "Sea Event Crafting", Side = "Left"})

    v144:Button({
        Name = "Craft SharkTooth",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkTooth"}))
        end,
    })

    v144:Button({
        Name = "Craft TerrorJaw",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TerrorJaw"}))
        end,
    })

    v144:Button({
        Name = "Craft SharkAnchor",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkAnchor"}))
        end,
    })

    v144:Button({
        Name = "Craft LeviathanCrown",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanCrown"}))
        end,
    })

    v144:Button({
        Name = "Craft LeviathanShield",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanShield"}))
        end,
    })

    v144:Button({
        Name = "Craft LeviathanBoat",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanBoat"}))
        end,
    })

    v144:Button({
        Name = "Craft LegendaryScroll",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LegendaryScroll"}))
        end,
    })

    v144:Button({
        Name = "Craft MythicalScroll",
        Desc = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "MythicalScroll"}))
        end,
    })

    local v145 = v15:Section({Name = "Kitsune Event", Side = "Right"})
    local kitsuneIslandStatus = fn(v145, "Kitsune Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("KitsuneIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
                kitsuneIslandStatus:SetDesc("Kitsune Island : False")
            else
                kitsuneIslandStatus:SetDesc("Kitsune Island : True")
            end
        end
    end)

    v145:Toggle({
        Name = "Auto Find Kitsune Island",
        Desc = "",
        Default = false,
        Callback = function(autofindKitIs)
            _G.AutofindKitIs = autofindKitIs
        end,
    })

    v145:Toggle({
        Name = "Auto Teleport to Shrine Actived",
        Desc = "",
        Default = false,
        Callback = function(tweenShrine)
            _G.tweenShrine = tweenShrine
        end,
    })

    v145:Toggle({
        Name = "Auto Collect Azure Ember",
        Desc = "",
        Default = false,
        Callback = function(collectEmber)
            _G.Collect_Ember = collectEmber
        end,
    })

    v145:Toggle({
        Name = "Auto Trade Azure Ember",
        Desc = "",
        Default = false,
        Callback = function(tradeEmber)
            _G.Trade_Ember = tradeEmber
        end,
    })

    v145:Button({
        Name = "Trade Azure Ember",
        Desc = "",
        Callback = function()
            replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
        end,
    })

    v145:Button({
        Name = "Talk with kitsune statue",
        Desc = "",
        Callback = function()
            replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
        end,
    })

    local v146 = v15:Section({Name = "Frozen Dimension", Side = "Left"})
    local frozenDimensionStatus = fn(v146, "FrozenDimension Status", "")

    spawn(function()
        pcall(function()
            while wait(0.2) do
                if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
                    frozenDimensionStatus:SetDesc("Frozen Dimension : True")
                else
                    frozenDimensionStatus:SetDesc("Frozen Dimension : False")
                end
            end
        end)
    end)

    local spyStatus = fn(v146, "Spy Status", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v147 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

                if v147 then
                    spyStatus:SetDesc("Spy Leviathan : " .. tostring(v147))

                    if tonumber(v147) == 5 then
                        spyStatus:SetDesc("Spy Leviathan : Already Done!!")
                    end
                end
            end)
        end
    end)

    v146:Button({
        Name = "Buy Spy",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
        end,
    })

    v146:Toggle({
        Name = "Auto Teleport Frozen Dimension",
        Desc = "",
        Default = false,
        Callback = function(frozenTP)
            _G.FrozenTP = frozenTP
        end,
    })

    v146:Toggle({
        Name = "Auto Drive To Hydra Island",
        Desc = "",
        Default = false,
        Callback = function(sailBoatHydra)
            _G.SailBoat_Hydra = sailBoatHydra
        end,
    })

    v146:Toggle({
        Name = "Auto Attack Leviathan",
        Desc = "",
        Default = false,
        Callback = function(leviathan1)
            _G.Leviathan1 = leviathan1
        end,
    })

    local v147 = v2:Section({Name = "Dojo", Side = "Left"})

    v147:Button({
        Name = "Teleport To Dragon Dojo",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.9649963378906))
            _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        end,
    })

    local v148 = v147:Toggle({
        Name = "Auto Dojo Trainer",
        Desc = "",
        Default = false,
        Callback = function(dojoo)
            _G.Dojoo = dojoo
        end,
    })

    DojoQ = v148

    local v149 = v147:Toggle({
        Name = "Auto Dragon Hunter",
        Desc = "",
        Default = false,
        Callback = function(farmBlazeEM)
            _G.FarmBlazeEM = farmBlazeEM
        end,
    })

    BlazeEM = v149
end

local v10 = v2:Section({Name = "Droco Trial", Side = "Right"})

local v11 = v10:Toggle({
    Name = "Tween To Upgrade Droco Trial",
    Desc = "",
    Default = false,
    Callback = function(upgDrago)
        _G.UPGDrago = upgDrago
    end,
})

Toggle = v11

local v12 = v10:Toggle({
    Name = "Auto Draco V1",
    Desc = "",
    Default = false,
    Callback = function(dragoV1)
        _G.DragoV1 = dragoV1
    end,
})

Toggle = v12

local v13 = v10:Toggle({
    Name = "Auto Draco V2",
    Desc = "",
    Default = false,
    Callback = function(autoFireFlowers)
        _G.AutoFireFlowers = autoFireFlowers
    end,
})

fireflower = v13

local v14 = v10:Toggle({
    Name = "Auto Draco V3",
    Desc = "",
    Default = false,
    Callback = function(dragoV3)
        _G.DragoV3 = dragoV3
    end,
})

Toggle = v14

local v15 = v10:Toggle({
    Name = "Auto Relic Draco Trial",
    Desc = "",
    Default = false,
    Callback = function(relic123)
        _G.Relic123 = relic123
    end,
})

Toggle = v15

local v16 = v10:Toggle({
    Name = "Auto Train Droco v4",
    Desc = "",
    Default = false,
    Callback = function(trainDrago)
        _G.TrainDrago = trainDrago
    end,
})

Toggle = v16

local v17 = v10:Toggle({
    Name = "Tween to Droco Trials",
    Desc = "",
    Default = false,
    Callback = function(tpDragoPrehis)
        _G.TpDrago_Prehis = tpDragoPrehis
    end,
})

dragoTpVolcano = v17

local v18 = v10:Toggle({
    Name = "Swap Drago Race",
    Desc = "",
    Default = false,
    Callback = function(buyDrago)
        _G.BuyDrago = buyDrago
    end,
})

bdrago = v18

local v19 = v10:Toggle({
    Name = "Upgrade Dragon Talon With Uzoth",
    Desc = "",
    Default = false,
    Callback = function(dtUzoth)
        _G.DT_Uzoth = dtUzoth
    end,
})

UpTalon = v19
local v20 = v2:Section({Name = "Volcano Crafting", Side = "Left"})

v20:Button({
    Name = "Craft Dragonheart",
    Desc = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonheart"}))
    end,
})

v20:Button({
    Name = "Craft Dragonstorm",
    Desc = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonstorm"}))
    end,
})

v20:Button({
    Name = "Craft Dino Hood",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "DinoHood"}))
    end,
})

v20:Button({
    Name = "Craft T-Rex Skull",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TRexSkull"}))
    end,
})

local v21 = v2:Section({Name = "Prehistoric Island", Side = "Left"})
local prehistoricIslandStatus = fn(v21, "Prehistoric Island Status", "")

spawn(function()
    while wait(0.2) do
        if not workspace.Map:FindFirstChild("PrehistoricIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
            prehistoricIslandStatus:SetDesc("Prehistoric Island : False")
        else
            prehistoricIslandStatus:SetDesc("Prehistoric Island : True")
        end
    end
end)

v21:Button({
    Name = "Craft Volcanic Magnet",
    Callback = function()
        game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
    end,
})

v21:Toggle({
    Name = "Craft Volcanic Magnet",
    Default = false,
    Callback = function(autoCraftVolcanic)
        getgenv().AutoCraftVolcanic = autoCraftVolcanic
    end,
})

v21:Toggle({
    Name = "Auto Find Prehistoric Island",
    Desc = "",
    Default = false,
    Callback = function(prehisFind)
        _G.Prehis_Find = prehisFind
        PrehisUser.Find = prehisFind
    end,
})

v21:Toggle({
    Name = "Auto Start Volcano Event",
    Default = false,
    Callback = function(autoStartPrehistoric)
        _G.AutoStartPrehistoric = autoStartPrehistoric
    end,
})

v21:Toggle({
    Name = "Auto Patch Volcano Event",
    Desc = "",
    Default = false,
    Callback = function(prehisSkills)
        _G.Prehis_Skills = prehisSkills
        PrehisUser.Skills = prehisSkills
    end,
})

local v22 = v21:Toggle({
    Name = "Kill Aura",
    Desc = "",
    Default = false,
    Callback = function(killAuraFull)
        _G.KillAuraFull = killAuraFull
    end,
})

Kaura = v22

local v23 = v21:Toggle({
    Name = "Auto Collect Dino Bones",
    Desc = "",
    Default = false,
    Callback = function(prehisDb)
        _G.Prehis_DB = prehisDb
    end,
})

Vocan = v23

local v24 = v21:Toggle({
    Name = "Auto Collect Dragon Eggs",
    Desc = "",
    Default = false,
    Callback = function(prehisDe)
        _G.Prehis_DE = prehisDe
        PrehisUser.DE = prehisDe
    end,
})

Vocan = v24

local v25 = v21:Toggle({
    Name = "Auto Reset When Complete Volcano",
    Desc = "",
    Default = false,
    Callback = function(resetPH)
        _G.ResetPH = resetPH
    end,
})

Toggle = v25
local v26 = v3:Section({Name = "Mirage Island", Side = "Left"})
local fullMoonStatus = fn(v26, "FullMoon Status", "")
local mirageIslandStatus = fn(v26, "Mirage Island Status", "")

spawn(function()
    while wait(0.2) do
        if not workspace.Map:FindFirstChild("MysticIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
            mirageIslandStatus:SetDesc("Mirage Island : False")
        else
            mirageIslandStatus:SetDesc("Mirage Island : True")
        end
    end
end)

spawn(function()
    while wait(0.2) do
        pcall(function()
            local v27 = Getmoon()

            if v27 == "http://www.roblox.com/asset/?id=9709135895" then
                fullMoonStatus:SetDesc("Moon : 0 / 8")
            elseif v27 == "http://www.roblox.com/asset/?id=9709139597" then
                fullMoonStatus:SetDesc("Moon : 1 / 8")
            elseif v27 == "http://www.roblox.com/asset/?id=9709143733" then
                fullMoonStatus:SetDesc("Moon : 2 / 8")
            elseif v27 == "http://www.roblox.com/asset/?id=9709149052" then
                fullMoonStatus:SetDesc("Moon : 3 / 8 [ Next Night ]")
            elseif v27 == "http://www.roblox.com/asset/?id=9709149431" then
                fullMoonStatus:SetDesc("Moon : 4 / 8 [ Full Moon ]")
            elseif v27 == "http://www.roblox.com/asset/?id=9709149680" then
                fullMoonStatus:SetDesc("Moon : 5 / 8 [ Last Night ]")
            elseif v27 == "http://www.roblox.com/asset/?id=9709150086" then
                fullMoonStatus:SetDesc("Moon : 6 / 8")
            elseif v27 == "http://www.roblox.com/asset/?id=9709150401" then
                fullMoonStatus:SetDesc("Moon : 7 / 8")
            end
        end)
    end
end)

v26:Toggle({
    Name = "Auto Find Mirage Island",
    Desc = "",
    Default = false,
    Callback = function(findMirage)
        _G.FindMirage = findMirage
    end,
})

v26:Toggle({
    Name = "Esp Mirage Island",
    Desc = "",
    Value = false,
    Callback = function(arg)
        MirageIslandESP = arg

        if MirageIslandESP then
            task.spawn(function()
                while MirageIslandESP do
                    if UpdateIslandMirageESP then
                        UpdateIslandMirageESP()
                    end

                    task.wait(1)
                end
            end)
        elseif UpdateIslandMirageESP then
            UpdateIslandMirageESP()
        end
    end,
})

v26:Toggle({
    Name = "Auto Tween To Mirage Island",
    Desc = "",
    Default = false,
    Callback = function(autoMysticIsland)
        _G.AutoMysticIsland = autoMysticIsland
    end,
})

v26:Toggle({
    Name = "Auto Tween To Highest Point",
    Desc = "",
    Default = false,
    Callback = function(highestMirage)
        _G.HighestMirage = highestMirage
    end,
})

v26:Toggle({
    Name = "Auto Collect Gear",
    Desc = "",
    Default = false,
    Callback = function(tpgear)
        _G.TPGEAR = tpgear
    end,
})

v26:Toggle({
    Name = "Change Transparency can see",
    Desc = "",
    Default = false,
    Callback = function(can)
        _G.can = can
    end,
})

v26:Toggle({
    Name = "Auto Tween Advanced Fruit Dealer",
    Desc = "",
    Default = false,
    Callback = function(addealer)
        _G.Addealer = addealer
    end,
})

v26:Toggle({
    Name = "Auto Collect Mirage Chest",
    Desc = "",
    Default = false,
    Callback = function(farmChestM)
        _G.FarmChestM = farmChestM
    end,
})

v26:Toggle({
    Name = "Auto Look At Moon",
    Desc = "",
    Default = false,
    Callback = function(arg)
        LookM = arg
    end,
})

v26:Toggle({
    Name = "Look Moon + Auto V3",
    Desc = "",
    Default = false,
    Callback = function(arg)
        LookMV3 = arg
    end,
})

v26:Button({
    Name = "Talk With Stone",
    Desc = "",
    Callback = function()
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
    end,
})

local v27 = v3:Section({Name = "Races V2 And V3", Side = "Right"})

local v28 = v27:Toggle({
    Name = "Auto Upgrade Mink",
    Desc = "",
    Default = false,
    Callback = function(autoMink)
        _G.Auto_Mink = autoMink
    end,
})

RaceMink = v28

local v29 = v27:Toggle({
    Name = "Auto Upgrade Human",
    Desc = "",
    Default = false,
    Callback = function(autoHuman)
        _G.Auto_Human = autoHuman
    end,
})

RaceHuman = v29

local v30 = v27:Toggle({
    Name = "Auto Upgrade Angel",
    Desc = "",
    Default = false,
    Callback = function(autoSkypiea)
        _G.Auto_Skypiea = autoSkypiea
    end,
})

RaceSky = v30

local v31 = v27:Toggle({
    Name = "Auto Upgrade FishMan",
    Desc = "",
    Default = false,
    Callback = function(autoFish)
        _G.Auto_Fish = autoFish
    end,
})

RaceFish = v31
local v32 = v3:Section({Name = "Trial Race V4", Side = "Right"})
local tiersV4Status = fn(v32, "Tiers V4 Status", "")

spawn(function()
    pcall(function()
        while wait(0.2) do
            tiersV4Status:SetDesc("Tiers - V4 :  " .. plr.Data.Race.C.Value)
        end
    end)
end)

local v33 = v32:Toggle({
    Name = "Auto Pull Lever",
    Desc = "",
    Default = false,
    Callback = function(lver)
        _G.Lver = lver
    end,
})

PullLv = v33

local v34 = v32:Toggle({
    Name = "Auto Train V4",
    Desc = "",
    Default = false,
    Callback = function(acientOne)
        _G.AcientOne = acientOne
    end,
})

Train = v34

v32:Button({
    Name = "Teleport to Temple of Time",
    Desc = "",
    Callback = function()
        local localPlayer = game:GetService("Players").LocalPlayer
        local character = localPlayer.Character
        local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart then
            humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        end

        if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
            local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

            if mapStash and mapStash:FindFirstChild("Temple of Time") then
                mapStash["Temple of Time"].Parent = workspace.Map
            end
        end
    end,
})

v32:Button({
    Name = "Teleport to Ancient One",
    Desc = "",
    Callback = function()
        local localPlayer = game:GetService("Players").LocalPlayer
        local character = localPlayer.Character
        local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart then
            humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        end

        if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
            local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

            if mapStash and mapStash:FindFirstChild("Temple of Time") then
                mapStash["Temple of Time"].Parent = workspace.Map
            end
        end

        task.wait(2)
        tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
    end,
})

v32:Button({
    Name = "Teleport to Ancient Clock",
    Desc = "",
    Callback = function()
        local localPlayer = game:GetService("Players").LocalPlayer
        local character = localPlayer.Character
        local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        local cframe = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        local cframe2 = CFrame.new(29549, 15069, -88)

        if humanoidRootPart then
            humanoidRootPart.CFrame = cframe
        end

        task.delay(2, function()
            _tp(cframe2)
        end)

        if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
            local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

            if mapStash and mapStash:FindFirstChild("Temple of Time") then
                mapStash["Temple of Time"].Parent = workspace.Map
            end
        end
    end,
})

local v35 = v32:Toggle({
    Name = "Auto Teleport to Race Doors",
    Desc = "",
    Default = false,
    Callback = function(tpDoor)
        _G.TPDoor = tpDoor
    end,
})

Doors = v35

local v36 = v32:Toggle({
    Name = "Auto Complete Trial Race",
    Desc = "",
    Default = false,
    Callback = function(completeTrials)
        _G.Complete_Trials = completeTrials
    end,
})

Trials = v36

local v37 = v32:Toggle({
    Name = "Auto Kill Player After Trial",
    Desc = "",
    Default = false,
    Callback = function(defeating)
        _G.Defeating = defeating
    end,
})

AutoKill = v37
local v38 = v4:Section({Name = "Stats", Side = "Left"})

local v39 = v38:Slider({
    Name = "Stats Value",
    Desc = "",
    Default = 10,
    Min = 0,
    Max = 1000,
    Decimals = 0,
    Callback = function(arg)
        pSats = arg
    end,
})

StatusSelect = v39

local v40 = v38:Toggle({
    Name = "Auto Melee",
    Desc = "",
    Default = false,
    Callback = function(autoMelee)
        _G.Auto_Melee = autoMelee
    end,
})

StatsUpg = v40

local v41 = v38:Toggle({
    Name = "Auto Swords",
    Desc = "",
    Default = false,
    Callback = function(autoSword)
        _G.Auto_Sword = autoSword
    end,
})

StatsUpg = v41

local v42 = v38:Toggle({
    Name = "Auto Gun",
    Desc = "",
    Default = false,
    Callback = function(autoGun)
        _G.Auto_Gun = autoGun
    end,
})

StatsUpg = v42

local v43 = v38:Toggle({
    Name = "Auto Blox Fruit",
    Desc = "",
    Default = false,
    Callback = function(autoDevilFruit)
        _G.Auto_DevilFruit = autoDevilFruit
    end,
})

StatsUpg = v43

local v44 = v38:Toggle({
    Name = "Auto Defense",
    Desc = "",
    Default = false,
    Callback = function(autoDefense)
        _G.Auto_Defense = autoDefense
    end,
})

StatsUpg = v44
local v45 = v4:Section({Name = "Esp", Side = "Right"})

v45:Toggle({
    Name = "Esp Berry",
    Desc = "",
    Default = false,
    Callback = function(arg)
        BerryEsp = arg

        if arg then
            task.spawn(function()
                while BerryEsp do
                    berriesEsp()
                    task.wait()
                end
            end)
        else
            for i, child in ipairs(workspace:GetChildren()) do
                if child:IsA("Part") and child.Name:match("BerryEspPart_.*") then
                    child:Destroy()
                end
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Player",
    Desc = "",
    Default = false,
    Callback = function(arg)
        PlayerEsp = arg

        if arg then
            task.spawn(function()
                while PlayerEsp do
                    EspPly()
                    task.wait()
                end
            end)
        else
            local v46 = next
            local children, v47 = game.Players:GetChildren()

            for k, v48 in v46, children, v47 do
                pcall(function()
                    if not isnil(v48.Character) and not isnil(v48.Character.Head) and v48.Character.Head:FindFirstChild("NameEsp" .. Number) then
                        v48.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
                    end
                end)
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Chest",
    Desc = "",
    Default = false,
    Callback = function(arg)
        ChestESP = arg

        if arg then
            task.spawn(function()
                while ChestESP do
                    ChestEsp()
                    task.wait()
                end
            end)
        else
            for i, v46 in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                local chestEspAttachment = v46:FindFirstChild("ChestEspAttachment")

                if chestEspAttachment then
                    chestEspAttachment:Destroy()
                end
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Fruit",
    Desc = "",
    Default = false,
    Callback = function(arg)
        DevilFruitESP = arg

        if arg then
            task.spawn(function()
                while DevilFruitESP do
                    DevEsp()
                    task.wait()
                end
            end)
        else
            local v46 = next
            local children, v47 = workspace:GetChildren()

            for k, v48 in v46, children, v47 do
                pcall(function()
                    if v48:FindFirstChild("Handle") and v48.Handle:FindFirstChild("NameEsp" .. Number) then
                        v48.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
                    end
                end)
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Island",
    Desc = "",
    Default = false,
    Callback = function(arg)
        IslandESP = arg

        if arg then
            task.spawn(function()
                while IslandESP do
                    LocationEsp()
                    task.wait()
                end
            end)
        else
            local v46 = next
            local children, v47 = workspace._WorldOrigin.Locations:GetChildren()

            for k, v48 in v46, children, v47 do
                pcall(function()
                    if v48:FindFirstChild("NameEsp") then
                        v48:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Flower",
    Desc = "",
    Default = false,
    Callback = function(arg)
        FlowerESP = arg

        if arg then
            task.spawn(function()
                while FlowerESP do
                    flowerEsp()
                    task.wait()
                end
            end)
        else
            for k, child in pairs(workspace:GetChildren()) do
                pcall(function()
                    if (child.Name == "Flower2" or child.Name == "Flower1") and child:FindFirstChild("NameEsp" .. Number) then
                        child:FindFirstChild("NameEsp" .. Number):Destroy()
                    end
                end)
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Legendary Sword",
    Desc = "",
    Default = false,
    Callback = function(arg)
        LegenS = arg

        if arg then
            task.spawn(function()
                while LegenS do
                    LegenSword()
                    task.wait()
                end
            end)
        elseif workspace:FindFirstChild("Lgd") then
            workspace:FindFirstChild("Lgd"):Destroy()
        end
    end,
})

v45:Toggle({
    Name = "Esp Haki Color",
    Desc = "",
    Default = false,
    Callback = function(arg)
        ColorEsp = arg

        if arg then
            task.spawn(function()
                while ColorEsp do
                    HakiClorEsp()
                    task.wait()
                end
            end)
        elseif workspace:FindFirstChild("Gay") then
            workspace:FindFirstChild("Gay"):Destroy()
        end
    end,
})

v45:Toggle({
    Name = "Esp Gear",
    Desc = "",
    Default = false,
    Callback = function(arg)
        ESPGear = arg

        if arg then
            task.spawn(function()
                while ESPGear do
                    gearEsp()
                    task.wait()
                end
            end)
        else
            local mysticIsland = workspace.Map:FindFirstChild("MysticIsland")
            local v46 = pairs
            local descendants = mysticIsland and mysticIsland:GetDescendants() or {}

            for k, descendant in v46(descendants) do
                pcall(function()
                    if descendant:FindFirstChild("NameEsp") then
                        descendant:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Sea Event Island",
    Desc = "",
    Default = false,
    Callback = function(arg)
        EspEventIsland = arg

        if arg then
            task.spawn(function()
                while EspEventIsland do
                    EventIslandEsp()
                    task.wait()
                end
            end)
        else
            for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                pcall(function()
                    if child:FindFirstChild("NameEsp") then
                        child:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        end
    end,
})

v45:Toggle({
    Name = "Esp Advanced Dealer",
    Desc = "",
    Default = false,
    Callback = function(arg)
        advanEsp = arg

        if arg then
            task.spawn(function()
                while advanEsp do
                    AdvanFruitEsp()
                    task.wait()
                end
            end)
        elseif workspace:FindFirstChild("Adv") then
            workspace:FindFirstChild("Adv"):Destroy()
        end
    end,
})

local v46 = v5:Section({Name = "Fruit", Side = "Left"})
local tbl = {}
tbl.box = v5:Section({Name = "Fruit Stock", Side = "Right"})
tbl[1] = tbl.box:Label("Stock Fruit")

local function fn2(arg)
    local v47 = tostring
    local str = arg or "Loading..."
    local tbl2 = {}

    for match in (v47(str):gsub("\r", "") .. "\n"):gmatch("(.-)\n") do
        if match ~= "" then
            table.insert(tbl2, match)
        end
    end

    if #tbl2 == 0 then
        tbl2[1] = "No stock data available"
    end

    for i, v48 in ipairs(tbl2) do
        if not tbl[i + 1] then
            tbl[i + 1] = tbl.box:Label("")
        end

        tbl[i + 1]:SetVisibility(true)
        tbl[i + 1]:SetText("  " .. v48)
    end

    for i = #tbl2 + 2, #tbl do
        tbl[i]:SetVisibility(false)
    end
end

fn2("Loading...")

task.spawn(function()
    while task.wait(60) do
        pcall(function()
            fn2(getFruitStock())
        end)
    end
end)

pcall(function()
    fn2(getFruitStock())
end)

local v47 = v46:Toggle({
    Name = "Auto Random Fruit",
    Desc = "",
    Default = false,
    Callback = function(randomAuto)
        _G.Random_Auto = randomAuto
        _G.RandomFruitCooldown = nil
    end,
})

RandomFF = v47

local v48 = v46:Toggle({
    Name = "Auto Drop Fruit",
    Desc = "",
    Default = false,
    Callback = function(dropFruit)
        _G.DropFruit = dropFruit
    end,
})

DropF = v48

local v49 = v46:Toggle({
    Name = "Auto Store Fruit",
    Desc = "",
    Default = false,
    Callback = function(storeF)
        _G.StoreF = storeF
    end,
})

StoredF = v49

local v50 = v46:Toggle({
    Name = "Auto Tween to Fruit",
    Desc = "",
    Default = false,
    Callback = function(twFruits)
        _G.TwFruits = twFruits
    end,
})

TwF = v50

local v51 = v46:Toggle({
    Name = "Auto Collect Fruit",
    Desc = "",
    Default = false,
    Callback = function(instanceF)
        _G.InstanceF = instanceF
    end,
})

BringF = v51

v46 = v5:Section({Name = "Fruit Shop", Side = "Left"})

v46:Dropdown({
    Name = "Select Fruit Shop",
    Items = {
        "Rocket-Rocket",
        "Spin-Spin",
        "Blade-Blade",
        "Spring-Spring",
        "Bomb-Bomb",
        "Smoke-Smoke",
        "Spike-Spike",
        "Flame-Flame",
        "Ice-Ice",
        "Sand-Sand",
        "Dark-Dark",
        "Eagle-Eagle",
        "Diamond-Diamond",
        "Light-Light",
        "Rubber-Rubber",
        "Ghost-Ghost",
        "Magma-Magma",
        "Quake-Quake",
        "Buddha-Buddha",
        "Love-Love",
        "Creation-Creation",
        "Spider-Spider",
        "Sound-Sound",
        "Phoenix-Phoenix",
        "Portal-Portal",
        "Lightning-Lightning",
        "Pain-Pain",
        "Blizzard-Blizzard",
        "Gravity-Gravity",
        "T-Rex-T-Rex",
        "Mammoth-Mammoth",
        "Dough-Dough",
        "Shadow-Shadow",
        "Venom-Venom",
        "Gas-Gas",
        "Control-Control",
        "Spirit-Spirit",
        "Leopard-Leopard",
        "Yeti-Yeti",
        "Kitsune-Kitsune",
        "Dragon-Dragon",
    },
    Callback = function(selectFruit)
        getgenv().SelectFruit = selectFruit
    end,
})

v46:Toggle({
    Name = "Auto Buy Fruit Shop",
    Default = false,
    Callback = function(autoBuyFruitSniper)
        getgenv().AutoBuyFruitSniper = autoBuyFruitSniper
    end,
})

v46 = v5:Section({Name = "Raid", Side = "Left"})

DungeonTables = {
    "Flame",
    "Ice",
    "Quake",
    "Light",
    "Dark",
    "String",
    "Rumble",
    "Magma",
    "Human: Buddha",
    "Sand",
    "Bird: Phoenix",
    "Dough",
}

local v52 = v46:Dropdown({
    Name = "Select Chip",
    Desc = "",
    Items = DungeonTables,
    Callback = function(selectChip)
        _G.SelectChip = selectChip
    end,
})

Q = v52

local v53 = v46:Toggle({
    Name = "Auto Select Raid Chip",
    Desc = "",
    Default = false,
    Callback = function(autoSelectDungeon)
        _G.AutoSelectDungeon = autoSelectDungeon
    end,
})

Q = v53

v46:Toggle({
    Name = "Get Fruit In Inventory Below 1M",
    Default = false,
    Callback = function(autoGetFruit)
        getgenv().AutoGetFruit = autoGetFruit
    end,
})

local v54 = v46:Toggle({
    Name = "Auto Buy Chip",
    Desc = "",
    Default = false,
    Callback = function(autoChipBeli)
        _G.AutoChipBeli = autoChipBeli
    end,
})

AutoChipBeli = v54

local v55 = v46:Toggle({
    Name = "Auto Buy Chip Fruit",
    Desc = "",
    Default = false,
    Callback = function(autoChipFruit)
        _G.AutoChipFruit = autoChipFruit
    end,
})

AutoChipFruit = v55

v46 = v5:Section({Name = "Auto Raid", Side = "Right"})

local v56 = v46:Toggle({
    Name = "Auto Start Raid",
    Desc = "",
    Default = false,
    Callback = function(autoStartRaid)
        _G.Auto_StartRaid = autoStartRaid
    end,
})

StartR = v56

local v57 = v46:Toggle({
    Name = "Auto Raid + Next Island",
    Desc = "",
    Default = false,
    Callback = function(raiding)
        _G.Raiding = raiding
    end,
})

Raiding = v57

local v58 = v46:Toggle({
    Name = "Kill Aura (Island 4 & 5)",
    Desc = "",
    Default = false,
    Callback = function(killAuraRaid)
        _G.KillAuraRaid = killAuraRaid
    end,
})

KillAuraRaid = v58

v46:Toggle({
    Name = "Auto Awakening",
    Desc = "",
    Default = false,
    Callback = function(autoAwakener)
        _G.Auto_Awakener = autoAwakener
    end,
})

v46:Toggle({
    Name = "Teleport To Lab",
    Default = false,
    Callback = function(tpLab)
        _G.TpLab = tpLab

        while _G.TpLab do
            wait()

            if _G.TpLab then
                if World2 and _G.TpLab then
                    _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
                elseif World3 and _G.TpLab then
                    _tp(CFrame.new(-5046, 314, -2960))
                end
            end
        end
    end,
})

v46 = v5:Section({Name = "Law", Side = "Left"})

v46:Button({
    Name = "Buy Chip Law",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
    end,
})

v46:Button({
    Name = "Start Law",
    Desc = "",
    Callback = function()
        fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
    end,
})

v46:Toggle({
    Name = "Auto Buy Microchip Law",
    Desc = "",
    Default = false,
    Callback = function(autoBuyMicrochipLaw)
        getgenv().AutoBuyMicrochipLaw = autoBuyMicrochipLaw
    end,
})

v46:Toggle({
    Name = "Auto Start Law",
    Desc = "",
    Default = false,
    Callback = function(autoStartLawRaids)
        getgenv().AutoStartLawRaids = autoStartLawRaids
    end,
})

v46:Toggle({
    Name = "Auto Kill Law",
    Desc = "",
    Default = false,
    Callback = function(autoLawKak)
        _G.AutoLawKak = autoLawKak
    end,
})

v46 = v5:Section({Name = "Dungeon", Side = "Right"})

v46:Toggle({
    Name = "Auto Dungeon",
    Desc = "",
    Default = false,
    Callback = function(autoFarmDungeon)
        _G.AutoFarmDungeon = autoFarmDungeon
    end,
})

v46:Toggle({
    Name = "TP Exit (1)",
    Default = false,
    Callback = function(tpFloor1)
        _G.TPFloor1 = tpFloor1
    end,
})

v46:Toggle({
    Name = "TP Exit (2)",
    Default = false,
    Callback = function(tpFloor2)
        _G.TPFloor2 = tpFloor2
    end,
})

v46:Toggle({
    Name = "TP Exit (3)",
    Default = false,
    Callback = function(tpFloor3)
        _G.TPFloor3 = tpFloor3
    end,
})

v46:Toggle({
    Name = "TP Exit (4)",
    Default = false,
    Callback = function(tpFloor4)
        _G.TPFloor4 = tpFloor4
    end,
})

local v59 = v6:Section({Name = "Combat", Side = "Left"})
local allPlayersOnServer = fn(v59, "All Players On Server", "")

spawn(function()
    while wait(Sec) do
        pcall(function()
            local n = #game:GetService("Players"):GetPlayers()

            if n == 12 then
                allPlayersOnServer:SetDesc("All Players : " .. n .. " / 12 [Max]")
            else
                allPlayersOnServer:SetDesc("All Players : " .. n .. " / 12")
            end
        end)
    end
end)

local aimbotStatus = fn(v59, "Aimbot Status", "")

Checking_AimStatus = function()
    if _G.AimCam then
        return "Aimbot Camera"
    end

    if not _G.AimbotGun then
        return ""
    end
    return "Aimbot Guns"
end

spawn(function()
    while wait(0.2) do
        pcall(function()
            if _G.AimMethod then
                if not _G.AimCam and not _G.AimbotGun then
                    aimbotStatus:SetDesc("Aimbot - Skills : True")
                else
                    aimbotStatus:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
                end
            else
                aimbotStatus:SetDesc("Aimbot - Skills : False")
            end
        end)
    end
end)

v59:Dropdown({
    Name = "Select Players",
    Desc = "",
    Items = PlrList,
    Callback = function(playersList)
        _G.PlayersList = playersList
    end,
})

v59:Toggle({
    Name = "Teleport To Select Players",
    Desc = "",
    Default = false,
    Callback = function(tpPly)
        _G.TpPly = tpPly
    end,
})

v59:Toggle({
    Name = "Spectate Select Players",
    Desc = "",
    Default = false,
    Callback = function(arg)
        SpectatePlys = arg
    end,
})

v59:Dropdown({
    Name = "Select Aim Method",
    Desc = "",
    Items = {"Aim Player", "Nearest Aim"},
    Callback = function(arg)
        ABmethod = arg
    end,
})

v59:Toggle({
    Name = "Aimbot Method Skills",
    Desc = "",
    Default = false,
    Callback = function(aimMethod)
        _G.AimMethod = aimMethod
    end,
})

v59:Toggle({
    Name = "Aimbot Camera Closet Players",
    Desc = "",
    Default = false,
    Callback = function(aimCam)
        _G.AimCam = aimCam
    end,
})

local v60 = v6:Section({Name = "Quest Player", Side = "Right"})

v60:Button({
    Name = "Get player quest",
    Desc = "",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
        end)
    end,
})

v60:Toggle({
    Name = "Auto Get Player Quest",
    Desc = "",
    Default = false,
    Callback = function(autoReceivePlayerQuest)
        _G.AutoReceivePlayerQuest = autoReceivePlayerQuest
    end,
})

v60:Toggle({
    Name = "Auto Kill Player Quest",
    Default = false,
    Callback = function(autoPlayerHunter)
        _G.AutoPlayerHunter = autoPlayerHunter

        if not autoPlayerHunter then
            Useskill = false
        end
    end,
})

v60:Toggle({
    Name = "Auto Enable PvP",
    Desc = "",
    Default = false,
    Callback = function(autoPvP)
        _G.AutoPvP = autoPvP
    end,
})

v60:Toggle({
    Name = "Auto Safe Mode",
    Default = false,
    Callback = function(safeMode)
        _G.SafeMode = safeMode
    end,
})

local v61 = v6:Section({Name = "Local Player Setting", Side = "Right"})

v61:Toggle({
    Name = "Enable Fly",
    Default = false,
    Callback = function(arg)
        toggleFly(arg)
    end,
})

v61:Slider({
    Name = "Speed Fly Mode",
    Min = 10,
    Max = 200,
    Default = 50,
    Callback = function(arg)
        updateFlySpeed(arg)
    end,
})

v61:Toggle({
    Name = "Dash No Cooldown",
    Default = false,
    Callback = function(dodgeNoCD)
        getgenv().DodgeNoCD = dodgeNoCD
    end,
})

v61:Toggle({
    Name = "Instance Mink V3 [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(arg)
        InfAblities = arg
    end,
})

v61:Toggle({
    Name = "Instance Energy [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(arg)
        infEnergy = arg

        if arg then
            getInfinity_Ability("Energy", infEnergy)
        end
    end,
})

v61:Toggle({
    Name = "Instance Soru [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(infSoru)
        _G.InfSoru = infSoru

        if infSoru then
            getInfinity_Ability("Soru", _G.InfSoru)
        end
    end,
})

v61:Toggle({
    Name = "Instance Observation Range [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(infiniteObRange)
        _G.InfiniteObRange = infiniteObRange

        if infiniteObRange then
            getInfinity_Ability("Observation", _G.InfiniteObRange)
        end
    end,
})

v61:Toggle({
    Name = "Ignore Same Teams",
    Desc = "",
    Default = false,
    Callback = function(noAimTeam)
        _G.NoAimTeam = noAimTeam
    end,
})

v61:Toggle({
    Name = "Accept Allies",
    Desc = "",
    Default = false,
    Callback = function(acceptAlly)
        _G.AcceptAlly = acceptAlly
    end,
})

local v62 = v7:Section({Name = "Sea", Side = "Left"})

v62:Button({
    Name = "Travel Sea 1",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelMain")
    end,
})

v62:Button({
    Name = "Travel Sea 2",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
    end,
})

v62:Button({
    Name = "Travel Sea 3",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelZou")
    end,
})

local v63 = v7:Section({Name = "Island", Side = "Right"})
Location = {}

for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
    table.insert(Location, child.Name)
end

local v64 = v63:Dropdown({
    Name = "Select Island",
    Desc = "",
    Items = Location,
    Callback = function(island)
        _G.Island = island
    end,
})

Travelllll = v64

local v65 = v63:Toggle({
    Name = "Auto Teleport",
    Desc = "",
    Default = false,
    Callback = function(teleport)
        local v65, v66, v67, v68, v69, v70, n
        n = 1

        while true do
            if n == 1 then
                _G.Teleport = teleport

                if teleport then
                    n = 2
                else
                    n = 6
                end
            elseif n == 2 then
                v65, v66, v67 = pairs(workspace._WorldOrigin.Locations:GetChildren())
                v68 = v67
                n = 3
            elseif n == 3 then
                v69, v70 = v65(v66, v68)

                if v69 == nil then
                    n = 6
                else
                    n = 4
                end
            elseif n == 4 then
                v68 = v69

                if v70.Name == _G.Island then
                    n = 5
                else
                    n = 3
                end
            elseif n == 5 then
                wait()
                _tp(v70.CFrame * CFrame.new(0, 30, 0))

                if _G.Teleport and Root.CFrame ~= v70.CFrame then
                    n = 5
                else
                    n = 3
                end
            elseif n == 6 then
                return
            end
        end
    end,
})

GoIsland = v65
local v66 = v7:Section({Name = "Portal", Side = "Right"})

if World1 then
    Location_Portal = {"Sky", "UnderWater"}
elseif World2 then
    Location_Portal = {"SwanRoom", "Cursed Ship"}
elseif World3 then
    Location_Portal = {
        "Castle On The Sea",
        "Mansion Cafe",
        "Hydra Teleport",
        "Canvendish Room",
        "Temple of Time",
    }
end

local v67 = v66:Dropdown({
    Name = "Select Portal",
    Items = Location_Portal,
    Callback = function(islandPt)
        _G.Island_PT = islandPt
    end,
})

PortalTP = v67

v66:Button({
    Name = "Teleport Portal",
    Desc = "",
    Callback = function()
        if _G.Island_PT == "Sky" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
        elseif _G.Island_PT == "UnderWater" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
        elseif _G.Island_PT == "SwanRoom" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
        elseif _G.Island_PT == "Cursed Ship" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
        elseif _G.Island_PT == "Castle On The Sea" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
        elseif _G.Island_PT == "Mansion Cafe" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
        elseif _G.Island_PT == "Hydra Teleport" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
        elseif _G.Island_PT == "Canvendish Room" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
        elseif _G.Island_PT == "Temple of Time" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
        end
    end,
})

local v68 = v7:Section({Name = "NPC", Side = "Left"})

for k, child in pairs(replicated.NPCs:GetChildren()) do
    table.insert(NPCList, child.Name)
end

local v69 = v68:Dropdown({
    Name = "Select NPC",
    Items = NPCList,
    Callback = function(arg)
        NPClist = arg
    end,
})

NPCsPos = v69

local v70 = v68:Toggle({
    Name = "Tween to NPC",
    Desc = "",
    Default = false,
    Callback = function(tpNpc)
        _G.TPNpc = tpNpc
    end,
})

GoNPCs = v70
local v71 = v8:Section({Name = "Shop", Side = "Left"})

v71:Button({
    Name = "Buy Buso",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
    end,
})

v71:Button({
    Name = "Buy Geppo",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
    end,
})

v71:Button({
    Name = "Buy Soru",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
    end,
})

v71:Button({
    Name = "Buy Ken",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
    end,
})

local v72 = v8:Section({Name = "Fighting Style", Side = "Right"})

v72:Button({
    Name = "Buy Black Leg",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
    end,
})

v72:Button({
    Name = "Buy Electro",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyElectro")
    end,
})

v72:Button({
    Name = "Buy Fishman Karate",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
    end,
})

v72:Button({
    Name = "Buy DragonClaw",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
    end,
})

v72:Button({
    Name = "Buy Superhuman",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
    end,
})

v72:Button({
    Name = "Buy Death Step",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
    end,
})

v72:Button({
    Name = "Buy Sharkman Karate",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
    end,
})

v72:Button({
    Name = "Buy ElectricClaw",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
    end,
})

v72:Button({
    Name = "Buy DragonTalon",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
    end,
})

v72:Button({
    Name = "Buy Godhuman",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
    end,
})

v72:Button({
    Name = "Buy SanguineArt",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
    end,
})

local v73 = v8:Section({Name = "Accessories", Side = "Left"})

v73:Button({
    Name = "Buy Tomoe Ring",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
    end,
})

v73:Button({
    Name = "Buy Black Cape",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
    end,
})

v73:Button({
    Name = "Buy Swordsman Hat",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
    end,
})

v73:Button({
    Name = "Buy Bizarre Rifle",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
    end,
})

v73:Button({
    Name = "Buy Ghoul Mask",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
    end,
})

local v74 = v8:Section({Name = "Weapon", Side = "Left"})

v74:Button({
    Name = "Buy Cutlass",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
    end,
})

v74:Button({
    Name = "Buy Katana",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
    end,
})

v74:Button({
    Name = "Buy Iron Mace",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
    end,
})

v74:Button({
    Name = "Buy Duel Katana",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
    end,
})

v74:Button({
    Name = "Buy Triple Katana",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
    end,
})

v74:Button({
    Name = "Buy Pipe",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
    end,
})

v74:Button({
    Name = "Buy Dual-Headed Blade",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
    end,
})

v74:Button({
    Name = "Buy Bisento",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
    end,
})

v74:Button({
    Name = "Buy Soul Cane",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
    end,
})

v74:Button({
    Name = "Buy Slingshot",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
    end,
})

v74:Button({
    Name = "Buy Musket",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
    end,
})

v74:Button({
    Name = "Buy Dual Flintlock",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
    end,
})

v74:Button({
    Name = "Buy Flintlock",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
    end,
})

v74:Button({
    Name = "Buy Refined Flintlock",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
    end,
})

v74:Button({
    Name = "Buy Cannon",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
    end,
})

v74:Button({
    Name = "Buy Kabucha",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
    end,
})

local v75 = v8:Section({Name = "Fragment", Side = "Right"})

v75:Button({
    Name = "Buy Refund Stats",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
    end,
})

v75:Button({
    Name = "Buy Reroll Race",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
    end,
})

v75:Button({
    Name = "Buy Ghoul Race",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
    end,
})

v75:Button({
    Name = "Buy Cyborg Race (2.5k)",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
    end,
})

v75:Button({
    Name = "Buy Draco Race",
    Callback = function()
        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        local vector = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)
        local character = player.Character
        local result = character or player.CharacterAdded:Wait()

        repeat
            wait()
        until (result.HumanoidRootPart.Position - vector).Magnitude < 1

        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({{NPC = "Dragon Wizard", Command = "DragonRace"}}))
    end,
})

local v76 = v9:Section({Name = "Server", Side = "Left"})

v76:Button({
    Name = "Redeem All Codes",
    Desc = "",
    Callback = function()
        local tbl2 = {
            "LIGHTNINGABUSE",
            "1LOSTADMIN",
            "ADMINFIGHT",
            "GIFTING_HOURS",
            "NOMOREHACK",
            "BANEXPLOIT",
            "WildDares",
            "BossBuild",
            "GetPranked",
            "EARN_FRUITS",
            "SUB2GAMERROBOT_RESET1",
            "KITT_RESET",
            "Bignews",
            "CHANDLER",
            "Fudd10",
            "fudd10_v2",
            "Sub2UncleKizaru",
            "FIGHT4FRUIT",
            "kittgaming",
            "TRIPLEABUSE",
            "Sub2CaptainMaui",
            "Sub2Fer999",
            "Enyu_is_Pro",
            "Magicbus",
            "JCWK",
            "Starcodeheo",
            "Bluxxy",
            "SUB2GAMERROBOT_EXP1",
            "Sub2NoobMaster123",
            "Sub2Daigrock",
            "Axiore",
            "TantaiGaming",
            "StrawHatMaine",
            "Sub2OfficialNoobie",
            "TheGreatAce",
            "JULYUPDATE_RESET",
            "ADMINHACKED",
            "SEATROLLING",
            "24NOADMIN",
            "ADMIN_TROLL",
            "NEWTROLL",
            "SECRET_ADMIN",
            "staffbattle",
            "NOEXPLOIT",
            "NOOB2ADMIN",
            "CODESLIDE",
            "fruitconcepts",
            "krazydares",
        }

        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local redeem = ReplicatedStorage:WaitForChild("Remotes"):FindFirstChild("Redeem")
        if not redeem then
            return
        end

        for i, v77 in ipairs(tbl2) do
            task.wait(0)

            pcall(function()
                if redeem.InvokeServer then
                    redeem:InvokeServer(v77)
                else
                    redeem:FireServer(v77)
                end
            end)
        end
    end,
})

v76:Button({
    Name = "Rejoin Server",
    Desc = "",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
    end,
})

v76:Button({
    Name = "Hop Server",
    Desc = "",
    Callback = function()
        task.spawn(function()
            local HttpService = game:GetService("HttpService")
            local TeleportService = game:GetService("TeleportService")
            local placeId = game.PlaceId
            local Players = game:GetService("Players")

            local ok, result = pcall(function()
                local response = game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")
                return HttpService:JSONDecode(response).data
            end)

            if ok and result then
                local id = nil

                for k, v77 in pairs(result) do
                    if v77.playing < v77.maxPlayers then
                        id = v77.id
                    end
                end

                if id then
                    pcall(function()
                        TeleportService:TeleportToPlaceInstance(placeId, id, Players.LocalPlayer)
                    end)
                end
            end
        end)
    end,
})

v76:Button({
    Name = "Hop to Lowest Players",
    Desc = "",
    Callback = function()
        game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local placeId = game.PlaceId
        local str = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
        local nextPageCursor = nil
        local v77, v78

        repeat
            v77 = ListServers(nextPageCursor)
            v78 = v77.data[1]
            nextPageCursor = v77.nextPageCursor
        until v78

        TeleportService:TeleportToPlaceInstance(placeId, v78.id, plr)
    end,
})

v76:Button({
    Name = "Hop to Lowest Pings Server",
    Desc = "",
    Callback = function()
        game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local Stats = game:GetService("Stats")
        local placeId = game.PlaceId
        local v77 = fetchServersData(placeId, 100)
        if not v77 then
            return
        end
        local v78 = v77[1]

        for k, v79 in pairs(v77) do
            if v79.ping < v78.ping and v79.playing < v79.maxPlayers then
                v78 = v79
            end
        end

        task.wait(0.5)
        local valueString = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()

        if tonumber(valueString:match("(%d+)")) >= 100 then
            TeleportService:TeleportToPlaceInstance(placeId, v78.id)
        end
    end,
})

v76:Textbox({
    Name = "Input Job Id",
    Placeholder = "Job ID",
    ClearOnFocus = true,
    Callback = function(job)
        getgenv().Job = job
    end,
})

v76:Button({
    Name = "Teleport Job ID",
    Callback = function()
        if getgenv().Job and getgenv().Job ~= "" then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
        end
    end,
})

v76:Button({
    Name = "Copy Job ID",
    Desc = "",
    Callback = function()
        setclipboard(tostring(game.JobId))
    end,
})

local v77 = v9:Section({Name = "GUI", Side = "Right"})

v77:Button({
    Name = "Open Awakenings Expert",
    Desc = "",
    Callback = function()
        plr.PlayerGui.Main.AwakeningToggler.Visible = true
    end,
})

v77:Button({
    Name = "Open Title Selection",
    Desc = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("getTitles", true)
        plr.PlayerGui.Main.Titles.Visible = true
    end,
})

local v78 = v77:Toggle({
    Name = "Disable Chat GUI",
    Desc = "",
    Default = false,
    Callback = function(rechat)
        _G.Rechat = rechat

        if _G.Rechat == true then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
        elseif _G.chat == false then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
        end
    end,
})

DisbleChat = v78

local v79 = v77:Toggle({
    Name = "Disable Leader Board GUI",
    Desc = "",
    Default = false,
    Callback = function(arg)
        ReLeader = arg

        if ReLeader == true then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        elseif ReLeader == false then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
        end
    end,
})

DisbleLeaderB = v79
local v80 = v9:Section({Name = "Boost FPS", Side = "Right"})

local v81 = v80:Toggle({
    Name = "Turn on RTX Mode",
    Desc = "",
    Default = false,
    Callback = function(rtxMode)
        _G.RTXMode = rtxMode
        local lighting = game.Lighting
        local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", lighting)
        local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", lighting)
        OldAmbient = lighting.Ambient
        OldBrightness = lighting.Brightness
        OldColorShift_Top = lighting.ColorShift_Top
        OldBrightnessc = colorCorrectionEffect.Brightness
        OldContrastc = colorCorrectionEffect.Contrast
        OldTintColorc = colorCorrectionEffect.TintColor
        OldTintColore = colorCorrectionEffect2.TintColor
        if not _G.RTXMode then
            return
        end

        while _G.RTXMode do
            wait()
            lighting.Ambient = Color3.fromRGB(33, 33, 33)
            lighting.Brightness = 0.3
            colorCorrectionEffect.Brightness = 0.176
            colorCorrectionEffect.Contrast = 0.39
            colorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
            game.Lighting.FogEnd = 999

            if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
                local pointLight = Instance.new("PointLight")
                pointLight.Parent = plr.Character.HumanoidRootPart
                pointLight.Range = 15
                pointLight.Color = Color3.fromRGB(217, 145, 57)
            end

            if not _G.RTXMode then
                lighting.Ambient = OldAmbient
                lighting.Brightness = OldBrightness
                lighting.ColorShift_Top = OldColorShift_Top
                colorCorrectionEffect.Contrast = OldContrastc
                colorCorrectionEffect.Brightness = OldBrightnessc
                colorCorrectionEffect.TintColor = OldTintColorc
                colorCorrectionEffect2.TintColor = OldTintColore
                game.Lighting.FogEnd = 2500
                plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
            end
        end
    end,
})

rtxM = v81

v80:Button({
    Name = "Turn on Fast Mode",
    Desc = "",
    Callback = function()
        local v82 = next
        local descendants, v83 = workspace:GetDescendants()

        for k, v84 in v82, descendants, v83 do
            if table.find(Past, v84.ClassName) then
                v84.Material = "Plastic"
            end
        end
    end,
})

v80:Button({
    Name = "Turn on Low CPU",
    Desc = "",
    Callback = function()
        LowCpu()
    end,
})

v80:Button({
    Name = "Remove Sky Fog",
    Desc = "",
    Callback = function()
        if Lighting:FindFirstChild("LightingLayers") then
            Lighting.LightingLayers:Destroy()
        end

        if Lighting:FindFirstChild("SeaTerrorCC") then
            Lighting.SeaTerrorCC:Destroy()
        end

        if Lighting:FindFirstChild("FantasySky") then
            Lighting.FantasySky:Destroy()
        end
    end,
})

local v82 = v9:Section({Name = "Other", Side = "Left"})

v82:Button({
    Name = "Rain Fruits (Client)",
    Desc = "",
    Callback = function()
        for k, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
            child.Parent = game.Workspace.Map
            child:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

            if child.Fruit:FindFirstChild("AnimationController") then
                child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(child.Fruit:FindFirstChild("Idle")):Play()
            end

            child.Handle.Touched:Connect(function(hit)
                if hit.Parent == plr.Character then
                    child.Parent = plr.Backpack
                    plr.Character.Humanoid:EquipTool(child)
                end
            end)
        end
    end,
})

local v83 = v82:Toggle({
    Name = "Turn on Full Bright",
    Desc = "",
    Default = false,
    Callback = function(arg)
        bright = arg

        if arg == true then
            Lighting.Ambient = Color3.new(1, 1, 1)
            Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
            Lighting.ColorShift_Top = Color3.new(1, 1, 1)
        else
            Lighting.Ambient = Color3.new(0, 0, 0)
            Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
            Lighting.ColorShift_Top = Color3.new(0, 0, 0)
        end
    end,
})

briggt1 = v83

v82:Button({
    Name = "Turn on increase Boats",
    Desc = "",
    Callback = function()
        for k, descendant in pairs(workspace.Boats:GetDescendants()) do
            if table.find(ListSeaBoat, descendant.Name) and tostring(descendant.Owner.Value) == tostring(plr.Name) then
                descendant.VehicleSeat.MaxSpeed = 350
                descendant.VehicleSeat.Torque = 0.2
                descendant.VehicleSeat.TurnSpeed = 5
                descendant.VehicleSeat.HeadsUpDisplay = true
            end
        end
    end,
})

v82:Button({
    Name = "Set Pirate Team",
    Desc = "",
    Callback = function()
        Pirates()
    end,
})

v82:Button({
    Name = "Set Marine Team",
    Desc = "",
    Callback = function()
        Marines()
    end,
})

local v84 = v82:Toggle({
    Name = "Unlock All Portals",
    Desc = "",
    Default = false,
    Callback = function(portalUnLock)
        _G.PortalUnLock = portalUnLock
    end,
})

UnPortal = v84

HakiSt = {
    "State 0",
    "State 1",
    "State 2",
    "State 3",
    "State 4",
    "State 5",
}

v82 = v9:Section({Name = "Haki And World", Side = "Right"})

local v85 = v82:Dropdown({
    Name = "Select Haki States",
    Items = HakiSt,
    Callback = function(selectStateHaki)
        _G.SelectStateHaki = selectStateHaki
    end,
})

HakiStat = v85

v82:Button({
    Name = "ChangeBusoStage",
    Desc = "",
    Callback = function()
        if _G.SelectStateHaki == "State 0" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
        elseif _G.SelectStateHaki == "State 1" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
        elseif _G.SelectStateHaki == "State 2" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
        elseif _G.SelectStateHaki == "State 3" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
        elseif _G.SelectStateHaki == "State 4" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
        elseif _G.SelectStateHaki == "State 5" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
        end
    end,
})

local v86 = v82:Dropdown({
    Name = "Select Time",
    Desc = "",
    Items = {"Day", "Night"},
    Default = Day,
    Callback = function(selectDN)
        _G.SelectDN = selectDN
    end,
})

DayN = v86

local v87 = v82:Toggle({
    Name = "Turn on Time",
    Desc = "",
    Default = false,
    Callback = function(daylightN)
        _G.daylightN = daylightN
    end,
})

dayornight = v87

local v88 = v82:Toggle({
    Name = "Turn on Walk on Water",
    Desc = "",
    Default = true,
    Callback = function(walkWaterPart)
        _G.WalkWater_Part = walkWaterPart

        if _G.WalkWater_Part then
            game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
        else
            game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
        end
    end,
})

walkWater = v88

local v89 = v82:Toggle({
    Name = "Turn on Ice Walk",
    Desc = "",
    Default = false,
    Callback = function(walkWater_)
        _G.WalkWater = walkWater_
    end,
})

iceWalk = v89

v:Notify({
    Title = "Tidal Hub",
    Content = "Tidal Hub comeback",
    Image = "rbxassetid://132684424743910",
    Duration = 5,
})
