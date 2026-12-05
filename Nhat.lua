-- ===================================================
-- ĐOẠN 1A: SERVICE, CẤU HÌNH, CLEANUP GUI & BIẾN TRẠNG THÁI
-- ===================================================
CoreGui = game:GetService("CoreGui")
Players = game:GetService("Players")
ReplicatedStorage = game:GetService("ReplicatedStorage")
RunService = game:GetService("RunService")
UserInputService = game:GetService("UserInputService")
TW = game:GetService("TweenService")
Workspace = game:GetService("Workspace")
Lighting = game:GetService("Lighting")
CollectionService = game:GetService("CollectionService")
HttpService = game:GetService("HttpService")

TweenService = TW
LocalPlayer = Players.LocalPlayer
Player = LocalPlayer

local Sec = 1
local Observation = true
local Boud = true
local DestroyHit = true

local CONFIG_FILE = "sea_menu_config.json"

local DefaultConfig = {
    Speed = 200,
    HeightMob = 35,
    BoatSpeed = 450,
    FlyMode = "Tween",
    FruitEnabled = false,
    MobEnabled = false,
    ChestEnabled = false,
    BoatEnabled = false,
    FastAttackEnabled = false,
    NormalFastAttackEnabled = false,
    FastAttackTool = "Melee",
    BoneFarmEnabled = false,
    BoneAutoQuestEnabled = true,
    CakePrinceEnabled = false,
    FruitAttackEnabled = false,
    EspFruitEnabled = true,
    EspEventIslandEnabled = true,
    EspNpcEnabled = true,
    EspBoatEnabled = true,
    EspPlayerEnabled = false,
    EspLocationEnabled = false,
    EspLegendarySwordEnabled = false,
    EspHakiColorEnabled = false,
    EspFlowerEnabled = false,
    EspGearEnabled = false,
    EspBerryEnabled = false,
    EspChestEnabled = false,
    AutoRaceV4Enabled = false,
}

local function NormalizeFastAttackTool(val)
    if typeof(val) == "string" and val:lower() == "sword" then
        return "Sword"
    end
    return "Melee"
end

local function NormalizeFlyMode(val)
    if typeof(val) == "string" and val:lower() == "lerp" then
        return "Lerp"
    end
    return "Tween"
end

local function LoadMenuConfig()
    local cfg = {
        Speed = DefaultConfig.Speed,
        HeightMob = DefaultConfig.HeightMob,
        BoatSpeed = DefaultConfig.BoatSpeed,
        FlyMode = DefaultConfig.FlyMode,
        FruitEnabled = DefaultConfig.FruitEnabled,
        MobEnabled = DefaultConfig.MobEnabled,
        ChestEnabled = DefaultConfig.ChestEnabled,
        BoatEnabled = DefaultConfig.BoatEnabled,
        FastAttackEnabled = DefaultConfig.FastAttackEnabled,
        NormalFastAttackEnabled = DefaultConfig.NormalFastAttackEnabled,
        FastAttackTool = DefaultConfig.FastAttackTool,
        BoneFarmEnabled = DefaultConfig.BoneFarmEnabled,
        BoneAutoQuestEnabled = DefaultConfig.BoneAutoQuestEnabled,
        CakePrinceEnabled = DefaultConfig.CakePrinceEnabled,
        FruitAttackEnabled = DefaultConfig.FruitAttackEnabled,
        EspFruitEnabled = DefaultConfig.EspFruitEnabled,
        EspEventIslandEnabled = DefaultConfig.EspEventIslandEnabled,
        EspNpcEnabled = DefaultConfig.EspNpcEnabled,
        EspBoatEnabled = DefaultConfig.EspBoatEnabled,
        EspPlayerEnabled = DefaultConfig.EspPlayerEnabled,
        EspLocationEnabled = DefaultConfig.EspLocationEnabled,
        EspLegendarySwordEnabled = DefaultConfig.EspLegendarySwordEnabled,
        EspHakiColorEnabled = DefaultConfig.EspHakiColorEnabled,
        EspFlowerEnabled = DefaultConfig.EspFlowerEnabled,
        EspGearEnabled = DefaultConfig.EspGearEnabled,
        EspBerryEnabled = DefaultConfig.EspBerryEnabled,
        EspChestEnabled = DefaultConfig.EspChestEnabled,
        AutoRaceV4Enabled = DefaultConfig.AutoRaceV4Enabled,
    }

    local function applyTable(tbl)
        if typeof(tbl) ~= "table" then return end
        if tonumber(tbl.Speed) then cfg.Speed = math.clamp(tonumber(tbl.Speed), 100, 340) end
        if tonumber(tbl.HeightMob) then cfg.HeightMob = tonumber(tbl.HeightMob) end
        if tonumber(tbl.BoatSpeed) then cfg.BoatSpeed = tonumber(tbl.BoatSpeed) end
        if tbl.FlyMode ~= nil then cfg.FlyMode = NormalizeFlyMode(tbl.FlyMode) end
        if typeof(tbl.FruitEnabled) == "boolean" then cfg.FruitEnabled = tbl.FruitEnabled end
        if typeof(tbl.MobEnabled) == "boolean" then cfg.MobEnabled = tbl.MobEnabled end
        if typeof(tbl.ChestEnabled) == "boolean" then cfg.ChestEnabled = tbl.ChestEnabled end
        if typeof(tbl.BoatEnabled) == "boolean" then cfg.BoatEnabled = tbl.BoatEnabled end
        if typeof(tbl.FastAttackEnabled) == "boolean" then cfg.FastAttackEnabled = tbl.FastAttackEnabled end
        if typeof(tbl.NormalFastAttackEnabled) == "boolean" then cfg.NormalFastAttackEnabled = tbl.NormalFastAttackEnabled end
        if tbl.FastAttackTool ~= nil then cfg.FastAttackTool = NormalizeFastAttackTool(tbl.FastAttackTool) end
        if typeof(tbl.BoneFarmEnabled) == "boolean" then cfg.BoneFarmEnabled = tbl.BoneFarmEnabled end
        if typeof(tbl.BoneAutoQuestEnabled) == "boolean" then cfg.BoneAutoQuestEnabled = tbl.BoneAutoQuestEnabled end
        if typeof(tbl.CakePrinceEnabled) == "boolean" then cfg.CakePrinceEnabled = tbl.CakePrinceEnabled end
        if typeof(tbl.FruitAttackEnabled) == "boolean" then cfg.FruitAttackEnabled = tbl.FruitAttackEnabled end
        if typeof(tbl.EspFruitEnabled) == "boolean" then cfg.EspFruitEnabled = tbl.EspFruitEnabled end
        if typeof(tbl.EspEventIslandEnabled) == "boolean" then cfg.EspEventIslandEnabled = tbl.EspEventIslandEnabled end
        if typeof(tbl.EspNpcEnabled) == "boolean" then cfg.EspNpcEnabled = tbl.EspNpcEnabled end
        if typeof(tbl.EspBoatEnabled) == "boolean" then cfg.EspBoatEnabled = tbl.EspBoatEnabled end
        if typeof(tbl.EspPlayerEnabled) == "boolean" then cfg.EspPlayerEnabled = tbl.EspPlayerEnabled end
        if typeof(tbl.EspLocationEnabled) == "boolean" then cfg.EspLocationEnabled = tbl.EspLocationEnabled end
        if typeof(tbl.EspLegendarySwordEnabled) == "boolean" then cfg.EspLegendarySwordEnabled = tbl.EspLegendarySwordEnabled end
        if typeof(tbl.EspHakiColorEnabled) == "boolean" then cfg.EspHakiColorEnabled = tbl.EspHakiColorEnabled end
        if typeof(tbl.EspFlowerEnabled) == "boolean" then cfg.EspFlowerEnabled = tbl.EspFlowerEnabled end
        if typeof(tbl.EspGearEnabled) == "boolean" then cfg.EspGearEnabled = tbl.EspGearEnabled end
        if typeof(tbl.EspBerryEnabled) == "boolean" then cfg.EspBerryEnabled = tbl.EspBerryEnabled end
        if typeof(tbl.EspChestEnabled) == "boolean" then cfg.EspChestEnabled = tbl.EspChestEnabled end
        if typeof(tbl.AutoRaceV4Enabled) == "boolean" then cfg.AutoRaceV4Enabled = tbl.AutoRaceV4Enabled end
    end

    if isfile and readfile and isfile(CONFIG_FILE) then
        local ok, decoded = pcall(function()
            return HttpService:JSONDecode(readfile(CONFIG_FILE))
        end)
        if ok then applyTable(decoded) end
    end

    if typeof(_G.SeaMenuConfig) == "table" then
        applyTable(_G.SeaMenuConfig)
    end

    _G.SeaMenuConfig = cfg
    return cfg
end

local MenuConfig = LoadMenuConfig()

local function SaveMenuConfig()
    if typeof(_G.SeaMenuConfig) ~= "table" then
        _G.SeaMenuConfig = {}
    end
    for k, v in pairs(MenuConfig) do
        _G.SeaMenuConfig[k] = v
    end
    if writefile then
        pcall(function()
            writefile(CONFIG_FILE, HttpService:JSONEncode(MenuConfig))
        end)
    end
end

local function ClearOldGUI()
    local oldNames = {
        "SeaMenu_Gui",
        "Toggle25x25Gui",
        "AxiomTeleportMobBF",
        "AxiomTeleportChestBF",
        "AxiomTeleportFruitBF",
        "RaceV4GUI",
    }

    for _, name in ipairs(oldNames) do
        local oldCore = CoreGui:FindFirstChild(name)
        if oldCore then oldCore:Destroy() end

        if LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") then
            local oldPlayerGui = LocalPlayer.PlayerGui:FindFirstChild(name)
            if oldPlayerGui then oldPlayerGui:Destroy() end
        end
    end
end

ClearOldGUI()

SeaGui = Instance.new("ScreenGui")
SeaGui.Name = "SeaMenu_Gui"
SeaGui.ResetOnSpawn = false
SeaGui.IgnoreGuiInset = true
SeaGui.DisplayOrder = 2147483647
SeaGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SeaGui.Parent = CoreGui

_G.SPEED = math.clamp(tonumber(MenuConfig.Speed) or 200, 100, 340)
_G.BOOST_SPEED = 10000
_G.BOOST_DISTANCE = 100
_G.DOCAO_MOB = math.clamp(MenuConfig.HeightMob, 0, 100)
_G.DOCAO_CHEST = 0
_G.DOCAO_FRUIT = 1
_G.DOXATP = 0
_G.BOAT_SPEED = math.clamp(MenuConfig.BoatSpeed, 100, 500)

MenuConfig.Speed = _G.SPEED
MenuConfig.HeightMob = _G.DOCAO_MOB
MenuConfig.BoatSpeed = _G.BOAT_SPEED
MenuConfig.FastAttackTool = NormalizeFastAttackTool(MenuConfig.FastAttackTool)
MenuConfig.FlyMode = NormalizeFlyMode(MenuConfig.FlyMode)

local FlyMode = MenuConfig.FlyMode
_G.FastAttackTool = MenuConfig.FastAttackTool
_G.FarmQuaiGan = MenuConfig.MobEnabled and true or false
_G.FarmChest = MenuConfig.ChestEnabled and true or false
_G.BayToiTrai = MenuConfig.FruitEnabled and true or false
_G.BoostSpeedBoat = MenuConfig.BoatEnabled and true or false
_G.TuBatV4 = MenuConfig.AutoRaceV4Enabled and true or false
_G.FarmBone = MenuConfig.BoneFarmEnabled and true or false
_G.AutoQuestBone = (MenuConfig.BoneAutoQuestEnabled ~= false)
_G.FarmCakePrince = MenuConfig.CakePrinceEnabled and true or false
_G.EspTrai = MenuConfig.EspFruitEnabled and true or false
_G.EspDaoSKBien = MenuConfig.EspEventIslandEnabled and true or false
_G.EspAVFDealer = MenuConfig.EspNpcEnabled and true or false
_G.EspThuyen = (MenuConfig.EspBoatEnabled ~= false)
_G.BoatESP = _G.EspThuyen
_G.EspPlayer = MenuConfig.EspPlayerEnabled and true or false
_G.EspLocation = MenuConfig.EspLocationEnabled and true or false
_G.EspLegendarySword = MenuConfig.EspLegendarySwordEnabled and true or false
_G.EspHakiColor = MenuConfig.EspHakiColorEnabled and true or false
_G.EspFlower = MenuConfig.EspFlowerEnabled and true or false
_G.EspGear = MenuConfig.EspGearEnabled and true or false
_G.EspBerry = MenuConfig.EspBerryEnabled and true or false
_G.EspChest = MenuConfig.EspChestEnabled and true or false

-- Khai báo trước các hàm ESP ở ngoài để các đoạn UI phía sau gọi được
local SetFruitESPEnabled
local SetEventIslandESPEnabled
local SetNpcESPEnabled

-- ===================================================
-- ĐOẠN 1B: ESP NHIỀU TRÁI, ĐẢO SỰ KIỆN & VÒNG LẶP MÔI TRƯỜNG
-- ===================================================
do
    local cachedFruitHandles = {}
    local cachedEventIslands = {}
    local cachedMyBoatCore = nil
    local cachedAdvancedFruitDealer = nil

    local EventIslandNames = {
        ["Mirage Island"] = true,
        ["Prehistoric Island"] = true,
        ["Kitsune Island"] = true,
        ["Frozen Dimension"] = true,
    }

    local function GetRoot()
        local char = Player.Character
        return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head"))
    end

    SetFruitESPEnabled = function(state)
        _G.EspTrai = state and true or false
        if not _G.EspTrai then
            table.clear(cachedFruitHandles)
            for _, v in ipairs(Workspace:GetChildren()) do
                pcall(function()
                    local handle = v:FindFirstChild("Handle")
                    local esp = handle and handle:FindFirstChild("NameEsp")
                    if esp then esp:Destroy() end
                end)
            end
        end
    end

    SetEventIslandESPEnabled = function(state)
        _G.EspDaoSKBien = state and true or false
        if not _G.EspDaoSKBien then
            table.clear(cachedEventIslands)
            local worldOrigin = Workspace:FindFirstChild("_WorldOrigin")
            local locationsFolder = worldOrigin and worldOrigin:FindFirstChild("Locations")
            if locationsFolder then
                for _, v in ipairs(locationsFolder:GetChildren()) do
                    pcall(function()
                        local esp = v:FindFirstChild("NameEsp")
                        if esp then esp:Destroy() end
                    end)
                end
            end
        end
    end

    SetNpcESPEnabled = function(state)
        _G.EspAVFDealer = state and true or false
        if not _G.EspAVFDealer then
            cachedAdvancedFruitDealer = nil
            local oldAdv = Workspace:FindFirstChild("Adv")
            if oldAdv then oldAdv:Destroy() end
        end
    end

    local function IsWorldFruitModel(obj)
        if not obj then return false end
        if Players:GetPlayerFromCharacter(obj) then return false end
        if obj:IsA("Tool") or obj:IsA("Model") then
            local handle = obj:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                local n = obj.Name:lower()
                if n:find("fruit") or n:find("trái") or n:find("trai") then
                    return true
                end
            end
        end
        return false
    end

    -- 1. ESP Trái ác quỷ
    do
        task.spawn(function()
            while task.wait(0.25) do
                if _G.EspTrai then
                    local list = {}
                    for _, v in ipairs(Workspace:GetChildren()) do
                        pcall(function()
                            if IsWorldFruitModel(v) then
                                table.insert(list, v.Handle)
                            end
                        end)
                    end
                    cachedFruitHandles = list
                else
                    table.clear(cachedFruitHandles)
                end
            end
        end)

        task.spawn(function()
            while task.wait(0.02) do
                if _G.EspTrai and #cachedFruitHandles > 0 then
                    pcall(function()
                        local myRoot = GetRoot()
                        if not myRoot then return end

                        for _, handle in ipairs(cachedFruitHandles) do
                            if handle and handle.Parent then
                                local distMeters = math.floor((myRoot.Position - handle.Position).Magnitude / 10)
                                local bill = handle:FindFirstChild("NameEsp")

                                if not bill then
                                    bill = Instance.new("BillboardGui", handle)
                                    bill.Name = "NameEsp"
                                    bill.Size = UDim2.new(0, 200, 0, 50)
                                    bill.StudsOffset = Vector3.new(0, 4, 0)
                                    bill.AlwaysOnTop = true

                                    local name = Instance.new("TextLabel", bill)
                                    name.Name = "Text"
                                    name.Size = UDim2.new(1, 0, 1, 0)
                                    name.BackgroundTransparency = 1
                                    name.TextSize = 9
                                    name.TextColor3 = Color3.fromRGB(0, 255, 255)
                                    name.TextStrokeTransparency = 0
                                    name.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                                end

                                local textLabel = bill:FindFirstChild("Text")
                                if textLabel then
                                    textLabel.Text = handle.Parent.Name .. "\n" .. distMeters .. " m"
                                end
                            end
                        end
                    end)
                end
            end
        end)
    end

    -- 2. ESP Advanced Fruit Dealer
    do
        task.spawn(function()
            while task.wait(0.2) do
                if _G.EspAVFDealer then
                    local foundDealer = nil
                    local npcs = ReplicatedStorage:FindFirstChild("NPCs")

                    if npcs then
                        for _, v in ipairs(npcs:GetChildren()) do
                            if v.Name == "Advanced Fruit Dealer" then
                                foundDealer = v
                                break
                            end
                        end
                    end

                    cachedAdvancedFruitDealer = foundDealer
                else
                    cachedAdvancedFruitDealer = nil

                    local oldAdv = Workspace:FindFirstChild("Adv")
                    if oldAdv then
                        oldAdv:Destroy()
                    end
                end
            end
        end)

        task.spawn(function()
            while task.wait(0.01) do
                if _G.EspAVFDealer and cachedAdvancedFruitDealer then
                    pcall(function()
                        local myRoot = GetRoot()
                        local dealerRoot = cachedAdvancedFruitDealer:FindFirstChild("HumanoidRootPart")

                        if not myRoot or not dealerRoot then return end

                        local adv = Workspace:FindFirstChild("Adv")

                        if not adv then
                            adv = Instance.new("Part")
                            adv.Name = "Adv"
                            adv.Size = Vector3.new(1, 1, 1)
                            adv.Transparency = 1
                            adv.Anchored = true
                            adv.CanCollide = false
                            adv.CanTouch = false
                            adv.CanQuery = false
                            adv.CFrame = dealerRoot.CFrame
                            adv.Parent = Workspace
                        else
                            adv.CFrame = dealerRoot.CFrame
                        end

                        local distMeters = math.floor((myRoot.Position - dealerRoot.Position).Magnitude / 10)
                        local bill = adv:FindFirstChild("NameEsp")

                        if not bill then
                            bill = Instance.new("BillboardGui", adv)
                            bill.Name = "NameEsp"
                            bill.Size = UDim2.new(0, 200, 0, 50)
                            bill.StudsOffset = Vector3.new(0, 4, 0)
                            bill.AlwaysOnTop = true

                            local text = Instance.new("TextLabel", bill)
                            text.Name = "Text"
                            text.Size = UDim2.new(1, 0, 1, 0)
                            text.BackgroundTransparency = 1
                            text.TextSize = 9
                            text.TextColor3 = Color3.fromRGB(80, 245, 245)
                            text.TextStrokeTransparency = 0
                            text.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                        end

                        local textLabel = bill:FindFirstChild("Text")

                        if textLabel then
                            textLabel.Text = cachedAdvancedFruitDealer.Name .. "\n" .. distMeters .. " m"
                        end
                    end)
                end
            end
        end)
    end

    -- 3. ESP Đảo sự kiện
    do
        task.spawn(function()
            while task.wait(0.25) do
                if _G.EspDaoSKBien then
                    local list = {}
                    local worldOrigin = Workspace:FindFirstChild("_WorldOrigin")
                    local locationsFolder = worldOrigin and worldOrigin:FindFirstChild("Locations")

                    if locationsFolder then
                        for _, v in ipairs(locationsFolder:GetChildren()) do
                            pcall(function()
                                if EventIslandNames[v.Name] then
                                    table.insert(list, v)
                                end
                            end)
                        end
                    end

                    cachedEventIslands = list
                else
                    table.clear(cachedEventIslands)
                end
            end
        end)

        task.spawn(function()
            while task.wait(0.02) do
                if _G.EspDaoSKBien and #cachedEventIslands > 0 then
                    pcall(function()
                        local myRoot = GetRoot()
                        if not myRoot then return end

                        for _, island in ipairs(cachedEventIslands) do
                            if island and island.Parent then
                                local islandPosition = island:IsA("BasePart") and island.Position or island:GetPivot().Position
                                local distMeters = math.floor((myRoot.Position - islandPosition).Magnitude / 10)
                                local bill = island:FindFirstChild("NameEsp")

                                if not bill then
                                    bill = Instance.new("BillboardGui", island)
                                    bill.Name = "NameEsp"
                                    bill.StudsOffset = Vector3.new(0, 5, 0)
                                    bill.Size = UDim2.new(0, 200, 0, 50)
                                    bill.AlwaysOnTop = true

                                    local name = Instance.new("TextLabel", bill)
                                    name.Name = "Text"
                                    name.Size = UDim2.new(1, 0, 1, 0)
                                    name.BackgroundTransparency = 1
                                    name.TextSize = 9
                                    name.TextColor3 = Color3.fromRGB(80, 245, 245)
                                    name.TextStrokeTransparency = 0
                                    name.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                                end

                                local textLabel = bill:FindFirstChild("Text")
                                if textLabel then
                                    textLabel.Text = island.Name .. "\n" .. distMeters .. " m"
                                end
                            end
                        end
                    end)
                end
            end
        end)
    end

    -- 4. ESP Thuyền
    do
        task.spawn(function()
            while task.wait(0.2) do
                local boatEspEnabled = (_G.EspThuyen == true) or (_G.BoatESP == true)
                _G.BoatESP = boatEspEnabled
                if boatEspEnabled then
                    local foundBoatCore = nil

                    pcall(function()
                        local boatsFolder = Workspace:FindFirstChild("Boats")
                        if not boatsFolder then return end

                        for _, boat in ipairs(boatsFolder:GetChildren()) do
                            local isMyBoat = boat.Name:find(Player.Name) ~= nil

                            if not isMyBoat then
                                for _, descendant in ipairs(boat:GetDescendants()) do
                                    if descendant:IsA("ObjectValue") and descendant.Value == Player then
                                        isMyBoat = true
                                        break
                                    elseif descendant:IsA("StringValue") and descendant.Value == Player.Name then
                                        isMyBoat = true
                                        break
                                    end
                                end
                            end

                            if isMyBoat then
                                foundBoatCore = boat.PrimaryPart or boat:FindFirstChild("Hull") or boat:FindFirstChild("Seat") or boat:FindFirstChildOfClass("BasePart")
                                if foundBoatCore then break end
                            end
                        end
                    end)

                    cachedMyBoatCore = foundBoatCore
                else
                    cachedMyBoatCore = nil
                end
            end
        end)

        task.spawn(function()
            while task.wait(0.01) do
                local boatEspEnabled = (_G.EspThuyen == true) or (_G.BoatESP == true)
                if boatEspEnabled and cachedMyBoatCore and cachedMyBoatCore.Parent then
                    pcall(function()
                        local myRoot = GetRoot()
                        if not myRoot then return end

                        local distMeters = math.floor((cachedMyBoatCore.Position - myRoot.Position).Magnitude / 10)
                        local bill = cachedMyBoatCore:FindFirstChild("AxiomBoatESP")

                        if not bill then
                            bill = Instance.new("BillboardGui")
                            bill.Name = "AxiomBoatESP"
                            bill.Size = UDim2.new(0, 200, 0, 50)
                            bill.StudsOffset = Vector3.new(0, 6, 0)
                            bill.AlwaysOnTop = true

                            local txt = Instance.new("TextLabel", bill)
                            txt.Name = "Text"
                            txt.Size = UDim2.new(1, 0, 1, 0)
                            txt.BackgroundTransparency = 1
                            txt.TextSize = 9
                            txt.TextColor3 = Color3.fromRGB(0, 255, 255)
                            txt.TextStrokeTransparency = 0
                            txt.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

                            bill.Parent = cachedMyBoatCore
                        end

                        local textLabel = bill:FindFirstChild("Text")
                        if textLabel then
                            textLabel.Text = "THUYỀN\n" .. distMeters .. " m"
                        end
                    end)
                end
            end
        end)
    end

    -- 5. Vòng lặp môi trường (Ken, Buso, Water, Lighting, HitEffects)
    do
        task.spawn(function()
            while task.wait() do
                pcall(function()
                    if Observation then
                        ReplicatedStorage.Remotes.CommE:FireServer("Ken", true)
                    end
                end)
            end
        end)

        task.spawn(function()
            while task.wait(Sec) do
                pcall(function()
                    if Boud and Player.Character then
                        local _HasBuso = { "HasBuso", "Buso" }

                        if not Player.Character:FindFirstChild(_HasBuso[1]) then
                            ReplicatedStorage.Remotes.CommF_:InvokeServer(_HasBuso[2])
                        end
                    end
                end)
            end
        end)

        task.spawn(function()
            while task.wait(0.5) do
                pcall(function()
                    local waterPlane = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("WaterBase-Plane")

                    if waterPlane then
                        waterPlane.Size = Vector3.new(1000, 112, 1000)
                    end
                end)
            end
        end)

        task.spawn(function()
            while task.wait(2) do
                pcall(function()
                    if Lighting:FindFirstChild("LightingLayers") then Lighting.LightingLayers:Destroy() end
                    if Lighting:FindFirstChild("SeaTerrorCC") then Lighting.SeaTerrorCC:Destroy() end
                    if Lighting:FindFirstChild("FantasySky") then Lighting.FantasySky:Destroy() end

                    Lighting.FogEnd = 9e9
                    Lighting.GlobalShadows = false
                end)
            end
        end)

        do
            local HitEffects = { "SlashHit", "CurvedRing", "SwordSlash", "SlashTail" }
            task.spawn(function()
                while task.wait(Sec) do
                    if DestroyHit then
                        pcall(function()
                            local worldOrigin = Workspace:FindFirstChild("_WorldOrigin")

                            if worldOrigin then
                                for _, v in pairs(worldOrigin:GetChildren()) do
                                    if table.find(HitEffects, v.Name) then
                                        v:Destroy()
                                    end
                                end
                            end
                        end)
                    end
                end
            end)
        end
    end
end

-- ===================================================
-- ĐOẠN 1C: ESP MỞ RỘNG (DÙNG _G, 10 STUD = 1 M)
-- ===================================================
_G.EspPlayer = _G.EspPlayer or false
_G.EspLocation = _G.EspLocation or false
_G.EspLegendarySword = _G.EspLegendarySword or false
_G.EspHakiColor = _G.EspHakiColor or false
_G.EspFlower = _G.EspFlower or false
_G.EspGear = _G.EspGear or false
_G.EspBerry = _G.EspBerry or false
_G.EspChest = _G.EspChest or false

local ESP_TAG_SUFFIX = "_NhatEsp"

local function RoundStudToMeter(studDistance)
    return math.round((tonumber(studDistance) or 0) / 10)
end

local function GetEspOriginPos()
    local char = LocalPlayer and LocalPlayer.Character
    local head = char and char:FindFirstChild("Head")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local part = head or root
    return part and part.Position or nil
end

local function CreateEspBillboard(parent, adornee, textColor, textSize)
    local bill = Instance.new("BillboardGui")
    bill.Name = "NameEsp" .. ESP_TAG_SUFFIX
    bill.ExtentsOffset = Vector3.new(0, 1, 0)
    bill.Size = UDim2.new(1, 200, 1, 30)
    bill.Adornee = adornee
    bill.AlwaysOnTop = true
    bill.Parent = parent

    local label = Instance.new("TextLabel")
    label.Name = "TextLabel"
    label.Font = Enum.Font.Code
    label.TextSize = textSize or 14
    label.TextWrapped = true
    label.Size = UDim2.new(1, 0, 1, 0)
    label.TextYAlignment = Enum.TextYAlignment.Top
    label.BackgroundTransparency = 1
    label.TextStrokeTransparency = 0.5
    label.TextColor3 = textColor
    label.Parent = bill

    return bill, label
end

EspPly = function()
    local originPos = GetEspOriginPos()
    for _, v in ipairs(Players:GetPlayers()) do
        pcall(function()
            local char = v.Character
            local head = char and char:FindFirstChild("Head")
            if not head then return end

            local espName = "NameEsp" .. ESP_TAG_SUFFIX
            local existing = head:FindFirstChild(espName)

            if _G.EspPlayer then
                local distM = originPos and RoundStudToMeter((originPos - head.Position).Magnitude) or 0
                local hum = char:FindFirstChildOfClass("Humanoid")
                local hpPercent = (hum and hum.MaxHealth > 0) and math.round(hum.Health * 100 / hum.MaxHealth) or 100

                if not existing then
                    local _, label = CreateEspBillboard(
                        head,
                        head,
                        (v.Team == LocalPlayer.Team) and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(255, 50, 50),
                        14
                    )
                    label.Text = string.format("%s\n%d M", v.Name, distM)
                else
                    local label = existing:FindFirstChild("TextLabel")
                    if label then
                        label.TextColor3 = (v.Team == LocalPlayer.Team) and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(255, 50, 50)
                        label.Text = string.format("%s | %d M\nHealth : %d%%", v.Name, distM, hpPercent)
                    end
                end
            elseif existing then
                existing:Destroy()
            end
        end)
    end
end

LocationEsp = function()
    local originPos = GetEspOriginPos()
    local worldOrigin = Workspace:FindFirstChild("_WorldOrigin")
    local locations = worldOrigin and worldOrigin:FindFirstChild("Locations")
    if not locations then return end

    local espName = "NameEsp" .. ESP_TAG_SUFFIX
    for _, v in ipairs(locations:GetChildren()) do
        pcall(function()
            local existing = v:FindFirstChild(espName)
            if _G.EspLocation then
                if v.Name ~= "Sea" and v:IsA("BasePart") then
                    local distM = originPos and RoundStudToMeter((originPos - v.Position).Magnitude) or 0
                    if not existing then
                        local _, label = CreateEspBillboard(v, v, Color3.fromRGB(98, 252, 252), 14)
                        label.Text = string.format("%s\n%d M", v.Name, distM)
                    else
                        local label = existing:FindFirstChild("TextLabel")
                        if label then
                            label.Text = string.format("%s\n%d M", v.Name, distM)
                        end
                    end
                end
            elseif existing then
                existing:Destroy()
            end
        end)
    end
end

LegenSword = function()
    local originPos = GetEspOriginPos()
    local espName = "NameEsp" .. ESP_TAG_SUFFIX

    if _G.EspLegendarySword then
        local npcs = ReplicatedStorage:FindFirstChild("NPCs")
        if not npcs then return end

        for _, v in ipairs(npcs:GetChildren()) do
            if v.Name == "Legendary Sword Dealer" and v:FindFirstChild("HumanoidRootPart") then
                local part = Workspace:FindFirstChild("Lgd")
                if not part then
                    part = Instance.new("Part")
                    part.Name = "Lgd"
                    part.Transparency = 1
                    part.Size = Vector3.new(1, 1, 1)
                    part.Anchored = true
                    part.CanCollide = false
                    part.Parent = Workspace
                end
                part.CFrame = v.HumanoidRootPart.CFrame

                local distM = originPos and RoundStudToMeter((originPos - v.HumanoidRootPart.Position).Magnitude) or 0
                local existing = part:FindFirstChild(espName)
                if not existing then
                    local _, label = CreateEspBillboard(part, part, Color3.fromRGB(80, 245, 245), 14)
                    label.Text = string.format("%s\n%d M", v.Name, distM)
                else
                    local label = existing:FindFirstChild("TextLabel")
                    if label then
                        label.Text = string.format("%s\n%d M", v.Name, distM)
                    end
                end
            end
        end
    else
        local oldPart = Workspace:FindFirstChild("Lgd")
        if oldPart then
            oldPart:Destroy()
        end
    end
end

HakiClorEsp = function()
    local originPos = GetEspOriginPos()
    local espName = "NameEsp" .. ESP_TAG_SUFFIX

    if _G.EspHakiColor then
        local npcs = ReplicatedStorage:FindFirstChild("NPCs")
        if not npcs then return end

        for _, v in ipairs(npcs:GetChildren()) do
            if v.Name == "Barista Cousin" and v:FindFirstChild("HumanoidRootPart") then
                local part = Workspace:FindFirstChild("Gay")
                if not part then
                    part = Instance.new("Part")
                    part.Name = "Gay"
                    part.Transparency = 1
                    part.Size = Vector3.new(1, 1, 1)
                    part.Anchored = true
                    part.CanCollide = false
                    part.Parent = Workspace
                end
                part.CFrame = v.HumanoidRootPart.CFrame

                local distM = originPos and RoundStudToMeter((originPos - v.HumanoidRootPart.Position).Magnitude) or 0
                local existing = part:FindFirstChild(espName)
                if not existing then
                    local _, label = CreateEspBillboard(part, part, Color3.fromRGB(80, 245, 245), 14)
                    label.Text = string.format("%s\n%d M", v.Name, distM)
                else
                    local label = existing:FindFirstChild("TextLabel")
                    if label then
                        label.Text = string.format("%s\n%d M", v.Name, distM)
                    end
                end
            end
        end
    else
        local oldPart = Workspace:FindFirstChild("Gay")
        if oldPart then
            oldPart:Destroy()
        end
    end
end

flowerEsp = function()
    local originPos = GetEspOriginPos()
    local espName = "NameEsp" .. ESP_TAG_SUFFIX

    for _, v in ipairs(Workspace:GetChildren()) do
        pcall(function()
            if v.Name == "Flower2" or v.Name == "Flower1" then
                local existing = v:FindFirstChild(espName)
                if _G.EspFlower then
                    local pos = v:IsA("BasePart") and v.Position or v:GetPivot().Position
                    local distM = originPos and RoundStudToMeter((originPos - pos).Magnitude) or 0
                    local displayName = (v.Name == "Flower1") and "Blue Flower" or "Red Flower"

                    if not existing then
                        local _, label = CreateEspBillboard(v, v, Color3.fromRGB(88, 214, 252), 14)
                        label.Text = string.format("%s\n%d M", displayName, distM)
                    else
                        local label = existing:FindFirstChild("TextLabel")
                        if label then
                            label.Text = string.format("%s\n%d M", displayName, distM)
                        end
                    end
                elseif existing then
                    existing:Destroy()
                end
            end
        end)
    end
end

gearEsp = function()
    local originPos = GetEspOriginPos()
    local espName = "NameEsp" .. ESP_TAG_SUFFIX
    local map = Workspace:FindFirstChild("Map")
    local mystic = map and map:FindFirstChild("MysticIsland")
    if not mystic then return end

    for _, v in ipairs(mystic:GetDescendants()) do
        pcall(function()
            if v.Name == "Part" and v:IsA("BasePart") and v.Material == Enum.Material.Neon then
                local existing = v:FindFirstChild(espName)
                if _G.EspGear then
                    local distM = originPos and RoundStudToMeter((originPos - v.Position).Magnitude) or 0
                    if not existing then
                        local _, label = CreateEspBillboard(v, v, Color3.fromRGB(80, 245, 245), 14)
                        label.Text = string.format("Gear\n%d M", distM)
                    else
                        local label = existing:FindFirstChild("TextLabel")
                        if label then
                            label.Text = string.format("Gear\n%d M", distM)
                        end
                    end
                elseif existing then
                    existing:Destroy()
                end
            end
        end)
    end
end

berriesEsp = function()
    local originPos = GetEspOriginPos()
    local espName = "NameEsp" .. ESP_TAG_SUFFIX

    if _G.EspBerry then
        local activeNames = {}
        local berryBushes = CollectionService:GetTagged("BerryBush")

        for _, bush in ipairs(berryBushes) do
            pcall(function()
                if not bush.Parent then return end
                local bushPos = bush.Parent:GetPivot().Position
                for _, berryName in pairs(bush:GetAttributes()) do
                    if berryName then
                        local partName = "BerryEspPart_" .. tostring(berryName) .. "_" .. tostring(bushPos)
                        activeNames[partName] = true

                        local part = Workspace:FindFirstChild(partName)
                        if not part then
                            part = Instance.new("Part")
                            part.Name = partName
                            part.Transparency = 1
                            part.Size = Vector3.new(1, 1, 1)
                            part.Anchored = true
                            part.CanCollide = false
                            part.CFrame = CFrame.new(bushPos)
                            part.Parent = Workspace
                        end

                        local distM = originPos and RoundStudToMeter((originPos - bushPos).Magnitude) or 0
                        local existing = part:FindFirstChild(espName)
                        if not existing then
                            local _, label = CreateEspBillboard(part, part, Color3.fromRGB(80, 245, 245), 14)
                            label.Text = string.format("[%s] %d M", tostring(berryName), distM)
                        else
                            local label = existing:FindFirstChild("TextLabel")
                            if label then
                                label.Text = string.format("[%s] %d M", tostring(berryName), distM)
                            end
                        end
                    end
                end
            end)
        end

        for _, obj in ipairs(Workspace:GetChildren()) do
            if obj:IsA("Part") and obj.Name:match("^BerryEspPart_") and not activeNames[obj.Name] then
                obj:Destroy()
            end
        end
    else
        for _, obj in ipairs(Workspace:GetChildren()) do
            if obj:IsA("Part") and obj.Name:match("^BerryEspPart_") then
                obj:Destroy()
            end
        end
    end
end

ChestEsp = function()
    local originPos = GetEspOriginPos()
    local espName = "NameEsp" .. ESP_TAG_SUFFIX
    local chests = CollectionService:GetTagged("_ChestTagged")

    for _, chest in ipairs(chests) do
        pcall(function()
            local attach = chest:FindFirstChild("ChestEspAttachment" .. ESP_TAG_SUFFIX)
            if _G.EspChest and originPos then
                local chestPos = chest:GetPivot().Position
                if not attach then
                    attach = Instance.new("Attachment")
                    attach.Name = "ChestEspAttachment" .. ESP_TAG_SUFFIX
                    attach.Position = Vector3.new(0, 3, 0)
                    attach.Parent = chest

                    local _, label = CreateEspBillboard(attach, attach, Color3.fromRGB(80, 245, 245), 14)
                    local distM = RoundStudToMeter((chestPos - originPos).Magnitude)
                    local chestName = chest.Name:gsub("Label", "")
                    label.Text = string.format("[%s] %d M", chestName, distM)
                else
                    local bill = attach:FindFirstChild(espName)
                    local label = bill and bill:FindFirstChild("TextLabel")
                    if label then
                        local distM = RoundStudToMeter((chestPos - originPos).Magnitude)
                        local chestName = chest.Name:gsub("Label", "")
                        label.Text = string.format("[%s] %d M", chestName, distM)
                    end
                end
            elseif attach then
                attach:Destroy()
            end
        end)
    end
end

task.spawn(function()
    while task.wait(0.2) do
        if _G.EspPlayer then pcall(EspPly) end
        if _G.EspLocation then pcall(LocationEsp) end
        if _G.EspLegendarySword then pcall(LegenSword) end
        if _G.EspHakiColor then pcall(HakiClorEsp) end
        if _G.EspFlower then pcall(flowerEsp) end
        if _G.EspGear then pcall(gearEsp) end
        if _G.EspBerry then pcall(berriesEsp) end
        if _G.EspChest then pcall(ChestEsp) end
    end
end)

-- ===================================================
-- ĐOẠN 2A: ĐIỀU KHIỂN BAY (TWEEN / LERP), BEAM & TÌM MỤC TIÊU CƠ BẢN
-- ===================================================
local TargetMob=nil
local TargetChest=nil
local TargetFruit=nil
local TempleFlyConnection=nil
local BodyVelocity=nil
local NoclipConnection=nil
local IgnoredChests=setmetatable({},{__mode="k"})
local TouchTimer=0
local SEARCH_MOB_DISTANCE=1500
local BOOST_DISTANCE=100
local BOOST_SPEED=5000

-- Biến trạng thái dùng chung với Đoạn 2B (Farm Bone)
local BoneBatBring=false
local BoneCurrentMons={}
local BoneLockedMobName=nil
local BoneLastQuestTime=0
local BoneActiveTargetCF=nil

local ActiveFlyTween=nil
local ActiveFlyTweenGoalPos=nil
local IsBoostingNearTween=false

local function CancelActiveFlyTween()
    IsBoostingNearTween=false
    if ActiveFlyTween then
        pcall(function() ActiveFlyTween:Cancel() end)
        ActiveFlyTween:Destroy()
        ActiveFlyTween=nil
    end
    ActiveFlyTweenGoalPos=nil
end

local function PlayTweenToTarget(root,targetCFrame,speed)
    if not root or not root.Parent then return end
    if ActiveFlyTween then
        pcall(function() ActiveFlyTween:Cancel() end)
        ActiveFlyTween:Destroy()
        ActiveFlyTween=nil
    end

    local targetPos=targetCFrame.Position
    local distance=(root.Position-targetPos).Magnitude
    local safeSpeed=math.max(tonumber(speed) or 200,1)
    local duration=math.max(distance/safeSpeed,0.01)
    local tweenInfo=TweenInfo.new(duration,Enum.EasingStyle.Linear,Enum.EasingDirection.Out)

    ActiveFlyTweenGoalPos=targetPos
    ActiveFlyTween=TweenService:Create(root,tweenInfo,{CFrame=targetCFrame})

    local currentTween=ActiveFlyTween
    currentTween.Completed:Connect(function()
        if ActiveFlyTween==currentTween then
            ActiveFlyTween=nil
            ActiveFlyTweenGoalPos=nil
        end
    end)

    currentTween:Play()
end

local function GetRoot()
    local Character=LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local function EnableAntiGravity(root)
    if not BodyVelocity or BodyVelocity.Parent~=root then
        if BodyVelocity then
            BodyVelocity:Destroy()
        end
        BodyVelocity=Instance.new("BodyVelocity")
        BodyVelocity.Name="AxiomHover"
        BodyVelocity.Velocity=Vector3.zero
        BodyVelocity.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
        BodyVelocity.P=12500
        BodyVelocity.Parent=root
    end

    local Character=LocalPlayer.Character
    local Humanoid=Character and Character:FindFirstChildOfClass("Humanoid")
    if Humanoid and Humanoid.Sit then
        Humanoid.Sit=false
        if Humanoid.SeatPart then
            Humanoid.SeatPart=nil
        end
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end

local function DisableAntiGravity()
    if BodyVelocity then
        BodyVelocity:Destroy()
        BodyVelocity=nil
    end
end

local function HasActiveFlyTask()
    return (_G.FarmQuaiGan == true)
        or (_G.FarmChest == true)
        or (_G.BayToiTrai == true)
        or (_G.FarmBone == true)
        or (_G.FarmCakePrince == true)
        or (TempleFlyConnection ~= nil)
end


local function EnableNoclip()
    if not NoclipConnection then
        NoclipConnection=RunService.Stepped:Connect(function()
            if HasActiveFlyTask() and LocalPlayer.Character then
                for _,part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide=false
                    end
                end
            end
        end)
    end
end

local function DisableNoclip()
    if NoclipConnection and not HasActiveFlyTask() then
        NoclipConnection:Disconnect()
        NoclipConnection=nil
    end
end

local function GetFlySpeedForDistance(distance)
    local baseSpeed=tonumber(_G.SPEED) or 200
    local boostDist=tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE
    local boostSpd=tonumber(_G.BOOST_SPEED) or BOOST_SPEED
    if distance<=boostDist then
        return boostSpd
    end
    return baseSpeed
end

-- Sửa StepFlyToCFrame để Tween không bị reset liên tục khi mục tiêu nhích nhẹ:
local function StepFlyToCFrame(root, targetCFrame, deltaTime, customSpeed)
    if not root or not root.Parent then return end

    local currentPos = root.Position
    local targetPos = targetCFrame.Position
    local offset = targetPos - currentPos
    local distance = offset.Magnitude
    local boostDist = tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE
    local boostSpd = tonumber(_G.BOOST_SPEED) or BOOST_SPEED
    local sliderSpeed = customSpeed or (tonumber(_G.SPEED) or 200)
    local shouldBoost = (distance <= boostDist)

    if distance <= 0.5 then
        CancelActiveFlyTween()
        root.CFrame = targetCFrame
        return
    end

    if FlyMode == "Tween" then
        local activeSpeed = shouldBoost and boostSpd or sliderSpeed
        local targetMoved = (not ActiveFlyTweenGoalPos) or ((ActiveFlyTweenGoalPos - targetPos).Magnitude > 3)

        if targetMoved then
            IsBoostingNearTween = shouldBoost
            PlayTweenToTarget(root, targetCFrame, activeSpeed)
        elseif shouldBoost and not IsBoostingNearTween then
            IsBoostingNearTween = true
            PlayTweenToTarget(root, targetCFrame, boostSpd)
        elseif (not ActiveFlyTween) or (ActiveFlyTween.PlaybackState ~= Enum.PlaybackState.Playing) then
            IsBoostingNearTween = shouldBoost
            PlayTweenToTarget(root, targetCFrame, activeSpeed)
        end
    else
        CancelActiveFlyTween()
        local speed = shouldBoost and boostSpd or sliderSpeed
        local step = speed * deltaTime
        if step >= distance then
            root.CFrame = targetCFrame
        else
            local nextPos = currentPos + offset.Unit * step
            root.CFrame = (targetCFrame - targetPos) + nextPos
        end
    end
end

-- Sửa vòng lặp tốc độ thuyền ở Đoạn 2A:
task.spawn(function()
    while task.wait(0.01) do
        if _G.BoostSpeedBoat then
            pcall(function()
                local boatsFolder = Workspace:FindFirstChild("Boats")
                if boatsFolder then
                    for _, v in pairs(boatsFolder:GetDescendants()) do
                        local VehicleSeat = v:FindFirstChild("VehicleSeat")
                        if VehicleSeat then
                            VehicleSeat.MaxSpeed = tonumber(_G.BOAT_SPEED) or 450
                            VehicleSeat.Torque = 0.15
                            VehicleSeat.TurnSpeed = 3
                            VehicleSeat.HeadsUpDisplay = true
                        end
                    end
                end
            end)
        end
    end
end)

local TargetBeam=nil
local TargetBeamAttachment=nil
local TargetBeamTargetAttachment=nil

local function RemoveTargetBeam()
    if TargetBeam then TargetBeam:Destroy(); TargetBeam=nil end
    if TargetBeamAttachment then TargetBeamAttachment:Destroy(); TargetBeamAttachment=nil end
    if TargetBeamTargetAttachment then TargetBeamTargetAttachment:Destroy(); TargetBeamTargetAttachment=nil end
end

local function UpdateTargetBeam(Target)
    RemoveTargetBeam()

    local Character=LocalPlayer.Character
    local Root=Character and Character:FindFirstChild("HumanoidRootPart")
    if not Root or not Target or not Target.Parent then return end

    local TargetPart
    if Target:IsA("BasePart") then
        TargetPart=Target
    elseif Target:IsA("Model") then
        TargetPart=Target:FindFirstChild("HumanoidRootPart") or Target.PrimaryPart or Target:FindFirstChildOfClass("BasePart")
    end
    if not TargetPart then return end

    TargetBeamAttachment=Instance.new("Attachment")
    TargetBeamAttachment.Name="AxiomTargetAttachment"
    TargetBeamAttachment.Parent=Root

    TargetBeamTargetAttachment=Instance.new("Attachment")
    TargetBeamTargetAttachment.Name="AxiomTargetAttachment"
    TargetBeamTargetAttachment.Parent=TargetPart

    TargetBeam=Instance.new("Beam")
    TargetBeam.Name="AxiomTargetBeam"
    TargetBeam.Attachment0=TargetBeamAttachment
    TargetBeam.Attachment1=TargetBeamTargetAttachment
    TargetBeam.FaceCamera=true
    TargetBeam.Width0=0.25
    TargetBeam.Width1=0.25
    TargetBeam.Color=ColorSequence.new(Color3.fromRGB(0,170,255))
    TargetBeam.Transparency=NumberSequence.new(0.15)
    TargetBeam.LightEmission=1
    TargetBeam.LightInfluence=0
    TargetBeam.Parent=Root
end

local function IsBloxFruitsMob(Model)
    if not Model or not Model:IsA("Model") then return false end
    if Players:GetPlayerFromCharacter(Model) then return false end

    local Humanoid=Model:FindFirstChildOfClass("Humanoid")
    local Root=Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart
    if not Humanoid or not Root or Humanoid.Health<=0 then return false end
    if Model.Parent and Model.Parent.Name=="Enemies" then return true end

    local name=Model.Name:lower()
    if name:find("quest") or name:find("giver") or name:find("merchant") or name:find("dealer") or name:find("title") or name:find("blox fruit") then return false end
    if Model:FindFirstChild("Dialogue") or Model:FindFirstChild("Quest") or Model:FindFirstChildOfClass("Dialog") then return false end

    return true
end

local function FindNearestMob()
    local MyRoot=GetRoot()
    if not MyRoot then return nil end

    local Nearest=nil
    local NearestDistance=SEARCH_MOB_DISTANCE
    local EnemiesFolder=Workspace:FindFirstChild("Enemies")
    local MobList=EnemiesFolder and EnemiesFolder:GetChildren() or Workspace:GetChildren()

    for _,Object in ipairs(MobList) do
        if IsBloxFruitsMob(Object) then
            local Root=Object:FindFirstChild("HumanoidRootPart") or Object.PrimaryPart
            if Root then
                local Distance=(Root.Position-MyRoot.Position).Magnitude
                if Distance<NearestDistance then Nearest=Object; NearestDistance=Distance end
            end
        end
    end

    if not Nearest and EnemiesFolder then
        for _,Object in ipairs(Workspace:GetChildren()) do
            if Object~=EnemiesFolder and IsBloxFruitsMob(Object) then
                local Root=Object:FindFirstChild("HumanoidRootPart") or Object.PrimaryPart
                if Root then
                    local Distance=(Root.Position-MyRoot.Position).Magnitude
                    if Distance<NearestDistance then Nearest=Object; NearestDistance=Distance end
                end
            end
        end
    end

    return Nearest
end

local function FindNearestTaggedChest()
    local MyRoot=GetRoot()
    if not MyRoot then return nil end

    local Position=MyRoot.Position
    local Distance,Nearest=math.huge,nil
    local Chests=CollectionService:GetTagged("_ChestTagged")

    for i=1,#Chests do
        local Chest=Chests[i]
        if Chest and Chest.Parent and not IgnoredChests[Chest] and not Chest:GetAttribute("IsDisabled") then
            if not SelectedIsland or Chest:IsDescendantOf(SelectedIsland) then
                local Magnitude=(Chest:GetPivot().Position-Position).Magnitude
                if Magnitude<Distance then
                    Distance=Magnitude
                    Nearest=Chest
                end
            end
        end
    end

    return Nearest
end

local function FindNearestFruit()
    local MyRoot=GetRoot()
    if not MyRoot then return nil end

    local Nearest=nil
    local NearestDistance=math.huge

    for _,x1 in pairs(Workspace:GetChildren()) do
        if string.find(x1.Name,"Fruit") then
            local Handle=x1:FindFirstChild("Handle")
            if Handle and Handle:IsA("BasePart") then
                local Distance=(Handle.Position-MyRoot.Position).Magnitude
                if Distance<NearestDistance then
                    NearestDistance=Distance
                    Nearest=Handle
                end
            end
        end
    end

    return Nearest
end

--// KHỐI BRING QUÁI DÙNG CHUNG (ĐẶT GẦN ĐẦU CODE)
_G.BatBring = _G.BatBring or false
_G.Pham_Vi_Bring = tonumber(_G.Pham_Vi_Bring) or 1000
_G.Bring_Speed = tonumber(_G.Bring_Speed) or 700
_G.So_Luong_Mon = tonumber(_G.So_Luong_Mon) or tonumber(_G.SoLuongMon) or 1
if _G.Gom_Tat_Ca_QuAI == nil then
    _G.Gom_Tat_Ca_QuAI = (_G.GomTatCaQuai ~= false)
end

local BringAnchorMobs = {}
local BringLockedMobName = nil
local BONE_TU_DONG_DOI_MON = (_G.TuDongDoiMon ~= false)

local function HasNetworkOwnership(part)
    if isnetworkowner then
        local ok, res = pcall(function() return isnetworkowner(part) end)
        if ok then return res end
    end
    return part.ReceiveAge == 0 and not part.Anchored and part.AssemblyLinearVelocity.Magnitude > 0
end

local function DisableMobCollision(mob)
    for _, part in ipairs(mob:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
        end
    end
end

local function GetAliveEnemiesList(enemiesFolder)
    local list = {}
    for _, enemy in ipairs(enemiesFolder:GetChildren()) do
        if IsBloxFruitsMob(enemy) and enemy:FindFirstChild("HumanoidRootPart") then
            table.insert(list, enemy)
        end
    end
    return list
end

local function IsBringNameUsed(name, ignoreIndex)
    for idx, mon in ipairs(BringAnchorMobs) do
        if idx ~= ignoreIndex and IsBloxFruitsMob(mon) and mon.Name == name then
            return true
        end
    end
    return false
end

local function GetNearestNewBringMon(ignoreIndex)
    local myRoot = GetRoot()
    local enemiesFolder = Workspace:FindFirstChild("Enemies")
    if not myRoot or not enemiesFolder then return nil end

    local closest = nil
    local closestDist = math.huge
    for _, enemy in ipairs(enemiesFolder:GetChildren()) do
        if BringLockedMobName and enemy.Name ~= BringLockedMobName then
            continue
        end
        local root = enemy:FindFirstChild("HumanoidRootPart")
        if root and IsBloxFruitsMob(enemy) and not IsBringNameUsed(enemy.Name, ignoreIndex) then
            local dist = (root.Position - myRoot.Position).Magnitude
            if dist < closestDist then
                closestDist = dist
                closest = enemy
            end
        end
    end
    return closest
end

local function GetCloserBringMon(currentMon, ignoreIndex)
    local myRoot = GetRoot()
    local enemiesFolder = Workspace:FindFirstChild("Enemies")
    if not myRoot or not enemiesFolder then return nil end
    if not IsBloxFruitsMob(currentMon) then
        return GetNearestNewBringMon(ignoreIndex)
    end
    local currentRoot = currentMon:FindFirstChild("HumanoidRootPart")
    if not currentRoot then return nil end

    local currentDist = (currentRoot.Position - myRoot.Position).Magnitude
    local closest = nil
    local closestDist = currentDist
    for _, enemy in ipairs(enemiesFolder:GetChildren()) do
        if enemy ~= currentMon then
            if BringLockedMobName and enemy.Name ~= BringLockedMobName then
                continue
            end
            local root = enemy:FindFirstChild("HumanoidRootPart")
            if root and IsBloxFruitsMob(enemy) and not IsBringNameUsed(enemy.Name, ignoreIndex) then
                local dist = (root.Position - myRoot.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    closest = enemy
                end
            end
        end
    end
    return closest
end

local function UpdateBringAnchorMobs()
    local soLuongMon = tonumber(_G.So_Luong_Mon) or 1
    for idx = 1, soLuongMon do
        local mon = BringAnchorMobs[idx]
        if not IsBloxFruitsMob(mon) then
            BringAnchorMobs[idx] = GetNearestNewBringMon(idx)
        elseif BONE_TU_DONG_DOI_MON then
            local closer = GetCloserBringMon(mon, idx)
            if closer then
                BringAnchorMobs[idx] = closer
            end
        end
    end
    for idx = #BringAnchorMobs, soLuongMon + 1, -1 do
        BringAnchorMobs[idx] = nil
    end
    for idx = 1, soLuongMon do
        if not BringAnchorMobs[idx] then
            BringAnchorMobs[idx] = GetNearestNewBringMon(idx)
        end
    end
    return BringAnchorMobs
end

function ResetBringState(lockName)
    _G.BatBring = false
    BringLockedMobName = lockName
    table.clear(BringAnchorMobs)
end

local function BringEnemiesStep()
    if not _G.BatBring or TempleFlyConnection then return end
    local enemiesFolder = Workspace:FindFirstChild("Enemies")
    if not enemiesFolder then return end

    local myRoot = GetRoot()
    if not myRoot then return end

    local aliveMobs = GetAliveEnemiesList(enemiesFolder)
    local onlyOneMob = (#aliveMobs == 1)
    local mons = UpdateBringAnchorMobs()
    if #mons == 0 and not onlyOneMob then return end

    local aboveHeight = tonumber(_G.DOCAO_MOB) or 20
    local bringRange = tonumber(_G.Pham_Vi_Bring) or 1000
    local bringSpeed = tonumber(_G.Bring_Speed) or 700
    local gomTatCa = (_G.Gom_Tat_Ca_QuAI ~= false)

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
        end

        local targets = {}
        for idx, mon in ipairs(mons) do
            if IsBloxFruitsMob(mon) then
                local root = mon:FindFirstChild("HumanoidRootPart")
                local hum = mon:FindFirstChildOfClass("Humanoid")
                if root and hum then
                    table.insert(targets, {
                        Index = idx,
                        Enemy = mon,
                        Root = root,
                        Humanoid = hum,
                        Position = root.Position,
                    })
                end
            end
        end

        if onlyOneMob then
            local lastMob = aliveMobs[1]
            local lastHum = lastMob:FindFirstChildOfClass("Humanoid")
            local lastRoot = lastMob:FindFirstChild("HumanoidRootPart")
            if lastHum and lastRoot and lastHum.Health > 0 then
                local lastPos = myRoot.Position - Vector3.new(0, aboveHeight, 0)
                local dist = (lastRoot.Position - lastPos).Magnitude
                DisableMobCollision(lastMob)
                lastHum.WalkSpeed = 0
                lastHum.JumpPower = 0
                if HasNetworkOwnership(lastRoot) then
                    local alpha = math.min((bringSpeed * (1 / 20)) / math.max(dist, 0.001), 1)
                    lastRoot.CFrame = lastRoot.CFrame:Lerp(CFrame.new(lastPos), alpha)
                end
            end
            return
        end

        if #targets == 0 then return end

        local groups = {}
        for idx = 1, #targets do
            groups[idx] = {}
        end

        for _, enemy in ipairs(enemiesFolder:GetChildren()) do
            local isTarget = false
            for _, t in ipairs(targets) do
                if enemy == t.Enemy then isTarget = true; break end
            end
            if not isTarget and IsBloxFruitsMob(enemy) then
                local root = enemy:FindFirstChild("HumanoidRootPart")
                local hum = enemy:FindFirstChildOfClass("Humanoid")
                if root and hum then
                    local closestTarget = nil
                    local closestDist = math.huge
                    for _, t in ipairs(targets) do
                        local d = (root.Position - t.Position).Magnitude
                        if d < closestDist then
                            closestDist = d
                            closestTarget = t
                        end
                    end
                    if closestTarget and closestDist <= bringRange then
                        if gomTatCa or enemy.Name == closestTarget.Enemy.Name then
                            table.insert(groups[closestTarget.Index], { Enemy = enemy, Humanoid = hum, Root = root })
                        end
                    end
                end
            end
        end

        for idx, group in ipairs(groups) do
            local target = targets[idx]
            if target and target.Root and target.Humanoid and target.Humanoid.Health > 0 then
                local anchorDest = (idx == 1)
                    and (myRoot.Position - Vector3.new(0, aboveHeight, 0))
                    or target.Position

                for _, data in ipairs(group) do
                    local enemy, hum, root = data.Enemy, data.Humanoid, data.Root
                    if enemy and hum and root and hum.Health > 0 then
                        local dist = (root.Position - anchorDest).Magnitude
                        DisableMobCollision(enemy)
                        hum.WalkSpeed = 0
                        hum.JumpPower = 0
                        if HasNetworkOwnership(root) then
                            local alpha = math.min((bringSpeed * (1 / 20)) / math.max(dist, 0.001), 1)
                            root.CFrame = root.CFrame:Lerp(CFrame.new(anchorDest), alpha)
                        end
                    end
                end

                DisableMobCollision(target.Enemy)
                target.Humanoid.WalkSpeed = 0
                target.Humanoid.JumpPower = 0
                if idx == 1 and HasNetworkOwnership(target.Root) then
                    local distAnchor = (target.Root.Position - anchorDest).Magnitude
                    local alphaAnchor = math.min((bringSpeed * (1 / 20)) / math.max(distAnchor, 0.001), 1)
                    target.Root.CFrame = target.Root.CFrame:Lerp(CFrame.new(anchorDest), alphaAnchor)
                end
            end
        end
    end) 
end 

task.spawn(function()
    while task.wait(1 / 20) do
        if _G.BatBring and not TempleFlyConnection then
            BringEnemiesStep()
        end
    end
end)

-- ===================================================
-- ĐOẠN 3A: NÚT BẬT MENU & MAINMENU
-- ===================================================
local ToggleBtn=Instance.new("ImageButton",SeaGui)
ToggleBtn.Size=UDim2.new(0,40,0,40)
ToggleBtn.Position=UDim2.new(0.015,0,0.2,0)
ToggleBtn.BackgroundColor3=Color3.fromRGB(15,25,35)
ToggleBtn.BackgroundTransparency=0.2
ToggleBtn.Draggable=true
ToggleBtn.ClipsDescendants=true
ToggleBtn.Image="rbxassetid://124416354048134"

Instance.new("UICorner",ToggleBtn).CornerRadius=UDim.new(1,0)

local toggleStroke=Instance.new("UIStroke",ToggleBtn)
toggleStroke.Thickness=1.5
toggleStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
toggleStroke.LineJoinMode=Enum.LineJoinMode.Round
toggleStroke.Color=Color3.fromRGB(255,255,255)

local toggleGradient=Instance.new("UIGradient",toggleStroke)
toggleGradient.Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0.00,Color3.fromRGB(0,170,255)),
    ColorSequenceKeypoint.new(0.25,Color3.fromRGB(255,255,255)),
    ColorSequenceKeypoint.new(0.50,Color3.fromRGB(0,30,90)),
    ColorSequenceKeypoint.new(0.75,Color3.fromRGB(255,255,255)),
    ColorSequenceKeypoint.new(1.00,Color3.fromRGB(0,170,255))
})
toggleGradient.Parent=toggleStroke

local MainMenu=Instance.new("Frame",SeaGui)
local MainMenuOpenSize=UDim2.new(0,255,0,290)
local MainMenuClosedSize=UDim2.new(0,205,0,220)

MainMenu.Size=MainMenuClosedSize
MainMenu.AnchorPoint=Vector2.new(0.5,0.5)
MainMenu.Position=UDim2.new(0.5,0,0.5,0)
MainMenu.BackgroundColor3=Color3.fromRGB(15,20,28)
MainMenu.BackgroundTransparency=0.15
MainMenu.Visible=false
MainMenu.Draggable=true
MainMenu.ClipsDescendants=true

Instance.new("UICorner",MainMenu).CornerRadius=UDim.new(0,10)

local menuStroke=Instance.new("UIStroke",MainMenu)
menuStroke.Thickness=1.5
menuStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
menuStroke.LineJoinMode=Enum.LineJoinMode.Round
menuStroke.Color=Color3.fromRGB(255,255,255)

local menuGradient=Instance.new("UIGradient",menuStroke)
menuGradient.Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0.00,Color3.fromRGB(0,170,255)),
    ColorSequenceKeypoint.new(0.25,Color3.fromRGB(255,255,255)),
    ColorSequenceKeypoint.new(0.50,Color3.fromRGB(0,30,90)),
    ColorSequenceKeypoint.new(0.75,Color3.fromRGB(255,255,255)),
    ColorSequenceKeypoint.new(1.00,Color3.fromRGB(0,170,255))
})
menuGradient.Parent=menuStroke

local Title=Instance.new("TextLabel",MainMenu)
Title.Size=UDim2.new(1,-20,0,34)
Title.Position=UDim2.new(0,10,0,0)
Title.Text="NHAT HIHI"
Title.TextColor3=Color3.fromRGB(0,170,255)
Title.Font=Enum.Font.Cartoon
Title.TextSize=15
Title.BackgroundTransparency=1
Title.TextXAlignment=Enum.TextXAlignment.Center
Title.TextYAlignment=Enum.TextYAlignment.Center

local Scroll=Instance.new("ScrollingFrame",MainMenu)
Scroll.Size=UDim2.new(1,0,1,-40)
Scroll.Position=UDim2.new(0,0,0,38)
Scroll.BackgroundTransparency=1
Scroll.ScrollBarThickness=3
Scroll.CanvasSize=UDim2.new(0,0,0,0)
Scroll.AutomaticCanvasSize=Enum.AutomaticSize.None

local UIList=Instance.new("UIListLayout",Scroll)
UIList.SortOrder=Enum.SortOrder.LayoutOrder
UIList.Padding=UDim.new(0,6)
UIList.HorizontalAlignment=Enum.HorizontalAlignment.Center

UIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Scroll.CanvasSize=UDim2.new(0,0,0,UIList.AbsoluteContentSize.Y+10)
end)

local MenuTweenInfo=TweenInfo.new(0.28,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local MenuClosing=false

local function OpenMainMenu()
    if MenuClosing then return end
    MainMenu.Visible=true
    MainMenu.Size=MainMenuClosedSize
    TweenService:Create(MainMenu,MenuTweenInfo,{Size=MainMenuOpenSize}):Play()
end

local function CloseMainMenu()
    if not MainMenu.Visible or MenuClosing then return end
    MenuClosing=true
    local Tween=TweenService:Create(MainMenu,TweenInfo.new(0.22,Enum.EasingStyle.Quart,Enum.EasingDirection.In),{Size=MainMenuClosedSize})
    Tween:Play()
    Tween.Completed:Connect(function()
        MainMenu.Visible=false
        MenuClosing=false
    end)
end

local function ToggleMainMenu()
    if MainMenu.Visible then CloseMainMenu() else OpenMainMenu() end
end

RunService.RenderStepped:Connect(function(delta)
    local ToggleSpeed=MainMenu.Visible and 150 or 100
    toggleGradient.Rotation=(toggleGradient.Rotation+delta*ToggleSpeed)%360
    menuGradient.Rotation=(menuGradient.Rotation+delta*90)%360
end)

ToggleBtn.MouseButton1Click:Connect(ToggleMainMenu)

-- ===================================================
-- ĐOẠN 3B & 4A: MAINMENU CHỮ NHẬT (4 TAB), 2 CỘT FARMING, DROPDOWN & AUTO EQUIP
-- ===================================================
SeaGui.DisplayOrder = 2147483647
SeaGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local BLUE = Color3.fromRGB(0, 170, 255)
local OFF_BG = Color3.fromRGB(35, 40, 48)
local ON_BG = Color3.fromRGB(0, 170, 255)
local CARD_BG = Color3.fromRGB(25, 35, 50)
local CARD_STROKE = Color3.fromRGB(0, 120, 200)
local TEXT_COLOR = Color3.fromRGB(100, 200, 255)

-- Chỉnh MainMenu rộng 410x285 & ZIndex cao tránh bị GUI khác đè
MainMenuOpenSize = UDim2.new(0, 410, 0, 285)
MainMenuClosedSize = UDim2.new(0, 280, 0, 200)
MainMenu.ZIndex = 100
Title.ZIndex = 102

-- Dọn dẹp GUI/Scroll cũ nếu có
local oldSettingsBtn = MainMenu:FindFirstChild("SettingsButton")
if oldSettingsBtn then oldSettingsBtn:Destroy() end
if Scroll then Scroll:Destroy() end

local SettingsGui = Instance.new("Frame", SeaGui)
SettingsGui.Name = "SettingsGui"
SettingsGui.Size = UDim2.new(0, 180, 0, 195)
SettingsGui.Visible = false

--// BIẾN WEAPON & AUTO EQUIP KHI BAY TỚI QUÁI / FARM BONE
_G.ChooseWP = _G.ChooseWP or "Melee"
_G.SelectWeapon = _G.SelectWeapon or nil

local TOOL = (tostring(MenuConfig.FastAttackTool):lower() == "sword") and "Sword" or "Melee"
local lastEquipTime = 0
local enabled = MenuConfig.FastAttackEnabled and true or false
local normalFastAttackEnabled = MenuConfig.NormalFastAttackEnabled and true or false
local fruitAttackEnabled = MenuConfig.FruitAttackEnabled and true or false

local function FindWeaponToolInBackpack(weaponName, weaponType)
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not backpack then return nil end

    if weaponName and weaponName ~= "" then
        local exact = backpack:FindFirstChild(weaponName)
        if exact and exact:IsA("Tool") then
            return exact
        end
    end

    if weaponType and weaponType ~= "" then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and tostring(item.ToolTip):lower() == tostring(weaponType):lower() then
                return item
            end
        end
    end

    return nil
end

local function EquipSelectedWeaponIfNeeded()
    if not (_G.FarmQuaiGan or _G.FarmBone or _G.FarmCakePrince) then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 then return end

    local desiredTool = FindWeaponToolInBackpack(_G.SelectWeapon, _G.ChooseWP)
    if desiredTool and desiredTool.Parent ~= char then
        pcall(function()
            hum:EquipTool(desiredTool)
        end)
    end
end

-- Loop tự cập nhật _G.SelectWeapon theo _G.ChooseWP & tự cầm lên khi bật Farm quái gần / Farm bone / Farm Cake Prince
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local plr = LocalPlayer
            local backpack = plr and plr:FindFirstChild("Backpack")
            if backpack then
                for _, v in pairs(backpack:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == _G.ChooseWP then
                        _G.SelectWeapon = v.Name
                    end
                end
            end

            if _G.FarmQuaiGan or _G.FarmBone or _G.FarmCakePrince then
                EquipSelectedWeaponIfNeeded()
            end
        end)
    end
end)


--// THANH 4 TAB (BỎ TAB CÀI ĐẶT)
local TabBar = Instance.new("ScrollingFrame", MainMenu)
TabBar.Name = "TabBar"
TabBar.Size = UDim2.new(1, -12, 0, 28)
TabBar.Position = UDim2.new(0, 6, 0, 34)
TabBar.BackgroundTransparency = 1
TabBar.BorderSizePixel = 0
TabBar.ScrollBarThickness = 2
TabBar.ScrollingDirection = Enum.ScrollingDirection.X
TabBar.CanvasSize = UDim2.new(0, 0, 0, 0)
TabBar.AutomaticCanvasSize = Enum.AutomaticSize.X
TabBar.ZIndex = 105

local TabBarLayout = Instance.new("UIListLayout", TabBar)
TabBarLayout.FillDirection = Enum.FillDirection.Horizontal
TabBarLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabBarLayout.Padding = UDim.new(0, 6)
TabBarLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local ContentContainer = Instance.new("Frame", MainMenu)
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -12, 1, -68)
ContentContainer.Position = UDim2.new(0, 6, 0, 65)
ContentContainer.BackgroundTransparency = 1
ContentContainer.ZIndex = 105

local TabDefinitions = {
    { Key = "Farming", Text = "Farming" },
    { Key = "Fruit", Text = "Fruit" },
    { Key = "RaceV4", Text = "Race And V4" },
    { Key = "ESP", Text = "ESP" },
}

local TabPages = {}
local TabButtons = {}
local ActiveTabKey = "Farming"

for idx, def in ipairs(TabDefinitions) do
    local page = Instance.new("Frame", ContentContainer)
    page.Name = "Page_" .. def.Key
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = (def.Key == ActiveTabKey)
    page.ZIndex = 106

    TabPages[def.Key] = page

    local tabBtn = Instance.new("TextButton", TabBar)
    tabBtn.Name = "TabBtn_" .. def.Key
    tabBtn.LayoutOrder = idx
    tabBtn.Size = UDim2.new(0, 82, 0, 22)
    tabBtn.BackgroundColor3 = OFF_BG
    tabBtn.AutoButtonColor = false
    tabBtn.Text = def.Text
    tabBtn.Font = Enum.Font.Cartoon
    tabBtn.TextSize = 11
    tabBtn.TextColor3 = Color3.fromRGB(165, 195, 220)
    tabBtn.ZIndex = 106
    Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 5)

    local tabStroke = Instance.new("UIStroke", tabBtn)
    tabStroke.Thickness = 1
    tabStroke.Color = Color3.fromRGB(70, 80, 90)

    TabButtons[def.Key] = { Btn = tabBtn, Stroke = tabStroke }
end

local function SwitchTab(key)
    if not TabPages[key] then return end
    ActiveTabKey = key

    for k, page in pairs(TabPages) do
        page.Visible = (k == key)
    end

    for k, btnData in pairs(TabButtons) do
        local active = (k == key)
        btnData.Btn.BackgroundColor3 = active and ON_BG or OFF_BG
        btnData.Btn.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(165, 195, 220)
        btnData.Stroke.Color = active and BLUE or Color3.fromRGB(70, 80, 90)
    end
end

for key, btnData in pairs(TabButtons) do
    btnData.Btn.MouseButton1Click:Connect(function()
        SwitchTab(key)
    end)
end

--// HÀM TẠO SCROLL ĐƠN CHO CÁC TAB KHÁC
local function CreateSingleScroll(Parent)
    local sf = Instance.new("ScrollingFrame", Parent)
    sf.Size = UDim2.fromScale(1, 1)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 3
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.ZIndex = 107

    local list = Instance.new("UIListLayout", sf)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding = UDim.new(0, 6)
    list.HorizontalAlignment = Enum.HorizontalAlignment.Center

    list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        sf.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 10)
    end)

    return sf
end

--// HÀM TẠO TOGGLE & SLIDER
local function CreateToggleIn(Parent, Name, DefaultState, Callback, Subtitle, Order)
    local hasSubtitle = Subtitle ~= nil and Subtitle ~= ""
    local Holder = Instance.new("Frame", Parent)
    Holder.LayoutOrder = Order or 10
    Holder.Size = UDim2.new(0.96, 0, 0, hasSubtitle and 46 or 34)
    Holder.BackgroundColor3 = CARD_BG
    Holder.BackgroundTransparency = 0.25
    Holder.BorderSizePixel = 0
    Holder.ZIndex = 108
    Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 6)

    local HolderStroke = Instance.new("UIStroke", Holder)
    HolderStroke.Thickness = 1
    HolderStroke.Color = CARD_STROKE

    local Label = Instance.new("TextLabel", Holder)
    Label.Size = UDim2.new(1, -54, 0, 18)
    Label.Position = UDim2.new(0, 7, 0, hasSubtitle and 3 or 8)
    Label.BackgroundTransparency = 1
    Label.Text = Name
    Label.Font = Enum.Font.Cartoon
    Label.TextSize = 11
    Label.TextColor3 = TEXT_COLOR
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 109

    if hasSubtitle then
        local SubLabel = Instance.new("TextLabel", Holder)
        SubLabel.Size = UDim2.new(1, -54, 0, 14)
        SubLabel.Position = UDim2.new(0, 7, 0, 23)
        SubLabel.BackgroundTransparency = 1
        SubLabel.Text = Subtitle
        SubLabel.Font = Enum.Font.Cartoon
        SubLabel.TextSize = 9
        SubLabel.TextColor3 = Color3.fromRGB(155, 185, 210)
        SubLabel.TextXAlignment = Enum.TextXAlignment.Left
        SubLabel.ZIndex = 109
    end

    local Switch = Instance.new("TextButton", Holder)
    Switch.Size = UDim2.new(0, 36, 0, 18)
    Switch.Position = UDim2.new(1, -42, 0.5, -9)
    Switch.BackgroundColor3 = OFF_BG
    Switch.AutoButtonColor = false
    Switch.Text = ""
    Switch.ZIndex = 109
    Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)

    local Stroke = Instance.new("UIStroke", Switch)
    Stroke.Thickness = 1
    Stroke.Color = Color3.fromRGB(70, 80, 90)

    local Knob = Instance.new("Frame", Switch)
    Knob.Size = UDim2.new(0, 12, 0, 12)
    Knob.Position = UDim2.new(0, 3, 0.5, -6)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.ZIndex = 110
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local Enabled = DefaultState and true or false

    local function Update(silent)
        if Enabled then
            Switch.BackgroundColor3 = ON_BG
            Stroke.Color = BLUE
            TweenService:Create(Knob, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(1, -15, 0.5, -6) }):Play()
        else
            Switch.BackgroundColor3 = OFF_BG
            Stroke.Color = Color3.fromRGB(70, 80, 90)
            TweenService:Create(Knob, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, -6) }):Play()
        end
        if not silent then
            Callback(Enabled)
        end
    end

    Switch.MouseButton1Click:Connect(function()
        Enabled = not Enabled
        Update(false)
    end)

    Update(true)

    return { Set = function(Value, silent) Enabled = Value; Update(silent) end, Get = function() return Enabled end }
end

local function CreateSliderIn(Parent, Name, MinValue, MaxValue, DefaultValue, Callback, Order)
    local Holder = Instance.new("Frame", Parent)
    Holder.LayoutOrder = Order or 1
    Holder.Size = UDim2.new(0.96, 0, 0, 46)
    Holder.BackgroundColor3 = CARD_BG
    Holder.BackgroundTransparency = 0.25
    Holder.BorderSizePixel = 0
    Holder.ZIndex = 108
    Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 6)

    local HolderStroke = Instance.new("UIStroke", Holder)
    HolderStroke.Thickness = 1
    HolderStroke.Color = CARD_STROKE

    local Label = Instance.new("TextLabel", Holder)
    Label.Size = UDim2.new(1, -50, 0, 17)
    Label.Position = UDim2.new(0, 7, 0, 3)
    Label.BackgroundTransparency = 1
    Label.Text = Name
    Label.Font = Enum.Font.Cartoon
    Label.TextSize = 11
    Label.TextColor3 = TEXT_COLOR
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 109

    local Input = Instance.new("TextBox", Holder)
    Input.Size = UDim2.new(0, 36, 0, 17)
    Input.Position = UDim2.new(1, -42, 0, 3)
    Input.BackgroundColor3 = Color3.fromRGB(20, 28, 40)
    Input.Text = tostring(DefaultValue)
    Input.Font = Enum.Font.Cartoon
    Input.TextSize = 11
    Input.TextColor3 = Color3.fromRGB(255, 255, 255)
    Input.ClearTextOnFocus = false
    Input.TextXAlignment = Enum.TextXAlignment.Center
    Input.ZIndex = 109
    Instance.new("UICorner", Input).CornerRadius = UDim.new(0, 4)

    local InputStroke = Instance.new("UIStroke", Input)
    InputStroke.Thickness = 1
    InputStroke.Color = CARD_STROKE

    local Bar = Instance.new("Frame", Holder)
    Bar.Size = UDim2.new(1, -16, 0, 6)
    Bar.Position = UDim2.new(0, 8, 0, 29)
    Bar.BackgroundColor3 = Color3.fromRGB(45, 55, 65)
    Bar.BorderSizePixel = 0
    Bar.ZIndex = 109
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame", Bar)
    Fill.Size = UDim2.new(0, 0, 1, 0)
    Fill.BackgroundColor3 = BLUE
    Fill.BorderSizePixel = 0
    Fill.ZIndex = 110
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

    local Value = math.clamp(DefaultValue, MinValue, MaxValue)
    local Dragging = false

    local function SetValue(NewValue)
        NewValue = tonumber(NewValue)
        if not NewValue then NewValue = Value end
        Value = math.clamp(math.round(NewValue), MinValue, MaxValue)
        local Percent = (Value - MinValue) / (MaxValue - MinValue)
        Fill.Size = UDim2.new(Percent, 0, 1, 0)
        Input.Text = tostring(Value)
        Callback(Value)
    end

    local function SetFromMouse(X)
        local Percent = math.clamp((X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        SetValue(MinValue + (MaxValue - MinValue) * Percent)
    end

    Bar.InputBegan:Connect(function(InputObject)
        if InputObject.UserInputType == Enum.UserInputType.MouseButton1 or InputObject.UserInputType == Enum.UserInputType.Touch then
            Dragging = true
            SetFromMouse(InputObject.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(InputObject)
        if Dragging and (InputObject.UserInputType == Enum.UserInputType.MouseMovement or InputObject.UserInputType == Enum.UserInputType.Touch) then
            SetFromMouse(InputObject.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(InputObject)
        if InputObject.UserInputType == Enum.UserInputType.MouseButton1 or InputObject.UserInputType == Enum.UserInputType.Touch then Dragging = false end
    end)

    Input.FocusLost:Connect(function()
        local NewValue = tonumber(Input.Text)
        if NewValue then SetValue(NewValue) else Input.Text = tostring(Value) end
    end)

    SetValue(DefaultValue)

    return { Set = SetValue, Get = function() return Value end }
end

-- ===================================================
-- 1. TAB FARMING: 2 SCROLL (TRÁI & PHẢI)
-- ===================================================
local FarmingPage = TabPages.Farming

--// HAI CỘT SCROLL TRÁI & PHẢI + ĐƯỜNG PHÂN CÁCH MẢNH Ở GIỮA
local LeftScroll = Instance.new("ScrollingFrame", FarmingPage)
LeftScroll.Name = "LeftScroll"
LeftScroll.Size = UDim2.new(0.5, -9, 1, 0)
LeftScroll.Position = UDim2.new(0, 0, 0, 0)
LeftScroll.BackgroundTransparency = 1
LeftScroll.BorderSizePixel = 0
LeftScroll.ScrollBarThickness = 2
LeftScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
LeftScroll.ZIndex = 107

local LeftList = Instance.new("UIListLayout", LeftScroll)
LeftList.SortOrder = Enum.SortOrder.LayoutOrder
LeftList.Padding = UDim.new(0, 6)
LeftList.HorizontalAlignment = Enum.HorizontalAlignment.Center
LeftList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    LeftScroll.CanvasSize = UDim2.new(0, 0, 0, LeftList.AbsoluteContentSize.Y + 10)
end)

local ColumnDivider = Instance.new("Frame", FarmingPage)
ColumnDivider.Name = "ColumnDivider"
ColumnDivider.Size = UDim2.new(0, 1, 1, -8)
ColumnDivider.Position = UDim2.new(0.5, 0, 0, 4)
ColumnDivider.AnchorPoint = Vector2.new(0.5, 0)
ColumnDivider.BackgroundColor3 = CARD_STROKE
ColumnDivider.BackgroundTransparency = 0.45
ColumnDivider.BorderSizePixel = 0
ColumnDivider.ZIndex = 108

local RightScroll = Instance.new("ScrollingFrame", FarmingPage)
RightScroll.Name = "RightScroll"
RightScroll.Size = UDim2.new(0.5, -9, 1, 0)
RightScroll.Position = UDim2.new(0.5, 9, 0, 0)
RightScroll.BackgroundTransparency = 1
RightScroll.BorderSizePixel = 0
RightScroll.ScrollBarThickness = 2
RightScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
RightScroll.ZIndex = 107

local RightList = Instance.new("UIListLayout", RightScroll)
RightList.SortOrder = Enum.SortOrder.LayoutOrder
RightList.Padding = UDim.new(0, 6)
RightList.HorizontalAlignment = Enum.HorizontalAlignment.Center
RightList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    RightScroll.CanvasSize = UDim2.new(0, 0, 0, RightList.AbsoluteContentSize.Y + 10)
end)

--// CỘT TRÁI: DROPDOWN MŨI TÊN (4 WEAPON XẾP DỌC + VŨ KHÍ FAST ATTACK V2)
local DropdownSection = Instance.new("Frame", LeftScroll)
DropdownSection.Name = "WeaponDropdownSection"
DropdownSection.LayoutOrder = 1
DropdownSection.Size = UDim2.new(0.96, 0, 0, 32)
DropdownSection.BackgroundColor3 = CARD_BG
DropdownSection.BackgroundTransparency = 0.25
DropdownSection.BorderSizePixel = 0
DropdownSection.ClipsDescendants = true
DropdownSection.ZIndex = 108
Instance.new("UICorner", DropdownSection).CornerRadius = UDim.new(0, 6)

local ddStroke = Instance.new("UIStroke", DropdownSection)
ddStroke.Thickness = 1
ddStroke.Color = CARD_STROKE

local DropdownHeaderBtn = Instance.new("TextButton", DropdownSection)
DropdownHeaderBtn.Name = "DropdownHeaderBtn"
DropdownHeaderBtn.Size = UDim2.new(1, 0, 0, 32)
DropdownHeaderBtn.Position = UDim2.new(0, 0, 0, 0)
DropdownHeaderBtn.BackgroundTransparency = 1
DropdownHeaderBtn.AutoButtonColor = false
DropdownHeaderBtn.Text = ""
DropdownHeaderBtn.ZIndex = 109

local ddTitle = Instance.new("TextLabel", DropdownHeaderBtn)
ddTitle.Size = UDim2.new(1, -26, 1, 0)
ddTitle.Position = UDim2.new(0, 7, 0, 0)
ddTitle.BackgroundTransparency = 1
ddTitle.Text = "Weapon: " .. tostring(_G.ChooseWP)
ddTitle.Font = Enum.Font.Cartoon
ddTitle.TextSize = 11
ddTitle.TextColor3 = TEXT_COLOR
ddTitle.TextXAlignment = Enum.TextXAlignment.Left
ddTitle.ZIndex = 110

local ddArrow = Instance.new("TextLabel", DropdownHeaderBtn)
ddArrow.Size = UDim2.new(0, 20, 1, 0)
ddArrow.Position = UDim2.new(1, -22, 0, 0)
ddArrow.BackgroundTransparency = 1
ddArrow.Text = "▼"
ddArrow.Font = Enum.Font.GothamBold
ddArrow.TextSize = 11
ddArrow.TextColor3 = TEXT_COLOR
ddArrow.ZIndex = 110

-- Chiều cao phần thân dropdown: 15 (label) + 92 (4 nút dọc) + 15 (label FA V2) + 20 (nút FA V2) + khoảng cách = 166
local DropdownBody = Instance.new("Frame", DropdownSection)
DropdownBody.Name = "DropdownBody"
DropdownBody.Size = UDim2.new(1, -10, 0, 166)
DropdownBody.Position = UDim2.new(0, 5, 0, 34)
DropdownBody.BackgroundTransparency = 1
DropdownBody.ZIndex = 109

-- 1) Chọn 4 Weapon xếp dọc từ trên xuống
local wpLabel = Instance.new("TextLabel", DropdownBody)
wpLabel.Size = UDim2.new(1, 0, 0, 15)
wpLabel.Position = UDim2.new(0, 0, 0, 0)
wpLabel.BackgroundTransparency = 1
wpLabel.Text = "Select Weapon"
wpLabel.Font = Enum.Font.Cartoon
wpLabel.TextSize = 10
wpLabel.TextColor3 = TEXT_COLOR
wpLabel.TextXAlignment = Enum.TextXAlignment.Left
wpLabel.ZIndex = 110

local wpStack = Instance.new("Frame", DropdownBody)
wpStack.Size = UDim2.new(1, 0, 0, 92)
wpStack.Position = UDim2.new(0, 0, 0, 16)
wpStack.BackgroundTransparency = 1
wpStack.ZIndex = 110

local wpLayout = Instance.new("UIListLayout", wpStack)
wpLayout.FillDirection = Enum.FillDirection.Vertical
wpLayout.SortOrder = Enum.SortOrder.LayoutOrder
wpLayout.Padding = UDim.new(0, 3)

local WeaponValues = { "Melee", "Sword", "Blox Fruit", "Gun" }
local wpButtons = {}

local function RefreshChooseWP()
    for _, name in ipairs(WeaponValues) do
        local btn = wpButtons[name]
        if btn then
            local active = (_G.ChooseWP == name)
            btn.BackgroundColor3 = active and ON_BG or OFF_BG
            btn.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(165, 195, 220)
        end
    end
    ddTitle.Text = "Weapon: " .. tostring(_G.ChooseWP)
    EquipSelectedWeaponIfNeeded()
end

for i, wpName in ipairs(WeaponValues) do
    local b = Instance.new("TextButton", wpStack)
    b.LayoutOrder = i
    b.Size = UDim2.new(1, 0, 0, 20)
    b.Text = wpName
    b.Font = Enum.Font.Cartoon
    b.TextSize = 10
    b.AutoButtonColor = false
    b.ZIndex = 111
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)

    b.MouseButton1Click:Connect(function()
        _G.ChooseWP = wpName
        RefreshChooseWP()
    end)
    wpButtons[wpName] = b
end
RefreshChooseWP()

-- 2) Chọn Vũ khí Fast Attack cho V2 (Melee / Sword)
local faLabel = Instance.new("TextLabel", DropdownBody)
faLabel.Size = UDim2.new(1, 0, 0, 15)
faLabel.Position = UDim2.new(0, 0, 0, 114)
faLabel.BackgroundTransparency = 1
faLabel.Text = "Vũ khí Fast Attack V2"
faLabel.Font = Enum.Font.Cartoon
faLabel.TextSize = 10
faLabel.TextColor3 = TEXT_COLOR
faLabel.TextXAlignment = Enum.TextXAlignment.Left
faLabel.ZIndex = 110

local faRow = Instance.new("Frame", DropdownBody)
faRow.Size = UDim2.new(1, 0, 0, 20)
faRow.Position = UDim2.new(0, 0, 0, 130)
faRow.BackgroundTransparency = 1
faRow.ZIndex = 110

local faButtons = {}
local function RefreshFastAttackWeaponUI(silent)
    _G.FastAttackTool = TOOL
    for key, btn in pairs(faButtons) do
        local active = (key == TOOL)
        btn.BackgroundColor3 = active and ON_BG or OFF_BG
        btn.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(165, 195, 220)
    end
    if not silent then
        lastEquipTime = 0
        MenuConfig.FastAttackTool = TOOL
        SaveMenuConfig()
    end
end

for idx, toolName in ipairs({ "Melee", "Sword" }) do
    local btn = Instance.new("TextButton", faRow)
    btn.Size = UDim2.new(0.5, -2, 1, 0)
    btn.Position = UDim2.new((idx - 1) * 0.5, (idx == 2) and 2 or 0, 0, 0)
    btn.Text = toolName
    btn.Font = Enum.Font.Cartoon
    btn.TextSize = 10
    btn.AutoButtonColor = false
    btn.ZIndex = 111
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    btn.MouseButton1Click:Connect(function()
        TOOL = toolName
        RefreshFastAttackWeaponUI(false)
    end)
    faButtons[toolName] = btn
end
RefreshFastAttackWeaponUI(true)

local isDropdownExpanded = false
DropdownHeaderBtn.MouseButton1Click:Connect(function()
    isDropdownExpanded = not isDropdownExpanded
    ddArrow.Text = isDropdownExpanded and "▲" or "▼"
    local targetHeight = isDropdownExpanded and 190 or 32
    TweenService:Create(DropdownSection, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0.96, 0, 0, targetHeight)
    }):Play()
end)

CreateToggleIn(LeftScroll, "Farm quái gần", _G.FarmQuaiGan, function(Value)
    _G.FarmQuaiGan = Value
    TargetMob = nil
    _G.BatBring = false
    BringLockedMobName = nil
    if type(ResetBringState) == "function" then
        ResetBringState(nil)
    end
    MenuConfig.MobEnabled = Value
    SaveMenuConfig()
    if Value then
        _G.FarmBone = false
        _G.FarmCakePrince = false
        EquipSelectedWeaponIfNeeded()
    else
        CancelActiveFlyTween()
        if not HasActiveFlyTask() then
            DisableAntiGravity()
            DisableNoclip()
        end
    end
end, nil, 2)
			
local function IsBloxFruitsMob(Model)
    if not Model or not Model:IsA("Model") then return false end
    if Players:GetPlayerFromCharacter(Model) then return false end

    local Humanoid = Model:FindFirstChildOfClass("Humanoid")
    local Root = Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart
    if not Humanoid or not Root or Humanoid.Health <= 0 then return false end

    return true
end

local function FindNearestMob()
    local MyRoot = GetRoot()
    if not MyRoot then return nil end

    local EnemiesFolder = Workspace:FindFirstChild("Enemies")
    if not EnemiesFolder then return nil end

    local Nearest = nil
    local NearestDistance = SEARCH_MOB_DISTANCE

    for _, Object in ipairs(EnemiesFolder:GetChildren()) do
        if IsBloxFruitsMob(Object) then
            local Root = Object:FindFirstChild("HumanoidRootPart") or Object.PrimaryPart
            if Root then
                local Distance = (Root.Position - MyRoot.Position).Magnitude
                if Distance < NearestDistance then
                    Nearest = Object
                    NearestDistance = Distance
                end
            end
        end
    end

    return Nearest
end

-- Loop bay tới quái gần (không có quái thì để nhân vật bình thường, tới nơi thì bật _G.BatBring)
task.spawn(function()
    local wasFlyingMob = false
    while true do
        local dt = RunService.Heartbeat:Wait()
        local canRun = _G.FarmQuaiGan and not TempleFlyConnection and not _G.FarmCakePrince and not _G.BayToiTrai
        local myRoot = canRun and GetRoot() or nil

        if not myRoot then
            TargetMob = nil
            if _G.FarmQuaiGan == false then
                _G.BatBring = false
            end
            if wasFlyingMob then
                wasFlyingMob = false
                CancelActiveFlyTween()
                if not HasActiveFlyTask() then
                    DisableAntiGravity()
                    DisableNoclip()
                end
            end
            continue
        end

        if not TargetMob or not TargetMob.Parent or not IsBloxFruitsMob(TargetMob) then
            TargetMob = FindNearestMob()
            if not _G.FarmBone then
                _G.BatBring = false
                BringLockedMobName = nil
            end
        end

        local mobRoot = TargetMob and (TargetMob:FindFirstChild("HumanoidRootPart") or TargetMob.PrimaryPart)
        if mobRoot then
            wasFlyingMob = true
            EnableAntiGravity(myRoot)
            EnableNoclip()
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero

            local targetCF = mobRoot.CFrame * CFrame.new(tonumber(_G.DOXATP) or 0, tonumber(_G.DOCAO_MOB) or 35, 0)
            if (myRoot.Position - targetCF.Position).Magnitude <= 100 then
                if not _G.FarmBone then
                    BringLockedMobName = nil
                end
                _G.BatBring = true
            end

            StepFlyToCFrame(myRoot, targetCF, dt)
        else
            if not _G.FarmBone then
                _G.BatBring = false
                BringLockedMobName = nil
            end
            if wasFlyingMob then
                wasFlyingMob = false
                CancelActiveFlyTween()
                if not HasActiveFlyTask() then
                    DisableAntiGravity()
                    DisableNoclip()
                end
            end
        end
    end
end)

local function IsFastAttackV2Enabled()
    if _G.FastAttackV2Enabled == true or _G.FastAttackV2 == true or enabled == true then
        return true
    end
    if type(MenuConfig) == "table" and MenuConfig.FastAttackEnabled == true then
        return true
    end
    return false
end

local function EquipSelectedWeaponIfNeeded()
    if IsFastAttackV2Enabled() then return end
    if not (_G.FarmQuaiGan or _G.FarmBone or _G.FarmCakePrince) then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 then return end

    local desiredTool = FindWeaponToolInBackpack(_G.SelectWeapon, _G.ChooseWP)
    if desiredTool and desiredTool.Parent ~= char then
        pcall(function()
            hum:EquipTool(desiredTool)
        end)
    end
end

CreateToggleIn(LeftScroll, "Farm bone", _G.FarmBone, function(Value)
	_G.FarmBone = Value
	_G.BatBring = false
	BringLockedMobName = nil
	if type(ResetBringState) == "function" then
		ResetBringState(nil)
	end
	MenuConfig.BoneFarmEnabled = Value
	SaveMenuConfig()
	if Value then
		_G.FarmQuaiGan = false
		_G.FarmCakePrince = false
		TargetMob = nil
		EquipSelectedWeaponIfNeeded()
	else
		CancelActiveFlyTween()
		if not HasActiveFlyTask() then
			if DisableAntiGravity then pcall(DisableAntiGravity) end
			if DisableNoclip then pcall(DisableNoclip) end
		end
	end
end, nil, 3)
	
--// CẤU HÌNH & TRẠNG THÁI FARM BONE (DÙNG _G, HỆ BAY & KHỐI BRING CHUNG)
_G.BONE_QUEST_NPC_CF = _G.BONE_QUEST_NPC_CF or CFrame.new(-9516.99316, 172.01718, 6078.46533)
_G.BONE_FALLBACK_CF = _G.BONE_FALLBACK_CF or CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125)

_G.DOCAO_MOB = tonumber(_G.DOCAO_MOB) or 20
_G.BOOST_SPEED = tonumber(_G.BOOST_SPEED) or BOOST_SPEED or 5000
_G.BOOST_DISTANCE = tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE or 100

if _G.FarmBone == nil then
	_G.FarmBone = false
end
if _G.AutoQuestBone == nil then
	_G.AutoQuestBone = true
end
_G.BatBring = _G.BatBring or false

_G.BoneAPI = _G.BoneAPI or {}

local BoneTargetMobs = {
	"Reborn Skeleton",
	"Living Zombie",
	"Demonic Soul",
	"Possessed Mummy",
}

local BoneQuestData = {
	{ "StartQuest", "HauntedQuest2", 2 },
	{ "StartQuest", "HauntedQuest2", 1 },
	{ "StartQuest", "HauntedQuest1", 1 },
	{ "StartQuest", "HauntedQuest1", 2 },
}

local BoneLockedMobName = nil
local BoneActiveTargetCF = nil
local BoneGoalType = nil -- "Quest" | "Mob" | "Fallback"
local BoneLastQuestTime = 0

local function SetBoneBringEnabled(enabledFlag, lockName)
	if enabledFlag then
		BringLockedMobName = lockName
		_G.BatBring = true
	else
		_G.BatBring = false
		if lockName ~= nil then
			BringLockedMobName = lockName
		end
	end
end

local function IsBoneValidMon(mon)
	if not mon or not mon.Parent then return false end
	if type(IsBloxFruitsMob) == "function" then
		return IsBloxFruitsMob(mon)
	end
	local hum = mon:FindFirstChildOfClass("Humanoid")
	local root = mon:FindFirstChild("HumanoidRootPart")
	return hum ~= nil and root ~= nil and hum.Health > 0
end

local function IsAncestorsVisible(guiObj)
	local playerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
	local current = guiObj
	while current and current ~= playerGui do
		if current:IsA("GuiObject") and current.Visible == false then
			return false
		end
		current = current.Parent
	end
	return true
end

local function HasQuestWindowOpen(playerGui)
	local questWindow = playerGui and playerGui:FindFirstChild("QuestWindow", true)
	if not questWindow then
		return false
	end

	if questWindow:IsA("GuiObject") then
		if not questWindow.Visible or not IsAncestorsVisible(questWindow) then
			return false
		end
	elseif questWindow:IsA("LayerCollector") then
		if questWindow.Enabled == false then
			return false
		end
	end

	return true
end

local function HasBoneQuestUI()
	local playerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then return false end

	local trackedFrame = playerGui:FindFirstChild("TrackedQuestFrame", true)
	if trackedFrame then
		local abandonQuestButton = trackedFrame:FindFirstChild("abandonQuestButton", true)
		local amount = trackedFrame:FindFirstChild("amount", true)
		local bar = trackedFrame:FindFirstChild("bar", true)
		local description = trackedFrame:FindFirstChild("description", true)

		if abandonQuestButton and amount and bar and description then
			if trackedFrame:IsA("GuiObject") and not IsAncestorsVisible(trackedFrame) then
				return HasQuestWindowOpen(playerGui)
			end
			return true
		end
	end

	return HasQuestWindowOpen(playerGui)
end

function _G.BoneAPI.GetRoot()
	if type(GetRoot) == "function" then
		return GetRoot()
	end
	local char = LocalPlayer and LocalPlayer.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

function _G.BoneAPI.IsCharacterAlive()
	local char = LocalPlayer and LocalPlayer.Character
	if not char then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	return hum ~= nil and root ~= nil and hum.Health > 0
end

function _G.BoneAPI.HasQuestUI()
	return HasBoneQuestUI()
end

function _G.BoneAPI.ShouldCheckQuest()
	return _G.AutoQuestBone == true
end

function _G.BoneAPI.ResetMobLock()
	BoneLockedMobName = nil
	if type(ResetBringState) == "function" then
		ResetBringState(nil)
	else
		_G.BatBring = false
		BringLockedMobName = nil
	end
end

local function GetAliveBoneMobsByName(mobName)
	local enemiesFolder = Workspace:FindFirstChild("Enemies")
	if not enemiesFolder then return {} end
	local list = {}
	for _, mob in ipairs(enemiesFolder:GetChildren()) do
		if mob.Name == mobName and IsBoneValidMon(mob) then
			table.insert(list, mob)
		end
	end
	return list
end

local function FindNearestBoneMobFromList()
	local myRoot = _G.BoneAPI.GetRoot()
	local enemiesFolder = Workspace:FindFirstChild("Enemies")
	if not myRoot or not enemiesFolder then return nil, nil end

	local allowed = {}
	for _, name in ipairs(BoneTargetMobs) do
		allowed[name] = true
	end

	local bestMob = nil
	local bestDist = math.huge
	for _, mob in ipairs(enemiesFolder:GetChildren()) do
		if allowed[mob.Name] and IsBoneValidMon(mob) then
			local hrp = mob:FindFirstChild("HumanoidRootPart")
			if hrp then
				local dist = (hrp.Position - myRoot.Position).Magnitude
				if dist < bestDist then
					bestDist = dist
					bestMob = mob
				end
			end
		end
	end

	if bestMob then
		return bestMob, bestMob.Name
	end
	return nil, nil
end

--// LOOP ĐIỀU PHỐI LOGIC FARM BONE (CẬP NHẬT MỤC TIÊU, QUEST & _G BRING)
task.spawn(function()
	local commF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
	while task.wait(0.15) do
		if not _G.FarmBone or TempleFlyConnection or _G.FarmCakePrince or _G.BayToiTrai then
			BoneActiveTargetCF = nil
			BoneGoalType = nil
			if _G.FarmBone == false then
				SetBoneBringEnabled(false, nil)
			end
			continue
		end

		if not _G.BoneAPI.IsCharacterAlive() then
			SetBoneBringEnabled(false, nil)
			BoneActiveTargetCF = nil
			BoneGoalType = nil
			continue
		end

		local root = _G.BoneAPI.GetRoot()
		if not root then
			SetBoneBringEnabled(false, nil)
			BoneActiveTargetCF = nil
			continue
		end

		local aboveHeight = tonumber(_G.DOCAO_MOB) or 20
		local questNpcCF = _G.BONE_QUEST_NPC_CF
		local fallbackCF = _G.BONE_FALLBACK_CF

		-- 1. Nhận Quest Bone nếu bật AutoQuestBone và chưa có UI Quest
		if _G.BoneAPI.ShouldCheckQuest() and not _G.BoneAPI.HasQuestUI() then
			BoneLockedMobName = nil
			SetBoneBringEnabled(false, nil)
			BoneGoalType = "Quest"
			BoneActiveTargetCF = questNpcCF

			if questNpcCF and (root.Position - questNpcCF.Position).Magnitude <= 4 and (tick() - BoneLastQuestTime >= 1.5) then
				BoneLastQuestTime = tick()
				local chosen = BoneQuestData[math.random(1, #BoneQuestData)]
				pcall(function()
					commF:InvokeServer(unpack(chosen))
				end)
				task.wait(0.35)
			end
			continue
		end

		-- 2. Đang khóa tên quái bone -> bám quái cùng tên và bật _G.BatBring khi cách quái <= 100 stud
		if BoneLockedMobName then
			local sameNameMobs = GetAliveBoneMobsByName(BoneLockedMobName)
			if #sameNameMobs == 0 then
				BoneLockedMobName = nil
				SetBoneBringEnabled(false, nil)
				BoneActiveTargetCF = nil
			else
				local nearestSame = nil
				local minDist = math.huge
				for _, mob in ipairs(sameNameMobs) do
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then
						local d = (hrp.Position - root.Position).Magnitude
						if d < minDist then
							minDist = d
							nearestSame = mob
						end
					end
				end

				if nearestSame then
					local mobHRP = nearestSame:FindFirstChild("HumanoidRootPart")
					if mobHRP then
						local mobCF = mobHRP.CFrame * CFrame.new(0, aboveHeight, 0)
						BoneGoalType = "Mob"
						BoneActiveTargetCF = mobCF

						if (root.Position - mobHRP.Position).Magnitude <= 100 then
							SetBoneBringEnabled(true, BoneLockedMobName)
						end
					end
				end
				continue
			end
		end

		-- 3. Tìm quái bone gần nhất trong danh sách
		local mob, mobName = FindNearestBoneMobFromList()
		if mob and mobName then
			local mobHRP = mob:FindFirstChild("HumanoidRootPart")
			if mobHRP then
				BoneLockedMobName = mobName
				local mobCF = mobHRP.CFrame * CFrame.new(0, aboveHeight, 0)
				BoneGoalType = "Mob"
				BoneActiveTargetCF = mobCF

				if (root.Position - mobHRP.Position).Magnitude <= 100 then
					SetBoneBringEnabled(true, BoneLockedMobName)
				end
			end
		else
			-- 4. Không có quái bone -> bay tới điểm chờ FALLBACK_CF bằng hệ bay của ông
			SetBoneBringEnabled(false, nil)
			BoneGoalType = "Fallback"
			BoneActiveTargetCF = fallbackCF
		end
	end
end)

--// LOOP BAY & TỰ CẦM WEAPON (TỰ BỎ QUA KHI BẬT FAST ATTACK V2)
task.spawn(function()
	local wasFlyingBone = false
	while true do
		local dt = RunService.Heartbeat:Wait()
		local canFlyBone = _G.FarmBone and not TempleFlyConnection and not _G.FarmCakePrince and not _G.BayToiTrai and _G.BoneAPI.IsCharacterAlive()
		local myRoot = canFlyBone and _G.BoneAPI.GetRoot() or nil

		if not myRoot or not BoneActiveTargetCF then
			if wasFlyingBone then
				wasFlyingBone = false
				CancelActiveFlyTween()
				if not HasActiveFlyTask() then
					if DisableAntiGravity then pcall(DisableAntiGravity) end
					if DisableNoclip then pcall(DisableNoclip) end
				end
			end
			continue
		end

		wasFlyingBone = true
		if EnableAntiGravity then pcall(EnableAntiGravity, myRoot) end
		if EnableNoclip then pcall(EnableNoclip) end
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero

		if BoneGoalType == "Mob" then
			SafeEquipSelectedWeapon()
		end

		local baseSpeed = tonumber(_G.SPEED) or 200
		local boostDist = tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE or 100
		local boostSpd = tonumber(_G.BOOST_SPEED) or BOOST_SPEED or 5000
		local distNow = (BoneActiveTargetCF.Position - myRoot.Position).Magnitude
		local speedNow = (distNow <= boostDist) and boostSpd or baseSpeed

		StepFlyToCFrame(myRoot, BoneActiveTargetCF, dt, speedNow)
	end
end)
-- =================================================
local function IsFastAttackV2Enabled()
    if _G.FastAttackV2Enabled == true or _G.FastAttackV2 == true or enabled == true then
        return true
    end
    if type(MenuConfig) == "table" and MenuConfig.FastAttackEnabled == true then
        return true
    end
    return false
end

local function EquipSelectedWeaponIfNeeded()
    if IsFastAttackV2Enabled() then return end
    if not (_G.FarmQuaiGan or _G.FarmBone or _G.FarmCakePrince) then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 then return end

    local desiredTool = FindWeaponToolInBackpack(_G.SelectWeapon, _G.ChooseWP)
    if desiredTool and desiredTool.Parent ~= char then
        pcall(function()
            hum:EquipTool(desiredTool)
        end)
    end
end

CreateToggleIn(LeftScroll, "Farm Cake Prince", _G.FarmCakePrince, function(Value)
	_G.FarmCakePrince = Value
	MenuConfig.CakePrinceEnabled = Value
	SaveMenuConfig()
	if not Value then
		_G.BatBring = false
		BringLockedMobName = nil
		if type(ResetBringState) == "function" then
			ResetBringState(nil)
		end
		CancelActiveFlyTween()
		if not HasActiveFlyTask() then
			if DisableAntiGravity then pcall(DisableAntiGravity) end
			if DisableNoclip then pcall(DisableNoclip) end
		end
	else
		_G.FarmBone = false
		_G.FarmQuaiGan = false
		TargetMob = nil
		_G.BatBring = false
		BringLockedMobName = nil
		if type(ResetBringState) == "function" then
			ResetBringState(nil)
		end
		if EquipSelectedWeaponIfNeeded then
			pcall(EquipSelectedWeaponIfNeeded)
		end
	end
end, nil, 3.5)

--// CẤU HÌNH & TRẠNG THÁI CAKE PRINCE (DÙNG _G, HỆ BAY & KHỐI BRING CHUNG)
_G.ToaDoNhiemVu = _G.ToaDoNhiemVu or CFrame.new(-1927.92, 37.8, -12842.54)
_G.ToaDoCongVaoBoss = _G.ToaDoCongVaoBoss or CFrame.new(-2151.82, 149.32, -12404.91)
_G.CAKE_FALLBACK_CF = _G.CAKE_FALLBACK_CF or CFrame.new(-2077, 252, -12373)

_G.DOCAO_MOB = tonumber(_G.DOCAO_MOB) or 20
_G.BOOST_SPEED = tonumber(_G.BOOST_SPEED) or BOOST_SPEED or 5000
_G.BOOST_DISTANCE = tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE or 100

if _G.FarmCakePrince == nil then
	_G.FarmCakePrince = false
end
if _G.AutoQuestBone == nil then
	_G.AutoQuestBone = true
end
if _G.AutoSpawnCP == nil then
	_G.AutoSpawnCP = true
end
_G.BatBring = _G.BatBring or false

_G.FarmAPI = _G.FarmAPI or {}

local CakeTargetMobs = {
	"Cookie Crafter",
	"Cake Guard",
	"Baking Staff",
	"Head Baker",
}

local cakeQuestData = {
	[1] = { "StartQuest", "CakeQuest2", 2 },
	[2] = { "StartQuest", "CakeQuest2", 1 },
	[3] = { "StartQuest", "CakeQuest1", 1 },
	[4] = { "StartQuest", "CakeQuest1", 2 },
}

local lastCakeQuestTime = 0
local CakeLockedMobName = nil
local CakeActiveTargetCF = nil
local CakeGoalType = nil -- "Quest" | "Mob" | "Anchor" | "Boss" | "Fallback"
local CakeDiedDuringBoss = false
local CakeEnteredBossArea = false

local function SetCakeBringEnabled(enabledFlag, lockName)
	if enabledFlag then
		BringLockedMobName = lockName
		_G.BatBring = true
	else
		_G.BatBring = false
		if lockName ~= nil then
			BringLockedMobName = lockName
		end
	end
end

local function IsCakeValidEntity(entity)
	if not entity or not entity.Parent then return false end
	if type(IsBloxFruitsMob) == "function" then
		return IsBloxFruitsMob(entity)
	end
	local hum = entity:FindFirstChildOfClass("Humanoid")
	local root = entity:FindFirstChild("HumanoidRootPart")
	return hum ~= nil and root ~= nil and hum.Health > 0
end

function _G.FarmAPI.GetRoot()
	if type(GetRoot) == "function" then
		return GetRoot()
	end
	local char = LocalPlayer and LocalPlayer.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

function _G.FarmAPI.IsCharacterAlive()
	local char = LocalPlayer and LocalPlayer.Character
	if not char then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	return hum ~= nil and root ~= nil and hum.Health > 0
end

function _G.FarmAPI.WaitForRespawn()
	while _G.FarmCakePrince and not _G.FarmAPI.IsCharacterAlive() do
		task.wait(0.2)
	end
	return _G.FarmCakePrince and _G.FarmAPI.IsCharacterAlive()
end

function _G.FarmAPI.HasQuestUI()
	if type(HasBoneQuestUI) == "function" then
		return HasBoneQuestUI()
	end
	local playerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then return false end
	local trackedFrame = playerGui:FindFirstChild("TrackedQuestFrame", true)
	return trackedFrame ~= nil and trackedFrame:IsA("GuiObject") and trackedFrame.Visible
end

function _G.FarmAPI.ShouldCheckQuest()
	return _G.AutoQuestBone == true
end

function _G.FarmAPI.IsValidEntity(Entity)
	return IsCakeValidEntity(Entity)
end

function _G.FarmAPI.ResetMobLock()
	CakeLockedMobName = nil
	if type(ResetBringState) == "function" then
		ResetBringState(nil)
	else
		_G.BatBring = false
		BringLockedMobName = nil
	end
end

function _G.FarmAPI.HasCakePrinceInEnemies()
	local Enemies = Workspace:FindFirstChild("Enemies")
	if not Enemies then return false end

	for _, Enemy in ipairs(Enemies:GetChildren()) do
		if string.lower(Enemy.Name) == "cake prince" and _G.FarmAPI.IsValidEntity(Enemy) then
			return true
		end
	end

	return false
end

function _G.FarmAPI.GetCakePrince()
	local Enemies = Workspace:FindFirstChild("Enemies")
	if not Enemies then return nil end

	for _, Enemy in ipairs(Enemies:GetChildren()) do
		if string.lower(Enemy.Name) == "cake prince" and _G.FarmAPI.IsValidEntity(Enemy) then
			return Enemy
		end
	end

	return nil
end

local function GetAliveCakeMobsByName(mobName)
	local Enemies = Workspace:FindFirstChild("Enemies")
	if not Enemies then return {} end

	local list = {}
	for _, mob in ipairs(Enemies:GetChildren()) do
		if mob.Name == mobName and IsCakeValidEntity(mob) then
			table.insert(list, mob)
		end
	end
	return list
end

local function FindNearestCakeMobFromList()
	local myRoot = _G.FarmAPI.GetRoot()
	local Enemies = Workspace:FindFirstChild("Enemies")
	if not myRoot or not Enemies then return nil, nil end

	local allowed = {}
	for _, name in ipairs(CakeTargetMobs) do
		allowed[name] = true
	end

	local bestMob = nil
	local bestDist = math.huge

	for _, mob in ipairs(Enemies:GetChildren()) do
		if allowed[mob.Name] and IsCakeValidEntity(mob) then
			local hrp = mob:FindFirstChild("HumanoidRootPart")
			if hrp then
				local dist = (hrp.Position - myRoot.Position).Magnitude
				if dist < bestDist then
					bestDist = dist
					bestMob = mob
				end
			end
		end
	end

	if bestMob then
		return bestMob, bestMob.Name
	end
	return nil, nil
end

--// AUTO SPAWN CAKE PRINCE
task.spawn(function()
	while task.wait(2) do
		if _G.AutoSpawnCP then
			pcall(function()
				local commF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
				local map = Workspace:FindFirstChild("Map")
				local cakeLoaf = map and map:FindFirstChild("CakeLoaf")
				local bigMirror = cakeLoaf and cakeLoaf:FindFirstChild("BigMirror")
				if not bigMirror then return end
				if _G.FarmAPI.HasCakePrinceInEnemies() then return end
				if bigMirror.Other and bigMirror.Other.Transparency == 0 then return end

				commF:InvokeServer("CakePrinceSpawner", true)
			end)
		end
	end
end)

--// LOOP ĐIỀU PHỐI LOGIC CAKE PRINCE (CẬP NHẬT MỤC TIÊU, BOSS, QUEST & _G BRING)
task.spawn(function()
	local commF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
	while task.wait(0.15) do
		if not _G.FarmCakePrince or TempleFlyConnection then
			CakeActiveTargetCF = nil
			CakeGoalType = nil
			CakeDiedDuringBoss = false
			CakeEnteredBossArea = false
			if _G.FarmCakePrince == false then
				SetCakeBringEnabled(false, nil)
			end
			continue
		end

		if not _G.FarmAPI.IsCharacterAlive() then
			if CakeGoalType == "Boss" or CakeGoalType == "Anchor" or CakeEnteredBossArea then
				CakeDiedDuringBoss = true
				CakeEnteredBossArea = false
			end
			SetCakeBringEnabled(false, nil)
			CakeActiveTargetCF = nil
			CakeGoalType = nil
			continue
		end

		local root = _G.FarmAPI.GetRoot()
		if not root then
			SetCakeBringEnabled(false, nil)
			CakeActiveTargetCF = nil
			continue
		end

		local aboveHeight = tonumber(_G.DOCAO_MOB) or 20
		local boss = _G.FarmAPI.GetCakePrince()
		local gateCF = _G.ToaDoCongVaoBoss or CFrame.new(-2151.82, 149.32, -12404.91)

		-- 1. Có Cake Prince trong Workspace.Enemies (không phân biệt hoa/thường) -> bay cổng vào boss rồi bám đánh tới khi chết
		if boss ~= nil then
			CakeLockedMobName = nil
			SetCakeBringEnabled(false, nil)

			local bossHRP = boss:FindFirstChild("HumanoidRootPart")
			local distToGate = (gateCF.Position - root.Position).Magnitude

			if distToGate <= 80 then
				CakeEnteredBossArea = true
				CakeDiedDuringBoss = false
			end

			if CakeDiedDuringBoss or not CakeEnteredBossArea then
				CakeGoalType = "Anchor"
				CakeActiveTargetCF = gateCF
			elseif bossHRP then
				CakeGoalType = "Boss"
				CakeActiveTargetCF = bossHRP.CFrame * CFrame.new(0, aboveHeight, 0)
			else
				CakeGoalType = "Anchor"
				CakeActiveTargetCF = gateCF
			end
			continue
		else
			CakeDiedDuringBoss = false
			CakeEnteredBossArea = false
		end

		-- 2. Chưa có Cake Prince & bật Auto Quest nhưng chưa có UI Quest -> bay tới NPC nhận Quest
		if _G.FarmAPI.ShouldCheckQuest() and not _G.FarmAPI.HasQuestUI() then
			CakeLockedMobName = nil
			SetCakeBringEnabled(false, nil)
			CakeGoalType = "Quest"
			CakeActiveTargetCF = _G.ToaDoNhiemVu

			if _G.ToaDoNhiemVu and (root.Position - _G.ToaDoNhiemVu.Position).Magnitude <= 4 and (tick() - lastCakeQuestTime >= 1.5) then
				lastCakeQuestTime = tick()
				local randomQuest = math.random(1, #cakeQuestData)
				pcall(function()
					commF:InvokeServer(unpack(cakeQuestData[randomQuest]))
				end)
				task.wait(0.35)
			end
			continue
		end

		-- 3. Đang khóa tên quái bánh -> bám quái cùng tên và bật _G.BatBring khi cách quái <= 100 stud
		if CakeLockedMobName then
			local sameNameMobs = GetAliveCakeMobsByName(CakeLockedMobName)
			if #sameNameMobs == 0 then
				CakeLockedMobName = nil
				SetCakeBringEnabled(false, nil)
				CakeActiveTargetCF = nil
			else
				local nearestSame = nil
				local minDist = math.huge
				for _, mob in ipairs(sameNameMobs) do
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then
						local d = (hrp.Position - root.Position).Magnitude
						if d < minDist then
							minDist = d
							nearestSame = mob
						end
					end
				end

				if nearestSame then
					local mobHRP = nearestSame:FindFirstChild("HumanoidRootPart")
					if mobHRP then
						local mobCF = mobHRP.CFrame * CFrame.new(0, aboveHeight, 0)
						CakeGoalType = "Mob"
						CakeActiveTargetCF = mobCF

						if (root.Position - mobHRP.Position).Magnitude <= 100 and (not _G.FarmAPI.ShouldCheckQuest() or _G.FarmAPI.HasQuestUI()) then
							SetCakeBringEnabled(true, CakeLockedMobName)
						end
					end
				end
				continue
			end
		end

		-- 4. Tìm quái gần nhất trong danh sách quái bánh
		local mob, mobName = FindNearestCakeMobFromList()
		if mob and mobName then
			local mobHRP = mob:FindFirstChild("HumanoidRootPart")
			if mobHRP then
				CakeLockedMobName = mobName
				local mobCF = mobHRP.CFrame * CFrame.new(0, aboveHeight, 0)
				CakeGoalType = "Mob"
				CakeActiveTargetCF = mobCF

				if (root.Position - mobHRP.Position).Magnitude <= 100 and (not _G.FarmAPI.ShouldCheckQuest() or _G.FarmAPI.HasQuestUI()) then
					SetCakeBringEnabled(true, CakeLockedMobName)
				end
			end
		else
			-- 5. Không có quái bánh -> bay tới điểm chờ FALLBACK_CF bằng hệ bay của ông
			SetCakeBringEnabled(false, nil)
			CakeGoalType = "Fallback"
			CakeActiveTargetCF = _G.CAKE_FALLBACK_CF
		end
	end
end)

--// LOOP BAY & TỰ CẦM WEAPON (TỰ BỎ QUA KHI BẬT FAST ATTACK V2)
task.spawn(function()
	local wasFlyingCake = false
	while true do
		local dt = RunService.Heartbeat:Wait()
		local canRun = _G.FarmCakePrince and not TempleFlyConnection and _G.FarmAPI.IsCharacterAlive()
		local myRoot = canRun and _G.FarmAPI.GetRoot() or nil

		if not myRoot or not CakeActiveTargetCF then
			if wasFlyingCake then
				wasFlyingCake = false
				CancelActiveFlyTween()
				if not HasActiveFlyTask() then
					if DisableAntiGravity then pcall(DisableAntiGravity) end
					if DisableNoclip then pcall(DisableNoclip) end
				end
			end
			continue
		end

		wasFlyingCake = true
		if EnableAntiGravity then pcall(EnableAntiGravity, myRoot) end
		if EnableNoclip then pcall(EnableNoclip) end
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero

		if CakeGoalType == "Mob" or CakeGoalType == "Boss" then
			SafeEquipCakeWeapon()
		end

		local baseSpeed = tonumber(_G.SPEED) or 200
		local boostDist = tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE or 100
		local boostSpd = tonumber(_G.BOOST_SPEED) or BOOST_SPEED or 5000
		local distNow = (CakeActiveTargetCF.Position - myRoot.Position).Magnitude
		local speedNow = (distNow <= boostDist) and boostSpd or baseSpeed

		StepFlyToCFrame(myRoot, CakeActiveTargetCF, dt, speedNow)
	end
end)

CreateToggleIn(LeftScroll, "Nhận Quest Bone/Cake", _G.AutoQuestBone, function(Value)
    _G.AutoQuestBone = Value
    MenuConfig.BoneAutoQuestEnabled = Value
    SaveMenuConfig()
end, nil, 4)

local ChestDivider = Instance.new("Frame", LeftScroll)
ChestDivider.Name = "ChestDivider"
ChestDivider.LayoutOrder = 5
ChestDivider.Size = UDim2.new(0.88, 0, 0, 3)
ChestDivider.BackgroundColor3 = CARD_STROKE
ChestDivider.BackgroundTransparency = 0
ChestDivider.BorderSizePixel = 0
ChestDivider.ZIndex = 108

local dividerGradient = Instance.new("UIGradient", ChestDivider)
dividerGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
dividerGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0.0, 1.0),  -- Mép trái: mờ hẳn
    NumberSequenceKeypoint.new(0.25, 0.75),
    NumberSequenceKeypoint.new(0.5, 0.45), -- Giữa: rõ bình thường (khớp mức cũ)
    NumberSequenceKeypoint.new(0.75, 0.75),
    NumberSequenceKeypoint.new(1.0, 1.0),  -- Mép phải: mờ hẳn
})

_G.FarmChest = _G.FarmChest or false
local CHEST_SCAN_INTERVAL = tonumber(Sec) or 0.15

CreateToggleIn(LeftScroll, "Farm Rương", _G.FarmChest, function(Value)
	_G.FarmChest = Value
	if Value and GetCurrentBeli then LastBeli = GetCurrentBeli() end
	TargetChest = nil
	TouchTimer = 0
	MenuConfig.ChestEnabled = Value
	SaveMenuConfig()
	if not Value then
		if CancelActiveFlyTween then pcall(CancelActiveFlyTween) end
		if HasActiveFlyTask and not HasActiveFlyTask() then
			if DisableAntiGravity then pcall(DisableAntiGravity) end
			if DisableNoclip then pcall(DisableNoclip) end
		end
	end
end, nil, 6)

local function IsChestActive(Chest)
	if not Chest or not Chest.Parent then return false end
	if IgnoredChests and IgnoredChests[Chest] then return false end
	if Chest:GetAttribute("IsDisabled") then return false end
	if SelectedIsland and not Chest:IsDescendantOf(SelectedIsland) then return false end
	return true
end

local function FindNearestTaggedChest()
	local char = LocalPlayer and LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local MyRoot = (hum and hum.Health > 0) and (GetRoot and GetRoot() or char:FindFirstChild("HumanoidRootPart")) or nil
	if not MyRoot then return nil end

	local Position = char:GetPivot().Position
	local Distance, Nearest = math.huge, nil
	local Chests = CollectionService:GetTagged("_ChestTagged")

	for i = 1, #Chests do
		local Chest = Chests[i]
		if IsChestActive(Chest) then
			local Magnitude = (Chest:GetPivot().Position - Position).Magnitude
			if Magnitude < Distance then
				Distance = Magnitude
				Nearest = Chest
			end
		end
	end

	return Nearest
end

-- Loop quét rương gần nhất
task.spawn(function()
	while true do
		task.wait(tonumber(Sec) or CHEST_SCAN_INTERVAL)
		if not _G.FarmChest or TempleFlyConnection or _G.FarmCakePrince or _G.BayToiTrai then
			TargetChest = nil
			TouchTimer = 0
			continue
		end

		pcall(function()
			local char = LocalPlayer and LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not char or not hum or hum.Health <= 0 then
				TargetChest = nil
				TouchTimer = 0
				return
			end

			if not TargetChest or not IsChestActive(TargetChest) then
				TargetChest = FindNearestTaggedChest()
				TouchTimer = 0
			end
		end)
	end
end)

-- Loop bay tới rương bằng hệ thống bay của ông (StepFlyToCFrame + AntiGravity + Noclip)
task.spawn(function()
	local wasFlyingChest = false
	while true do
		local dt = RunService.Heartbeat:Wait()
		local char = LocalPlayer and LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local isAlive = hum ~= nil and hum.Health > 0
		local canRun = _G.FarmChest and isAlive and not TempleFlyConnection and not _G.FarmCakePrince and not _G.BayToiTrai
		local myRoot = canRun and (GetRoot and GetRoot() or char:FindFirstChild("HumanoidRootPart")) or nil

		if not myRoot then
			TargetChest = nil
			TouchTimer = 0
			if wasFlyingChest then
				wasFlyingChest = false
				if CancelActiveFlyTween then pcall(CancelActiveFlyTween) end
				if HasActiveFlyTask and not HasActiveFlyTask() then
					if DisableAntiGravity then pcall(DisableAntiGravity) end
					if DisableNoclip then pcall(DisableNoclip) end
				end
			end
			continue
		end

		if not TargetChest or not IsChestActive(TargetChest) then
			TargetChest = FindNearestTaggedChest()
			TouchTimer = 0
		end

		if TargetChest then
			wasFlyingChest = true
			if EnableAntiGravity then pcall(EnableAntiGravity, myRoot) end
			if EnableNoclip then pcall(EnableNoclip) end
			myRoot.AssemblyLinearVelocity = Vector3.zero
			myRoot.AssemblyAngularVelocity = Vector3.zero

			local targetCF = TargetChest:GetPivot() * CFrame.new(0, tonumber(_G.DOCAO_CHEST) or 0, 0)
			local distance = (targetCF.Position - myRoot.Position).Magnitude

			if distance <= 4 then
				TouchTimer = TouchTimer + dt

				if firetouchinterest then
					local touchPart = TargetChest:IsA("BasePart") and TargetChest
						or TargetChest.PrimaryPart
						or TargetChest:FindFirstChildOfClass("BasePart")
					if touchPart then
						pcall(firetouchinterest, myRoot, touchPart, 0)
						pcall(firetouchinterest, myRoot, touchPart, 1)
					end
				end

				if TouchTimer >= 0.5 then
					if IgnoredChests then IgnoredChests[TargetChest] = true end
					TargetChest = nil
					TouchTimer = 0
					if CancelActiveFlyTween then pcall(CancelActiveFlyTween) end
					continue
				end
			else
				TouchTimer = 0
			end

			if StepFlyToCFrame then
				pcall(StepFlyToCFrame, myRoot, targetCF, dt)
			end
		else
			TouchTimer = 0
			if wasFlyingChest then
				wasFlyingChest = false
				if CancelActiveFlyTween then pcall(CancelActiveFlyTween) end
				if HasActiveFlyTask and not HasActiveFlyTask() then
					if DisableAntiGravity then pcall(DisableAntiGravity) end
					if DisableNoclip then pcall(DisableNoclip) end
				end
			end
		end
	end
end)

--// CỘT PHẢI: CHẾ ĐỘ BAY, TỐC ĐỘ BAY, ĐỘ CAO FARM, KHOẢNG CÁCH BRING, TỐC ĐỘ THUYỀN, FAST ATTACK V1/V2/FRUIT
-- 1. Chọn chế độ bay
local FlyModeCard = Instance.new("Frame", RightScroll)
FlyModeCard.Name = "FlyModeCard"
FlyModeCard.LayoutOrder = 1
FlyModeCard.Size = UDim2.new(0.96, 0, 0, 44)
FlyModeCard.BackgroundColor3 = CARD_BG
FlyModeCard.BackgroundTransparency = 0.25
FlyModeCard.BorderSizePixel = 0
FlyModeCard.ZIndex = 108
Instance.new("UICorner", FlyModeCard).CornerRadius = UDim.new(0, 6)

local fmCardStroke = Instance.new("UIStroke", FlyModeCard)
fmCardStroke.Thickness = 1
fmCardStroke.Color = CARD_STROKE

local fmCardTitle = Instance.new("TextLabel", FlyModeCard)
fmCardTitle.Size = UDim2.new(1, -12, 0, 16)
fmCardTitle.Position = UDim2.new(0, 7, 0, 2)
fmCardTitle.BackgroundTransparency = 1
fmCardTitle.Text = "Chọn chế độ bay"
fmCardTitle.Font = Enum.Font.Cartoon
fmCardTitle.TextSize = 11
fmCardTitle.TextColor3 = TEXT_COLOR
fmCardTitle.TextXAlignment = Enum.TextXAlignment.Left
fmCardTitle.ZIndex = 109

local fmCardRow = Instance.new("Frame", FlyModeCard)
fmCardRow.Size = UDim2.new(1, -14, 0, 20)
fmCardRow.Position = UDim2.new(0, 7, 0, 20)
fmCardRow.BackgroundTransparency = 1
fmCardRow.ZIndex = 109

local fmButtons = {}
local function RefreshFlyModeUI(silent)
    for key, btn in pairs(fmButtons) do
        local active = (key == FlyMode)
        btn.BackgroundColor3 = active and ON_BG or OFF_BG
        btn.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(165, 195, 220)
    end
    if not silent then
        MenuConfig.FlyMode = FlyMode
        SaveMenuConfig()
    end
end

for idx, modeName in ipairs({ "Tween", "Lerp" }) do
    local btn = Instance.new("TextButton", fmCardRow)
    btn.Size = UDim2.new(0.5, -2, 1, 0)
    btn.Position = UDim2.new((idx - 1) * 0.5, (idx == 2) and 2 or 0, 0, 0)
    btn.Text = modeName
    btn.Font = Enum.Font.Cartoon
    btn.TextSize = 10
    btn.AutoButtonColor = false
    btn.ZIndex = 110
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    btn.MouseButton1Click:Connect(function()
        FlyMode = modeName
        CancelActiveFlyTween()
        RefreshFlyModeUI(false)
    end)
    fmButtons[modeName] = btn
end
RefreshFlyModeUI(true)

-- 2. Tốc độ bay
CreateSliderIn(RightScroll, "Tốc độ bay", 100, 340, _G.SPEED, function(Value)
    _G.SPEED = Value
    MenuConfig.Speed = Value
    SaveMenuConfig()
end, 2)

-- 3. Độ cao farm
CreateSliderIn(RightScroll, "Độ cao farm", 0, 100, _G.DOCAO_MOB, function(Value)
    _G.DOCAO_MOB = Value
    MenuConfig.HeightMob = Value
    SaveMenuConfig()
end, 3)

-- 4. Khoảng cách bring (dưới Độ cao farm)
_G.Pham_Vi_Bring = math.clamp(tonumber(_G.Pham_Vi_Bring) or tonumber(MenuConfig.BringDistance) or 250, 100, 1000)
_G.BRING_DISTANCE = _G.Pham_Vi_Bring
CreateSliderIn(RightScroll, "Khoảng cách bring", 100, 1000, _G.Pham_Vi_Bring, function(Value)
    _G.Pham_Vi_Bring = Value
    _G.BRING_DISTANCE = Value
    MenuConfig.BringDistance = Value
    SaveMenuConfig()
end, 4)

-- 5. Tốc độ thuyền (Slider + Toggle)
CreateSliderIn(RightScroll, "Tốc độ thuyền", 100, 500, _G.BOAT_SPEED, function(Value)
    _G.BOAT_SPEED = Value
    MenuConfig.BoatSpeed = Value
    SaveMenuConfig()
end, 5)

CreateToggleIn(RightScroll, "Tốc độ thuyền", MenuConfig.BoatEnabled, function(Value)
    _G.BoostSpeedBoat = Value
    MenuConfig.BoatEnabled = Value
    SaveMenuConfig()
end, nil, 6)

-- 6. Fast Attack V1
CreateToggleIn(RightScroll, "Fast Attack V1", normalFastAttackEnabled, function(Value)
    normalFastAttackEnabled = Value
    MenuConfig.NormalFastAttackEnabled = Value
    SaveMenuConfig()
end, nil, 7)

-- 7. Fast Attack V2
CreateToggleIn(RightScroll, "Fast Attack V2", enabled, function(Value)
    enabled = Value
    MenuConfig.FastAttackEnabled = Value
    SaveMenuConfig()
end, nil, 8)

-- 8. Fast Attack Fruit
CreateToggleIn(RightScroll, "Fast Attack Fruit", fruitAttackEnabled, function(Value)
    fruitAttackEnabled = Value
    MenuConfig.FruitAttackEnabled = Value
    SaveMenuConfig()
end, nil, 9)

-- ===================================================
-- 2. TAB FRUIT: BAY TỚI TRÁI & UpdStFruit (STORE FRUIT)
-- ===================================================
local FruitScroll = CreateSingleScroll(TabPages.Fruit)

CreateToggleIn(FruitScroll, "Bay tới trái", _G.BayToiTrai, function(Value)
    _G.BayToiTrai = Value
    TargetFruit = nil
    MenuConfig.FruitEnabled = Value
    SaveMenuConfig()
    if not Value then
        CancelActiveFlyTween()
        if not HasActiveFlyTask() then
            DisableAntiGravity()
            DisableNoclip()
        end
    end
end, nil, 1)

local function FindNearestFruit()
    local MyRoot = GetRoot()
    if not MyRoot then return nil end

    local Nearest = nil
    local NearestDistance = math.huge

    for _, x1 in pairs(Workspace:GetChildren()) do
        if string.find(x1.Name, "Fruit") then
            local Handle = x1:FindFirstChild("Handle")
            if Handle and Handle:IsA("BasePart") then
                local Distance = (Handle.Position - MyRoot.Position).Magnitude
                if Distance < NearestDistance then
                    NearestDistance = Distance
                    Nearest = Handle
                end
            end
        end
    end

    return Nearest
end

-- Loop bay tới trái (không có trái thì để nhân vật bình thường)
task.spawn(function()
    local wasFlyingFruit = false
    while true do
        local dt = RunService.Heartbeat:Wait()
        local canRun = _G.BayToiTrai and not TempleFlyConnection and not _G.FarmCakePrince
        local myRoot = canRun and GetRoot() or nil

        if not myRoot then
            TargetFruit = nil
            if wasFlyingFruit then
                wasFlyingFruit = false
                CancelActiveFlyTween()
                if not HasActiveFlyTask() then
                    DisableAntiGravity()
                    DisableNoclip()
                end
            end
            continue
        end

        if not TargetFruit or not TargetFruit.Parent then
            TargetFruit = FindNearestFruit()
        end

        if TargetFruit and TargetFruit:IsA("BasePart") then
            wasFlyingFruit = true
            EnableAntiGravity(myRoot)
            EnableNoclip()
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero

            local targetCF = TargetFruit.CFrame * CFrame.new(0, tonumber(_G.DOCAO_FRUIT) or 0, 0)
            local distance = (targetCF.Position - myRoot.Position).Magnitude

            if distance <= 4 and firetouchinterest then
                firetouchinterest(myRoot, TargetFruit, 0)
                firetouchinterest(myRoot, TargetFruit, 1)
            end

            StepFlyToCFrame(myRoot, targetCF, dt)
        else
            if wasFlyingFruit then
                wasFlyingFruit = false
                CancelActiveFlyTween()
                if not HasActiveFlyTask() then
                    DisableAntiGravity()
                    DisableNoclip()
                end
            end
        end
    end
end)

local replicated = ReplicatedStorage
UpdStFruit = function()
    local plr = LocalPlayer
    local backpack = plr and plr:FindFirstChild("Backpack")
    if not backpack then return end

    for _, x in next, backpack:GetChildren() do
        local StoreFruit = x:FindFirstChild("EatRemote", true)
        if StoreFruit and StoreFruit.Parent then
            pcall(function()
                replicated.Remotes.CommF_:InvokeServer(
                    "StoreFruit",
                    StoreFruit.Parent:GetAttribute("OriginalName"),
                    backpack:FindFirstChild(x.Name)
                )
            end)
        end
    end
end

local StoreFruitBtn = Instance.new("TextButton", FruitScroll)
StoreFruitBtn.Name = "StoreFruitBtn"
StoreFruitBtn.LayoutOrder = 2
StoreFruitBtn.Size = UDim2.new(0.96, 0, 0, 34)
StoreFruitBtn.Text = "Cất Trái (Store Fruit)"
StoreFruitBtn.Font = Enum.Font.Cartoon
StoreFruitBtn.TextSize = 12
StoreFruitBtn.TextColor3 = TEXT_COLOR
StoreFruitBtn.BackgroundColor3 = CARD_BG
StoreFruitBtn.BackgroundTransparency = 0.25
StoreFruitBtn.AutoButtonColor = false
StoreFruitBtn.ZIndex = 108
Instance.new("UICorner", StoreFruitBtn).CornerRadius = UDim.new(0, 6)

local storeFruitStroke = Instance.new("UIStroke", StoreFruitBtn)
storeFruitStroke.Thickness = 1
storeFruitStroke.Color = CARD_STROKE

StoreFruitBtn.MouseButton1Click:Connect(function()
    UpdStFruit()
end)

-- ===================================================
-- 3. TAB RACE AND V4: ĐỀN THỜI GIAN + AUTO RACE V4
-- ===================================================
local RaceV4Scroll = CreateSingleScroll(TabPages.RaceV4)

local TempleBtn = Instance.new("TextButton", RaceV4Scroll)
TempleBtn.Name = "TempleOfTimeBtn"
TempleBtn.LayoutOrder = 1
TempleBtn.Size = UDim2.new(0.96, 0, 0, 34)
TempleBtn.Text = "Bay tới của tộc"
TempleBtn.Font = Enum.Font.Cartoon
TempleBtn.TextSize = 12
TempleBtn.TextColor3 = TEXT_COLOR
TempleBtn.BackgroundColor3 = CARD_BG
TempleBtn.BackgroundTransparency = 0.25
TempleBtn.AutoButtonColor = false
TempleBtn.ZIndex = 108
Instance.new("UICorner", TempleBtn).CornerRadius = UDim.new(0, 6)

local templeStroke = Instance.new("UIStroke", TempleBtn)
templeStroke.Thickness = 1
templeStroke.Color = CARD_STROKE

TempleBtn.MouseButton1Click:Connect(function()
    SpawnToIsland("TempleOfTime")
end)

CreateToggleIn(RaceV4Scroll, "Auto Race V4", _G.TuBatV4, function(Value)
    _G.TuBatV4 = Value
    MenuConfig.AutoRaceV4Enabled = Value
    SaveMenuConfig()
end, nil, 2)

task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            if _G.TuBatV4 then
                local char = LocalPlayer.Character
                local raceEnergy = char and char:FindFirstChild("RaceEnergy")
                if raceEnergy and raceEnergy.Value == 1 then
                    local backpack = LocalPlayer:FindFirstChild("Backpack")
                    local awakening = (backpack and backpack:FindFirstChild("Awakening")) or (char and char:FindFirstChild("Awakening"))
                    local remote = awakening and awakening:FindFirstChild("RemoteFunction")
                    if remote then
                        remote:InvokeServer({ true })
                    end
                end
            end
        end)
    end
end)

-- ===================================================
-- 4. TAB ESP
-- ===================================================
local EspScroll = CreateSingleScroll(TabPages.ESP)

CreateToggleIn(EspScroll, "ESP Trái", MenuConfig.EspFruitEnabled, function(Value)
    SetFruitESPEnabled(Value)
    MenuConfig.EspFruitEnabled = Value
    SaveMenuConfig()
end, nil, 1)

CreateToggleIn(EspScroll, "ESP NPC Bán trái", MenuConfig.EspNpcEnabled, function(Value)
    SetNpcESPEnabled(Value)
    MenuConfig.EspNpcEnabled = Value
    SaveMenuConfig()
end, nil, 2)

CreateToggleIn(EspScroll, "ESP Người chơi", _G.EspPlayer, function(Value)
    _G.EspPlayer = Value
    MenuConfig.EspPlayerEnabled = Value
    SaveMenuConfig()
    pcall(EspPly)
end, nil, 3)

CreateToggleIn(EspScroll, "ESP Đảo / Địa điểm", _G.EspLocation, function(Value)
    _G.EspLocation = Value
    MenuConfig.EspLocationEnabled = Value
    SaveMenuConfig()
    pcall(LocationEsp)
end, nil, 4)

CreateToggleIn(EspScroll, "ESP Legendary Sword", _G.EspLegendarySword, function(Value)
    _G.EspLegendarySword = Value
    MenuConfig.EspLegendarySwordEnabled = Value
    SaveMenuConfig()
    pcall(LegenSword)
end, nil, 5)

CreateToggleIn(EspScroll, "ESP Haki Color", _G.EspHakiColor, function(Value)
    _G.EspHakiColor = Value
    MenuConfig.EspHakiColorEnabled = Value
    SaveMenuConfig()
    pcall(HakiClorEsp)
end, nil, 6)

CreateToggleIn(EspScroll, "ESP Hoa", _G.EspFlower, function(Value)
    _G.EspFlower = Value
    MenuConfig.EspFlowerEnabled = Value
    SaveMenuConfig()
    pcall(flowerEsp)
end, nil, 7)

CreateToggleIn(EspScroll, "ESP Gear", _G.EspGear, function(Value)
    _G.EspGear = Value
    MenuConfig.EspGearEnabled = Value
    SaveMenuConfig()
    pcall(gearEsp)
end, nil, 8)

CreateToggleIn(EspScroll, "ESP Berry", _G.EspBerry, function(Value)
    _G.EspBerry = Value
    MenuConfig.EspBerryEnabled = Value
    SaveMenuConfig()
    pcall(berriesEsp)
end, nil, 9)

CreateToggleIn(EspScroll, "ESP Rương", _G.EspChest, function(Value)
    _G.EspChest = Value
    MenuConfig.EspChestEnabled = Value
    SaveMenuConfig()
    pcall(ChestEsp)
end, nil, 10)

CreateToggleIn(EspScroll, "ESP Thuyền Của Bạn", _G.EspThuyen, function(Value)
    _G.EspThuyen = Value
    _G.BoatESP = Value
    if not Value then
        cachedMyBoatCore = nil
        local boatsFolder = Workspace:FindFirstChild("Boats")
        if boatsFolder then
            for _, boat in ipairs(boatsFolder:GetChildren()) do
                for _, bill in ipairs(boat:GetDescendants()) do
                    if bill:IsA("BillboardGui") and bill.Name == "AxiomBoatESP" then
                        bill:Destroy()
                    end
                end
            end
        end
    end
    MenuConfig.EspBoatEnabled = Value
    SaveMenuConfig()
end, nil, 11)

SwitchTab(ActiveTabKey)

-- ===================================================
-- ĐOẠN 4B-1: REMOTE & HÀM XỬ LÝ FAST ATTACK V2
-- ===================================================
local Enemies = Workspace:WaitForChild("Enemies")
local Characters = Workspace:FindFirstChild("Characters")
local Modules = ReplicatedStorage:WaitForChild("Modules")
local Net = Modules:WaitForChild("Net")

_G.BanKinhCam = tonumber(_G.BanKinhCam) or 100
_G.BanKinhDanh = tonumber(_G.BanKinhDanh) or 100
_G.TocDoDanh = tonumber(_G.TocDoDanh) or 0.005

pcall(function()
    local cameraModule = require(ReplicatedStorage.Util.CameraShaker)
    cameraModule:Stop()
end)

local AttackRemoteTarget
local AttackRemoteId

local function InitializeHitRegistration()
    local foldersToCheck = {
        ReplicatedStorage:FindFirstChild("Util"),
        ReplicatedStorage:FindFirstChild("Common"),
        ReplicatedStorage:FindFirstChild("Remotes"),
        ReplicatedStorage:FindFirstChild("Assets"),
        ReplicatedStorage:FindFirstChild("FX"),
    }

    for _, folder in ipairs(foldersToCheck) do
        if folder then
            for _, child in ipairs(folder:GetChildren()) do
                if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
                    AttackRemoteTarget = child
                    AttackRemoteId = child:GetAttribute("Id")
                end
            end

            folder.ChildAdded:Connect(function(child)
                if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
                    AttackRemoteTarget = child
                    AttackRemoteId = child:GetAttribute("Id")
                end
            end)
        end
    end
end

InitializeHitRegistration()

local function IsAlive(model)
    if not model then return false end
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    return humanoid and humanoid.Health > 0
end

local function GetTargetsInRange(character, range)
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return {} end

    local origin = rootPart.Position
    local targets = {}

    local function scanFolder(folder)
        if not folder then return end
        for _, entity in ipairs(folder:GetChildren()) do
            if entity ~= character and not entity:GetAttribute("IsBoat") and IsAlive(entity) then
                local entityRoot = entity:FindFirstChild("HumanoidRootPart")
                if entityRoot and (entityRoot.Position - origin).Magnitude <= range then
                    table.insert(targets, entity)
                end
            end
        end
    end

    scanFolder(Enemies)
    scanFolder(Characters)

    return targets
end

local function MatchesToolConfig(tool)
    if not tool or not tool:IsA("Tool") then return false end
    local selected = _G.FastAttackTool or TOOL or "Melee"
    return string.lower(tool.ToolTip) == string.lower(tostring(selected))
end

local function GetMatchingToolNames(character)
    local names = {}
    local seen = {}
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local containers = { character, backpack }

    for _, container in ipairs(containers) do
        if container then
            for _, item in ipairs(container:GetChildren()) do
                if MatchesToolConfig(item) and not seen[item.Name] then
                    seen[item.Name] = true
                    table.insert(names, item.Name)
                end
            end
        end
    end

    return names
end

local function FireEquipEventByToolTip(character)
    local equipRange = tonumber(_G.BanKinhCam) or 100
    local nearby100 = GetTargetsInRange(character, equipRange)
    if #nearby100 == 0 then return false end

    if tick() - lastEquipTime < 0.35 then
        return true
    end

    local weaponNames = GetMatchingToolNames(character)
    local backpack = LocalPlayer:FindFirstChild("Backpack")

    if backpack then
        for _, weaponName in ipairs(weaponNames) do
            local tool = backpack:FindFirstChild(weaponName)
            local event = tool and tool:FindFirstChild("EquipEvent")
            if event then
                pcall(function()
                    event:FireServer(true)
                end)
            end
        end
        if #weaponNames > 0 then
            lastEquipTime = tick()
        end
    end

    return true
end

local function SendAttackAndHit()
    if not enabled then return end

    local character = LocalPlayer.Character
    if not character or not IsAlive(character) then return end

    local hasEnemyNear = FireEquipEventByToolTip(character)
    if not hasEnemyNear then return end

    local hitRange = tonumber(_G.BanKinhDanh) or 100
    local targetsInRange = GetTargetsInRange(character, hitRange)
    if #targetsInRange == 0 then return end

    local hitTargets = {}
    local mainTargetPart = nil

    for _, enemy in ipairs(targetsInRange) do
        local part = enemy:FindFirstChild("Head")
            or enemy:FindFirstChild("UpperTorso")
            or enemy:FindFirstChild("HumanoidRootPart")
            or enemy.PrimaryPart

        if part then
            table.insert(hitTargets, { enemy, part })
            if not mainTargetPart then
                mainTargetPart = part
            end
        end
    end

    if not mainTargetPart or #hitTargets == 0 then return end

    local attackRemote = Net:FindFirstChild("RE/RegisterAttack")
    local hitRemote = Net:FindFirstChild("RE/RegisterHit")

    if attackRemote then
        pcall(function()
            attackRemote:FireServer(0)
        end)
    end

    if hitRemote then
        pcall(function()
            hitRemote:FireServer(mainTargetPart, hitTargets)
        end)
    end

    if AttackRemoteTarget and AttackRemoteId then
        pcall(function()
            local seedRemote = Net:FindFirstChild("seed")
            local seed = seedRemote and seedRemote:InvokeServer() or 1
            local remoteCode = "RE/RegisterHit"
            local encryptionKey = math.floor(Workspace:GetServerTimeNow() / 10 % 10) + 1

            local encodedString = string.gsub(remoteCode, ".", function(char)
                return string.char(bit32.bxor(string.byte(char), encryptionKey))
            end)

            local finalId = bit32.bxor(AttackRemoteId + 909090, seed * 2)
            local targetRemote = cloneref and cloneref(AttackRemoteTarget) or AttackRemoteTarget

            targetRemote:FireServer(
                encodedString,
                finalId,
                mainTargetPart,
                hitTargets
            )
        end)
    end
end

-- ===================================================
-- ĐOẠN 4B-2: MODULE & HÀM XỬ LÝ FAST ATTACK V1
-- ===================================================
local NormalFastAttackModule={}
local NormalHitRegistrationModule={}

NormalFastAttackModule.Rate=0.005

local function IsNormalEntityAlive(entity)
    if not entity then return false end
    local humanoid=entity:FindFirstChild("Humanoid") or entity:FindFirstChildOfClass("Humanoid")
    return humanoid and humanoid.Health>0
end

local function GetNormalEnemiesInRange(character,range)
    local targets={}
    local rootPivot=character:GetPivot()
    if not rootPivot then return targets end
    local playerPos=rootPivot.Position

    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if enemiesFolder then
        for _,enemy in ipairs(enemiesFolder:GetChildren()) do
            local rootPart=enemy:FindFirstChild("HumanoidRootPart")
            if rootPart and IsNormalEntityAlive(enemy) then
                if (rootPart.Position-playerPos).Magnitude<=range then
                    table.insert(targets,enemy)
                end
            end
        end
    end

    for _,otherPlayer in ipairs(Players:GetPlayers()) do
        if otherPlayer~=LocalPlayer and otherPlayer.Character then
            local rootPart=otherPlayer.Character:FindFirstChild("HumanoidRootPart")
            if rootPart and IsNormalEntityAlive(otherPlayer.Character) then
                if (rootPart.Position-playerPos).Magnitude<=range then
                    table.insert(targets,otherPlayer.Character)
                end
            end
        end
    end

    return targets
end

local function AttackNoCoolDown()
    local character=LocalPlayer.Character
    if not character then return end

    local equippedWeapon=nil
    for _,item in ipairs(character:GetChildren()) do
        if item:IsA("Tool") then
            equippedWeapon=item
            break
        end
    end
    if not equippedWeapon then return end

    local enemiesInRange=GetNormalEnemiesInRange(character,60)
    if #enemiesInRange==0 then return end

    local modules=ReplicatedStorage:FindFirstChild("Modules")
    if not modules then return end

    local netFolder=modules:FindFirstChild("Net")
    local attackEvent=netFolder and netFolder:FindFirstChild("RE/RegisterAttack")
    local hitEvent=netFolder and netFolder:FindFirstChild("RE/RegisterHit")
    if not attackEvent or not hitEvent then return end

    local targets,mainTarget={},nil
    local HitboxLimbs={"RightLowerArm","RightUpperArm","LeftLowerArm","LeftUpperArm","RightHand","LeftHand"}

    for _,enemy in ipairs(enemiesInRange) do
        if not enemy:GetAttribute("IsBoat") then
            local limb=enemy:FindFirstChild(HitboxLimbs[math.random(#HitboxLimbs)]) or enemy.PrimaryPart
            if limb then
                table.insert(targets,{enemy,limb})
                mainTarget=limb
            end
        end
    end

    if not mainTarget then return end

    pcall(function()
        attackEvent:FireServer(0)
    end)

    local playerScripts=LocalPlayer:FindFirstChild("PlayerScripts")
    local localScript=playerScripts and playerScripts:FindFirstChildOfClass("LocalScript")
    local hitFunction

    if getsenv and localScript then
        pcall(function()
            local scriptEnv=getsenv(localScript)
            if scriptEnv and scriptEnv._G then
                hitFunction=scriptEnv._G.SendHitsToServer
            end
        end)
    end

    local flagsModule=modules:FindFirstChild("Flags")
    local successFlags,combatRemoteThread=pcall(function()
        return flagsModule and require(flagsModule).COMBAT_REMOTE_THREAD or false
    end)

    if successFlags and combatRemoteThread and hitFunction then
        pcall(function()
            hitFunction(mainTarget,targets)
        end)
    else
        pcall(function()
            hitEvent:FireServer(mainTarget,targets)
        end)
    end
end

local function GetNormalMonsterAura()
    local char=LocalPlayer.Character
    local hrp=char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false,nil end

    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if enemiesFolder then
        for _,b in pairs(enemiesFolder:GetChildren()) do
            local c=b:FindFirstChild("UpperTorso") or b:FindFirstChild("Head")
            if b:FindFirstChild("HumanoidRootPart",true) and c then
                if (c.Position-hrp.Position).Magnitude<=50 then
                    return true,c.Position
                end
            end
        end
        for _,d in pairs(enemiesFolder:GetChildren()) do
            local health=d:FindFirstChild("Health")
            local engine=d:FindFirstChild("Engine")
            if health and health.Value>0 and d:FindFirstChild("VehicleSeat") and engine then
                return true,engine.Position
            end
        end
    end

    local seaBeastsFolder=Workspace:FindFirstChild("SeaBeasts")
    if seaBeastsFolder then
        for _,d in pairs(seaBeastsFolder:GetChildren()) do
            local beastHrp=d:FindFirstChild("HumanoidRootPart")
            local health=d:FindFirstChild("Health")
            if beastHrp and health and health.Value>0 then
                return true,beastHrp.Position
            end
        end
    end

    return false,nil
end

local function ActivateEquippedToolUpvalues()
    local character=LocalPlayer.Character
    local tool=character and character:FindFirstChildOfClass("Tool")
    if not tool or not getconnections or not getupvalues then return end

    pcall(function()
        for _,conn in next,getconnections(tool.Activated) do
            if typeof(conn.Function)=="function" then
                getupvalues(conn.Function)
            end
        end
    end)
end

function NormalFastAttackModule.GetNearbyTargets(character,folder)
    local characterPosition=character:GetPivot().Position
    local nearbyTargets={}
    if not folder then return nearbyTargets end
    local children=folder:GetChildren()

    for i=1,#children do
        local target=children[i]
        local humanoid=target:FindFirstChild("Humanoid")
        local rootPart=target:FindFirstChild("HumanoidRootPart")

        if humanoid and rootPart and humanoid.Health>0 then
            local distance=(rootPart.Position-characterPosition).Magnitude
            if distance<=60 then
                table.insert(nearbyTargets,target)
            end
        end
    end
    return nearbyTargets
end

function NormalFastAttackModule.GetTargetParts(targetList)
    local result={}
    for i=1,#targetList do
        local target=targetList[i]
        local head=target:FindFirstChild("Head") or target.PrimaryPart
        if head then
            table.insert(result,{target,head})
        end
    end
    return result
end

function NormalFastAttackModule.GetAllTargets(character)
    local allTargets={}
    local enemiesList=NormalFastAttackModule.GetNearbyTargets(character,Enemies)
    local charsList=NormalFastAttackModule.GetNearbyTargets(character,Characters)

    for i=1,#enemiesList do
        table.insert(allTargets,enemiesList[i])
    end
    for i=1,#charsList do
        table.insert(allTargets,charsList[i])
    end
    return allTargets
end

function NormalFastAttackModule.ExecuteFastAttack()
    local character=LocalPlayer.Character
    if not character then return end

    local tool=character:FindFirstChildOfClass("Tool")
    if not tool then return end

    local targets=NormalFastAttackModule.GetAllTargets(character)
    if #targets<1 then return end

    local targetParts=NormalFastAttackModule.GetTargetParts(targets)
    if #targetParts<1 then return end

    local attackRemote=Net:FindFirstChild("RE/RegisterAttack")
    local hitRemote=Net:FindFirstChild("RE/RegisterHit")
    if not attackRemote or not hitRemote then return end

    pcall(function()
        attackRemote:FireServer(0.000000002)
        hitRemote:FireServer(targetParts[1][2],targetParts)
    end)
end

function NormalHitRegistrationModule.Execute()
    local character=LocalPlayer.Character
    if not character then return end

    local humanoidRootPart=character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end

    local hitTargets={}

    local function ScanFolder(folder)
        if not folder then return end
        local children=folder:GetChildren()
        for i=1,#children do
            local target=children[i]
            local humanoid=target:FindFirstChild("Humanoid")
            local rootPart=target:FindFirstChild("HumanoidRootPart")

            if humanoid and rootPart and humanoid.Health>0 and target~=character then
                local distance=(rootPart.Position-humanoidRootPart.Position).Magnitude
                if distance<=60 then
                    for _,child in ipairs(target:GetChildren()) do
                        if child:IsA("BasePart") then
                            table.insert(hitTargets,{target,child})
                        end
                    end
                end
            end
        end
    end

    ScanFolder(Enemies)
    ScanFolder(Characters)

    local tool=character:FindFirstChildOfClass("Tool")
    if #hitTargets>0 and tool and (tool:GetAttribute("WeaponType")=="Melee" or tool:GetAttribute("WeaponType")=="Sword") then
        local targetHead=hitTargets[1][1]:FindFirstChild("Head")
        if not targetHead then return end

        pcall(function()
            local seedRemote=Net:FindFirstChild("seed")
            local seed=seedRemote and seedRemote:InvokeServer() or 1

            local attackRemote=Net:FindFirstChild("RE/RegisterAttack")
            local hitRemote=Net:FindFirstChild("RE/RegisterHit")

            if attackRemote then attackRemote:FireServer() end
            if hitRemote then hitRemote:FireServer(targetHead,hitTargets,{}) end

            if AttackRemoteTarget and AttackRemoteId then
                local remoteCode="RE/RegisterHit"
                local encryptionKey=math.floor(Workspace:GetServerTimeNow()/10%10)+1

                local encodedString=string.gsub(remoteCode,".",function(char)
                    return string.char(bit32.bxor(string.byte(char),encryptionKey))
                end)

                local finalId=bit32.bxor(AttackRemoteId+909090,seed*2)
                local targetRemote=cloneref and cloneref(AttackRemoteTarget) or AttackRemoteTarget

                targetRemote:FireServer(
                    encodedString,
                    finalId,
                    targetHead,
                    hitTargets
                )
            end
        end)
    end
end

local function RunNormalFastAttackStep()
    if not normalFastAttackEnabled then return end

    pcall(function()
        AttackNoCoolDown()
        NormalFastAttackModule.ExecuteFastAttack()
        NormalHitRegistrationModule.Execute()

        local char=LocalPlayer.Character
        local preTool=char and char:FindFirstChildOfClass("Tool")
        if preTool and preTool.ToolTip=="Blox Fruit" then
            local mobAura=GetNormalMonsterAura()
            if mobAura then
                local leftClickRemote=preTool:FindFirstChild("LeftClickRemote")
                if leftClickRemote then
                    ActivateEquippedToolUpvalues()
                    leftClickRemote:FireServer(Vector3.new(0.01,-500,0.01),1,true)
                    leftClickRemote:FireServer(false)
                end
            end
        end
    end)
end

-- ===================================================
-- ĐOẠN 4B-3: ATTACK FRUIT & CÁC VÒNG LẶP CHẠY NỀN
-- ===================================================
_G.FRUIT_MAX_DISTANCE = tonumber(_G.FRUIT_MAX_DISTANCE) or 50
local lastFruitFalseTick = 0

if fruitAttackEnabled == nil then
    fruitAttackEnabled = MenuConfig.FruitAttackEnabled and true or false
end

local function GetFruitRemote()
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local character = LocalPlayer.Character

    if character then
        for _, item in ipairs(character:GetChildren()) do
            if item:IsA("Tool") and item:FindFirstChild("LeftClickRemote") then
                return item.LeftClickRemote
            end
        end
    end

    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and item:FindFirstChild("LeftClickRemote") then
                return item.LeftClickRemote
            end
        end
    end

    return nil
end

local function GetFruitTargetPosition(target)
    if not target then return nil end

    local part = target:FindFirstChild("HumanoidRootPart")
        or target:FindFirstChild("Engine")
        or target:FindFirstChild("Leviathan Segment")
        or target:FindFirstChild("PrimaryPart")
        or target:FindFirstChildWhichIsA("BasePart")

    return part and part.Position or nil
end

local function IsFruitTargetAlive(target)
    if not target then return false end

    local humanoid = target:FindFirstChildOfClass("Humanoid")
    if humanoid then
        return humanoid.Health > 0
    end

    local healthVal = target:FindFirstChild("Health")
    if healthVal then
        if healthVal:IsA("ValueBase") then
            return healthVal.Value > 0
        elseif healthVal:IsA("Humanoid") then
            return healthVal.Health > 0
        end
    end

    return target.Parent ~= nil
end

local function IsFruitTargetNearby()
    local character = LocalPlayer.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    if not rootPart then
        return false
    end

    local myPos = rootPart.Position
    local maxFruitDist = tonumber(_G.FRUIT_MAX_DISTANCE) or 50

    local enemiesFolder = Workspace:FindFirstChild("Enemies")
    if enemiesFolder then
        for _, enemy in ipairs(enemiesFolder:GetChildren()) do
            if IsFruitTargetAlive(enemy) then
                local enemyPos = GetFruitTargetPosition(enemy)
                if enemyPos and (enemyPos - myPos).Magnitude <= maxFruitDist then
                    return true
                end
            end
        end
    end

    local seaBeastsFolder = Workspace:FindFirstChild("SeaBeasts")
    if seaBeastsFolder then
        for _, beast in ipairs(seaBeastsFolder:GetChildren()) do
            if IsFruitTargetAlive(beast) then
                local beastPos = GetFruitTargetPosition(beast)
                if beastPos and (beastPos - myPos).Magnitude <= maxFruitDist then
                    return true
                end
            end
        end
    end

    for _, obj in ipairs(Workspace:GetChildren()) do
        if obj.Name:lower():find("pumpkin") then
            for _, pumpkin in ipairs(obj:GetChildren()) do
                local pumpkinPos = GetFruitTargetPosition(pumpkin)
                if pumpkinPos and (pumpkinPos - myPos).Magnitude <= maxFruitDist then
                    return true
                end
            end
        end
    end

    for _, otherPlayer in ipairs(Players:GetPlayers()) do
        if otherPlayer ~= LocalPlayer and otherPlayer.Character then
            if IsFruitTargetAlive(otherPlayer.Character) then
                local otherPos = GetFruitTargetPosition(otherPlayer.Character)
                if otherPos and (otherPos - myPos).Magnitude <= maxFruitDist then
                    return true
                end
            end
        end
    end

    return false
end

task.spawn(function()
    while true do
        SendAttackAndHit()
        task.wait(_G.TocDoDanh)
    end
end)

task.spawn(function()
    while true do
        RunNormalFastAttackStep()
        task.wait(0.005)
    end
end)

task.spawn(function()
    while true do
        if fruitAttackEnabled then
            local hasTarget = IsFruitTargetNearby()
            local remote = GetFruitRemote()

            if hasTarget then
                if remote then
                    pcall(function()
                        remote:FireServer(Vector3.new(0.01, -0.5, 0.01), 1)
                        remote:FireServer(false)
                    end)
                end
                task.wait(0.05)
            else
                local currentTime = tick()
                if currentTime - lastFruitFalseTick >= 2 then
                    if remote then
                        pcall(function()
                            remote:FireServer(false)
                        end)
                    end
                    lastFruitFalseTick = currentTime
                end
                task.wait(0.5)
            end
        else
            task.wait(0.5)
        end
    end
end)
