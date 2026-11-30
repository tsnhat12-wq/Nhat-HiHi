-- ===================================================
-- ĐOẠN 1A: SERVICE, CẤU HÌNH, CLEANUP GUI & BIẾN TRẠNG THÁI
-- ===================================================
local CoreGui=game:GetService("CoreGui")
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UserInputService=game:GetService("UserInputService")
local TweenService=game:GetService("TweenService")
local Workspace=game:GetService("Workspace")
local Lighting=game:GetService("Lighting")
local CollectionService=game:GetService("CollectionService")
local HttpService=game:GetService("HttpService")
local LocalPlayer=Players.LocalPlayer
local Player=LocalPlayer

local Sec=1
local Observation=true
local Boud=true
local DestroyHit=true

local CONFIG_FILE="sea_menu_config.json"

local DefaultConfig={
    Speed=220,
    HeightMob=35,
    BringDistance=250,
    BoatSpeed=450,
    FlyMode="Tween",
    FruitEnabled=false,
    MobEnabled=false,
    ChestEnabled=false,
    BoatEnabled=false,
    FastAttackEnabled=false,
    NormalFastAttackEnabled=false,
    FastAttackTool="Melee",
    BoneFarmEnabled=false,
    BoneAutoQuestEnabled=true,
    CakePrinceFarmEnabled=false,
    AutoSpawnCakePrince=true,
    FruitAttackEnabled=false,
    EspFruitEnabled=true,
    EspEventIslandEnabled=true,
    EspNpcEnabled=true,
    EspBoatEnabled=true,
    EspPlayerEnabled=false,
    EspGearEnabled=false,
    EspFlowerEnabled=false,
    EspLocationEnabled=false,
    EspLegendSwordEnabled=false,
    EspChestEnabled=false,
    EspBerryEnabled=false,
    AutoRaceV4Enabled=false,
}

local function NormalizeFastAttackTool(val)
    if typeof(val)=="string" and val:lower()=="sword" then
        return "Sword"
    end
    return "Melee"
end

local function NormalizeFlyMode(val)
    if typeof(val)=="string" and val:lower()=="lerp" then
        return "Lerp"
    end
    return "Tween"
end

local function LoadMenuConfig()
    local cfg={
        Speed=DefaultConfig.Speed,
        HeightMob=DefaultConfig.HeightMob,
        BringDistance=DefaultConfig.BringDistance,
        BoatSpeed=DefaultConfig.BoatSpeed,
        FlyMode=DefaultConfig.FlyMode,
        FruitEnabled=DefaultConfig.FruitEnabled,
        MobEnabled=DefaultConfig.MobEnabled,
        ChestEnabled=DefaultConfig.ChestEnabled,
        BoatEnabled=DefaultConfig.BoatEnabled,
        FastAttackEnabled=DefaultConfig.FastAttackEnabled,
        NormalFastAttackEnabled=DefaultConfig.NormalFastAttackEnabled,
        FastAttackTool=DefaultConfig.FastAttackTool,
        BoneFarmEnabled=DefaultConfig.BoneFarmEnabled,
        BoneAutoQuestEnabled=DefaultConfig.BoneAutoQuestEnabled,
        CakePrinceFarmEnabled=DefaultConfig.CakePrinceFarmEnabled,
        AutoSpawnCakePrince=DefaultConfig.AutoSpawnCakePrince,
        FruitAttackEnabled=DefaultConfig.FruitAttackEnabled,
        EspFruitEnabled=DefaultConfig.EspFruitEnabled,
        EspEventIslandEnabled=DefaultConfig.EspEventIslandEnabled,
        EspNpcEnabled=DefaultConfig.EspNpcEnabled,
        EspBoatEnabled=DefaultConfig.EspBoatEnabled,
        EspPlayerEnabled=DefaultConfig.EspPlayerEnabled,
        EspGearEnabled=DefaultConfig.EspGearEnabled,
        EspFlowerEnabled=DefaultConfig.EspFlowerEnabled,
        EspLocationEnabled=DefaultConfig.EspLocationEnabled,
        EspLegendSwordEnabled=DefaultConfig.EspLegendSwordEnabled,
        EspChestEnabled=DefaultConfig.EspChestEnabled,
        EspBerryEnabled=DefaultConfig.EspBerryEnabled,
        AutoRaceV4Enabled=DefaultConfig.AutoRaceV4Enabled,
    }

    local function applyTable(tbl)
        if typeof(tbl)~="table" then return end
        if tonumber(tbl.Speed) then cfg.Speed=tonumber(tbl.Speed) end
        if tonumber(tbl.HeightMob) then cfg.HeightMob=tonumber(tbl.HeightMob) end
        if tonumber(tbl.BringDistance) then cfg.BringDistance=tonumber(tbl.BringDistance) end
        if tonumber(tbl.BoatSpeed) then cfg.BoatSpeed=tonumber(tbl.BoatSpeed) end
        if tbl.FlyMode~=nil then cfg.FlyMode=NormalizeFlyMode(tbl.FlyMode) end
        if typeof(tbl.FruitEnabled)=="boolean" then cfg.FruitEnabled=tbl.FruitEnabled end
        if typeof(tbl.MobEnabled)=="boolean" then cfg.MobEnabled=tbl.MobEnabled end
        if typeof(tbl.ChestEnabled)=="boolean" then cfg.ChestEnabled=tbl.ChestEnabled end
        if typeof(tbl.BoatEnabled)=="boolean" then cfg.BoatEnabled=tbl.BoatEnabled end
        if typeof(tbl.FastAttackEnabled)=="boolean" then cfg.FastAttackEnabled=tbl.FastAttackEnabled end
        if typeof(tbl.NormalFastAttackEnabled)=="boolean" then cfg.NormalFastAttackEnabled=tbl.NormalFastAttackEnabled end
        if tbl.FastAttackTool~=nil then cfg.FastAttackTool=NormalizeFastAttackTool(tbl.FastAttackTool) end
        if typeof(tbl.BoneFarmEnabled)=="boolean" then cfg.BoneFarmEnabled=tbl.BoneFarmEnabled end
        if typeof(tbl.BoneAutoQuestEnabled)=="boolean" then cfg.BoneAutoQuestEnabled=tbl.BoneAutoQuestEnabled end
        if typeof(tbl.CakePrinceFarmEnabled)=="boolean" then cfg.CakePrinceFarmEnabled=tbl.CakePrinceFarmEnabled end
        if typeof(tbl.AutoSpawnCakePrince)=="boolean" then cfg.AutoSpawnCakePrince=tbl.AutoSpawnCakePrince end
        if typeof(tbl.FruitAttackEnabled)=="boolean" then cfg.FruitAttackEnabled=tbl.FruitAttackEnabled end
        if typeof(tbl.EspFruitEnabled)=="boolean" then cfg.EspFruitEnabled=tbl.EspFruitEnabled end
        if typeof(tbl.EspEventIslandEnabled)=="boolean" then cfg.EspEventIslandEnabled=tbl.EspEventIslandEnabled end
        if typeof(tbl.EspNpcEnabled)=="boolean" then cfg.EspNpcEnabled=tbl.EspNpcEnabled end
        if typeof(tbl.EspBoatEnabled)=="boolean" then cfg.EspBoatEnabled=tbl.EspBoatEnabled end
        if typeof(tbl.EspPlayerEnabled)=="boolean" then cfg.EspPlayerEnabled=tbl.EspPlayerEnabled end
        if typeof(tbl.EspGearEnabled)=="boolean" then cfg.EspGearEnabled=tbl.EspGearEnabled end
        if typeof(tbl.EspFlowerEnabled)=="boolean" then cfg.EspFlowerEnabled=tbl.EspFlowerEnabled end
        if typeof(tbl.EspLocationEnabled)=="boolean" then cfg.EspLocationEnabled=tbl.EspLocationEnabled end
        if typeof(tbl.EspLegendSwordEnabled)=="boolean" then cfg.EspLegendSwordEnabled=tbl.EspLegendSwordEnabled end
        if typeof(tbl.EspChestEnabled)=="boolean" then cfg.EspChestEnabled=tbl.EspChestEnabled end
        if typeof(tbl.EspBerryEnabled)=="boolean" then cfg.EspBerryEnabled=tbl.EspBerryEnabled end
        if typeof(tbl.AutoRaceV4Enabled)=="boolean" then cfg.AutoRaceV4Enabled=tbl.AutoRaceV4Enabled end
    end

    if isfile and readfile and isfile(CONFIG_FILE) then
        local ok,decoded=pcall(function()
            return HttpService:JSONDecode(readfile(CONFIG_FILE))
        end)
        if ok then applyTable(decoded) end
    end

    if typeof(_G.SeaMenuConfig)=="table" then
        applyTable(_G.SeaMenuConfig)
    end

    _G.SeaMenuConfig=cfg
    return cfg
end

local MenuConfig=LoadMenuConfig()

-- Đồng bộ biến trạng thái sau khi tải MenuConfig
MenuConfig.Speed=math.clamp(tonumber(MenuConfig.Speed) or DefaultConfig.Speed,150,250)
MenuConfig.HeightMob=math.clamp(tonumber(MenuConfig.HeightMob) or DefaultConfig.HeightMob,0,100)
MenuConfig.BringDistance=math.clamp(tonumber(MenuConfig.BringDistance) or DefaultConfig.BringDistance,100,1000)
MenuConfig.BoatSpeed=math.clamp(tonumber(MenuConfig.BoatSpeed) or DefaultConfig.BoatSpeed,100,500)
MenuConfig.FastAttackTool=NormalizeFastAttackTool(MenuConfig.FastAttackTool)
MenuConfig.FlyMode=NormalizeFlyMode(MenuConfig.FlyMode)

_G.SPEED=MenuConfig.Speed
_G.BOOST_SPEED=5000
_G.BOOST_DISTANCE=100
_G.DOCAO_MOB=MenuConfig.HeightMob
_G.BRING_DISTANCE=MenuConfig.BringDistance
_G.DOCAO_CHEST=0
_G.DOCAO_FRUIT=1
_G.DOXATP=0
_G.BOAT_SPEED=MenuConfig.BoatSpeed

local Speed=MenuConfig.Speed
local HeightMob=MenuConfig.HeightMob
local BringDistance=MenuConfig.BringDistance
local BoatSpeed=MenuConfig.BoatSpeed
local FlyMode=MenuConfig.FlyMode

local MobEnabled=MenuConfig.MobEnabled and true or false
local ChestEnabled=MenuConfig.ChestEnabled and true or false
local FruitEnabled=MenuConfig.FruitEnabled and true or false
local BoatEnabled=MenuConfig.BoatEnabled and true or false
local FastAttackEnabled=MenuConfig.FastAttackEnabled and true or false
local NormalFastAttackEnabled=MenuConfig.NormalFastAttackEnabled and true or false
local FastAttackTool=MenuConfig.FastAttackTool
local FruitAttackEnabled=MenuConfig.FruitAttackEnabled and true or false

local DevilFruitESP=MenuConfig.EspFruitEnabled and true or false
local EspEventIsland=MenuConfig.EspEventIslandEnabled and true or false
local AdvancedFruitDealerESP=MenuConfig.EspNpcEnabled and true or false
local EspBoatEnabled=(MenuConfig.EspBoatEnabled~=false)
local ESPEnabled=MenuConfig.EspPlayerEnabled and true or false
local ESPGear=MenuConfig.EspGearEnabled and true or false
local FlowerESP=MenuConfig.EspFlowerEnabled and true or false
local IslandESP=MenuConfig.EspLocationEnabled and true or false
local LegenS=MenuConfig.EspLegendSwordEnabled and true or false
local ChestESP=MenuConfig.EspChestEnabled and true or false
local BerryEsp=MenuConfig.EspBerryEnabled and true or false

local AutoRaceV4Enabled=MenuConfig.AutoRaceV4Enabled and true or false
local BoneFarmEnabled=MenuConfig.BoneFarmEnabled and true or false
local BoneAutoQuestEnabled=(MenuConfig.BoneAutoQuestEnabled~=false)
local CakePrinceFarmEnabled=MenuConfig.CakePrinceFarmEnabled and true or false
local AutoSpawnCakePrince=(MenuConfig.AutoSpawnCakePrince~=false)

_G.BoatESP=EspBoatEnabled

local function SaveMenuConfig()
    if typeof(_G.SeaMenuConfig)~="table" then
        _G.SeaMenuConfig={}
    end
    for k,v in pairs(MenuConfig) do
        _G.SeaMenuConfig[k]=v
    end
    if writefile then
        pcall(function()
            writefile(CONFIG_FILE,HttpService:JSONEncode(MenuConfig))
        end)
    end
end

local function ClearOldGUI()
    local oldNames={"SeaMenu_Gui","Toggle25x25Gui","AxiomTeleportMobBF","AxiomTeleportChestBF","AxiomTeleportFruitBF","RaceV4GUI"}

    for _,name in ipairs(oldNames) do
        local oldCore=CoreGui:FindFirstChild(name)
        if oldCore then oldCore:Destroy() end

        if LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") then
            local oldPlayerGui=LocalPlayer.PlayerGui:FindFirstChild(name)
            if oldPlayerGui then oldPlayerGui:Destroy() end
        end
    end
end

ClearOldGUI()

local SeaGui=Instance.new("ScreenGui")
SeaGui.Name="SeaMenu_Gui"
SeaGui.ResetOnSpawn=false
SeaGui.IgnoreGuiInset=true
SeaGui.DisplayOrder=2147483647
SeaGui.Parent=LocalPlayer:WaitForChild("PlayerGui")

-- ===================================================
-- ĐOẠN 1B: ESP NHIỀU TRÁI, ĐẢO SỰ KIỆN, PLAYER & VÒNG LẶP MÔI TRƯỜNG
-- ===================================================
local cachedFruitHandles={}
local cachedEventIslands={}
local cachedMyBoatCore=nil
local cachedAdvancedFruitDealer=nil
local cachedGearParts={}
local cachedFlowers={}
local cachedLocations={}
local cachedLegendDealer=nil
local cachedChests={}
local cachedBerries={}
local cachedPlayers={}

local EventIslandNames={
    ["Mirage Island"]=true,
    ["Prehistoric Island"]=true,
    ["Kitsune Island"]=true,
    ["Frozen Dimension"]=true,
}

local ESPGearState=(ESPGear==true)
local FlowerESPState=(FlowerESP==true)
local IslandESPState=(IslandESP==true)
local LegenSState=(LegenS==true)
local ChestESPState=(ChestESP==true)
local BerryEspState=(BerryEsp==true)
local PlayerESPState=(ESPEnabled==true)

ESPGear=ESPGearState
FlowerESP=FlowerESPState
IslandESP=IslandESPState
LegenS=LegenSState
ChestESP=ChestESPState
BerryEsp=BerryEspState
ESPEnabled=PlayerESPState

local function GetRoot()
    local char=Player.Character
    return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head"))
end

local function FormatMeters(distStuds)
    return tostring(math.floor((tonumber(distStuds) or 0)/10)).." M"
end

local function EnsureBillboard(parentObj,billName,studsOffset,textColor,sizeUDim2,fontEnum,textSizeNum)
    if not parentObj or not parentObj.Parent then return nil end
    local bill=parentObj:FindFirstChild(billName)
    if not bill then
        bill=Instance.new("BillboardGui")
        bill.Name=billName
        bill.Size=sizeUDim2 or UDim2.new(0,200,0,50)
        bill.StudsOffset=studsOffset or Vector3.new(0,3,0)
        bill.Adornee=parentObj
        bill.AlwaysOnTop=true
        bill.MaxDistance=math.huge
        bill.Parent=parentObj

        local label=Instance.new("TextLabel")
        label.Name="Text"
        label.Size=UDim2.new(1,0,1,0)
        label.BackgroundTransparency=1
        label.TextSize=textSizeNum or 9
        label.Font=fontEnum or Enum.Font.Code
        label.TextWrapped=true
        label.TextColor3=textColor or Color3.fromRGB(80,245,245)
        label.TextStrokeTransparency=0
        label.TextStrokeColor3=Color3.fromRGB(0,0,0)
        label.Parent=bill
    end
    return bill:FindFirstChild("Text")
end

local function ClearPlayerBillboards()
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LocalPlayer and plr.Character then
            local head=plr.Character:FindFirstChild("Head")
            local esp=head and head:FindFirstChild("PlayerInfoESP")
            if esp then esp:Destroy() end
        end
    end
end

local function GetPlayerColor(targetPlayer)
    if targetPlayer and targetPlayer.Team and targetPlayer.Team.TeamColor then
        return targetPlayer.Team.TeamColor.Color
    end
    return Color3.fromRGB(255,255,255)
end

local function SetFruitESPEnabled(state)
    DevilFruitESP=state and true or false
    if not DevilFruitESP then
        table.clear(cachedFruitHandles)
        for _,v in ipairs(Workspace:GetChildren()) do
            pcall(function()
                local handle=v:FindFirstChild("Handle")
                local esp=handle and handle:FindFirstChild("NameEsp")
                if esp then esp:Destroy() end
            end)
        end
    end
end

local function SetEventIslandESPEnabled(state)
    EspEventIsland=state and true or false
    if not EspEventIsland then
        table.clear(cachedEventIslands)
        local worldOrigin=Workspace:FindFirstChild("_WorldOrigin")
        local locationsFolder=worldOrigin and worldOrigin:FindFirstChild("Locations")
        if locationsFolder then
            for _,v in ipairs(locationsFolder:GetChildren()) do
                pcall(function()
                    local esp=v:FindFirstChild("NameEsp")
                    if esp then esp:Destroy() end
                end)
            end
        end
    end
end

local function SetNpcESPEnabled(state)
    AdvancedFruitDealerESP=state and true or false
    if not AdvancedFruitDealerESP then
        cachedAdvancedFruitDealer=nil
        local oldAdv=Workspace:FindFirstChild("Adv")
        if oldAdv then oldAdv:Destroy() end
    end
end

local function SetGearESPEnabled(state)
    ESPGearState=state and true or false
    ESPGear=ESPGearState
    if not ESPGearState then
        table.clear(cachedGearParts)
        local map=Workspace:FindFirstChild("Map")
        local mystic=map and map:FindFirstChild("MysticIsland")
        if mystic then
            for _,v in ipairs(mystic:GetDescendants()) do
                local esp=v:FindFirstChild("GearNameEsp")
                if esp then esp:Destroy() end
            end
        end
    end
end

local function SetFlowerESPEnabled(state)
    FlowerESPState=state and true or false
    FlowerESP=FlowerESPState
    if not FlowerESPState then
        table.clear(cachedFlowers)
        for _,v in ipairs(Workspace:GetChildren()) do
            if v.Name=="Flower1" or v.Name=="Flower2" then
                local esp=v:FindFirstChild("FlowerNameEsp")
                if esp then esp:Destroy() end
            end
        end
    end
end

local function SetLocationESPEnabled(state)
    IslandESPState=state and true or false
    IslandESP=IslandESPState
    if not IslandESPState then
        table.clear(cachedLocations)
        local worldOrigin=Workspace:FindFirstChild("_WorldOrigin")
        local locationsFolder=worldOrigin and worldOrigin:FindFirstChild("Locations")
        if locationsFolder then
            for _,v in ipairs(locationsFolder:GetChildren()) do
                local esp=v:FindFirstChild("LocationNameEsp")
                if esp then esp:Destroy() end
            end
        end
    end
end

local function SetLegendSwordESPEnabled(state)
    LegenSState=state and true or false
    LegenS=LegenSState
    if not LegenSState then
        cachedLegendDealer=nil
        local oldLgd=Workspace:FindFirstChild("Lgd")
        if oldLgd then oldLgd:Destroy() end
    end
end

local function SetChestESPEnabled(state)
    ChestESPState=state and true or false
    ChestESP=ChestESPState
    if not ChestESPState then
        table.clear(cachedChests)
        for _,chest in ipairs(CollectionService:GetTagged("_ChestTagged")) do
            local att=chest:FindFirstChild("ChestEspAttachment")
            if att then att:Destroy() end
        end
    end
end

local function SetBerryESPEnabled(state)
    BerryEspState=state and true or false
    BerryEsp=BerryEspState
    if not BerryEspState then
        table.clear(cachedBerries)
        for _,v in ipairs(Workspace:GetChildren()) do
            if v:IsA("Part") and v.Name:match("^BerryEspPart_") then
                v:Destroy()
            end
        end
    end
end

local function SetPlayerESPEnabled(state)
    PlayerESPState=state and true or false
    ESPEnabled=PlayerESPState
    if not PlayerESPState then
        table.clear(cachedPlayers)
        ClearPlayerBillboards()
    end
end

local function IsWorldFruitModel(obj)
    if not obj then return false end
    if Players:GetPlayerFromCharacter(obj) then return false end
    if obj:IsA("Tool") or obj:IsA("Model") then
        local handle=obj:FindFirstChild("Handle")
        if handle and handle:IsA("BasePart") then
            local n=obj.Name:lower()
            if n:find("fruit") or n:find("trái") or n:find("trai") then
                return true
            end
        end
    end
    return false
end

-- ===================================================
-- VÒNG LẶP QUÉT CACHE ESP (CHẠY NỀN CHẬM, GIẢM LAG)
-- ===================================================
task.spawn(function()
    while task.wait(0.25) do
        if DevilFruitESP then
            local list={}
            for _,v in ipairs(Workspace:GetChildren()) do
                pcall(function()
                    if IsWorldFruitModel(v) then
                        table.insert(list,v.Handle)
                    end
                end)
            end
            cachedFruitHandles=list
        else
            table.clear(cachedFruitHandles)
        end

        if EspEventIsland then
            local list={}
            local worldOrigin=Workspace:FindFirstChild("_WorldOrigin")
            local locationsFolder=worldOrigin and worldOrigin:FindFirstChild("Locations")
            if locationsFolder then
                for _,v in ipairs(locationsFolder:GetChildren()) do
                    pcall(function()
                        if EventIslandNames[v.Name] then
                            table.insert(list,v)
                        end
                    end)
                end
            end
            cachedEventIslands=list
        else
            table.clear(cachedEventIslands)
        end

        if IslandESPState then
            local list={}
            local worldOrigin=Workspace:FindFirstChild("_WorldOrigin")
            local locationsFolder=worldOrigin and worldOrigin:FindFirstChild("Locations")
            if locationsFolder then
                for _,v in ipairs(locationsFolder:GetChildren()) do
                    if v.Name~="Sea" then
                        table.insert(list,v)
                    end
                end
            end
            cachedLocations=list
        else
            table.clear(cachedLocations)
        end

        if FlowerESPState then
            local list={}
            for _,v in ipairs(Workspace:GetChildren()) do
                if v.Name=="Flower1" or v.Name=="Flower2" then
                    table.insert(list,v)
                end
            end
            cachedFlowers=list
        else
            table.clear(cachedFlowers)
        end

        if ESPGearState then
            local list={}
            local map=Workspace:FindFirstChild("Map")
            local mystic=map and map:FindFirstChild("MysticIsland")
            if mystic then
                for _,v in ipairs(mystic:GetDescendants()) do
                    if v:IsA("BasePart") and v.Name=="Part" and v.Material==Enum.Material.Neon then
                        table.insert(list,v)
                    end
                end
            end
            cachedGearParts=list
        else
            table.clear(cachedGearParts)
        end

        if ChestESPState then
            local list={}
            for _,chest in ipairs(CollectionService:GetTagged("_ChestTagged")) do
                if chest and chest.Parent and not chest:GetAttribute("IsDisabled") then
                    table.insert(list,chest)
                end
            end
            cachedChests=list
        else
            table.clear(cachedChests)
        end

        if BerryEspState then
            local list={}
            for _,bush in ipairs(CollectionService:GetTagged("BerryBush")) do
                if bush and bush.Parent then
                    local bushPos=bush.Parent:GetPivot().Position
                    for _,berryName in pairs(bush:GetAttributes()) do
                        if berryName then
                            table.insert(list,{
                                Name=tostring(berryName),
                                Position=bushPos,
                                PartName="BerryEspPart_"..tostring(berryName).."_"..tostring(bushPos),
                            })
                        end
                    end
                end
            end
            cachedBerries=list
        else
            table.clear(cachedBerries)
        end

        if PlayerESPState then
            local list={}
            for _,plr in ipairs(Players:GetPlayers()) do
                if plr~=LocalPlayer and plr.Character then
                    local head=plr.Character:FindFirstChild("Head")
                    local hum=plr.Character:FindFirstChildOfClass("Humanoid")
                    local root=plr.Character:FindFirstChild("HumanoidRootPart")
                    if head and hum and hum.Health>0 and root then
                        table.insert(list,{
                            Player=plr,
                            Head=head,
                            Humanoid=hum,
                            Root=root,
                        })
                    end
                else
                    if plr~=LocalPlayer and plr.Character then
                        local head=plr.Character:FindFirstChild("Head")
                        local esp=head and head:FindFirstChild("PlayerInfoESP")
                        if esp then esp:Destroy() end
                    end
                end
            end
            cachedPlayers=list
        else
            table.clear(cachedPlayers)
        end
    end
end)

task.spawn(function()
    while task.wait(0.2) do
        if AdvancedFruitDealerESP then
            local foundDealer=nil
            local npcs=ReplicatedStorage:FindFirstChild("NPCs")
            if npcs then
                for _,v in ipairs(npcs:GetChildren()) do
                    if v.Name=="Advanced Fruit Dealer" then
                        foundDealer=v
                        break
                    end
                end
            end
            cachedAdvancedFruitDealer=foundDealer
        else
            cachedAdvancedFruitDealer=nil
            local oldAdv=Workspace:FindFirstChild("Adv")
            if oldAdv then oldAdv:Destroy() end
        end

        if LegenSState then
            local foundLegend=nil
            local npcs=ReplicatedStorage:FindFirstChild("NPCs")
            if npcs then
                for _,v in ipairs(npcs:GetChildren()) do
                    if v.Name=="Legendary Sword Dealer" then
                        foundLegend=v
                        break
                    end
                end
            end
            cachedLegendDealer=foundLegend
        else
            cachedLegendDealer=nil
            local oldLgd=Workspace:FindFirstChild("Lgd")
            if oldLgd then oldLgd:Destroy() end
        end

        if _G.BoatESP then
            local foundBoatCore=nil
            pcall(function()
                local boatsFolder=Workspace:FindFirstChild("Boats")
                if not boatsFolder then return end

                for _,boat in ipairs(boatsFolder:GetChildren()) do
                    local isMyBoat=boat.Name:find(Player.Name)~=nil
                    if not isMyBoat then
                        for _,descendant in ipairs(boat:GetDescendants()) do
                            if descendant:IsA("ObjectValue") and descendant.Value==Player then
                                isMyBoat=true
                                break
                            elseif descendant:IsA("StringValue") and descendant.Value==Player.Name then
                                isMyBoat=true
                                break
                            end
                        end
                    end

                    if isMyBoat then
                        foundBoatCore=boat.PrimaryPart or boat:FindFirstChild("Hull") or boat:FindFirstChild("Seat") or boat:FindFirstChildOfClass("BasePart")
                        if foundBoatCore then break end
                    end
                end
            end)
            cachedMyBoatCore=foundBoatCore
        else
            cachedMyBoatCore=nil
        end
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if plr and plr.Character then
        local head=plr.Character:FindFirstChild("Head")
        local esp=head and head:FindFirstChild("PlayerInfoESP")
        if esp then esp:Destroy() end
    end
end)

-- ===================================================
-- VÒNG LẶP CẬP NHẬT BILLBOARDGUI ESP (CHẠY RIÊNG)
-- ===================================================
task.spawn(function()
    while task.wait(0.02) do
        local myRoot=GetRoot()
        if not myRoot then continue end
        local myPos=myRoot.Position

        if PlayerESPState and #cachedPlayers>0 then
            for _,entry in ipairs(cachedPlayers) do
                pcall(function()
                    local plr=entry.Player
                    local head=entry.Head
                    local hum=entry.Humanoid
                    local root=entry.Root
                    if plr and plr.Parent and head and head.Parent and hum and hum.Health>0 and root and root.Parent then
                        local lbl=EnsureBillboard(
                            head,
                            "PlayerInfoESP",
                            Vector3.new(0,3.2,0),
                            GetPlayerColor(plr),
                            UDim2.new(0,180,0,55),
                            Enum.Font.Cartoon,
                            13
                        )
                        if lbl then
                            local hp=math.floor(hum.Health+0.5)
                            local maxHp=math.floor(hum.MaxHealth+0.5)
                            local meters=math.floor((myPos-root.Position).Magnitude/10+0.5)
                            lbl.Text=plr.DisplayName.." | "..meters.."m\nHealth: "..hp.." / "..maxHp
                            lbl.TextColor3=GetPlayerColor(plr)
                        end
                    end
                end)
            end
        end

        if DevilFruitESP and #cachedFruitHandles>0 then
            for _,handle in ipairs(cachedFruitHandles) do
                pcall(function()
                    if handle and handle.Parent then
                        local lbl=EnsureBillboard(handle,"NameEsp",Vector3.new(0,4,0),Color3.fromRGB(0,255,255))
                        if lbl then
                            lbl.Text=handle.Parent.Name.."\n"..FormatMeters((myPos-handle.Position).Magnitude)
                        end
                    end
                end)
            end
        end

        if AdvancedFruitDealerESP and cachedAdvancedFruitDealer then
            pcall(function()
                local dealerRoot=cachedAdvancedFruitDealer:FindFirstChild("HumanoidRootPart")
                if not dealerRoot then return end

                local adv=Workspace:FindFirstChild("Adv")
                if not adv then
                    adv=Instance.new("Part")
                    adv.Name="Adv"
                    adv.Size=Vector3.new(1,1,1)
                    adv.Transparency=1
                    adv.Anchored=true
                    adv.CanCollide=false
                    adv.CanTouch=false
                    adv.CanQuery=false
                    adv.Parent=Workspace
                end
                adv.CFrame=dealerRoot.CFrame

                local lbl=EnsureBillboard(adv,"NameEsp",Vector3.new(0,4,0),Color3.fromRGB(80,245,245))
                if lbl then
                    lbl.Text=cachedAdvancedFruitDealer.Name.."\n"..FormatMeters((myPos-dealerRoot.Position).Magnitude)
                end
            end)
        end

        if LegenSState and cachedLegendDealer then
            pcall(function()
                local dealerRoot=cachedLegendDealer:FindFirstChild("HumanoidRootPart")
                if not dealerRoot then return end

                local lgd=Workspace:FindFirstChild("Lgd")
                if not lgd then
                    lgd=Instance.new("Part")
                    lgd.Name="Lgd"
                    lgd.Size=Vector3.new(1,1,1)
                    lgd.Transparency=1
                    lgd.Anchored=true
                    lgd.CanCollide=false
                    lgd.CanTouch=false
                    lgd.CanQuery=false
                    lgd.Parent=Workspace
                end
                lgd.CFrame=dealerRoot.CFrame

                local lbl=EnsureBillboard(lgd,"NameEsp",Vector3.new(0,3,0),Color3.fromRGB(80,245,245))
                if lbl then
                    lbl.Text=cachedLegendDealer.Name.."\n"..FormatMeters((myPos-dealerRoot.Position).Magnitude)
                end
            end)
        end

        if EspEventIsland and #cachedEventIslands>0 then
            for _,island in ipairs(cachedEventIslands) do
                pcall(function()
                    if island and island.Parent then
                        local pos=island:IsA("BasePart") and island.Position or island:GetPivot().Position
                        local lbl=EnsureBillboard(island,"NameEsp",Vector3.new(0,5,0),Color3.fromRGB(80,245,245))
                        if lbl then
                            lbl.Text=island.Name.."\n"..FormatMeters((myPos-pos).Magnitude)
                        end
                    end
                end)
            end
        end

        if IslandESPState and #cachedLocations>0 then
            for _,loc in ipairs(cachedLocations) do
                pcall(function()
                    if loc and loc.Parent then
                        local pos=loc:IsA("BasePart") and loc.Position or loc:GetPivot().Position
                        local lbl=EnsureBillboard(loc,"LocationNameEsp",Vector3.new(0,4,0),Color3.fromRGB(98,252,252))
                        if lbl then
                            lbl.Text=loc.Name.."\n"..FormatMeters((myPos-pos).Magnitude)
                        end
                    end
                end)
            end
        end

        if FlowerESPState and #cachedFlowers>0 then
            for _,flower in ipairs(cachedFlowers) do
                pcall(function()
                    if flower and flower.Parent then
                        local pos=flower:IsA("BasePart") and flower.Position or flower:GetPivot().Position
                        local lbl=EnsureBillboard(flower,"FlowerNameEsp",Vector3.new(0,2,0),Color3.fromRGB(88,214,252))
                        if lbl then
                            local displayName=flower.Name
                            if flower.Name=="Flower1" then
                                displayName="Blue Flower"
                            elseif flower.Name=="Flower2" then
                                displayName="Red Flower"
                            end
                            lbl.Text=displayName.."\n"..FormatMeters((myPos-pos).Magnitude)
                        end
                    end
                end)
            end
        end

        if ESPGearState and #cachedGearParts>0 then
            for _,part in ipairs(cachedGearParts) do
                pcall(function()
                    if part and part.Parent then
                        local lbl=EnsureBillboard(part,"GearNameEsp",Vector3.new(0,2,0),Color3.fromRGB(80,245,245))
                        if lbl then
                            lbl.Text="Gear\n"..FormatMeters((myPos-part.Position).Magnitude)
                        end
                    end
                end)
            end
        end

        if _G.BoatESP and cachedMyBoatCore and cachedMyBoatCore.Parent then
            pcall(function()
                local lbl=EnsureBillboard(cachedMyBoatCore,"AxiomBoatESP",Vector3.new(0,6,0),Color3.fromRGB(0,255,255))
                if lbl then
                    lbl.Text="THUYỀN\n"..FormatMeters((cachedMyBoatCore.Position-myPos).Magnitude)
                end
            end)
        end

        if ChestESPState and #cachedChests>0 then
            for _,chest in ipairs(cachedChests) do
                pcall(function()
                    if chest and chest.Parent then
                        local att=chest:FindFirstChild("ChestEspAttachment")
                        if not att then
                            att=Instance.new("Attachment")
                            att.Name="ChestEspAttachment"
                            att.Position=Vector3.new(0,3,0)
                            att.Parent=chest
                        end
                        local bill=att:FindFirstChild("NameEsp")
                        if not bill then
                            bill=Instance.new("BillboardGui")
                            bill.Name="NameEsp"
                            bill.Size=UDim2.new(0,200,0,30)
                            bill.StudsOffset=Vector3.new(0,1,0)
                            bill.Adornee=att
                            bill.AlwaysOnTop=true
                            bill.Parent=att

                            local lbl=Instance.new("TextLabel")
                            lbl.Name="Text"
                            lbl.Size=UDim2.new(1,0,1,0)
                            lbl.BackgroundTransparency=1
                            lbl.TextSize=9
                            lbl.Font=Enum.Font.Code
                            lbl.TextWrapped=true
                            lbl.TextColor3=Color3.fromRGB(80,245,245)
                            lbl.TextStrokeTransparency=0
                            lbl.TextStrokeColor3=Color3.fromRGB(0,0,0)
                            lbl.Parent=bill
                        end
                        local lbl=bill:FindFirstChild("Text")
                        if lbl then
                            local chestName=chest.Name:gsub("Label","")
                            lbl.Text="["..chestName.."] "..FormatMeters((chest:GetPivot().Position-myPos).Magnitude)
                        end
                    end
                end)
            end
        end

        if BerryEspState and #cachedBerries>0 then
            for _,berry in ipairs(cachedBerries) do
                pcall(function()
                    local part=Workspace:FindFirstChild(berry.PartName)
                    if not part then
                        part=Instance.new("Part")
                        part.Name=berry.PartName
                        part.Transparency=1
                        part.Size=Vector3.new(1,1,1)
                        part.Anchored=true
                        part.CanCollide=false
                        part.CanTouch=false
                        part.CanQuery=false
                        part.CFrame=CFrame.new(berry.Position)
                        part.Parent=Workspace
                    end
                    local lbl=EnsureBillboard(part,"NameEsp",Vector3.new(0,2,0),Color3.fromRGB(80,245,245))
                    if lbl then
                        lbl.Text="["..berry.Name.."] "..FormatMeters((myPos-berry.Position).Magnitude)
                    end
                end)
            end
        end
    end
end)

-- ===================================================
-- VÒNG LẶP MÔI TRƯỜNG & HỖ TRỢ
-- ===================================================
task.spawn(function()
    while task.wait() do
        pcall(function()
            if Observation then
                ReplicatedStorage.Remotes.CommE:FireServer("Ken",true)
            end
        end)
    end
end)

task.spawn(function()
    while task.wait(Sec) do
        pcall(function()
            if Boud and Player.Character then
                local _HasBuso={"HasBuso","Buso"}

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
            local waterPlane=Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("WaterBase-Plane")

            if waterPlane then
                waterPlane.Size=Vector3.new(1000,112,1000)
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

            Lighting.FogEnd=9e9
            Lighting.GlobalShadows=false
        end)
    end
end)

local HitEffects={"SlashHit","CurvedRing","SwordSlash","SlashTail"}

task.spawn(function()
    while task.wait(Sec) do
        if DestroyHit then
            pcall(function()
                local worldOrigin=Workspace:FindFirstChild("_WorldOrigin")

                if worldOrigin then
                    for _,v in pairs(worldOrigin:GetChildren()) do
                        if table.find(HitEffects,v.Name) then
                            v:Destroy()
                        end
                    end
                end
            end)
        end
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
    return MobEnabled or ChestEnabled or FruitEnabled or BoneFarmEnabled or TempleFlyConnection~=nil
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

local function StepFlyToCFrame(root,targetCFrame,deltaTime,customSpeed)
    if not root or not root.Parent then return end

    local currentPos=root.Position
    local targetPos=targetCFrame.Position
    local offset=targetPos-currentPos
    local distance=offset.Magnitude
    local boostDist=tonumber(_G.BOOST_DISTANCE) or BOOST_DISTANCE
    local boostSpd=tonumber(_G.BOOST_SPEED) or BOOST_SPEED
    local sliderSpeed=customSpeed or (tonumber(_G.SPEED) or 200)
    local shouldBoost=(distance<=boostDist)

    if distance<=0.05 then
        CancelActiveFlyTween()
        root.CFrame=targetCFrame
        return
    end

    if FlyMode=="Tween" then
        local activeSpeed=shouldBoost and boostSpd or sliderSpeed
        local targetMoved=(not ActiveFlyTweenGoalPos) or ((ActiveFlyTweenGoalPos-targetPos).Magnitude>1)

        if targetMoved then
            IsBoostingNearTween=shouldBoost
            PlayTweenToTarget(root,targetCFrame,activeSpeed)
        elseif shouldBoost and not IsBoostingNearTween then
            IsBoostingNearTween=true
            PlayTweenToTarget(root,targetCFrame,boostSpd)
        elseif (not ActiveFlyTween) or (ActiveFlyTween.PlaybackState~=Enum.PlaybackState.Playing) then
            IsBoostingNearTween=shouldBoost
            PlayTweenToTarget(root,targetCFrame,activeSpeed)
        end
    else
        CancelActiveFlyTween()
        local speed=shouldBoost and boostSpd or sliderSpeed
        local step=speed*deltaTime
        if step>=distance then
            root.CFrame=targetCFrame
        else
            local nextPos=currentPos+offset.Unit*step
            root.CFrame=(targetCFrame-targetPos)+nextPos
        end
    end
end

task.spawn(function()
    while task.wait(0.01) do
        if BoatEnabled then
            pcall(function()
                local boatsFolder=Workspace:FindFirstChild("Boats")
                if boatsFolder then
                    for _,v in pairs(boatsFolder:GetDescendants()) do
                        local VehicleSeat=v:FindFirstChild("VehicleSeat")
                        if VehicleSeat then
                            VehicleSeat.MaxSpeed=_G.BOAT_SPEED
                            VehicleSeat.Torque=0.15
                            VehicleSeat.TurnSpeed=3
                            VehicleSeat.HeadsUpDisplay=true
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

-- ===================================================
-- ĐOẠN 2B-1: BRING CHUNG, FARM BONE & FARM CAKE PRINCE
-- ===================================================
local BONE_QUEST_NPC_CF=CFrame.new(-9516.99316,172.01718,6078.46533)
local BONE_FALLBACK_CF=CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125)

local CAKE_QUEST_NPC_CF=CFrame.new(-1927.92,37.8,-12842.54)
local CAKE_ANCHOR_CF=CFrame.new(-2151.82,149.32,-12404.91)
local CAKE_FALLBACK_CF=CFrame.new(-2077,252,-12373)

local SHARED_TOC_DO_BRING=700
local SHARED_SO_LUONG_MON=1
local SHARED_TU_DONG_DOI_MON=true
local SHARED_GOM_TAT_CA_QUAI=true

local BoneTargetMobs={
    "Reborn Skeleton",
    "Living Zombie",
    "Demonic Soul",
    "Possessed Mummy",
}

local BoneQuestData={
    {"StartQuest","HauntedQuest2",2},
    {"StartQuest","HauntedQuest2",1},
    {"StartQuest","HauntedQuest1",1},
    {"StartQuest","HauntedQuest1",2},
}

local CakeTargetMobs={
    "Cookie Crafter",
    "Cake Guard",
    "Baking Staff",
    "Head Baker",
}

local CakeQuestData={
    {"StartQuest","CakeQuest2",2},
    {"StartQuest","CakeQuest2",1},
    {"StartQuest","CakeQuest1",1},
    {"StartQuest","CakeQuest1",2},
}

local SharedBatBring=false
local SharedCurrentMons={}
local SharedLockedMobName=nil

local BoneLastQuestTime=0
local BoneActiveTargetCF=nil

local CakeLastQuestTime=0
local CakeActiveTargetCF=nil

local function GetCurrentFarmAboveHeight()
    return tonumber(_G.DOCAO_MOB) or 20
end

local function GetCurrentBringRange()
    return tonumber(_G.BRING_DISTANCE) or 250
end

local function ResetSharedMobLock()
    SharedLockedMobName=nil
    SharedCurrentMons={}
end

local function IsAncestorsVisible(guiObj)
    local playerGui=LocalPlayer:FindFirstChild("PlayerGui")
    local current=guiObj
    while current and current~=playerGui do
        if current:IsA("GuiObject") and current.Visible==false then
            return false
        end
        current=current.Parent
    end
    return true
end

local function HasQuestUI()
    local playerGui=LocalPlayer:FindFirstChild("PlayerGui")
    if not playerGui then return false end
    local trackedFrame=playerGui:FindFirstChild("TrackedQuestFrame",true)
    if not trackedFrame then return false end

    local abandonQuestButton=trackedFrame:FindFirstChild("abandonQuestButton",true)
    local amount=trackedFrame:FindFirstChild("amount",true)
    local bar=trackedFrame:FindFirstChild("bar",true)
    local description=trackedFrame:FindFirstChild("description",true)

    if not (abandonQuestButton and amount and bar and description) then
        return false
    end

    if trackedFrame:IsA("GuiObject") and not IsAncestorsVisible(trackedFrame) then
        return false
    end

    return true
end

local function GetCakePrinceBoss()
    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not enemiesFolder then return nil end
    for _,enemy in ipairs(enemiesFolder:GetChildren()) do
        if string.lower(enemy.Name)=="cake prince" and IsBloxFruitsMob(enemy) then
            return enemy
        end
    end
    return nil
end

local function HasCakePrinceInEnemies()
    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not enemiesFolder then return false end
    for _,enemy in ipairs(enemiesFolder:GetChildren()) do
        if string.lower(enemy.Name)=="cake prince" then
            return true
        end
    end
    return false
end

local function GetAliveMobsByName(mobName)
    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not enemiesFolder then return {} end
    local list={}
    for _,mob in ipairs(enemiesFolder:GetChildren()) do
        if mob.Name==mobName and IsBloxFruitsMob(mob) then
            table.insert(list,mob)
        end
    end
    return list
end

local function FindNearestMobFromList(mobList)
    local myRoot=GetRoot()
    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not myRoot or not enemiesFolder then return nil,nil end

    local allowed={}
    for _,name in ipairs(mobList) do
        allowed[name]=true
    end

    local bestMob=nil
    local bestDist=math.huge
    for _,mob in ipairs(enemiesFolder:GetChildren()) do
        if allowed[mob.Name] and IsBloxFruitsMob(mob) then
            local hrp=mob:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dist=(hrp.Position-myRoot.Position).Magnitude
                if dist<bestDist then
                    bestDist=dist
                    bestMob=mob
                end
            end
        end
    end

    if bestMob then
        return bestMob,bestMob.Name
    end
    return nil,nil
end

local function IsSharedNameUsed(name,ignoreIndex)
    for idx,mon in ipairs(SharedCurrentMons) do
        if idx~=ignoreIndex and IsBloxFruitsMob(mon) and mon.Name==name then
            return true
        end
    end
    return false
end

local function GetNearestNewSharedMon(ignoreIndex)
    local myRoot=GetRoot()
    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not myRoot or not enemiesFolder then return nil end

    local closest=nil
    local closestDist=math.huge
    for _,enemy in ipairs(enemiesFolder:GetChildren()) do
        if SharedLockedMobName and enemy.Name~=SharedLockedMobName then
            continue
        end
        local root=enemy:FindFirstChild("HumanoidRootPart")
        if root and IsBloxFruitsMob(enemy) and not IsSharedNameUsed(enemy.Name,ignoreIndex) then
            local dist=(root.Position-myRoot.Position).Magnitude
            if dist<closestDist then
                closestDist=dist
                closest=enemy
            end
        end
    end
    return closest
end

local function GetCloserSharedMon(currentMon,ignoreIndex)
    local myRoot=GetRoot()
    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not myRoot or not enemiesFolder then return nil end
    if not IsBloxFruitsMob(currentMon) then
        return GetNearestNewSharedMon(ignoreIndex)
    end
    local currentRoot=currentMon:FindFirstChild("HumanoidRootPart")
    if not currentRoot then return nil end

    local currentDist=(currentRoot.Position-myRoot.Position).Magnitude
    local closest=nil
    local closestDist=currentDist
    for _,enemy in ipairs(enemiesFolder:GetChildren()) do
        if enemy~=currentMon then
            if SharedLockedMobName and enemy.Name~=SharedLockedMobName then
                continue
            end
            local root=enemy:FindFirstChild("HumanoidRootPart")
            if root and IsBloxFruitsMob(enemy) and not IsSharedNameUsed(enemy.Name,ignoreIndex) then
                local dist=(root.Position-myRoot.Position).Magnitude
                if dist<closestDist then
                    closestDist=dist
                    closest=enemy
                end
            end
        end
    end
    return closest
end

local function UpdateSharedMons()
    for idx=1,SHARED_SO_LUONG_MON do
        local mon=SharedCurrentMons[idx]
        if not IsBloxFruitsMob(mon) then
            SharedCurrentMons[idx]=GetNearestNewSharedMon(idx)
        elseif SHARED_TU_DONG_DOI_MON then
            local closer=GetCloserSharedMon(mon,idx)
            if closer then
                SharedCurrentMons[idx]=closer
            end
        end
    end
    for idx=#SharedCurrentMons,SHARED_SO_LUONG_MON+1,-1 do
        SharedCurrentMons[idx]=nil
    end
    for idx=1,SHARED_SO_LUONG_MON do
        if not SharedCurrentMons[idx] then
            SharedCurrentMons[idx]=GetNearestNewSharedMon(idx)
        end
    end
    return SharedCurrentMons
end

local function HasNetworkOwnership(part)
    if isnetworkowner then
        local ok,res=pcall(function() return isnetworkowner(part) end)
        if ok then return res end
    end
    return part.ReceiveAge==0 and not part.Anchored and part.AssemblyLinearVelocity.Magnitude>0
end

local function GetAliveEnemiesList(enemiesFolder)
    local list={}
    for _,enemy in ipairs(enemiesFolder:GetChildren()) do
        if IsBloxFruitsMob(enemy) and enemy:FindFirstChild("HumanoidRootPart") then
            table.insert(list,enemy)
        end
    end
    return list
end

local function DisableMobCollision(mob)
    for _,part in ipairs(mob:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide=false
        end
    end
end

local function BringSharedEnemies()
    local isAnyMobFarmActive=(MobEnabled or BoneFarmEnabled or (CakePrinceFarmEnabled and GetCakePrinceBoss()==nil))
    if not isAnyMobFarmActive or not SharedBatBring then return end

    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if not enemiesFolder then return end

    local myRoot=GetRoot()
    if not myRoot then return end

    local aliveMobs=GetAliveEnemiesList(enemiesFolder)
    local onlyOneMob=(#aliveMobs==1)
    local mons=UpdateSharedMons()
    if #mons==0 and not onlyOneMob then return end

    local bringRange=GetCurrentBringRange()
    local aboveHeight=GetCurrentFarmAboveHeight()

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge)
        end

        local targets={}
        for idx,mon in ipairs(mons) do
            if IsBloxFruitsMob(mon) then
                local root=mon:FindFirstChild("HumanoidRootPart")
                local hum=mon:FindFirstChildOfClass("Humanoid")
                if root and hum then
                    table.insert(targets,{
                        Index=idx,
                        Enemy=mon,
                        Root=root,
                        Humanoid=hum,
                        Position=root.Position,
                    })
                end
            end
        end

        if onlyOneMob then
            local lastMob=aliveMobs[1]
            local lastHum=lastMob:FindFirstChildOfClass("Humanoid")
            local lastRoot=lastMob:FindFirstChild("HumanoidRootPart")
            if lastHum and lastRoot and lastHum.Health>0 then
                local lastPos=myRoot.Position-Vector3.new(0,aboveHeight,0)
                local dist=(lastRoot.Position-lastPos).Magnitude
                DisableMobCollision(lastMob)
                lastHum.WalkSpeed=0
                lastHum.JumpPower=0
                if HasNetworkOwnership(lastRoot) then
                    local alpha=math.min((SHARED_TOC_DO_BRING*(1/20))/math.max(dist,0.001),1)
                    lastRoot.CFrame=lastRoot.CFrame:Lerp(CFrame.new(lastPos),alpha)
                end
            end
            return
        end

        if #targets==0 then return end

        local groups={}
        for idx=1,#targets do
            groups[idx]={}
        end

        for _,enemy in ipairs(enemiesFolder:GetChildren()) do
            local isTarget=false
            for _,t in ipairs(targets) do
                if enemy==t.Enemy then isTarget=true; break end
            end
            if not isTarget and IsBloxFruitsMob(enemy) then
                local root=enemy:FindFirstChild("HumanoidRootPart")
                local hum=enemy:FindFirstChildOfClass("Humanoid")
                if root and hum then
                    local closestTarget=nil
                    local closestDist=math.huge
                    for _,t in ipairs(targets) do
                        local d=(root.Position-t.Position).Magnitude
                        if d<closestDist then
                            closestDist=d
                            closestTarget=t
                        end
                    end
                    if closestTarget and closestDist<=bringRange then
                        if SHARED_GOM_TAT_CA_QUAI or enemy.Name==closestTarget.Enemy.Name then
                            table.insert(groups[closestTarget.Index],{Enemy=enemy,Humanoid=hum,Root=root})
                        end
                    end
                end
            end
        end

        for idx,group in ipairs(groups) do
            local target=targets[idx]
            if target and target.Root and target.Humanoid and target.Humanoid.Health>0 then
                for _,data in ipairs(group) do
                    local enemy,hum,root=data.Enemy,data.Humanoid,data.Root
                    if enemy and hum and root and hum.Health>0 then
                        local dist=(root.Position-target.Position).Magnitude
                        DisableMobCollision(enemy)
                        hum.WalkSpeed=0
                        hum.JumpPower=0
                        if HasNetworkOwnership(root) then
                            local alpha=math.min((SHARED_TOC_DO_BRING*(1/20))/math.max(dist,0.001),1)
                            root.CFrame=root.CFrame:Lerp(CFrame.new(target.Position),alpha)
                        end
                    end
                end
                DisableMobCollision(target.Enemy)
                target.Humanoid.WalkSpeed=0
                target.Humanoid.JumpPower=0
            end
        end
    end)
end

task.spawn(function()
    local commF=ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
    while task.wait(2) do
        if CakePrinceFarmEnabled and AutoSpawnCakePrince then
            pcall(function()
                local map=Workspace:FindFirstChild("Map")
                local cakeLoaf=map and map:FindFirstChild("CakeLoaf")
                local bigMirror=cakeLoaf and cakeLoaf:FindFirstChild("BigMirror")
                if not bigMirror then return end
                if HasCakePrinceInEnemies() then return end
                if bigMirror.Other and bigMirror.Other.Transparency==0 then return end
                commF:InvokeServer("CakePrinceSpawner",true)
            end)
        end
    end
end)

task.spawn(function()
    local commF=ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
    while task.wait(0.15) do
        if not BoneFarmEnabled or TempleFlyConnection or MobEnabled or CakePrinceFarmEnabled then
            if not MobEnabled and not CakePrinceFarmEnabled then
                SharedBatBring=false
            end
            BoneActiveTargetCF=nil
            continue
        end

        local root=GetRoot()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health<=0 then
            SharedBatBring=false
            BoneActiveTargetCF=nil
            continue
        end

        if BoneAutoQuestEnabled and not HasQuestUI() then
            ResetSharedMobLock()
            SharedBatBring=false
            BoneActiveTargetCF=BONE_QUEST_NPC_CF

            if (root.Position-BONE_QUEST_NPC_CF.Position).Magnitude<=4 and (tick()-BoneLastQuestTime>=1.5) then
                BoneLastQuestTime=tick()
                local chosen=BoneQuestData[math.random(1,#BoneQuestData)]
                pcall(function()
                    commF:InvokeServer(unpack(chosen))
                end)
                task.wait(0.35)
            end
            continue
        end

        local aboveHeight=GetCurrentFarmAboveHeight()
        if SharedLockedMobName then
            local sameNameMobs=GetAliveMobsByName(SharedLockedMobName)
            if #sameNameMobs==0 then
                ResetSharedMobLock()
                SharedBatBring=false
                BoneActiveTargetCF=nil
            else
                local nearestSame=nil
                local minDist=math.huge
                for _,mob in ipairs(sameNameMobs) do
                    local hrp=mob:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local d=(hrp.Position-root.Position).Magnitude
                        if d<minDist then
                            minDist=d
                            nearestSame=mob
                        end
                    end
                end

                if nearestSame and nearestSame:FindFirstChild("HumanoidRootPart") then
                    local mobCF=nearestSame.HumanoidRootPart.CFrame*CFrame.new(0,aboveHeight,0)
                    BoneActiveTargetCF=mobCF
                    if (root.Position-mobCF.Position).Magnitude<=6 and (not BoneAutoQuestEnabled or HasQuestUI()) then
                        SharedBatBring=true
                    end
                end
                continue
            end
        end

        local mob,mobName=FindNearestMobFromList(BoneTargetMobs)
        if mob and mobName and mob:FindFirstChild("HumanoidRootPart") then
            SharedLockedMobName=mobName
            SharedCurrentMons={mob}
            local mobCF=mob.HumanoidRootPart.CFrame*CFrame.new(0,aboveHeight,0)
            BoneActiveTargetCF=mobCF
            if (root.Position-mobCF.Position).Magnitude<=6 and (not BoneAutoQuestEnabled or HasQuestUI()) then
                SharedBatBring=true
            end
        else
            SharedBatBring=false
            BoneActiveTargetCF=BONE_FALLBACK_CF
        end
    end
end)

task.spawn(function()
    local commF=ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
    while task.wait(0.15) do
        if not CakePrinceFarmEnabled or TempleFlyConnection or MobEnabled or BoneFarmEnabled then
            if not MobEnabled and not BoneFarmEnabled then
                SharedBatBring=false
            end
            CakeActiveTargetCF=nil
            continue
        end

        local root=GetRoot()
        local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health<=0 then
            SharedBatBring=false
            CakeActiveTargetCF=nil
            continue
        end

        local aboveHeight=GetCurrentFarmAboveHeight()
        local boss=GetCakePrinceBoss()
        if boss then
            SharedBatBring=false
            ResetSharedMobLock()

            if (root.Position-CAKE_ANCHOR_CF.Position).Magnitude>18 then
                CakeActiveTargetCF=CAKE_ANCHOR_CF
            else
                local bossHRP=boss:FindFirstChild("HumanoidRootPart")
                if bossHRP then
                    CakeActiveTargetCF=bossHRP.CFrame*CFrame.new(0,aboveHeight,0)
                end
            end
            continue
        end

        if BoneAutoQuestEnabled and not HasQuestUI() then
            ResetSharedMobLock()
            SharedBatBring=false
            CakeActiveTargetCF=CAKE_QUEST_NPC_CF

            if (root.Position-CAKE_QUEST_NPC_CF.Position).Magnitude<=4 and (tick()-CakeLastQuestTime>=1.5) then
                CakeLastQuestTime=tick()
                local chosen=CakeQuestData[math.random(1,#CakeQuestData)]
                pcall(function()
                    commF:InvokeServer(unpack(chosen))
                end)
                task.wait(0.35)
            end
            continue
        end

        if SharedLockedMobName then
            local sameNameMobs=GetAliveMobsByName(SharedLockedMobName)
            if #sameNameMobs==0 then
                ResetSharedMobLock()
                SharedBatBring=false
                CakeActiveTargetCF=nil
            else
                local nearestSame=nil
                local minDist=math.huge
                for _,mob in ipairs(sameNameMobs) do
                    local hrp=mob:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local d=(hrp.Position-root.Position).Magnitude
                        if d<minDist then
                            minDist=d
                            nearestSame=mob
                        end
                    end
                end

                if nearestSame and nearestSame:FindFirstChild("HumanoidRootPart") then
                    local mobCF=nearestSame.HumanoidRootPart.CFrame*CFrame.new(0,aboveHeight,0)
                    CakeActiveTargetCF=mobCF
                    if (root.Position-mobCF.Position).Magnitude<=6 and (not BoneAutoQuestEnabled or HasQuestUI()) then
                        SharedBatBring=true
                    end
                end
                continue
            end
        end

        local mob,mobName=FindNearestMobFromList(CakeTargetMobs)
        if mob and mobName and mob:FindFirstChild("HumanoidRootPart") then
            SharedLockedMobName=mobName
            SharedCurrentMons={mob}
            local mobCF=mob.HumanoidRootPart.CFrame*CFrame.new(0,aboveHeight,0)
            CakeActiveTargetCF=mobCF
            if (root.Position-mobCF.Position).Magnitude<=6 and (not BoneAutoQuestEnabled or HasQuestUI()) then
                SharedBatBring=true
            end
        else
            SharedBatBring=false
            CakeActiveTargetCF=CAKE_FALLBACK_CF
        end
    end
end)

-- ===================================================
-- ĐOẠN 2B-2: LOOP BRING CHUNG & LOOP HEARTBEAT ĐIỀU KHIỂN BAY
-- ===================================================
task.spawn(function()
    while task.wait(1/20) do
        local anyMobFarm=(MobEnabled or BoneFarmEnabled or (CakePrinceFarmEnabled and GetCakePrinceBoss()==nil))
        if anyMobFarm and SharedBatBring and not TempleFlyConnection then
            BringSharedEnemies()
        elseif not anyMobFarm then
            SharedBatBring=false
            ResetSharedMobLock()
        end
    end
end)

RunService.Heartbeat:Connect(function(DeltaTime)
    if TempleFlyConnection then return end

    if not HasActiveFlyTask() then
        CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return
    end

    local MyRoot=GetRoot()
    if not MyRoot then
        CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return
    end

    MyRoot.AssemblyLinearVelocity=Vector3.zero
    MyRoot.AssemblyAngularVelocity=Vector3.zero

    if FruitEnabled then
        if not TargetFruit or not TargetFruit.Parent then TargetFruit=FindNearestFruit() end
        if not TargetFruit then CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return end

        EnableAntiGravity(MyRoot)
        EnableNoclip()
        UpdateTargetBeam(TargetFruit)

        local TargetCFrame=TargetFruit.CFrame*CFrame.new(0,_G.DOCAO_FRUIT,0)
        local Distance=(TargetCFrame.Position-MyRoot.Position).Magnitude

        if Distance<=4 and firetouchinterest then
            firetouchinterest(MyRoot,TargetFruit,0); firetouchinterest(MyRoot,TargetFruit,1)
        end

        StepFlyToCFrame(MyRoot,TargetCFrame,DeltaTime)

    elseif MobEnabled then
        if not TargetMob or not TargetMob.Parent or not IsBloxFruitsMob(TargetMob) then TargetMob=FindNearestMob() end
        if not TargetMob then
            SharedBatBring=false
            CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return
        end

        local MobRoot=TargetMob:FindFirstChild("HumanoidRootPart") or TargetMob.PrimaryPart
        if not MobRoot then
            SharedBatBring=false
            CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return
        end

        EnableAntiGravity(MyRoot)
        EnableNoclip()
        UpdateTargetBeam(TargetMob)

        local TargetCFrame=MobRoot.CFrame*CFrame.new(_G.DOXATP,_G.DOCAO_MOB,0)
        if (MyRoot.Position-TargetCFrame.Position).Magnitude<=8 then
            if SharedCurrentMons[1]~=TargetMob then
                SharedCurrentMons={TargetMob}
            end
            SharedBatBring=true
        end

        StepFlyToCFrame(MyRoot,TargetCFrame,DeltaTime)

    elseif BoneFarmEnabled then
        if not BoneActiveTargetCF then
            CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return
        end

        EnableAntiGravity(MyRoot)
        EnableNoclip()
        RemoveTargetBeam()

        StepFlyToCFrame(MyRoot,BoneActiveTargetCF,DeltaTime)

    elseif CakePrinceFarmEnabled then
        if not CakeActiveTargetCF then
            CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return
        end

        EnableAntiGravity(MyRoot)
        EnableNoclip()
        RemoveTargetBeam()

        StepFlyToCFrame(MyRoot,CakeActiveTargetCF,DeltaTime)

    elseif ChestEnabled then
        if not TargetChest or not TargetChest.Parent or IgnoredChests[TargetChest] or TargetChest:GetAttribute("IsDisabled") then
            TargetChest=FindNearestTaggedChest()
            TouchTimer=0
        end

        if not TargetChest then CancelActiveFlyTween(); DisableAntiGravity(); DisableNoclip(); RemoveTargetBeam(); return end

        EnableAntiGravity(MyRoot)
        EnableNoclip()
        UpdateTargetBeam(TargetChest)

        local TargetCFrame=TargetChest:GetPivot()*CFrame.new(0,_G.DOCAO_CHEST,0)
        local Distance=(TargetCFrame.Position-MyRoot.Position).Magnitude

        if Distance<=4 then
            TouchTimer=TouchTimer+DeltaTime

            if firetouchinterest then
                local TouchPart=TargetChest:IsA("BasePart") and TargetChest or TargetChest.PrimaryPart or TargetChest:FindFirstChildOfClass("BasePart")
                if TouchPart then
                    firetouchinterest(MyRoot,TouchPart,0); firetouchinterest(MyRoot,TouchPart,1)
                end
            end

            if TouchTimer>=0.4 then
                IgnoredChests[TargetChest]=true
                TargetChest=nil
                TouchTimer=0
                CancelActiveFlyTween()
                RemoveTargetBeam()
                return
            end
        else
            TouchTimer=0
        end

        StepFlyToCFrame(MyRoot,TargetCFrame,DeltaTime)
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

-- Thay thế đoạn EquipSelectedWeaponIfNeeded cũ bằng duy nhất hàm này:
local function EquipSelectedWeaponIfNeeded()
    if enabled then return end
    if not (MobEnabled or BoneFarmEnabled or CakePrinceFarmEnabled) then return end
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

local function EquipSelectedWeaponIfNeeded()
    if enabled then return end
    if not (MobEnabled or BoneFarmEnabled or CakePrinceFarmEnabled) then return end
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

-- Loop tự cập nhật _G.SelectWeapon theo _G.ChooseWP & tự cầm lên khi không bật Fast Attack V2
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

            if not enabled and (MobEnabled or BoneFarmEnabled or CakePrinceFarmEnabled) then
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

--// CỘT TRÁI: DROPDOWN MŨI TÊN (4 WEAPON XẾP DỌC + VŨ KHÍ FAST ATTACK V2) + TOGGLE FARM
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

CreateToggleIn(LeftScroll, "Bay tới quái", MenuConfig.MobEnabled, function(Value)
    MobEnabled = Value
    TargetMob = nil
    MenuConfig.MobEnabled = Value
    SaveMenuConfig()
    if Value then EquipSelectedWeaponIfNeeded() end
end, nil, 2)

CreateToggleIn(LeftScroll, "Farm bone", BoneFarmEnabled, function(Value)
    BoneFarmEnabled = Value
    SharedBatBring = false
    ResetSharedMobLock()
    BoneActiveTargetCF = nil
    MenuConfig.BoneFarmEnabled = Value
    SaveMenuConfig()
    if Value then EquipSelectedWeaponIfNeeded() end
end, nil, 3)

CreateToggleIn(LeftScroll, "Farm Cake Prince", CakePrinceFarmEnabled, function(Value)
    CakePrinceFarmEnabled = Value
    SharedBatBring = false
    ResetSharedMobLock()
    CakeActiveTargetCF = nil
    MenuConfig.CakePrinceFarmEnabled = Value
    SaveMenuConfig()
    if Value then EquipSelectedWeaponIfNeeded() end
end, nil, 4)

CreateToggleIn(LeftScroll, "Nhận quest", BoneAutoQuestEnabled, function(Value)
    BoneAutoQuestEnabled = Value
    MenuConfig.BoneAutoQuestEnabled = Value
    SaveMenuConfig()
end, "Nhận nhiệm vụ Bone/Cake", 5)

local ChestDivider = Instance.new("Frame", LeftScroll)
ChestDivider.Name = "ChestDivider"
ChestDivider.LayoutOrder = 6
ChestDivider.Size = UDim2.new(0.88, 0, 0, 3)
ChestDivider.BackgroundColor3 = CARD_STROKE
ChestDivider.BackgroundTransparency = 0.25
ChestDivider.BorderSizePixel = 0
ChestDivider.ZIndex = 108
Instance.new("UICorner", ChestDivider).CornerRadius = UDim.new(1, 0)

CreateToggleIn(LeftScroll, "Farm Rương", MenuConfig.ChestEnabled, function(Value)
    ChestEnabled = Value
    if Value and GetCurrentBeli then LastBeli = GetCurrentBeli() end
    TargetChest = nil
    TouchTimer = 0
    MenuConfig.ChestEnabled = Value
    SaveMenuConfig()
end, nil, 7)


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
CreateSliderIn(RightScroll, "Tốc độ bay", 150, 250, _G.SPEED, function(Value)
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
_G.BRING_DISTANCE = math.clamp(tonumber(MenuConfig.BringDistance) or 250, 100, 1000)
CreateSliderIn(RightScroll, "Bán Kính Gom Quái", 100, 1000, _G.BRING_DISTANCE, function(Value)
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
    BoatEnabled = Value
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

CreateToggleIn(FruitScroll, "Bay tới trái", MenuConfig.FruitEnabled, function(Value)
    FruitEnabled = Value
    TargetFruit = nil
    MenuConfig.FruitEnabled = Value
    SaveMenuConfig()
end, nil, 1)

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

-- An toàn cho nút Bay tới cửa tộc (nếu SpawnToIsland chưa có sẵn ở đoạn khác):
TempleBtn.MouseButton1Click:Connect(function()
    if typeof(SpawnToIsland) == "function" then
        pcall(function()
            SpawnToIsland("TempleOfTime")
        end)
    else
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28286.35546875, 14896.8505859375, 102.62469482421875))
        end)
    end
end)

CreateToggleIn(RaceV4Scroll, "Auto Race V4", AutoRaceV4Enabled, function(Value)
    AutoRaceV4Enabled = Value
    MenuConfig.AutoRaceV4Enabled = Value
    SaveMenuConfig()
end, nil, 2)

task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            if AutoRaceV4Enabled then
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
-- 4. TAB ESP: ESP TRÁI, NPC, THUYỀN, PLAYER & MÔI TRƯỜNG
-- ===================================================
local EspScroll = CreateSingleScroll(TabPages.ESP)

CreateToggleIn(EspScroll, "ESP Người Chơi", MenuConfig.EspPlayerEnabled, function(Value)
    SetPlayerESPEnabled(Value)
    MenuConfig.EspPlayerEnabled = Value
    SaveMenuConfig()
end, nil, 1)

CreateToggleIn(EspScroll, "ESP Trái", MenuConfig.EspFruitEnabled, function(Value)
    SetFruitESPEnabled(Value)
    MenuConfig.EspFruitEnabled = Value
    SaveMenuConfig()
end, nil, 2)

CreateToggleIn(EspScroll, "ESP Đảo Sự Kiện Biển", MenuConfig.EspEventIslandEnabled, function(Value)
    SetEventIslandESPEnabled(Value)
    MenuConfig.EspEventIslandEnabled = Value
    SaveMenuConfig()
end, "Mirage, Prehistoric, Kitsune, Frozen", 3)

CreateToggleIn(EspScroll, "ESP Gear (Bánh Răng)", MenuConfig.EspGearEnabled, function(Value)
    SetGearESPEnabled(Value)
    MenuConfig.EspGearEnabled = Value
    SaveMenuConfig()
end, nil, 4)

CreateToggleIn(EspScroll, "ESP Hoa (Flower 1 Và 2)", MenuConfig.EspFlowerEnabled, function(Value)
    SetFlowerESPEnabled(Value)
    MenuConfig.EspFlowerEnabled = Value
    SaveMenuConfig()
end, nil, 5)

CreateToggleIn(EspScroll, "ESP Đảo ", MenuConfig.EspLocationEnabled, function(Value)
    SetLocationESPEnabled(Value)
    MenuConfig.EspLocationEnabled = Value
    SaveMenuConfig()
end, nil, 6)

CreateToggleIn(EspScroll, "ESP NPC Bán Trái", MenuConfig.EspNpcEnabled, function(Value)
    SetNpcESPEnabled(Value)
    MenuConfig.EspNpcEnabled = Value
    SaveMenuConfig()
end, nil, 7)

CreateToggleIn(EspScroll, "ESP NPC Kiếm Huyền Thoại", MenuConfig.EspLegendSwordEnabled, function(Value)
    SetLegendSwordESPEnabled(Value)
    MenuConfig.EspLegendSwordEnabled = Value
    SaveMenuConfig()
end, nil, 8)

CreateToggleIn(EspScroll, "ESP Thuyền Của Bạn", EspBoatEnabled, function(Value)
    EspBoatEnabled = Value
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
end, nil, 9)

CreateToggleIn(EspScroll, "ESP Rương", MenuConfig.EspChestEnabled, function(Value)
    SetChestESPEnabled(Value)
    MenuConfig.EspChestEnabled = Value
    SaveMenuConfig()
end, nil, 10)

CreateToggleIn(EspScroll, "ESP Berry", MenuConfig.EspBerryEnabled, function(Value)
    SetBerryESPEnabled(Value)
    MenuConfig.EspBerryEnabled = Value
    SaveMenuConfig()
end, nil, 11)

-- ===================================================
-- ĐOẠN 4B-1: REMOTE & HÀM XỬ LÝ FAST ATTACK V2
-- ===================================================
local Enemies=Workspace:WaitForChild("Enemies")
local Characters=Workspace:FindFirstChild("Characters")
local Modules=ReplicatedStorage:WaitForChild("Modules")
local Net=Modules:WaitForChild("Net")

local EQUIP_RANGE=100
local HIT_RANGE=100
local LOOP_DELAY=0.005

pcall(function()
    local cameraModule=require(ReplicatedStorage.Util.CameraShaker)
    cameraModule:Stop()
end)

local AttackRemoteTarget
local AttackRemoteId

local function InitializeHitRegistration()
    local foldersToCheck={
        ReplicatedStorage:FindFirstChild("Util"),
        ReplicatedStorage:FindFirstChild("Common"),
        ReplicatedStorage:FindFirstChild("Remotes"),
        ReplicatedStorage:FindFirstChild("Assets"),
        ReplicatedStorage:FindFirstChild("FX"),
    }

    for _,folder in ipairs(foldersToCheck) do
        if folder then
            for _,child in ipairs(folder:GetChildren()) do
                if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
                    AttackRemoteTarget=child
                    AttackRemoteId=child:GetAttribute("Id")
                end
            end

            folder.ChildAdded:Connect(function(child)
                if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
                    AttackRemoteTarget=child
                    AttackRemoteId=child:GetAttribute("Id")
                end
            end)
        end
    end
end

InitializeHitRegistration()

local function IsAlive(model)
    if not model then return false end
    local humanoid=model:FindFirstChildOfClass("Humanoid")
    return humanoid and humanoid.Health>0
end

local function GetTargetsInRange(character,range)
    local rootPart=character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return {} end

    local origin=rootPart.Position
    local targets={}

    local function scanFolder(folder)
        if not folder then return end
        for _,entity in ipairs(folder:GetChildren()) do
            if entity~=character and not entity:GetAttribute("IsBoat") and IsAlive(entity) then
                local entityRoot=entity:FindFirstChild("HumanoidRootPart")
                if entityRoot and (entityRoot.Position-origin).Magnitude<=range then
                    table.insert(targets,entity)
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
    return string.lower(tool.ToolTip)==string.lower(tostring(TOOL))
end

local function GetMatchingToolNames(character)
    local names={}
    local seen={}
    local backpack=LocalPlayer:FindFirstChild("Backpack")
    local containers={character,backpack}

    for _,container in ipairs(containers) do
        if container then
            for _,item in ipairs(container:GetChildren()) do
                if MatchesToolConfig(item) and not seen[item.Name] then
                    seen[item.Name]=true
                    table.insert(names,item.Name)
                end
            end
        end
    end

    return names
end

local function FireEquipEventByToolTip(character)
    local nearby100=GetTargetsInRange(character,EQUIP_RANGE)
    if #nearby100==0 then return false end

    if tick()-lastEquipTime<0.35 then
        return true
    end

    local weaponNames=GetMatchingToolNames(character)
    local backpack=LocalPlayer:FindFirstChild("Backpack")

    if backpack then
        for _,weaponName in ipairs(weaponNames) do
            local tool=backpack:FindFirstChild(weaponName)
            local event=tool and tool:FindFirstChild("EquipEvent")
            if event then
                pcall(function()
                    event:FireServer(true)
                end)
            end
        end
        if #weaponNames>0 then
            lastEquipTime=tick()
        end
    end

    return true
end

local function SendAttackAndHit()
    if not enabled then return end

    local character=LocalPlayer.Character
    if not character or not IsAlive(character) then return end

    local hasEnemyNear=FireEquipEventByToolTip(character)
    if not hasEnemyNear then return end

    local targetsInRange=GetTargetsInRange(character,HIT_RANGE)
    if #targetsInRange==0 then return end

    local hitTargets={}
    local mainTargetPart=nil

    for _,enemy in ipairs(targetsInRange) do
        local part=enemy:FindFirstChild("Head")
            or enemy:FindFirstChild("UpperTorso")
            or enemy:FindFirstChild("HumanoidRootPart")
            or enemy.PrimaryPart

        if part then
            table.insert(hitTargets,{enemy,part})
            if not mainTargetPart then
                mainTargetPart=part
            end
        end
    end

    if not mainTargetPart or #hitTargets==0 then return end

    local attackRemote=Net:FindFirstChild("RE/RegisterAttack")
    local hitRemote=Net:FindFirstChild("RE/RegisterHit")

    if attackRemote then
        pcall(function()
            attackRemote:FireServer(0)
        end)
    end

    if hitRemote then
        pcall(function()
            hitRemote:FireServer(mainTargetPart,hitTargets)
        end)
    end

    if AttackRemoteTarget and AttackRemoteId then
        pcall(function()
            local seedRemote=Net:FindFirstChild("seed")
            local seed=seedRemote and seedRemote:InvokeServer() or 1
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
local FRUIT_MAX_DISTANCE=50
local lastFruitFalseTick=0

if fruitAttackEnabled==nil then
    fruitAttackEnabled=MenuConfig.FruitAttackEnabled and true or false
end

local function GetFruitRemote()
    local backpack=LocalPlayer:FindFirstChild("Backpack")
    local character=LocalPlayer.Character

    if character then
        for _,item in ipairs(character:GetChildren()) do
            if item:IsA("Tool") and item:FindFirstChild("LeftClickRemote") then
                return item.LeftClickRemote
            end
        end
    end

    if backpack then
        for _,item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and item:FindFirstChild("LeftClickRemote") then
                return item.LeftClickRemote
            end
        end
    end

    return nil
end

local function GetFruitTargetPosition(target)
    if not target then return nil end

    local part=target:FindFirstChild("HumanoidRootPart")
        or target:FindFirstChild("Engine")
        or target:FindFirstChild("Leviathan Segment")
        or target:FindFirstChild("PrimaryPart")
        or target:FindFirstChildWhichIsA("BasePart")

    return part and part.Position or nil
end

local function IsFruitTargetAlive(target)
    if not target then return false end

    local humanoid=target:FindFirstChildOfClass("Humanoid")
    if humanoid then
        return humanoid.Health>0
    end

    local healthVal=target:FindFirstChild("Health")
    if healthVal then
        if healthVal:IsA("ValueBase") then
            return healthVal.Value>0
        elseif healthVal:IsA("Humanoid") then
            return healthVal.Health>0
        end
    end

    return target.Parent~=nil
end

local function IsFruitTargetNearby()
    local character=LocalPlayer.Character
    local rootPart=character and character:FindFirstChild("HumanoidRootPart")
    if not rootPart then
        return false
    end

    local myPos=rootPart.Position

    local enemiesFolder=Workspace:FindFirstChild("Enemies")
    if enemiesFolder then
        for _,enemy in ipairs(enemiesFolder:GetChildren()) do
            if IsFruitTargetAlive(enemy) then
                local enemyPos=GetFruitTargetPosition(enemy)
                if enemyPos and (enemyPos-myPos).Magnitude<=FRUIT_MAX_DISTANCE then
                    return true
                end
            end
        end
    end

    local seaBeastsFolder=Workspace:FindFirstChild("SeaBeasts")
    if seaBeastsFolder then
        for _,beast in ipairs(seaBeastsFolder:GetChildren()) do
            if IsFruitTargetAlive(beast) then
                local beastPos=GetFruitTargetPosition(beast)
                if beastPos and (beastPos-myPos).Magnitude<=FRUIT_MAX_DISTANCE then
                    return true
                end
            end
        end
    end

    for _,obj in ipairs(Workspace:GetChildren()) do
        if obj.Name:lower():find("pumpkin") then
            for _,pumpkin in ipairs(obj:GetChildren()) do
                local pumpkinPos=GetFruitTargetPosition(pumpkin)
                if pumpkinPos and (pumpkinPos-myPos).Magnitude<=FRUIT_MAX_DISTANCE then
                    return true
                end
            end
        end
    end

    for _,otherPlayer in ipairs(Players:GetPlayers()) do
        if otherPlayer~=LocalPlayer and otherPlayer.Character then
            if IsFruitTargetAlive(otherPlayer.Character) then
                local otherPos=GetFruitTargetPosition(otherPlayer.Character)
                if otherPos and (otherPos-myPos).Magnitude<=FRUIT_MAX_DISTANCE then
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
        task.wait(LOOP_DELAY)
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
            local hasTarget=IsFruitTargetNearby()
            local remote=GetFruitRemote()

            if hasTarget then
                if remote then
                    pcall(function()
                        remote:FireServer(Vector3.new(0.01,-0.8,0.01),1)
                        remote:FireServer(false)
                    end)
                end
                task.wait(0.05)
            else
                local currentTime=tick()
                if currentTime-lastFruitFalseTick>=2 then
                    if remote then
                        pcall(function()
                            remote:FireServer(false)
                        end)
                    end
                    lastFruitFalseTick=currentTime
                end
                task.wait(0.5)
            end
        else
            task.wait(0.5)
        end
    end
end)
