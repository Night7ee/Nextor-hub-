--[[
  Blox Fruits Hub · NightZ UI
  Tabs + Farm Level baseados no paste Night Hub (DXKB0w)
  UI: https://nighthub.site/uilibrary.lua
  Toggle icon: rbxassetid://107419122770609
]]

repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local TeleportService   = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser       = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui           = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local TOGGLE_ICON = "rbxassetid://107419122770609"

LP.Idled:Connect(function()
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)
end)

local S = getgenv().BF_NightZ or {}
getgenv().BF_NightZ = S
local function flag(k, d)
	if S[k] == nil then S[k] = d end
	return S[k]
end

flag("AutoFarmLevel", false)
flag("FarmMode", "Level")
flag("AutoQuest", true)
flag("BringMob", true)
flag("FarmDistance", 25)
flag("FarmPosY", 8)
flag("Weapon", "Melee")
flag("AutoBuso", true)
flag("FastAttack", true)
flag("SpamSkills", false)
flag("TweenSpeed", 250)
flag("FarmMastery", false)
flag("MasteryWeapon", "Blox Fruit")
flag("MasteryHealth", 40)
flag("AutoFindFruit", false)
flag("AutoRandomFruit", false)
flag("AutoStoreFruit", false)
flag("AutoBoss", false)
flag("BossName", "Any")
flag("KillAura", false)
flag("KillAuraRange", 25)
flag("AutoAttack", false)
flag("ESPPlayers", false)
flag("ESPFruits", false)
flag("ESPChests", false)
flag("WalkSpeed", false)
flag("WalkSpeedValue", 24)
flag("JumpPower", false)
flag("JumpPowerValue", 60)
flag("NoClip", false)
flag("AutoStats", false)
flag("StatFocus", "Melee")
-- Sea Event (paste)
flag("AutoSeaEvent", false)
flag("SeaBoat", "Brigade")
flag("SeaZone", "Level 6")
flag("SeaCircle", true)
flag("SeaCircleRadius", 800)
flag("SeaEventKinds", {"Sea Beast", "Ship", "Shark", "Terrorshark", "Piranha"})
flag("SeaEventWeapons", {"Melee", "Blox Fruit"})
-- Boss events (paste)
flag("AutoDoughKing", false)
flag("AutoRipIndra", false)
flag("AutoSoulReaper", false)
flag("AutoTyrant", false)
flag("AutoDarkbeard", false)
flag("AutoCursedCaptain", false)
flag("AutoAllBosses", false)
flag("AutoLeviathan", false)
flag("AutoFindLeviathan", false)
flag("AutoKitsune", false)
flag("AutoMirage", false)
flag("AutoVolcanicMagnet", false)
flag("AutoCastleRaid", false)
flag("AutoFactory", false)
flag("AutoHalloween", false)
-- Raid
flag("AutoRaid", false)
flag("RaidChip", "Flame")
flag("AwakenAfterRaid", false)
flag("RaidKillAura", true)
-- Race
flag("AutoRaceV2V3", false)
flag("AutoTrial", false)
flag("AutoTrainRace", false)
flag("AutoRerollRace", false)
flag("AutoBuyGear", false)
flag("AutoTemple", false)
flag("TrialTeam", "Any")
-- Player extras
flag("AutoKen", false)
flag("AutoObservation", false)
flag("InfinityEnergy", false)
flag("SwordMasteryV4", false)
flag("AutoBuyFruit", false)
flag("AutoBuyLegendary", false)
-- Farm extras
flag("AttackDelay", 0.12)
flag("DodgeMobs", false)
flag("HitPlayers", false)
flag("NoHoldSkills", false)
flag("FarmRadius", 350)
flag("SelectedMob", "Auto")
flag("MasteryGoal", 600)
flag("AutoMasteryAll", false)
flag("BeastAttack", false)
flag("FlySpeed", 2)
flag("BoatSpeed", 2)
-- Boss extras
flag("AutoOrder", false)
flag("AutoArenaTrainer", false)
flag("AutoPrehistoric", false)
flag("AutoChest", false)
flag("AutoBerry", false)
flag("LeviWeapon", "Melee")
flag("LeviSpeed", 250)
-- Raid extras
flag("RaidHop", false)
flag("RaidNextIsland", true)
-- Race extras
flag("AutoGetCyborg", false)
flag("AutoGetGhoul", false)
flag("AutoTrialHop", false)
flag("TrialDoorV3", false)
flag("TrialReset", false)
flag("KillAfterTrial", false)
flag("AutoPullLever", false)
flag("AutoChooseGear", false)
flag("RerollTarget", "Any")
-- Travel
flag("AutoUnlockSea2", false)
flag("AutoUnlockSea3", false)
-- Player
flag("SpeedX", 1)
flag("LowEffects", false)
flag("AutoFish", false)
flag("V3Mode", "Skill")
flag("SafeHealth", false)
flag("SafeHealthPct", 25)
flag("TeamCheck", true)
flag("AutoHopLowPlayers", false)
flag("MinPlayers", 8)
flag("AutoHopNoBoss", false)
flag("AutoStoreFruitRemote", false)
flag("WhiteScreen", false)
flag("RemoveFog", false)
flag("FullBright", false)
flag("NoDashCD", false)
flag("AutoObservationV2", false)
flag("EspNames", true)
flag("EspHealth", true)
flag("BringMobDistance", 200)
flag("MaxFarmDistance", 5000)
flag("AutoSoru", false)
flag("AutoGeppo", false)
flag("ClickDelay", 0.05)
flag("SkillDelay", 0.2)
flag("AutoEliteHunter", false)
flag("AutoPirateRaid", false)
flag("ShowStatus", true)
flag("StatusPos", "Top")
flag("TweenStyle", "Linear")
flag("LockPosition", false)
flag("AboveMob", true)
flag("BehindMob", false)

local function notify(title, text, dur)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = title or "Hub",
			Text = text or "",
			Duration = dur or 5,
		})
	end)
end

local NightZ, Window
local uiOk, uiErr = pcall(function()
	NightZ = loadstring(game:HttpGet("https://nighthub.site/uilibrary.lua"))()
	assert(NightZ and NightZ.CreateWindow, "NightZ.CreateWindow missing")
	pcall(function()
		if NightZ.Settings then NightZ.Settings.Logo = TOGGLE_ICON end
	end)
	Window = NightZ.CreateWindow({
		Title = "NIGHT HUB",
		SubTitle = "B L O X  F R U I T S",
		Owner = "Night",
		Version = "Z",
		About = "Level, boss, fruit, mastery",
		Website = "nighthub.site",
		NoGethui = false,
	})
	assert(Window, "CreateWindow returned nil")
end)

if not uiOk then
	notify("UI Error", tostring(uiErr), 15)
	warn("[Hub] NightZ failed: ", uiErr)
	-- Fallback UI mínima para não ficar sem interface
	local gui = Instance.new("ScreenGui")
	gui.Name = "BF_FallbackUI"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	pcall(function() gui.Parent = game:GetService("CoreGui") end)
	if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end
	local f = Instance.new("Frame")
	f.Size = UDim2.fromOffset(420, 180)
	f.Position = UDim2.fromScale(0.5, 0.5)
	f.AnchorPoint = Vector2.new(0.5, 0.5)
	f.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
	f.Parent = gui
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 16)
	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(1, -24, 1, -24)
	t.Position = UDim2.fromOffset(12, 12)
	t.BackgroundTransparency = 1
	t.TextWrapped = true
	t.Font = Enum.Font.GothamBold
	t.TextSize = 14
	t.TextColor3 = Color3.fromRGB(240, 240, 245)
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.TextYAlignment = Enum.TextYAlignment.Top
	t.Text = "NightZ UI falhou ao carregar:\n" .. tostring(uiErr) .. "\n\nVerifique: executor com HttpGet, site nighthub.site acessível.\nFunções continuam no console (F9)."
	t.Parent = f
	-- ainda tenta criar object Window fake para o resto não crashar imediato
	Window = setmetatable({}, { __index = function() return function() return {} end end })
else
	notify("Night Hub", "UI carregada — clique nos cards / botão redondo", 5)
end

task.defer(function()
	task.wait(0.8)
	pcall(function()
		for _, d in ipairs(CoreGui:GetDescendants()) do
			if d:IsA("ImageLabel") then
				local img = tostring(d.Image or "")
				if img:find("93076575693709") or (d.Parent and d.Parent.Name == "Toggle") then
					d.Image = TOGGLE_ICON
				end
			end
		end
		-- força Main visível se intro travar
		if Window and Window.Main then
			Window.Main.Visible = true
			Window.Open = true
		end
		if Window and Window.Gui then
			Window.Gui.Enabled = true
		end
	end)
end)

-- helpers seguros para controles NightZ (Values, não Options)
local function safe(fn, ...)
	local ok, res = pcall(fn, ...)
	if not ok then
		warn("[Hub UI]", res)
	end
	return ok, res
end

local function makeTab(name, desc, icon)
	local ok, tab = pcall(function()
		return Window:AddTab({ Name = name, Desc = desc or "", Icon = icon or "settings" })
	end)
	if not ok then
		warn("[Hub] AddTab failed", name, tab)
		return nil
	end
	return tab
end

local function makeSection(tab, name, desc, icon)
	if not tab then return nil end
	local ok, sec = pcall(function()
		-- NightZ: SubTab + Section (como no paste)
		if tab.AddSubTab then
			local sub = tab:AddSubTab(name)
			return sub:AddSection({ Name = name, Desc = desc or "", Icon = icon or "settings" })
		end
		return tab:AddSection({ Name = name, Desc = desc or "", Icon = icon or "settings" })
	end)
	if not ok then
		-- fallback: section direto no tab
		local ok2, sec2 = pcall(function()
			return tab:AddSection({ Name = name, Desc = desc or "", Icon = icon or "settings" })
		end)
		if not ok2 then
			warn("[Hub] AddSection failed", name, sec, sec2)
			return tab -- devolve o tab para ainda adicionar controles
		end
		return sec2
	end
	return sec
end

local TabFarm   = makeTab("Farm", "Level, boss, fruit, mastery", "swords")
local TabBoss   = makeTab("Boss", "Summon and kill every boss", "crown")
local TabPlayer = makeTab("Player", "PvP, movement, haki", "crosshair")
local TabSea    = makeTab("Sea", "Sea event hunt", "globe")
local TabTravel = makeTab("Travel", "Seas, islands, servers", "globe")
local TabItems  = makeTab("Items", "Shop, swords, guns", "tag")
local TabStats  = makeTab("Stats", "Auto stat points", "sliders-horizontal")
local TabRaid   = makeTab("Raid", "Raids and awakening", "zap")
local TabRace   = makeTab("Race", "Race V2 to V4", "user")
local TabESP    = makeTab("ESP", "Visuals", "eye")
local TabSet    = makeTab("Settings", "Config", "settings")

local FarmLevel   = makeSection(TabFarm, "Level", "Level, bone, katakuri", "zap")
local FarmFruit   = makeSection(TabFarm, "Fruit", "Find, buy, store", "eye")
local FarmMastery = makeSection(TabFarm, "Mastery", "Fruit or gun mastery", "crosshair")
local BossSec     = makeSection(TabBoss, "Boss", "Auto and teleport", "crown")
local CombatSec   = makeSection(TabPlayer, "Combat", "Aura and attack", "crosshair")
local MoveSec     = makeSection(TabPlayer, "Movement", "Speed, jump, noclip", "sliders-horizontal")
local SeaSec      = makeSection(TabSea, "Setup", "Boat, zone", "globe")
local TravelSec   = makeSection(TabTravel, "Islands", "Tween teleport", "globe")
local ShopSec     = makeSection(TabItems, "Shop", "Haki, fruits, styles", "tag")
local StatsSec    = makeSection(TabStats, "Stats", "Auto allocate", "sliders-horizontal")
local RaidSec     = makeSection(TabRaid, "Raid", "Buy chip, clear", "zap")
local RaceSec     = makeSection(TabRace, "Race", "Upgrade race", "user")
local ESPSec      = makeSection(TabESP, "ESP", "Highlights", "eye")
local SetSec      = makeSection(TabSet, "Settings", "Unload / hop", "settings")

-- se section for nil, usa tab
FarmLevel = FarmLevel or TabFarm
FarmFruit = FarmFruit or TabFarm
FarmMastery = FarmMastery or TabFarm
BossSec = BossSec or TabBoss
CombatSec = CombatSec or TabPlayer
MoveSec = MoveSec or TabPlayer
SeaSec = SeaSec or TabSea
TravelSec = TravelSec or TabTravel
ShopSec = ShopSec or TabItems
StatsSec = StatsSec or TabStats
RaidSec = RaidSec or TabRaid
RaceSec = RaceSec or TabRace
ESPSec = ESPSec or TabESP
SetSec = SetSec or TabSet

local CommF_
pcall(function() CommF_ = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_") end)

local function Invoke(...)
	if not CommF_ then return false end
	local ok, a = pcall(function() return CommF_:InvokeServer(...) end)
	return ok, a
end

local function getHRP(char) return char and char:FindFirstChild("HumanoidRootPart") end
local function getHum(char) return char and char:FindFirstChildOfClass("Humanoid") end
local function isAlive(plr)
	local c, h = plr.Character, nil
	h = getHum(c)
	return c and h and h.Health > 0 and getHRP(c)
end

local function getLevel()
	local n = 0
	pcall(function() if LP.Data and LP.Data.Level then n = LP.Data.Level.Value end end)
	return n
end

local QuestData = {
	{ min = 1, max = 9, name = "BanditQuest1", level = 1, mob = "Bandit", npc = Vector3.new(1059, 16, 1546) },
	{ min = 10, max = 14, name = "JungleQuest", level = 1, mob = "Monkey", npc = Vector3.new(-1601, 36, 152) },
	{ min = 15, max = 29, name = "JungleQuest", level = 2, mob = "Gorilla", npc = Vector3.new(-1601, 36, 152) },
	{ min = 30, max = 39, name = "BuggyQuest1", level = 1, mob = "Pirate", npc = Vector3.new(-1140, 4, 3828) },
	{ min = 40, max = 59, name = "BuggyQuest1", level = 2, mob = "Brute", npc = Vector3.new(-1140, 4, 3828) },
	{ min = 60, max = 74, name = "DesertQuest", level = 1, mob = "Desert Bandit", npc = Vector3.new(896, 6, 4389) },
	{ min = 75, max = 89, name = "DesertQuest", level = 2, mob = "Desert Officer", npc = Vector3.new(896, 6, 4389) },
	{ min = 90, max = 99, name = "SnowQuest", level = 1, mob = "Snow Bandit", npc = Vector3.new(1386, 87, -1297) },
	{ min = 100, max = 119, name = "SnowQuest", level = 2, mob = "Snowman", npc = Vector3.new(1386, 87, -1297) },
	{ min = 120, max = 149, name = "MarineQuest2", level = 1, mob = "Chief Petty Officer", npc = Vector3.new(-5033, 28, 4324) },
	{ min = 175, max = 189, name = "SkyQuest", level = 1, mob = "Sky Bandit", npc = Vector3.new(-4838, 717, -2621) },
	{ min = 190, max = 209, name = "SkyQuest", level = 2, mob = "Dark Master", npc = Vector3.new(-4838, 717, -2621) },
	{ min = 210, max = 249, name = "PrisonerQuest", level = 1, mob = "Prisoner", npc = Vector3.new(5311, 0, 474) },
	{ min = 250, max = 274, name = "PrisonerQuest", level = 2, mob = "Dangerous Prisoner", npc = Vector3.new(5311, 0, 474) },
	{ min = 300, max = 324, name = "ColosseumQuest", level = 1, mob = "Toga Warrior", npc = Vector3.new(-1576, 7, -2982) },
	{ min = 375, max = 399, name = "MagmaQuest", level = 1, mob = "Military Soldier", npc = Vector3.new(-5314, 8, 8510) },
	{ min = 400, max = 449, name = "MagmaQuest", level = 2, mob = "Military Spy", npc = Vector3.new(-5314, 8, 8510) },
	{ min = 700, max = 724, name = "Area1Quest", level = 1, mob = "Raider", npc = Vector3.new(-424, 73, 1837) },
	{ min = 725, max = 774, name = "Area1Quest", level = 2, mob = "Mercenary", npc = Vector3.new(-424, 73, 1837) },
	{ min = 1500, max = 1524, name = "FrostQuest", level = 1, mob = "Arctic Warrior", npc = Vector3.new(5668, 28, -6484) },
	{ min = 1525, max = 1574, name = "FrostQuest", level = 2, mob = "Snow Lurker", npc = Vector3.new(5668, 28, -6484) },
	{ min = 2000, max = 2050, name = "TurtleQuest1", level = 1, mob = "Reborn Skeleton", npc = Vector3.new(-11500, 332, -7600) },
	{ min = 2400, max = 2474, name = "CakeQuest1", level = 1, mob = "Cookie Crafter", npc = Vector3.new(-2337, 36, -12595) },
	{ min = 2475, max = 2524, name = "CakeQuest1", level = 2, mob = "Cake Guard", npc = Vector3.new(-2337, 36, -12595) },
	{ min = 2525, max = 2549, name = "CakeQuest2", level = 1, mob = "Baking Staff", npc = Vector3.new(-1947, 36, -12320) },
	{ min = 2550, max = 2599, name = "CakeQuest2", level = 2, mob = "Head Baker", npc = Vector3.new(-1947, 36, -12320) },
	{ min = 450, max = 474, name = "FishmanQuest", level = 1, mob = "Fishman Warrior", npc = Vector3.new(61122, 18, 1560) },
	{ min = 475, max = 524, name = "FishmanQuest", level = 2, mob = "Fishman Commando", npc = Vector3.new(61122, 18, 1560) },
	{ min = 625, max = 649, name = "SkyExp1Quest", level = 1, mob = "God's Guard", npc = Vector3.new(-4721, 845, -1952) },
	{ min = 650, max = 674, name = "SkyExp1Quest", level = 2, mob = "Shanda", npc = Vector3.new(-4721, 845, -1952) },
	{ min = 875, max = 899, name = "Area2Quest", level = 1, mob = "Swan Pirate", npc = Vector3.new(970, 73, 1320) },
	{ min = 900, max = 949, name = "Area2Quest", level = 2, mob = "Factory Staff", npc = Vector3.new(970, 73, 1320) },
	{ min = 1425, max = 1449, name = "FireQuest", level = 1, mob = "Magma Ninja", npc = Vector3.new(-5438, 15, -5298) },
	{ min = 1450, max = 1474, name = "FireQuest", level = 2, mob = "Lava Pirate", npc = Vector3.new(-5438, 15, -5298) },
	{ min = 1575, max = 1599, name = "ForgottenQuest", level = 1, mob = "Sea Soldier", npc = Vector3.new(-3051, 238, -10191) },
	{ min = 1600, max = 1624, name = "ForgottenQuest", level = 2, mob = "Water Fighter", npc = Vector3.new(-3051, 238, -10191) },
	{ min = 1800, max = 1824, name = "PiratePortQuest", level = 1, mob = "Pirate Port Guard", npc = Vector3.new(-450, 20, 5500) },
	{ min = 1975, max = 1999, name = "DragonCrewQuest", level = 1, mob = "Dragon Crew Warrior", npc = Vector3.new(5850, 60, 1000) },
	{ min = 2075, max = 2099, name = "MarineTreeIsland", level = 1, mob = "Marine Commodore", npc = Vector3.new(2744, 24, -962) },
	{ min = 2100, max = 2124, name = "MarineTreeIsland", level = 2, mob = "Marine Rear Admiral", npc = Vector3.new(2744, 24, -962) },
	{ min = 2200, max = 2224, name = "DeepForestIsland", level = 1, mob = "Fishman Raider", npc = Vector3.new(-13200, 332, -7600) },
	{ min = 2300, max = 2324, name = "DeepForestIsland3", level = 1, mob = "Jungle Pirate", npc = Vector3.new(-12000, 332, -7200) },
}

local BoneMobs = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
local CakeMobs = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }

local function getQuestForLevel(lvl)
	local best = nil
	for _, q in ipairs(QuestData) do
		if lvl >= q.min and lvl <= q.max then return q end
		if lvl >= q.min then best = q end
	end
	return best
end

local function TakeQuest(questName, questLevel)
	Invoke("StartQuest", questName, questLevel)
end

local activeTween, tweenBusy
local function tweenTo(cf, speed, yield)
	local char = LP.Character
	local hrp = getHRP(char)
	local hum = getHum(char)
	if not hrp then return end
	local dist = (cf.Position - hrp.Position).Magnitude
	if dist < 4 then
		if activeTween then pcall(function() activeTween:Cancel() end) end
		hrp.CFrame = cf
		hrp.Anchored = false
		tweenBusy = false
		return
	end
	for _, p in ipairs(char:GetDescendants()) do
		if p:IsA("BasePart") then p.CanCollide = false end
	end
	if hum then pcall(function() hum.PlatformStand = true end) end
	hrp.Anchored = true
	hrp.AssemblyLinearVelocity = Vector3.zero
	if activeTween then pcall(function() activeTween:Cancel() end) end
	local t = math.clamp(dist / (speed or S.TweenSpeed or 250), 0.12, 5)
	activeTween = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear), { CFrame = cf })
	tweenBusy = true
	activeTween:Play()
	local function fin()
		tweenBusy = false
		if hrp and hrp.Parent then
			hrp.Anchored = false
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		if hum and hum.Parent then pcall(function() hum.PlatformStand = false end) end
	end
	if yield then activeTween.Completed:Wait() fin()
	else activeTween.Completed:Connect(fin) end
end

local function tweenLookAt(pos)
	local hrp = getHRP(LP.Character)
	if not hrp then return end
	TweenService:Create(hrp, TweenInfo.new(0.12), {
		CFrame = CFrame.new(hrp.Position, Vector3.new(pos.X, hrp.Position.Y, pos.Z))
	}):Play()
end

local function equipWeapon()
	local kind = S.Weapon or "Melee"
	local hum = getHum(LP.Character)
	if not hum then return end
	for _, t in ipairs(LP.Backpack:GetChildren()) do
		if t:IsA("Tool") and t.ToolTip == kind then
			pcall(function() hum:EquipTool(t) end)
			return
		end
	end
	if kind == "Blox Fruit" then
		for _, t in ipairs(LP.Backpack:GetChildren()) do
			if t:IsA("Tool") and (t.ToolTip == "Blox Fruit" or t:GetAttribute("Family")) then
				pcall(function() hum:EquipTool(t) end)
				return
			end
		end
	end
end

local function clickM1()
	local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
	if tool then pcall(function() tool:Activate() end) end
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton1(Vector2.new())
	end)
end

local function spamSkills()
	for _, k in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }) do
		pcall(function()
			VirtualInputManager:SendKeyEvent(true, k, false, game)
			task.wait(0.03)
			VirtualInputManager:SendKeyEvent(false, k, false, game)
		end)
		task.wait(0.04)
	end
end

local function findMobByName(names)
	local hrp = getHRP(LP.Character)
	if not hrp then return nil end
	local best, bestD = nil, 1e9
	local list = type(names) == "table" and names or { names }
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
			if obj.Humanoid.Health > 0 and not Players:GetPlayerFromCharacter(obj) then
				for _, n in ipairs(list) do
					if obj.Name == n or obj.Name:find(n) then
						local d = (obj.HumanoidRootPart.Position - hrp.Position).Magnitude
						if d < bestD then bestD, best = d, obj end
					end
				end
			end
		end
	end
	return best
end

local function findNearestMob()
	local hrp = getHRP(LP.Character)
	if not hrp then return nil end
	local best, bestD = nil, 1e9
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
			if obj.Humanoid.Health > 0 and not Players:GetPlayerFromCharacter(obj) then
				local d = (obj.HumanoidRootPart.Position - hrp.Position).Magnitude
				if d < bestD then bestD, best = d, obj end
			end
		end
	end
	return best
end

local function BringMob(mob)
	if not S.BringMob or not mob then return end
	local hrp = getHRP(LP.Character)
	local mhrp = mob:FindFirstChild("HumanoidRootPart")
	if hrp and mhrp then
		pcall(function()
			TweenService:Create(mhrp, TweenInfo.new(0.12), { CFrame = hrp.CFrame * CFrame.new(0, 0, -5) }):Play()
		end)
	end
end

local function attackMob(mob)
	local hrp = getHRP(LP.Character)
	local mhrp = mob and mob:FindFirstChild("HumanoidRootPart")
	if not hrp or not mhrp then return end
	local dist = (mhrp.Position - hrp.Position).Magnitude
	local range = S.FarmDistance or 25
	local y = S.FarmPosY or 8
	local offset = Vector3.new(0, y, 0)
	if S.BehindMob then offset = Vector3.new(0, y * 0.3, 6) end
	if S.AboveMob ~= false then offset = Vector3.new(0, y, 0) end
	if dist > (S.MaxFarmDistance or 5000) then return end
	if dist > range then
		if not tweenBusy then
			tweenTo(CFrame.new(mhrp.Position + offset, mhrp.Position), S.TweenSpeed or 250, false)
		end
	else
		if activeTween then pcall(function() activeTween:Cancel() end) end
		hrp.Anchored = false
		tweenBusy = false
		tweenLookAt(mhrp.Position)
		BringMob(mob)
		equipWeapon()
		clickM1()
		if S.SpamSkills then task.spawn(spamSkills) end
	end
end


-- ===================== SEA EVENT + RAID =====================
local SeaZoneCenters = {
	["Level 1"] = Vector3.new(-34000, 10, 5000),
	["Level 2"] = Vector3.new(-36000, 10, 3000),
	["Level 3"] = Vector3.new(-38000, 10, 1000),
	["Level 4"] = Vector3.new(-40000, 10, -2000),
	["Level 5"] = Vector3.new(-42000, 10, -5000),
	["Level 6"] = Vector3.new(-45000, 40, -8000),
}
-- fallback center 3rd sea waters near Tiki
local DefaultSeaCenter = Vector3.new(-35000, 20, -2000)

local circleAngle = 0
local lastBoatBuy = 0
local lastRaidBuy = 0

local function getBoat()
	local vehicles = workspace:FindFirstChild("Boats") or workspace:FindFirstChild("Vehicles") or workspace
	for _, obj in ipairs(vehicles:GetDescendants()) do
		if (obj:IsA("Model") and obj:FindFirstChild("VehicleSeat")) or obj:IsA("VehicleSeat") then
			local seat = obj:IsA("VehicleSeat") and obj or obj:FindFirstChild("VehicleSeat")
			if seat then
				-- prefer seats we own / empty near us
				local hrp = getHRP(LP.Character)
				if hrp and (seat.Position - hrp.Position).Magnitude < 200 then
					return obj:IsA("Model") and obj or seat.Parent, seat
				end
			end
		end
	end
	-- broader search
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("VehicleSeat") then
			local hrp = getHRP(LP.Character)
			if hrp and (obj.Position - hrp.Position).Magnitude < 300 then
				return obj.Parent, obj
			end
		end
	end
	return nil, nil
end

local function buyAndBoardBoat()
	local boatName = S.SeaBoat or "Brigade"
	if tick() - lastBoatBuy > 8 then
		lastBoatBuy = tick()
		Invoke("BuyBoat", boatName)
	end
	task.wait(0.5)
	local boat, seat = getBoat()
	local hum = getHum(LP.Character)
	if seat and hum then
		pcall(function()
			seat:Sit(hum)
		end)
	end
	return boat, seat
end

local function seaCircleStep()
	if not S.SeaCircle then return end
	local hrp = getHRP(LP.Character)
	if not hrp then return end
	local zone = S.SeaZone or "Level 6"
	local center = SeaZoneCenters[zone] or DefaultSeaCenter
	local radius = S.SeaCircleRadius or 800
	circleAngle = (circleAngle + 0.08) % (math.pi * 2)
	local target = center + Vector3.new(math.cos(circleAngle) * radius, 0, math.sin(circleAngle) * radius)
	-- se estiver no barco, mover o barco; senão tween personagem
	local boat, seat = getBoat()
	if boat and boat.PrimaryPart then
		pcall(function()
			local cf = CFrame.new(target + Vector3.new(0, 5, 0))
			TweenService:Create(boat.PrimaryPart, TweenInfo.new(1.2, Enum.EasingStyle.Linear), { CFrame = cf }):Play()
		end)
	elseif not tweenBusy then
		tweenTo(CFrame.new(target + Vector3.new(0, 15, 0)), math.max(S.TweenSpeed or 250, 200), false)
	end
end

local function findSeaEventTarget()
	local kinds = S.SeaEventKinds or { "Sea Beast", "Ship", "Shark", "Terrorshark", "Piranha" }
	if type(kinds) == "string" then kinds = { kinds } end
	local hrp = getHRP(LP.Character)
	if not hrp then return nil end
	local best, bestD = nil, 1e9
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and obj:FindFirstChild("HumanoidRootPart") then
			local hum = obj:FindFirstChildOfClass("Humanoid")
			local name = obj.Name
			local match = false
			for _, k in ipairs(kinds) do
				local kl = k:lower()
				if name:lower():find(kl) or name:lower():find("seabeast") or name:lower():find("terror") or name:lower():find("shark") or name:lower():find("piranha") or name:lower():find("ship") then
					if kl == "sea beast" and (name:lower():find("beast") or name:lower():find("seabeast")) then match = true end
					if kl == "terrorshark" and name:lower():find("terror") then match = true end
					if kl == "shark" and name:lower():find("shark") and not name:lower():find("terror") then match = true end
					if kl == "piranha" and name:lower():find("piranha") then match = true end
					if kl == "ship" and (name:lower():find("ship") or name:lower():find("pirate")) then match = true end
					if name:lower():find(kl:gsub("%s+", "")) then match = true end
				end
			end
			-- também Humanoid com vida alta no mar
			if match or (hum and hum.Health > 0 and hum.MaxHealth >= 2000 and (obj.HumanoidRootPart.Position - hrp.Position).Magnitude < 2000) then
				if not Players:GetPlayerFromCharacter(obj) then
					local d = (obj.HumanoidRootPart.Position - hrp.Position).Magnitude
					if d < bestD and (not hum or hum.Health > 0) then
						bestD, best = d, obj
					end
				end
			end
		end
	end
	return best
end

local function doSeaEvent()
	if not S.AutoSeaEvent then return end
	local hrp = getHRP(LP.Character)
	if not hrp then return end

	-- arma
	if type(S.SeaEventWeapons) == "table" and S.SeaEventWeapons[1] then
		S.Weapon = S.SeaEventWeapons[1]
	end

	local target = findSeaEventTarget()
	if target then
		attackMob(target)
		return
	end

	-- sem alvo: garantir zona + barco + círculo
	local zone = S.SeaZone or "Level 6"
	local center = SeaZoneCenters[zone] or DefaultSeaCenter
	local dist = (hrp.Position - center).Magnitude
	if dist > (S.SeaCircleRadius or 800) * 1.5 then
		if not tweenBusy then
			tweenTo(CFrame.new(center + Vector3.new(0, 20, 0)), 300, false)
		end
		return
	end

	-- compra/entra no barco de vez em quando
	local boat = select(1, getBoat())
	if not boat then
		buyAndBoardBoat()
	end
	seaCircleStep()
end

-- Raid helpers
local function doRaid()
	if not S.AutoRaid then return end
	local chip = S.RaidChip or "Flame"

	-- compra chip / inicia
	if tick() - lastRaidBuy > 15 then
		lastRaidBuy = tick()
		pcall(function() Invoke("RaidsNpc", "Select", chip) end)
		pcall(function() Invoke("RaidsNpc", "Chip", chip) end)
		pcall(function() Invoke("RaidsNpc", "Start") end)
		-- alguns builds usam SpecialMicrochip
		pcall(function() Invoke("RaidsNpc", "Buy", chip) end)
	end

	-- matar inimigos do raid
	if S.RaidKillAura ~= false then
		local mob = findNearestMob()
		if mob then
			attackMob(mob)
		end
	end

	-- awakaner no fim
	if S.AwakenAfterRaid then
		pcall(function() Invoke("Awakener", "Check") end)
		pcall(function() Invoke("Awakener", "Awaken") end)
	end
end

local function doNamedIslandEvents()
	-- Kitsune / Mirage / Volcanic: TP + atacar se existir
	local checks = {}
	if S.AutoKitsune then table.insert(checks, "Kitsune") end
	if S.AutoMirage then table.insert(checks, "Mirage") table.insert(checks, "Mystic") end
	if S.AutoVolcanicMagnet then table.insert(checks, "Volcanic") table.insert(checks, "Prehistoric") end
	if S.AutoLeviathan or S.AutoFindLeviathan then table.insert(checks, "Leviathan") end
	if S.AutoFactory then table.insert(checks, "Core") table.insert(checks, "Factory") end
	if #checks == 0 then return end
	local mob = findMobByName(checks)
	if mob then attackMob(mob) end
end

local function doFarmLevel()
	local mode = S.FarmMode or "Level"
	local mob
	if mode == "Level" then
		local q = getQuestForLevel(getLevel())
		if q then
			if S.AutoQuest then TakeQuest(q.name, q.level) end
			mob = findMobByName(q.mob)
			if not mob and q.npc and not tweenBusy then
				local hrp = getHRP(LP.Character)
				if hrp and (hrp.Position - q.npc).Magnitude > 40 then
					tweenTo(CFrame.new(q.npc + Vector3.new(0, 5, 0)), S.TweenSpeed or 250, false)
				end
			end
		else
			mob = findNearestMob()
		end
	elseif mode == "Bone" then
		mob = findMobByName(BoneMobs)
	elseif mode == "Katakuri" then
		mob = findMobByName({ "Cake Prince", "Dough King" }) or findMobByName(CakeMobs)
	else
		mob = findNearestMob()
	end
	if mob then attackMob(mob) end
end

FarmLevel:AddDropdown({ Name = "Select Mode", Flag = "FarmMode", Values = { "Level", "Bone", "Katakuri", "Nearest", "Mob" }, Default = S.FarmMode, Callback = function(v) S.FarmMode = v end })
FarmLevel:AddToggle({ Name = "Auto Farm", Flag = "AutoFarmLevel", Default = S.AutoFarmLevel, Callback = function(v) S.AutoFarmLevel = v end })
FarmLevel:AddToggle({ Name = "Auto Quest", Flag = "AutoQuest", Default = S.AutoQuest, Callback = function(v) S.AutoQuest = v end })
FarmLevel:AddToggle({ Name = "Bring Mob", Flag = "BringMob", Default = S.BringMob, Callback = function(v) S.BringMob = v end })
FarmLevel:AddToggle({ Name = "Auto Buso", Flag = "AutoBuso", Default = S.AutoBuso, Callback = function(v) S.AutoBuso = v end })
FarmLevel:AddToggle({ Name = "Fast Attack", Flag = "FastAttack", Default = S.FastAttack, Callback = function(v) S.FastAttack = v end })
FarmLevel:AddToggle({ Name = "Spam Skills", Flag = "SpamSkills", Default = S.SpamSkills, Callback = function(v) S.SpamSkills = v end })
FarmLevel:AddDropdown({ Name = "Select Weapon", Flag = "Weapon", Values = { "Melee", "Sword", "Blox Fruit", "Gun" }, Default = S.Weapon, Callback = function(v) S.Weapon = v end })
FarmLevel:AddSlider({ Name = "Farm Distance", Flag = "FarmDistance", Min = 10, Max = 50, Default = S.FarmDistance, Callback = function(v) S.FarmDistance = v end })
FarmLevel:AddSlider({ Name = "Farm Position Y", Flag = "FarmPosY", Min = 0, Max = 20, Default = S.FarmPosY, Callback = function(v) S.FarmPosY = v end })
FarmLevel:AddSlider({ Name = "Tween Speed", Flag = "TweenSpeed", Min = 80, Max = 400, Default = S.TweenSpeed, Callback = function(v) S.TweenSpeed = v end })
FarmLevel:AddSlider({ Name = "Farm Radius", Flag = "ZFRadius", Min = 50, Max = 1000, Default = 350, Callback = function(v) S.FarmRadius = v end })
FarmLevel:AddSlider({ Name = "Attack Delay", Flag = "ZFAttackDelay", Min = 0.05, Max = 0.5, Default = 0.12, Callback = function(v) S.AttackDelay = v end })
FarmLevel:AddToggle({ Name = "Dodge Mobs", Flag = "ZFDodgeMobs", Default = false, Callback = function(v) S.DodgeMobs = v end })
FarmLevel:AddToggle({ Name = "Hit Players Near Farm", Flag = "ZFHitPlayers", Default = false, Callback = function(v) S.HitPlayers = v end })
FarmLevel:AddToggle({ Name = "No Hold Skills", Flag = "ZFNoHold", Default = false, Callback = function(v) S.NoHoldSkills = v end })
FarmLevel:AddToggle({ Name = "Beast Attack", Flag = "ZFBeastAttack", Default = false, Callback = function(v) S.BeastAttack = v end })

FarmFruit:AddToggle({ Name = "Auto Find Fruit", Flag = "AutoFindFruit", Default = false, Callback = function(v) S.AutoFindFruit = v end })
FarmFruit:AddToggle({ Name = "Auto Random Fruit", Flag = "AutoRandomFruit", Default = false, Callback = function(v) S.AutoRandomFruit = v end })
FarmFruit:AddToggle({ Name = "Auto Store Fruit", Flag = "AutoStoreFruit", Default = false, Callback = function(v) S.AutoStoreFruit = v end })
FarmFruit:AddButton({ Name = "Buy Random Fruit Now", Callback = function() Invoke("PurchaseRandomFruit") end })

FarmMastery:AddDropdown({ Name = "Select Mastery", Flag = "MasteryWeapon", Values = { "Blox Fruit", "Gun", "Sword" }, Default = S.MasteryWeapon, Callback = function(v) S.MasteryWeapon = v end })
FarmMastery:AddToggle({ Name = "Farm Mastery", Flag = "FarmMastery", Default = false, Callback = function(v) S.FarmMastery = v end })
FarmMastery:AddSlider({ Name = "Mastery Health %", Flag = "MasteryHealth", Min = 1, Max = 100, Default = 40, Callback = function(v) S.MasteryHealth = v end })
FarmMastery:AddSlider({ Name = "Mastery Goal", Flag = "ZFMasteryGoal", Min = 100, Max = 600, Default = 600, Callback = function(v) S.MasteryGoal = v end })
FarmMastery:AddToggle({ Name = "Auto Mastery All", Flag = "ZFMasteryAll", Default = false, Callback = function(v) S.AutoMasteryAll = v end })

local BossList = { "Any", "Cake Prince", "Dough King", "rip_indra True Form", "Darkbeard", "Soul Reaper", "Cake Queen", "Island Empress", "Captain Elephant", "Beautiful Pirate", "Stone", "Kilo Admiral", "Longma", "Cursed Captain" }
BossSec:AddToggle({ Name = "Auto Boss", Flag = "AutoBoss", Default = false, Callback = function(v) S.AutoBoss = v end })
BossSec:AddDropdown({ Name = "Select Boss", Flag = "BossName", Values = BossList, Default = "Any", Callback = function(v) S.BossName = v end })
BossSec:AddButton({ Name = "TP to Boss", Callback = function()
	local want = S.BossName or "Any"
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and obj:FindFirstChild("HumanoidRootPart") and obj:FindFirstChild("Humanoid") then
			if obj.Humanoid.Health > 0 and not Players:GetPlayerFromCharacter(obj) then
				if want == "Any" or obj.Name:lower():find(want:lower()) then
					tweenTo(obj.HumanoidRootPart.CFrame * CFrame.new(0, 8, 10), 260, true)
					return
				end
			end
		end
	end
end })

-- Boss / Events configs do paste
BossSec:AddToggle({ Name = "Auto Dough King", Flag = "AutoDoughKing", Default = false, Callback = function(v) S.AutoDoughKing = v end })
BossSec:AddToggle({ Name = "Auto Rip Indra", Flag = "AutoRipIndra", Default = false, Callback = function(v) S.AutoRipIndra = v end })
BossSec:AddToggle({ Name = "Auto Soul Reaper", Flag = "AutoSoulReaper", Default = false, Callback = function(v) S.AutoSoulReaper = v end })
BossSec:AddToggle({ Name = "Auto Tyrant", Flag = "AutoTyrant", Default = false, Callback = function(v) S.AutoTyrant = v end })
BossSec:AddToggle({ Name = "Auto Darkbeard", Flag = "AutoDarkbeard", Default = false, Callback = function(v) S.AutoDarkbeard = v end })
BossSec:AddToggle({ Name = "Auto Cursed Captain", Flag = "AutoCursedCaptain", Default = false, Callback = function(v) S.AutoCursedCaptain = v end })
BossSec:AddToggle({ Name = "Auto All Bosses", Flag = "AutoAllBosses", Default = false, Callback = function(v) S.AutoAllBosses = v end })
BossSec:AddToggle({ Name = "Auto Castle Raid", Flag = "AutoCastleRaid", Default = false, Callback = function(v) S.AutoCastleRaid = v end })
BossSec:AddToggle({ Name = "Auto Factory", Flag = "AutoFactory", Default = false, Callback = function(v) S.AutoFactory = v end })
BossSec:AddToggle({ Name = "Auto Leviathan", Flag = "AutoLeviathan", Default = false, Callback = function(v) S.AutoLeviathan = v end })
BossSec:AddToggle({ Name = "Auto Find Leviathan", Flag = "AutoFindLeviathan", Default = false, Callback = function(v) S.AutoFindLeviathan = v end })
BossSec:AddToggle({ Name = "Auto Kitsune", Flag = "AutoKitsune", Default = false, Callback = function(v) S.AutoKitsune = v end })
BossSec:AddToggle({ Name = "Auto Mirage", Flag = "AutoMirage", Default = false, Callback = function(v) S.AutoMirage = v end })
BossSec:AddToggle({ Name = "Auto Volcanic Magnet", Flag = "AutoVolcanicMagnet", Default = false, Callback = function(v) S.AutoVolcanicMagnet = v end })
BossSec:AddToggle({ Name = "Auto Halloween", Flag = "AutoHalloween", Default = false, Callback = function(v) S.AutoHalloween = v end })
BossSec:AddToggle({ Name = "Auto Order", Flag = "AutoOrder", Default = false, Callback = function(v) S.AutoOrder = v end })
BossSec:AddToggle({ Name = "Auto Arena Trainer", Flag = "AutoArenaTrainer", Default = false, Callback = function(v) S.AutoArenaTrainer = v end })
BossSec:AddToggle({ Name = "Auto Prehistoric", Flag = "AutoPrehistoric", Default = false, Callback = function(v) S.AutoPrehistoric = v end })
BossSec:AddToggle({ Name = "Auto Chest", Flag = "AutoChest", Default = false, Callback = function(v) S.AutoChest = v end })
BossSec:AddToggle({ Name = "Auto Berry", Flag = "AutoBerry", Default = false, Callback = function(v) S.AutoBerry = v end })
BossSec:AddDropdown({ Name = "Leviathan Weapon", Flag = "ZLeviWeapon", Values = { "Melee", "Sword", "Blox Fruit", "Gun" }, Default = "Melee", Callback = function(v) S.LeviWeapon = v end })
BossSec:AddSlider({ Name = "Leviathan Tween Speed", Flag = "ZLeviSpeed", Min = 100, Max = 400, Default = 250, Callback = function(v) S.LeviSpeed = v end })

CombatSec:AddToggle({ Name = "Kill Aura", Flag = "KillAura", Default = false, Callback = function(v) S.KillAura = v end })
CombatSec:AddSlider({ Name = "Aura Range", Flag = "KARange", Min = 8, Max = 60, Default = 25, Callback = function(v) S.KillAuraRange = v end })
CombatSec:AddToggle({ Name = "Auto Attack", Flag = "AutoAttack", Default = false, Callback = function(v) S.AutoAttack = v end })
CombatSec:AddToggle({ Name = "Auto Ken / Observation", Flag = "AutoKen", Default = false, Callback = function(v) S.AutoKen = v end })
CombatSec:AddToggle({ Name = "Infinity Energy", Flag = "InfinityEnergy", Default = false, Callback = function(v) S.InfinityEnergy = v end })
CombatSec:AddToggle({ Name = "Safe Health", Flag = "SafeHealth", Default = false, Callback = function(v) S.SafeHealth = v end })
CombatSec:AddSlider({ Name = "Safe Health %", Flag = "SafeHealthPct", Min = 5, Max = 60, Default = 25, Callback = function(v) S.SafeHealthPct = v end })
CombatSec:AddDropdown({ Name = "V3 Mode", Flag = "ZPV3Mode", Values = { "Skill", "Hold", "Spam" }, Default = "Skill", Callback = function(v) S.V3Mode = v end })

MoveSec:AddToggle({ Name = "WalkSpeed", Flag = "WS", Default = false, Callback = function(v) S.WalkSpeed = v end })
MoveSec:AddSlider({ Name = "WalkSpeed Value", Flag = "WSVal", Min = 16, Max = 150, Default = 24, Callback = function(v) S.WalkSpeedValue = v end })
MoveSec:AddToggle({ Name = "JumpPower", Flag = "JP", Default = false, Callback = function(v) S.JumpPower = v end })
MoveSec:AddSlider({ Name = "JumpPower Value", Flag = "JPVal", Min = 50, Max = 200, Default = 60, Callback = function(v) S.JumpPowerValue = v end })
MoveSec:AddToggle({ Name = "NoClip", Flag = "NoClip", Default = false, Callback = function(v) S.NoClip = v end })
MoveSec:AddSlider({ Name = "Speed Multi X", Flag = "ZPSpeedX", Min = 1, Max = 5, Default = 1, Callback = function(v) S.SpeedX = v end })
MoveSec:AddToggle({ Name = "Low Effects", Flag = "ZPLowEffects", Default = false, Callback = function(v) S.LowEffects = v end })
MoveSec:AddToggle({ Name = "Auto Fish", Flag = "ZFAutoFish", Default = false, Callback = function(v) S.AutoFish = v end })

SeaSec:AddToggle({ Name = "Auto Sea Event", Flag = "AutoSeaEvent", Default = false, Callback = function(v) S.AutoSeaEvent = v end })
SeaSec:AddDropdown({ Name = "Select Boat", Flag = "SeaBoat", Values = { "Dinghy", "Sloop", "Brigade", "Grand Brigade", "Miracle", "The Sentinel", "Guardian", "Lantern", "Sleigh", "Beast Hunter" }, Default = "Brigade", Callback = function(v) S.SeaBoat = v end })
SeaSec:AddDropdown({ Name = "Select Zone", Flag = "SeaZone", Values = { "Level 1", "Level 2", "Level 3", "Level 4", "Level 5", "Level 6" }, Default = "Level 6", Callback = function(v) S.SeaZone = v end })
SeaSec:AddToggle({ Name = "Circle While Waiting", Flag = "SeaCircle", Default = true, Callback = function(v) S.SeaCircle = v end })
SeaSec:AddSlider({ Name = "Circle Radius", Flag = "SeaCircleRadius", Min = 300, Max = 3000, Default = 800, Callback = function(v) S.SeaCircleRadius = v end })
SeaSec:AddDropdown({ Name = "Select Sea Events", Flag = "SeaEventKinds", Values = { "Sea Beast", "Ship", "Shark", "Terrorshark", "Piranha" }, Default = "Sea Beast", Callback = function(v) S.SeaEventKinds = { v } end })
SeaSec:AddDropdown({ Name = "Sea Weapon", Flag = "SeaEventWeapons", Values = { "Melee", "Sword", "Gun", "Blox Fruit" }, Default = "Melee", Callback = function(v) S.SeaEventWeapons = { v } end })
SeaSec:AddButton({ Name = "Buy / Board Boat", Callback = function()
	buyAndBoardBoat()
end })
SeaSec:AddButton({ Name = "Go to Sea Zone", Callback = function()
	local center = SeaZoneCenters[S.SeaZone or "Level 6"] or DefaultSeaCenter
	tweenTo(CFrame.new(center + Vector3.new(0, 25, 0)), 300, true)
end })
SeaSec:AddSlider({ Name = "Boat Speed Multi", Flag = "ZFBoatSpeed", Min = 1, Max = 5, Default = 2, Callback = function(v) S.BoatSpeed = v end })
SeaSec:AddSlider({ Name = "Fly Speed Multi", Flag = "ZFFlySpeed", Min = 1, Max = 5, Default = 2, Callback = function(v) S.FlySpeed = v end })
SeaSec:AddToggle({ Name = "Hop If No Sea Event", Flag = "SeaHop", Default = false, Callback = function(v) S.SeaHop = v end })

local Islands = {
	["Middle Town"] = Vector3.new(-655, 7, 1577),
	["Jungle"] = Vector3.new(-1618, 36, 149),
	["Pirate Village"] = Vector3.new(-1181, 4, 3803),
	["Desert"] = Vector3.new(1094, 6, 4375),
	["Sky 1"] = Vector3.new(-4607, 872, -1667),
	["Prison"] = Vector3.new(4872, 5, 735),
	["Magma Village"] = Vector3.new(-5314, 8, 8531),
	["Second Sea"] = Vector3.new(-259, 73, 5396),
	["Cafe"] = Vector3.new(-380, 73, 297),
	["Green Zone"] = Vector3.new(-3553, 72, -2730),
	["Cursed Ship"] = Vector3.new(923, 125, 32869),
	["Third Sea"] = Vector3.new(-20017, 29, 1913),
	["Castle on the Sea"] = Vector3.new(-5075, 314, -3150),
	["Hydra Island"] = Vector3.new(5749, 601, -263),
	["Mansion"] = Vector3.new(-12548, 332, -7558),
	["Haunted Castle"] = Vector3.new(-9515, 142, 6078),
	["Tiki Outpost"] = Vector3.new(-16224, 8, 442),
}
local islandNames = {}
for n in pairs(Islands) do table.insert(islandNames, n) end
table.sort(islandNames)
local selectedIsland = islandNames[1]
TravelSec:AddDropdown({ Name = "Island", Flag = "Island", Values = islandNames, Default = selectedIsland, Callback = function(v) selectedIsland = v end })
TravelSec:AddButton({ Name = "Teleport (Tween)", Callback = function()
	local p = Islands[selectedIsland]
	if p then tweenTo(CFrame.new(p + Vector3.new(0, 6, 0)), 280, true) end
end })
TravelSec:AddButton({ Name = "Server Hop", Callback = function() TeleportService:Teleport(game.PlaceId, LP) end })
TravelSec:AddButton({ Name = "Rejoin", Callback = function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end })
TravelSec:AddToggle({ Name = "Auto Unlock Sea 2", Flag = "AutoUnlockSea2", Default = false, Callback = function(v) S.AutoUnlockSea2 = v end })
TravelSec:AddToggle({ Name = "Auto Unlock Sea 3", Flag = "AutoUnlockSea3", Default = false, Callback = function(v) S.AutoUnlockSea3 = v end })

ShopSec:AddButton({ Name = "Buy Geppo", Callback = function() Invoke("BuyHaki", "Geppo") Invoke("BuyGeppo") end })
ShopSec:AddButton({ Name = "Buy Buso", Callback = function() Invoke("BuyHaki", "Buso") Invoke("BuyBuso") end })
ShopSec:AddButton({ Name = "Buy Soru", Callback = function() Invoke("BuyHaki", "Soru") Invoke("BuySoru") end })
ShopSec:AddButton({ Name = "Race Reroll", Callback = function() Invoke("BlackbeardReward", "Reroll", "2") end })
ShopSec:AddButton({ Name = "Refund Stats", Callback = function() Invoke("BlackbeardReward", "Refund", "2") end })
ShopSec:AddButton({ Name = "Buy Superhuman", Callback = function() Invoke("BuySuperhuman") end })
ShopSec:AddButton({ Name = "Buy Godhuman", Callback = function() Invoke("BuyGodhuman") end })
ShopSec:AddButton({ Name = "Buy Random Fruit", Callback = function() Invoke("PurchaseRandomFruit") end })
ShopSec:AddToggle({ Name = "Auto Buy Fruit", Flag = "AutoBuyFruit", Default = false, Callback = function(v) S.AutoBuyFruit = v end })
ShopSec:AddToggle({ Name = "Auto Buy Legendary Sword", Flag = "ZItemsLegendaryDealer", Default = false, Callback = function(v) S.AutoBuyLegendary = v end })
FarmMastery:AddToggle({ Name = "Sword Mastery On V4", Flag = "SwordMasteryV4", Default = false, Callback = function(v) S.SwordMasteryV4 = v end })

StatsSec:AddToggle({ Name = "Auto Stats", Flag = "AutoStats", Default = false, Callback = function(v) S.AutoStats = v end })
StatsSec:AddDropdown({ Name = "Stat Focus", Flag = "StatFocus", Values = { "Melee", "Defense", "Sword", "Gun", "Blox Fruit" }, Default = "Melee", Callback = function(v) S.StatFocus = v end })
StatsSec:AddSlider({ Name = "Points Per Tick", Flag = "StatPoints", Min = 1, Max = 10, Default = 1, Callback = function(v) S.StatPoints = v end })
StatsSec:AddToggle({ Name = "Melee Priority", Flag = "StatMelee", Default = true, Callback = function(v) S.StatMelee = v end })
StatsSec:AddToggle({ Name = "Defense Priority", Flag = "StatDef", Default = false, Callback = function(v) S.StatDef = v end })
StatsSec:AddToggle({ Name = "Fruit Priority", Flag = "StatFruit", Default = false, Callback = function(v) S.StatFruit = v end })
StatsSec:AddButton({ Name = "Reset Stats (Refund)", Callback = function() Invoke("BlackbeardReward", "Refund", "2") end })

RaidSec:AddDropdown({ Name = "Select Chip", Flag = "ZRaidChip", Values = { "Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Human: Buddha", "Sand", "Bird: Phoenix", "Dough" }, Default = "Flame", Callback = function(v) S.RaidChip = v end })
RaidSec:AddToggle({ Name = "Auto Raid", Flag = "AutoRaid", Default = false, Callback = function(v) S.AutoRaid = v end })
RaidSec:AddToggle({ Name = "Awaken After Raid", Flag = "ZAwakenAfterRaid", Default = false, Callback = function(v) S.AwakenAfterRaid = v end })
RaidSec:AddToggle({ Name = "Raid Kill Aura", Flag = "ZRaidKillAura", Default = true, Callback = function(v) S.RaidKillAura = v end })
RaidSec:AddButton({ Name = "Buy Raids Chip", Callback = function() Invoke("RaidsNpc", "Select", S.RaidChip or "Flame") end })
RaidSec:AddButton({ Name = "Start Raid", Callback = function() Invoke("RaidsNpc", "Start") end })
RaidSec:AddToggle({ Name = "Next Island Auto", Flag = "RaidNextIsland", Default = true, Callback = function(v) S.RaidNextIsland = v end })
RaidSec:AddToggle({ Name = "Hop After Raid", Flag = "RaidHop", Default = false, Callback = function(v) S.RaidHop = v end })
RaidSec:AddSlider({ Name = "Raid Attack Range", Flag = "RaidRange", Min = 15, Max = 80, Default = 40, Callback = function(v) S.RaidRange = v end })

RaceSec:AddToggle({ Name = "Auto Race V2 V3", Flag = "AutoRaceV2V3", Default = false, Callback = function(v) S.AutoRaceV2V3 = v end })
RaceSec:AddToggle({ Name = "Auto Train Race", Flag = "ZTrain", Default = false, Callback = function(v) S.AutoTrainRace = v end })
RaceSec:AddToggle({ Name = "Auto Trial", Flag = "AutoTrial", Default = false, Callback = function(v) S.AutoTrial = v end })
RaceSec:AddToggle({ Name = "Auto Reroll Race", Flag = "AutoRerollRace", Default = false, Callback = function(v) S.AutoRerollRace = v end })
RaceSec:AddToggle({ Name = "Auto Buy Gear", Flag = "ZBuyGear", Default = false, Callback = function(v) S.AutoBuyGear = v end })
RaceSec:AddToggle({ Name = "Auto Temple Of Time", Flag = "AutoTemple", Default = false, Callback = function(v) S.AutoTemple = v end })
RaceSec:AddDropdown({ Name = "Select Trial Team", Flag = "ZTrialTeam", Values = { "Any", "Cyborg", "Ghoul", "Human", "Mink", "Skypiea", "Fishman" }, Default = "Any", Callback = function(v) S.TrialTeam = v end })
RaceSec:AddButton({ Name = "Race Reroll Now", Callback = function() Invoke("BlackbeardReward", "Reroll", "2") end })
RaceSec:AddButton({ Name = "Check Race", Callback = function() Invoke("CheckRace") end })
RaceSec:AddToggle({ Name = "Auto Get Cyborg", Flag = "AutoGetCyborg", Default = false, Callback = function(v) S.AutoGetCyborg = v end })
RaceSec:AddToggle({ Name = "Auto Get Ghoul", Flag = "AutoGetGhoul", Default = false, Callback = function(v) S.AutoGetGhoul = v end })
RaceSec:AddToggle({ Name = "Auto Trial [HOP]", Flag = "AutoTrialHop", Default = false, Callback = function(v) S.AutoTrialHop = v end })
RaceSec:AddToggle({ Name = "Auto Turn V3 At Door", Flag = "ZTrialDoorV3", Default = false, Callback = function(v) S.TrialDoorV3 = v end })
RaceSec:AddToggle({ Name = "Reset When Trial Complete", Flag = "ZTrialReset", Default = false, Callback = function(v) S.TrialReset = v end })
RaceSec:AddToggle({ Name = "Kill Player After Trial", Flag = "KillAfterTrial", Default = false, Callback = function(v) S.KillAfterTrial = v end })
RaceSec:AddToggle({ Name = "Auto Pull Lever [HOP]", Flag = "AutoPullLever", Default = false, Callback = function(v) S.AutoPullLever = v end })
RaceSec:AddToggle({ Name = "Auto Choose Gear", Flag = "ZAutoGear", Default = false, Callback = function(v) S.AutoChooseGear = v end })
RaceSec:AddDropdown({ Name = "Reroll Target Race", Flag = "ZRerollTarget", Values = { "Any", "Human", "Mink", "Fishman", "Skypiea", "Ghoul", "Cyborg" }, Default = "Any", Callback = function(v) S.RerollTarget = v end })

ESPSec:AddToggle({ Name = "ESP Players", Flag = "ESPPlayers", Default = false, Callback = function(v) S.ESPPlayers = v end })
ESPSec:AddToggle({ Name = "ESP Fruits", Flag = "ESPFruits", Default = false, Callback = function(v) S.ESPFruits = v end })
ESPSec:AddToggle({ Name = "ESP Chests", Flag = "ESPChests", Default = false, Callback = function(v) S.ESPChests = v end })
ESPSec:AddToggle({ Name = "ESP Bosses", Flag = "ESPBosses", Default = false, Callback = function(v) S.ESPBosses = v end })
ESPSec:AddToggle({ Name = "ESP Sea Events", Flag = "ESPSea", Default = false, Callback = function(v) S.ESPSea = v end })
ESPSec:AddToggle({ Name = "ESP Island", Flag = "ESPIsland", Default = false, Callback = function(v) S.ESPIsland = v end })
ESPSec:AddSlider({ Name = "ESP Max Distance", Flag = "ESPDist", Min = 500, Max = 10000, Default = 5000, Callback = function(v) S.ESPDist = v end })
ESPSec:AddToggle({ Name = "ESP Names", Flag = "EspNames", Default = true, Callback = function(v) S.EspNames = v end })
ESPSec:AddToggle({ Name = "ESP Health", Flag = "EspHealth", Default = true, Callback = function(v) S.EspHealth = v end })

-- Visual / QoL
MoveSec:AddToggle({ Name = "Full Bright", Flag = "FullBright", Default = false, Callback = function(v) S.FullBright = v end })
MoveSec:AddToggle({ Name = "Remove Fog", Flag = "RemoveFog", Default = false, Callback = function(v) S.RemoveFog = v end })
MoveSec:AddToggle({ Name = "White Screen", Flag = "WhiteScreen", Default = false, Callback = function(v) S.WhiteScreen = v end })
FarmLevel:AddToggle({ Name = "Above Mob", Flag = "AboveMob", Default = true, Callback = function(v) S.AboveMob = v end })
FarmLevel:AddToggle({ Name = "Behind Mob", Flag = "BehindMob", Default = false, Callback = function(v) S.BehindMob = v end })
FarmLevel:AddToggle({ Name = "Lock Farm Position", Flag = "LockPosition", Default = false, Callback = function(v) S.LockPosition = v end })
FarmLevel:AddSlider({ Name = "Max Farm Distance", Flag = "MaxFarmDistance", Min = 500, Max = 15000, Default = 5000, Callback = function(v) S.MaxFarmDistance = v end })
CombatSec:AddToggle({ Name = "Team Check", Flag = "TeamCheck", Default = true, Callback = function(v) S.TeamCheck = v end })
CombatSec:AddToggle({ Name = "Auto Soru", Flag = "AutoSoru", Default = false, Callback = function(v) S.AutoSoru = v end })
CombatSec:AddToggle({ Name = "Auto Geppo", Flag = "AutoGeppo", Default = false, Callback = function(v) S.AutoGeppo = v end })
CombatSec:AddToggle({ Name = "Auto Observation V2", Flag = "AutoObservationV2", Default = false, Callback = function(v) S.AutoObservationV2 = v end })
TravelSec:AddToggle({ Name = "Hop Low Players", Flag = "AutoHopLowPlayers", Default = false, Callback = function(v) S.AutoHopLowPlayers = v end })
TravelSec:AddSlider({ Name = "Min Players", Flag = "MinPlayers", Min = 1, Max = 20, Default = 8, Callback = function(v) S.MinPlayers = v end })
TravelSec:AddToggle({ Name = "Hop No Boss", Flag = "AutoHopNoBoss", Default = false, Callback = function(v) S.AutoHopNoBoss = v end })
BossSec:AddToggle({ Name = "Auto Elite Hunter", Flag = "AutoEliteHunter", Default = false, Callback = function(v) S.AutoEliteHunter = v end })
BossSec:AddToggle({ Name = "Auto Pirate Raid", Flag = "AutoPirateRaid", Default = false, Callback = function(v) S.AutoPirateRaid = v end })
ShopSec:AddButton({ Name = "Store All Fruits", Callback = function()
	for _, t in ipairs(LP.Backpack:GetChildren()) do
		if t:IsA("Tool") and t.Name:find("Fruit") then
			pcall(function() Invoke("StoreFruit", t.Name) end)
			pcall(function() Invoke("StoreFruit", t:GetAttribute("OriginalName") or t.Name) end)
		end
	end
	if LP.Character then
		for _, t in ipairs(LP.Character:GetChildren()) do
			if t:IsA("Tool") and t.Name:find("Fruit") then
				pcall(function() Invoke("StoreFruit", t.Name) end)
			end
		end
	end
end })
ShopSec:AddButton({ Name = "Drop Fruit", Callback = function()
	local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
	if tool and tool.Name:find("Fruit") then
		pcall(function() tool.Parent = workspace end)
	end
end })
SetSec:AddToggle({ Name = "Show Status HUD", Flag = "ShowStatus", Default = true, Callback = function(v) S.ShowStatus = v end })
SetSec:AddButton({ Name = "Copy Join Script", Callback = function()
	local code = string.format('game:GetService("TeleportService"):TeleportToPlaceInstance(%s, "%s")', game.PlaceId, game.JobId)
	pcall(function() setclipboard(code) end)
	notify("Copied", "TeleportToPlaceInstance script", 4)
end })
SetSec:AddButton({ Name = "FPS Boost", Callback = function()
	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
		for _, v in ipairs(workspace:GetDescendants()) do
			if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
				v.Enabled = false
			end
		end
	end)
	notify("FPS", "Quality baixa + particles off", 3)
end })

SetSec:AddToggle({ Name = "Anti AFK", Flag = "AntiAFK", Default = true, Callback = function(v) S.AntiAFK = v end })
SetSec:AddToggle({ Name = "Auto Rejoin on Kick", Flag = "AutoRejoin", Default = false, Callback = function(v) S.AutoRejoin = v end })
SetSec:AddSlider({ Name = "Notify Duration", Flag = "NotifyDur", Min = 1, Max = 10, Default = 4, Callback = function(v) S.NotifyDur = v end })
SetSec:AddButton({ Name = "Unload", Callback = function()
	getgenv().BF_NightZ_Stop = true
	S.AutoFarmLevel = false
	S.KillAura = false
	S.AutoBoss = false
	S.AutoSeaEvent = false
	S.AutoRaid = false
	pcall(function() if Window.Destroy then Window:Destroy() end end)
end })

getgenv().BF_NightZ_Stop = false

task.spawn(function()
	while not getgenv().BF_NightZ_Stop do
		task.wait(0.12)
		local hrp = getHRP(LP.Character)
		local hum = getHum(LP.Character)
		if not hrp or not hum or hum.Health <= 0 then continue end

		if S.AutoBuso then Invoke("Buso") end

		-- Safe Health
		if S.SafeHealth and hum then
			local pct = (hum.Health / math.max(hum.MaxHealth, 1)) * 100
			if pct <= (S.SafeHealthPct or 25) then
				local away = hrp.CFrame.LookVector * -80 + Vector3.new(0, 40, 0)
				if not tweenBusy then tweenTo(CFrame.new(hrp.Position + away), 300, false) end
				continue
			end
		end
		if S.AutoFarmLevel then doFarmLevel() end
		if S.AutoSeaEvent then doSeaEvent() end
		if S.AutoRaid then doRaid() end
		doNamedIslandEvents()

		if S.FarmMastery then
			S.Weapon = S.MasteryWeapon or "Blox Fruit"
			local mob = findNearestMob()
			if mob then attackMob(mob) end
		end

		if S.AutoFindFruit then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("Tool") and obj.Name:find("Fruit") and obj:FindFirstChild("Handle") then
					if not tweenBusy then tweenTo(obj.Handle.CFrame, 280, false) end
					break
				end
			end
		end
		if S.AutoRandomFruit then Invoke("PurchaseRandomFruit") end

		-- Named boss events (paste configs)
		local namedBosses = {}
		if S.AutoDoughKing then table.insert(namedBosses, "Dough King") table.insert(namedBosses, "Cake Prince") end
		if S.AutoRipIndra then table.insert(namedBosses, "rip_indra") end
		if S.AutoSoulReaper then table.insert(namedBosses, "Soul Reaper") end
		if S.AutoTyrant then table.insert(namedBosses, "Tyrant of the Skies") table.insert(namedBosses, "Tyrant") end
		if S.AutoDarkbeard then table.insert(namedBosses, "Darkbeard") end
		if S.AutoCursedCaptain then table.insert(namedBosses, "Cursed Captain") end
		if S.AutoOrder then table.insert(namedBosses, "Order") end
		if S.AutoArenaTrainer then table.insert(namedBosses, "Arena Trainer") table.insert(namedBosses, "Trainer") end
		if S.AutoPrehistoric then table.insert(namedBosses, "Prehistoric") table.insert(namedBosses, "Dinosaur") end
		if S.AutoLeviathan or S.AutoFindLeviathan then
			S.Weapon = S.LeviWeapon or S.Weapon
		end
		if S.AutoAllBosses or S.AutoBoss then table.insert(namedBosses, "__ANYBOSS__") end

		if #namedBosses > 0 then
			local wantList = namedBosses
			local best, bestD = nil, 1e9
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
					if obj.Humanoid.Health > 0 and not Players:GetPlayerFromCharacter(obj) then
						local ok = false
						for _, n in ipairs(wantList) do
							if n == "__ANYBOSS__" then
								if obj.Humanoid.MaxHealth >= 5000 or (S.BossName and S.BossName ~= "Any" and obj.Name:lower():find((S.BossName or ""):lower())) or S.BossName == "Any" then
									ok = true
								end
							elseif obj.Name:lower():find(n:lower()) then
								ok = true
							end
						end
						if ok then
							local d = (obj.HumanoidRootPart.Position - hrp.Position).Magnitude
							if d < bestD then bestD, best = d, obj end
						end
					end
				end
			end
			if best then attackMob(best) end
		end

		-- Sea Event: atacar alvos marítimos
		if S.AutoSeaEvent then
			local kinds = S.SeaEventKinds or { "Sea Beast", "Terrorshark", "Shark", "Ship", "Piranha" }
			local seaMob = findMobByName(kinds)
			if seaMob then
				if type(S.SeaEventWeapons) == "table" and S.SeaEventWeapons[1] then
					S.Weapon = S.SeaEventWeapons[1]
				end
				attackMob(seaMob)
			end
		end

		-- Raid kill aura
		if S.AutoRaid then
			pcall(function()
				Invoke("RaidsNpc", "Select", S.RaidChip or "Flame")
			end)
			if S.RaidKillAura then
				local mob = findNearestMob()
				if mob then attackMob(mob) end
			end
		end

		if S.AutoKen then
			pcall(function() Invoke("Ken", true) end)
			pcall(function() Invoke("EnablePly", true) end)
		end

		if S.AutoRerollRace then
			Invoke("BlackbeardReward", "Reroll", "2")
		end

		if S.AutoBuyFruit then
			Invoke("PurchaseRandomFruit")
		end

		if S.KillAura then
			local range = S.KillAuraRange or 25
			equipWeapon()
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LP and isAlive(plr) then
					if S.TeamCheck and plr.Team and LP.Team and plr.Team == LP.Team then
						continue
					end
					local thrp = getHRP(plr.Character)
					if thrp and (thrp.Position - hrp.Position).Magnitude <= range then
						tweenLookAt(thrp.Position)
						clickM1()
						if S.SpamSkills then task.spawn(spamSkills) end
					end
				end
			end
		elseif S.AutoAttack then
			equipWeapon()
			clickM1()
		end

		if S.AutoStats then
			local pts = S.StatPoints or 1
			if S.StatMelee then Invoke("AddPoint", "Melee", pts) end
			if S.StatDef then Invoke("AddPoint", "Defense", pts) end
			if S.StatFruit then Invoke("AddPoint", "Blox Fruit", pts) end
			if not (S.StatMelee or S.StatDef or S.StatFruit) then
				Invoke("AddPoint", S.StatFocus or "Melee", pts)
			end
		end

		-- Auto Chest
		if S.AutoChest then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj.Name:lower():find("chest") then
					local part = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
					if part and not tweenBusy then
						tweenTo(part.CFrame, 280, false)
						break
					end
				end
			end
		end

		-- Auto Berry
		if S.AutoBerry then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj.Name:lower():find("berry") or obj.Name:lower():find("fruit") then
					if obj:IsA("BasePart") or (obj:IsA("Model") and obj:FindFirstChildWhichIsA("BasePart")) then
						local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
						if part and (part.Position - hrp.Position).Magnitude < 2000 and not tweenBusy then
							tweenTo(part.CFrame, 280, false)
							break
						end
					end
				end
			end
		end
	end
end)

task.spawn(function()
	while not getgenv().BF_NightZ_Stop do
		task.wait(0.05)
		if S.FastAttack and (S.AutoFarmLevel or S.KillAura or S.AutoAttack or S.AutoBoss or S.FarmMastery) then
			clickM1()
		end
	end
end)

RunService.Heartbeat:Connect(function()
	if getgenv().BF_NightZ_Stop then return end
	local char = LP.Character
	local hum = getHum(char)
	if hum then
		if S.WalkSpeed then hum.WalkSpeed = (S.WalkSpeedValue or 24) * (S.SpeedX or 1) end
		if S.JumpPower then hum.JumpPower = S.JumpPowerValue or 60 end
	end
	if S.NoClip and char then
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = false end
		end
	end
end)

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "BF_NZ_ESP"
pcall(function() ESPFolder.Parent = CoreGui end)

task.spawn(function()
	while not getgenv().BF_NightZ_Stop do
		task.wait(1)
		for _, c in ipairs(ESPFolder:GetChildren()) do c:Destroy() end
		if S.ESPPlayers then
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LP and isAlive(plr) then
					local hl = Instance.new("Highlight")
					hl.Adornee = plr.Character
					hl.FillColor = Color3.fromRGB(235, 40, 40)
					hl.FillTransparency = 0.55
					hl.Parent = ESPFolder
				end
			end
		end
		if S.ESPFruits then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("Tool") and obj.Name:find("Fruit") then
					local hl = Instance.new("Highlight")
					hl.Adornee = obj
					hl.FillColor = Color3.fromRGB(255, 200, 40)
					hl.FillTransparency = 0.4
					hl.Parent = ESPFolder
				end
			end
		end
		if S.ESPChests then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj.Name:lower():find("chest") then
					local hl = Instance.new("Highlight")
					hl.Adornee = obj
					hl.FillColor = Color3.fromRGB(40, 220, 100)
					hl.FillTransparency = 0.5
					hl.Parent = ESPFolder
				end
			end
		end
		if S.ESPBosses then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj.Humanoid.MaxHealth >= 5000 and not Players:GetPlayerFromCharacter(obj) then
					local hl = Instance.new("Highlight")
					hl.Adornee = obj
					hl.FillColor = Color3.fromRGB(255, 80, 80)
					hl.FillTransparency = 0.45
					hl.Parent = ESPFolder
				end
			end
		end
		if S.ESPSea then
			for _, obj in ipairs(workspace:GetDescendants()) do
				local n = obj.Name:lower()
				if obj:IsA("Model") and (n:find("shark") or n:find("beast") or n:find("piranha") or n:find("ship")) then
					local hl = Instance.new("Highlight")
					hl.Adornee = obj
					hl.FillColor = Color3.fromRGB(80, 160, 255)
					hl.FillTransparency = 0.5
					hl.Parent = ESPFolder
				end
			end
		end
	end
end)

-- ===================== STATUS HUD =====================
local statusGui = Instance.new("ScreenGui")
statusGui.Name = "BF_StatusHUD"
statusGui.ResetOnSpawn = false
statusGui.IgnoreGuiInset = true
pcall(function() statusGui.Parent = CoreGui end)
if not statusGui.Parent then statusGui.Parent = LP:WaitForChild("PlayerGui") end

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(0, 320, 0, 72)
statusLbl.Position = UDim2.new(0, 12, 0, 40)
statusLbl.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
statusLbl.BackgroundTransparency = 0.35
statusLbl.TextColor3 = Color3.fromRGB(240, 240, 245)
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 13
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextYAlignment = Enum.TextYAlignment.Top
statusLbl.Text = "Status..."
statusLbl.Parent = statusGui
Instance.new("UICorner", statusLbl).CornerRadius = UDim.new(0, 10)
local pad = Instance.new("UIPadding", statusLbl)
pad.PaddingLeft = UDim.new(0, 10)
pad.PaddingTop = UDim.new(0, 8)

local Lighting = game:GetService("Lighting")
local whiteFrame
task.spawn(function()
	while not getgenv().BF_NightZ_Stop do
		task.wait(0.5)
		statusLbl.Visible = S.ShowStatus ~= false
		local lvl = 0
		pcall(function() if LP.Data and LP.Data.Level then lvl = LP.Data.Level.Value end end)
		local mode = S.AutoFarmLevel and ("Farm:" .. tostring(S.FarmMode)) or "Farm:off"
		local sea = S.AutoSeaEvent and "Sea:on" or "Sea:off"
		local raid = S.AutoRaid and "Raid:on" or "Raid:off"
		statusLbl.Text = string.format(
			"Lv %d | Players %d\n%s | %s | %s\nBoss %s | Weapon %s",
			lvl, #Players:GetPlayers(),
			mode, sea, raid,
			S.AutoBoss and "on" or "off",
			tostring(S.Weapon)
		)

		-- Fullbright / fog
		if S.FullBright then
			pcall(function()
				Lighting.Brightness = 2
				Lighting.ClockTime = 14
				Lighting.FogEnd = 1e6
				Lighting.GlobalShadows = false
				Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
			end)
		end
		if S.RemoveFog then
			pcall(function() Lighting.FogEnd = 1e6 end)
		end
		if S.WhiteScreen then
			if not whiteFrame then
				whiteFrame = Instance.new("Frame")
				whiteFrame.Size = UDim2.fromScale(1, 1)
				whiteFrame.BackgroundColor3 = Color3.new(1, 1, 1)
				whiteFrame.BorderSizePixel = 0
				whiteFrame.Parent = statusGui
				whiteFrame.ZIndex = 0
			end
			whiteFrame.Visible = true
		elseif whiteFrame then
			whiteFrame.Visible = false
		end

		-- Hop low players
		if S.AutoHopLowPlayers and #Players:GetPlayers() < (S.MinPlayers or 8) then
			pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
			task.wait(5)
		end
	end
end)

-- Elite Hunter / Pirate Raid simple
task.spawn(function()
	while not getgenv().BF_NightZ_Stop do
		task.wait(0.3)
		if S.AutoEliteHunter then
			local mob = findMobByName({ "Elite", "Deandre", "Urban", "Diablo" })
			if mob then attackMob(mob) end
		end
		if S.AutoPirateRaid then
			local mob = findMobByName({ "Pirate", "Raid" })
			if mob then attackMob(mob) end
		end
		if S.AutoSoru then pcall(function() Invoke("Soru") end) end
		if S.AutoGeppo then pcall(function() Invoke("Geppo") end) end
		if S.AutoObservationV2 then
			pcall(function() Invoke("Ken", true) end)
			pcall(function() Invoke("EnablePly", true) end)
		end
	end
end)

-- Team check in kill aura (patch uses S.TeamCheck)
-- Store fruit auto
task.spawn(function()
	while not getgenv().BF_NightZ_Stop do
		task.wait(3)
		if S.AutoStoreFruit then
			for _, t in ipairs(LP.Backpack:GetChildren()) do
				if t:IsA("Tool") and t.Name:find("Fruit") then
					pcall(function() Invoke("StoreFruit", t.Name) end)
				end
			end
		end
	end
end)

print("[NightZ Hub] Expanded · Status HUD · Hop · Elite · Visual · more quests")
print("[NightZ Hub] StartQuest · BringMob · Tween · Sea · Raid · Farm Level")
