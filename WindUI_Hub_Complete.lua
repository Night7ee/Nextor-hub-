--[[
    WindUI Hub - Blox Fruits (completo)
    Interface: WindUI (Footagesus)
    Logicas: Banana Cat core + Sea/Dojo/Raid/ESP/Shop/Misc
]]

repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer

pcall(function()
	local f = setthreadidentity or setidentity or set_thread_identity or (syn and syn.set_thread_identity)
	if f then f(8) end
end)

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local VIM = game:GetService("VirtualInputManager")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local VirtualUser = game:GetService("VirtualUser")

local LP = Players.LocalPlayer
local Flags = {}
local Settings = {
	["Select Weapon"] = "Melee",
	["Farm Distance"] = 20,
	["Tween Speed"] = 300,
	["Bring Mob"] = true,
	["Bring Mob Radius"] = 250,
	["Bring Mob Count"] = 3,
	["Select Raid"] = "Flame",
	["Select Zone"] = "Zone 1",
	["Select Boat"] = "Beast Hunter",
	["Select Boss"] = "None",
	["Select Material"] = "Leather",
}

LP.Idled:Connect(function()
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)
end)

local function Fire(...)
	local r = RS:FindFirstChild("Remotes")
	local c = r and r:FindFirstChild("CommF_")
	if not c then return false end
	return pcall(function() return c:InvokeServer(...) end)
end

local function GetNet(name)
	local m = RS:FindFirstChild("Modules")
	local n = m and m:FindFirstChild("Net")
	return n and n:FindFirstChild(name)
end

local function HRP()
	local c = LP.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function Hum()
	local c = LP.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end

local function IsAlive()
	local h = Hum()
	return h and h.Health > 0
end

local function NameWeapon(tip)
	tip = tip or Settings["Select Weapon"] or "Melee"
	for _, bag in ipairs({ LP.Character, LP.Backpack }) do
		if bag then
			for _, t in ipairs(bag:GetChildren()) do
				if t:IsA("Tool") and t.ToolTip == tip then return t.Name end
			end
		end
	end
end

local function equiptool(name)
	local h = Hum()
	if not h or not name then return end
	local t = LP.Backpack:FindFirstChild(name) or (LP.Character and LP.Character:FindFirstChild(name))
	if t and t:IsA("Tool") then h:EquipTool(t) end
end

local function EquipSelected()
	local n = NameWeapon()
	if n then equiptool(n) end
end

local activeTween
local function CancelTween()
	if activeTween then pcall(function() activeTween:Cancel() end) activeTween = nil end
end

local function toTarget(cf, near)
	if typeof(cf) ~= "CFrame" then return end
	local hrp, hum = HRP(), Hum()
	if not hrp or not hum then return end
	if hum.Sit then
		pcall(function()
			VIM:SendKeyEvent(true, "Space", false, game)
			task.wait()
			VIM:SendKeyEvent(false, "Space", false, game)
		end)
		hum.Jump = true
		return
	end
	if not hrp:FindFirstChild("FloatForce") then
		local bv = Instance.new("BodyVelocity")
		bv.Name = "FloatForce"
		bv.MaxForce = Vector3.new(0, math.huge, 0)
		bv.Velocity = Vector3.zero
		bv.Parent = hrp
	end
	local d = (cf.Position - hrp.Position).Magnitude
	if d <= (near or 8) or d < 150 then
		CancelTween()
		hrp.CFrame = cf
		return
	end
	CancelTween()
	local speed = tonumber(Settings["Tween Speed"]) or 300
	local t = math.clamp(d / speed, 0.05, 15)
	activeTween = TS:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear), { CFrame = cf })
	activeTween:Play()
	pcall(function() activeTween.Completed:Wait() end)
end

local function AttackFunction()
	pcall(function()
		local reg = GetNet("RE/RegisterAttack")
		if reg then reg:FireServer(0.5) end
	end)
	pcall(function()
		local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
		if tool and tool:FindFirstChild("LeftClickRemote") then
			tool.LeftClickRemote:FireServer(Vector3.zero)
		end
	end)
	pcall(function()
		VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
		task.wait(0.03)
		VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
	end)
end

local function IsMobAlive(m)
	if not m or not m.Parent then return false end
	local h, p = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
	return h and h.Health > 0 and p
end

local function FindEnemy(names)
	local root = HRP()
	if not root then return end
	local folder = workspace:FindFirstChild("Enemies")
	if not folder then return end
	local best, bd = nil, math.huge
	for _, e in ipairs(folder:GetChildren()) do
		if IsMobAlive(e) then
			local ok = true
			if names and #names > 0 then
				ok = false
				local n = string.lower(e.Name)
				for _, k in ipairs(names) do
					if n:find(string.lower(k), 1, true) then ok = true break end
				end
			end
			if ok then
				local d = (root.Position - e.HumanoidRootPart.Position).Magnitude
				if d < bd then bd, best = d, e end
			end
		end
	end
	return best
end

local function BringMob(target)
	if not Settings["Bring Mob"] or not target or not IsMobAlive(target) then return end
	local folder = workspace:FindFirstChild("Enemies")
	if not folder then return end
	local hrp = HRP()
	if not hrp then return end
	pcall(function()
		sethiddenproperty(LP, "SimulationRadius", math.huge)
		sethiddenproperty(LP, "MaxSimulationRadius", math.huge)
	end)
	local center = target.HumanoidRootPart.CFrame
	local radius = tonumber(Settings["Bring Mob Radius"]) or 250
	local maxC = tonumber(Settings["Bring Mob Count"]) or 3
	local list = { target }
	for _, e in ipairs(folder:GetChildren()) do
		if e ~= target and e.Name == target.Name and IsMobAlive(e) then
			if (e.HumanoidRootPart.Position - center.Position).Magnitude <= radius and #list < maxC then
				table.insert(list, e)
			end
		end
	end
	if (hrp.Position - target.HumanoidRootPart.Position).Magnitude <= 55 and #list >= 2 then
		for _, e in ipairs(list) do
			pcall(function()
				e.HumanoidRootPart.CFrame = center * CFrame.new(0, math.random(0, 2), math.random(0, 2))
				e.HumanoidRootPart.CanCollide = false
			end)
		end
	end
end

local function Engage(enemy)
	if not enemy or not IsMobAlive(enemy) then return end
	local dist = tonumber(Settings["Farm Distance"]) or 20
	toTarget(enemy.HumanoidRootPart.CFrame * CFrame.new(0, dist, 6), 10)
	EquipSelected()
	BringMob(enemy)
	AttackFunction()
end

local function Loop(name, fn, w)
	task.spawn(function()
		while Flags[name] do
			if IsAlive() then pcall(fn) end
			task.wait(w or 0.15)
		end
	end)
end

-- Quest table (level)
local QUEST_TABLE = {
	{10,14,"Monkey","JungleQuest",1},{15,29,"Gorilla","JungleQuest",2},
	{30,39,"Pirate","BuggyQuest1",1},{40,59,"Brute","BuggyQuest1",2},
	{60,74,"Desert Bandit","DesertQuest",1},{75,89,"Desert Officer","DesertQuest",2},
	{90,99,"Snow Bandit","SnowQuest",1},{100,119,"Snowman","SnowQuest",2},
	{120,149,"Chief Petty Officer","MarineQuest2",1},
	{150,174,"Sky Bandit","SkyQuest",1},{175,189,"Dark Master","SkyQuest",2},
	{190,209,"Prisoner","PrisonerQuest",1},{210,224,"Dangerous Prisoner","PrisonerQuest",2},
	{250,274,"Toga Warrior","ColosseumQuest",1},{275,299,"Gladiator","ColosseumQuest",2},
	{300,324,"Military Soldier","MagmaQuest",1},{325,374,"Military Spy","MagmaQuest",2},
	{375,399,"Fishman Warrior","FishmanQuest",1},{400,449,"Fishman Commando","FishmanQuest",2},
	{450,474,"God's Guard","SkyExp1Quest",1},{475,524,"Shanda","SkyExp1Quest",2},
	{525,549,"Royal Squad","SkyExp2Quest",1},{550,624,"Royal Soldier","SkyExp2Quest",2},
	{625,649,"Galley Pirate","FountainQuest",1},{650,699,"Galley Captain","FountainQuest",2},
	{700,724,"Raider","Area1Quest",1},{725,774,"Mercenary","Area1Quest",2},
	{775,799,"Swan Pirate","Area2Quest",1},{800,874,"Factory Staff","Area2Quest",2},
	{875,899,"Marine Lieutenant","MarineQuest3",1},{900,949,"Marine Captain","MarineQuest3",2},
	{950,974,"Zombie","ZombieQuest",1},{975,999,"Vampire","ZombieQuest",2},
	{1000,1049,"Snow Trooper","SnowMountainQuest",1},{1050,1099,"Winter Warrior","SnowMountainQuest",2},
	{1450,1499,"Water Fighter","ForgottenQuest",2},
	{1500,1524,"Pirate Millionaire","PiratePortQuest",1},{1525,1574,"Pistol Billionaire","PiratePortQuest",2},
	{1975,1999,"Reborn Skeleton","HauntedQuest1",1},{2000,2024,"Living Zombie","HauntedQuest1",2},
	{2025,2049,"Demonic Soul","HauntedQuest2",1},{2050,2074,"Posessed Mummy","HauntedQuest2",2},
	{2200,2224,"Cookie Crafter","CakeQuest1",1},{2225,2249,"Cake Guard","CakeQuest1",2},
	{2250,2274,"Baking Staff","CakeQuest2",1},{2275,2299,"Head Baker","CakeQuest2",2},
	{2725,9999,"Grand Devotee","SubmergedQuest3",2},
}

local function GetLevel()
	local d = LP:FindFirstChild("Data")
	local l = d and d:FindFirstChild("Level")
	return l and l.Value or 1
end

local function QuestForLevel()
	local lv = GetLevel()
	for _, row in ipairs(QUEST_TABLE) do
		if lv >= row[1] and lv <= row[2] then
			return { mob = row[3], quest = row[4], part = row[5] }
		end
	end
end

local function HasQuest()
	local ok = false
	pcall(function()
		local q = LP.PlayerGui.Main:FindFirstChild("Quest")
		if q then
			local t = q:FindFirstChild("Title", true)
			if t and t:IsA("TextLabel") and #t.Text > 2 then ok = true end
		end
	end)
	return ok
end

local function FarmLevelLoop()
	local entry = QuestForLevel()
	if entry and entry.quest and not HasQuest() then
		Fire("StartQuest", entry.quest, entry.part or 1)
		task.wait(0.35)
	end
	local target = (entry and entry.mob and FindEnemy({ entry.mob })) or FindEnemy()
	if target then Engage(target) end
end

-- Dojo
local function GoDojo()
	toTarget(CFrame.new(5868.45, 1207.78, 870.82) * CFrame.new(0, 4, -2), 6)
end

local function DojoRemote(cmd)
	pcall(function()
		local rf = GetNet("RF/InteractDragonQuest")
		if rf then rf:InvokeServer({ NPC = "Dojo Trainer", Command = cmd }) end
	end)
end

local function AutoDojoLoop()
	GoDojo()
	DojoRemote("RequestQuest")
	task.wait(0.3)
	local e = FindEnemy({"Dragon","Hydra","Warrior","Terrorshark","Shark"}) or FindEnemy()
	if e then Engage(e) else
		DojoRemote("ClaimQuest")
	end
end

-- ESP helpers
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "WindHubESP"
pcall(function() ESPFolder.Parent = CoreGui end)
if not ESPFolder.Parent then ESPFolder.Parent = LP:WaitForChild("PlayerGui") end

local function ClearESP(tag)
	for _, c in ipairs(ESPFolder:GetChildren()) do
		if not tag or c.Name == tag then c:Destroy() end
	end
end

local function Billboard(adornee, text, color, tag)
	local bb = Instance.new("BillboardGui")
	bb.Name = tag or "ESP"
	bb.Size = UDim2.fromOffset(160, 34)
	bb.AlwaysOnTop = true
	bb.Adornee = adornee
	bb.Parent = ESPFolder
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.fromScale(1, 1)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = color or Color3.new(1, 1, 1)
	lbl.TextStrokeTransparency = 0.4
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.Parent = bb
end

-- ====================== WIND UI ======================
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local Window = WindUI:CreateWindow({
	Title = "WindUI Hub | Blox Fruits",
	Folder = "WindUIHubBF",
	Icon = "swords",
	NewElements = true,
	HideSearchBar = false,
	Size = UDim2.fromOffset(560, 400),
	OpenButton = {
		Title = "Open Hub",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 2,
		Enabled = true,
		Draggable = true,
		OnlyMobile = false,
		Scale = 0.55,
	},
	Topbar = { Height = 42, ButtonsType = "Mac" },
})

local function Notify(title, content)
	pcall(function()
		WindUI:Notify({ Title = title, Content = content, Duration = 4 })
	end)
end

-- Tabs
local TabFarm = Window:Tab({ Title = "Farm", Icon = "swords" })
local TabSub = Window:Tab({ Title = "Sub Farm", Icon = "target" })
local TabSea = Window:Tab({ Title = "Sea Event", Icon = "waves" })
local TabRaid = Window:Tab({ Title = "Raid and Fruits", Icon = "flame" })
local TabShop = Window:Tab({ Title = "Shop", Icon = "shopping-cart" })
local TabESP = Window:Tab({ Title = "ESP", Icon = "eye" })
local TabTP = Window:Tab({ Title = "Teleport", Icon = "map" })
local TabMisc = Window:Tab({ Title = "Misc", Icon = "settings" })
local TabCfg = Window:Tab({ Title = "Config", Icon = "sliders-horizontal" })

-- FARM
TabFarm:Section({ Title = "Weapon / Settings" })
TabFarm:Dropdown({
	Title = "Select Weapon",
	Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
	Value = "Melee",
	Callback = function(v) Settings["Select Weapon"] = type(v) == "table" and v[1] or v end,
})
TabFarm:Toggle({
	Title = "Bring Mob",
	Value = true,
	Callback = function(v) Settings["Bring Mob"] = v end,
})
TabFarm:Toggle({
	Title = "Fast Attack",
	Value = true,
	Callback = function(v)
		Flags.FastAttack = v
		if v then Loop("FastAttack", AttackFunction, 0.05) end
	end,
})

TabFarm:Section({ Title = "Main Farm" })
TabFarm:Toggle({
	Title = "Auto Farm Level",
	Value = false,
	Callback = function(v)
		Flags.AutoFarmLevel = v
		if v then Loop("AutoFarmLevel", FarmLevelLoop, 0.12) else CancelTween() end
	end,
})
TabFarm:Toggle({
	Title = "Auto Farm Nearest",
	Value = false,
	Callback = function(v)
		Flags.AutoFarmNearest = v
		if v then Loop("AutoFarmNearest", function() local e = FindEnemy() if e then Engage(e) end end, 0.12)
		else CancelTween() end
	end,
})
TabFarm:Toggle({
	Title = "Auto Quest",
	Value = false,
	Callback = function(v)
		Flags.AutoQuest = v
		if v then Loop("AutoQuest", FarmLevelLoop, 0.25) end
	end,
})

TabFarm:Section({ Title = "Bones / Factory / Collect" })
TabFarm:Toggle({
	Title = "Auto Farm Bone",
	Value = false,
	Callback = function(v)
		Flags.AutoFarmBone = v
		if v then
			Loop("AutoFarmBone", function()
				local e = FindEnemy({"Ancient","Reborn","Demonic","Living Zombie","Water Fighter","Military","Lab","Vampire"})
				if e then Engage(e) end
			end, 0.12)
		else CancelTween() end
	end,
})
TabFarm:Toggle({
	Title = "Auto Factory",
	Value = false,
	Callback = function(v)
		Flags.AutoFactory = v
		if v then
			Loop("AutoFactory", function()
				local e = FindEnemy({"Factory","Core","Factory Staff"})
				if e then Engage(e) else toTarget(CFrame.new(288, 73, -900)) end
			end, 0.15)
		else CancelTween() end
	end,
})
TabFarm:Toggle({
	Title = "Auto Chest",
	Value = false,
	Callback = function(v)
		Flags.AutoChest = v
		if v then
			Loop("AutoChest", function()
				local root = HRP()
				if not root then return end
				local best, bd = nil, math.huge
				for _, o in ipairs(workspace:GetDescendants()) do
					if o:IsA("BasePart") and string.find(string.lower(o.Name), "chest") then
						local d = (root.Position - o.Position).Magnitude
						if d < bd and d < 6000 then bd, best = d, o end
					end
				end
				if best then
					toTarget(best.CFrame * CFrame.new(0, 3, 0), 5)
					local h = HRP()
					if h then pcall(function() firetouchinterest(h, best, 0) firetouchinterest(h, best, 1) end) end
				end
			end, 0.3)
		else CancelTween() end
	end,
})
TabFarm:Toggle({
	Title = "Auto Berry",
	Value = false,
	Callback = function(v)
		Flags.AutoBerry = v
		if v then
			Loop("AutoBerry", function()
				local root = HRP()
				if not root then return end
				local best, bd = nil, math.huge
				for _, o in ipairs(workspace:GetDescendants()) do
					if o:IsA("BasePart") and string.find(string.lower(o.Name), "berry") then
						local d = (root.Position - o.Position).Magnitude
						if d < bd and d < 4000 then bd, best = d, o end
					end
				end
				if best then
					toTarget(best.CFrame, 5)
					local h = HRP()
					if h then pcall(function() firetouchinterest(h, best, 0) firetouchinterest(h, best, 1) end) end
				end
			end, 0.35)
		else CancelTween() end
	end,
})

TabFarm:Section({ Title = "Cake / Boss" })
TabFarm:Toggle({
	Title = "Auto Cake Prince",
	Value = false,
	Callback = function(v)
		Flags.AutoCake = v
		if v then Loop("AutoCake", function() local e = FindEnemy({"Cake Prince","Cookie","Cake"}) if e then Engage(e) end end, 0.12)
		else CancelTween() end
	end,
})
TabFarm:Toggle({
	Title = "Auto Dough King",
	Value = false,
	Callback = function(v)
		Flags.AutoDough = v
		if v then Loop("AutoDough", function() local e = FindEnemy({"Dough King","Dough"}) if e then Engage(e) end end, 0.12)
		else CancelTween() end
	end,
})
TabFarm:Dropdown({
	Title = "Select Boss",
	Values = { "None","Greybeard","Darkbeard","Soul Reaper","Tyrant of the Skies","Hellfire Gas","Werewolf","Jack o' Lantern","Great Pumpkin" },
	Value = "None",
	Callback = function(v) Settings["Select Boss"] = type(v) == "table" and v[1] or v end,
})
TabFarm:Toggle({
	Title = "Auto Farm Boss",
	Value = false,
	Callback = function(v)
		Flags.AutoBoss = v
		if v then
			Loop("AutoBoss", function()
				local sel = Settings["Select Boss"]
				local e = (sel and sel ~= "None") and FindEnemy({ sel })
					or FindEnemy({"Boss","King","Tyrant","Hellfire","Werewolf","Jack o","Soul Reaper","Cake Prince","Greybeard","Darkbeard"})
				if e then Engage(e) end
			end, 0.12)
		else CancelTween() end
	end,
})

-- SUB FARM
TabSub:Section({ Title = "Extra Farms" })
TabSub:Toggle({
	Title = "Auto Farm Mastery",
	Value = false,
	Callback = function(v)
		Flags.AutoMastery = v
		if v then Loop("AutoMastery", function() local e = FindEnemy() if e then Engage(e) end end, 0.12)
		else CancelTween() end
	end,
})
TabSub:Toggle({
	Title = "Auto Elite Hunter",
	Value = false,
	Callback = function(v)
		Flags.AutoElite = v
		if v then Loop("AutoElite", function() Fire("EliteHunter") local e = FindEnemy({"Elite"}) if e then Engage(e) end end, 0.3)
		else CancelTween() end
	end,
})
TabSub:Toggle({
	Title = "Auto Soul Reaper",
	Value = false,
	Callback = function(v)
		Flags.AutoSoul = v
		if v then Loop("AutoSoul", function() local e = FindEnemy({"Soul Reaper"}) if e then Engage(e) end end, 0.12)
		else CancelTween() end
	end,
})
TabSub:Section({ Title = "Dojo Trainer" })
TabSub:Toggle({
	Title = "Auto Quest Dojo Trainer",
	Value = false,
	Callback = function(v)
		Flags.AutoDojo = v
		if v then Loop("AutoDojo", AutoDojoLoop, 0.25) else CancelTween() end
	end,
})
TabSub:Button({ Title = "TP Dojo Trainer", Callback = function() GoDojo() end })
TabSub:Button({ Title = "Request Dojo Quest", Callback = function() GoDojo() DojoRemote("RequestQuest") end })
TabSub:Button({ Title = "Claim Dojo Quest", Callback = function() GoDojo() DojoRemote("ClaimQuest") end })

-- SEA EVENT
TabSea:Section({ Title = "Settings" })
TabSea:Dropdown({
	Title = "Select Zone",
	Values = { "Zone 1","Zone 2","Zone 3","Zone 4","Zone 5","Zone 6" },
	Value = "Zone 1",
	Callback = function(v) Settings["Select Zone"] = type(v) == "table" and v[1] or v end,
})
TabSea:Dropdown({
	Title = "Select Boat",
	Values = { "Beast Hunter","Guardian","Lantern","Seleigh","Brigade","GrandBrigade" },
	Value = "Beast Hunter",
	Callback = function(v) Settings["Select Boat"] = type(v) == "table" and v[1] or v end,
})
TabSea:Toggle({
	Title = "Use M1 Fruit For Sea Event",
	Value = false,
	Callback = function(v) Settings["Use Click M1 Fruit For Sea Event"] = v end,
})
TabSea:Toggle({
	Title = "Tween Until Have Sea Event",
	Value = false,
	Callback = function(v) Settings["Tween Until Have Sea Event"] = v end,
})

TabSea:Section({ Title = "Auto Sea" })
TabSea:Toggle({
	Title = "Auto Sea Event",
	Value = false,
	Callback = function(v)
		Flags.AutoSea = v
		if v then
			Loop("AutoSea", function()
				local e = FindEnemy({"Shark","Terrorshark","Piranha","Sea Beast","Fish Crew","Brigade","Ship"})
				if e then
					local y = Settings["Use Click M1 Fruit For Sea Event"] and -25 or 25
					toTarget(e.HumanoidRootPart.CFrame * CFrame.new(0, y, 8), 12)
					if Settings["Use Click M1 Fruit For Sea Event"] then Settings["Select Weapon"] = "Blox Fruit" end
					EquipSelected()
					AttackFunction()
				elseif Settings["Tween Until Have Sea Event"] then
					local zones = {
						["Zone 1"] = CFrame.new(-16000, 50, 500),
						["Zone 2"] = CFrame.new(-20000, 50, 1000),
						["Zone 3"] = CFrame.new(-25000, 50, 2000),
						["Zone 4"] = CFrame.new(-30000, 50, 3000),
						["Zone 5"] = CFrame.new(-35000, 50, 4000),
						["Zone 6"] = CFrame.new(-40000, 50, 4500),
					}
					local z = zones[Settings["Select Zone"] or "Zone 1"]
					if z then toTarget(z, 40) end
				end
			end, 0.15)
		else CancelTween() end
	end,
})

TabSea:Section({ Title = "Mirage / Kitsune / Leviathan" })
TabSea:Toggle({
	Title = "Auto Find Mirage",
	Value = false,
	Callback = function(v)
		Flags.AutoMirage = v
		if v then
			Loop("AutoMirage", function()
				local map = workspace:FindFirstChild("Map")
				local m = map and (map:FindFirstChild("MirageIsland") or map:FindFirstChild("Mirage"))
				if m then
					local p = m:IsA("BasePart") and m or m:FindFirstChildWhichIsA("BasePart", true)
					if p then toTarget(p.CFrame * CFrame.new(0, 40, 0), 20) end
				end
			end, 1)
		else CancelTween() end
	end,
})
TabSea:Toggle({
	Title = "Auto Kitsune",
	Value = false,
	Callback = function(v)
		Flags.AutoKitsune = v
		if v then Loop("AutoKitsune", function() local e = FindEnemy({"Kitsune","Azure"}) if e then Engage(e) end end, 0.15)
		else CancelTween() end
	end,
})
TabSea:Toggle({
	Title = "Auto Collect Azure Ember",
	Value = false,
	Callback = function(v)
		Flags.AutoAzure = v
		if v then
			Loop("AutoAzure", function()
				local t = workspace:FindFirstChild("EmberTemplate")
				if t and t:FindFirstChild("Part") then toTarget(t.Part.CFrame, 5) end
			end, 0.5)
		else CancelTween() end
	end,
})
TabSea:Toggle({
	Title = "Auto Attack Leviathan",
	Value = false,
	Callback = function(v)
		Flags.AutoLevi = v
		if v then Loop("AutoLevi", function() local e = FindEnemy({"Leviathan","Segment"}) if e then Engage(e) end end, 0.15)
		else CancelTween() end
	end,
})
TabSea:Toggle({
	Title = "Auto Start Leviathan",
	Value = false,
	Callback = function(v)
		Flags.AutoStartLevi = v
		if v then
			Loop("AutoStartLevi", function()
				for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
					if folder then
						for _, n in ipairs(folder:GetChildren()) do
							if n.Name == "Frozen Watcher" and n:FindFirstChild("HumanoidRootPart") then
								toTarget(n.HumanoidRootPart.CFrame, 6)
								Fire("OpenLeviathanGate")
							end
						end
					end
				end
			end, 2)
		else CancelTween() end
	end,
})
TabSea:Toggle({
	Title = "Auto Prehistoric Event",
	Value = false,
	Callback = function(v)
		Flags.AutoPre = v
		if v then
			Loop("AutoPre", function()
				local map = workspace:FindFirstChild("Map")
				local pre = map and map:FindFirstChild("PrehistoricIsland")
				if pre then
					local p = pre:IsA("BasePart") and pre or pre:FindFirstChildWhichIsA("BasePart", true)
					if p then toTarget(p.CFrame * CFrame.new(0, 30, 0), 20) end
				end
				local e = FindEnemy({"Dinosaur","T-Rex","Mammoth","Lava","Volcano"})
				if e then Engage(e) end
			end, 0.2)
		else CancelTween() end
	end,
})

-- RAID AND FRUITS
TabRaid:Section({ Title = "Raid" })
TabRaid:Dropdown({
	Title = "Select Raid",
	Values = { "Flame","Ice","Quake","Light","Dark","Spider","Rumble","Magma","Buddha","Sand","Phoenix","Dough" },
	Value = "Flame",
	Callback = function(v) Settings["Select Raid"] = type(v) == "table" and v[1] or v end,
})
TabRaid:Toggle({
	Title = "Auto Buy Chips",
	Value = false,
	Callback = function(v)
		Flags.AutoChip = v
		if v then Loop("AutoChip", function() Fire("RaidsNpc", "Ticket", Settings["Select Raid"] or "Flame") task.wait(1) end, 1.2) end
	end,
})
TabRaid:Toggle({
	Title = "Auto Raid",
	Value = false,
	Callback = function(v)
		Flags.AutoRaid = v
		if v then
			Loop("AutoRaid", function()
				Fire("RaidsNpc", "Ticket", Settings["Select Raid"] or "Flame")
				-- farm islands in raid
				local e = FindEnemy()
				if e then Engage(e) end
				-- try advance
				pcall(function()
					for _, d in ipairs(workspace:GetDescendants()) do
						if d:IsA("ProximityPrompt") and (string.find(string.lower(d.ActionText or ""), "next") or string.find(string.lower(d.ObjectText or ""), "door")) then
							fireproximityprompt(d)
						end
					end
				end)
			end, 0.2)
		else CancelTween() end
	end,
})

TabRaid:Section({ Title = "Fruits" })
TabRaid:Toggle({
	Title = "Fruit Notifier",
	Value = false,
	Callback = function(v)
		Flags.FruitNotify = v
		if v then
			Loop("FruitNotify", function()
				for _, obj in ipairs(workspace:GetChildren()) do
					if obj:IsA("Tool") and obj:FindFirstChild("Handle") and string.find(string.lower(obj.Name), "fruit") then
						Notify("Fruit", obj.Name .. " spawnou!")
					end
				end
			end, 3)
		end
	end,
})
TabRaid:Toggle({
	Title = "Auto Pick Fruit",
	Value = false,
	Callback = function(v)
		Flags.AutoFruit = v
		if v then
			Loop("AutoFruit", function()
				for _, obj in ipairs(workspace:GetChildren()) do
					if obj:IsA("Tool") and obj:FindFirstChild("Handle") and string.find(string.lower(obj.Name), "fruit") then
						toTarget(obj.Handle.CFrame, 5)
						local h = HRP()
						if h then pcall(function() firetouchinterest(h, obj.Handle, 0) firetouchinterest(h, obj.Handle, 1) end) end
					end
				end
			end, 0.35)
		else CancelTween() end
	end,
})
TabRaid:Toggle({
	Title = "Auto Store Fruit",
	Value = false,
	Callback = function(v)
		Flags.AutoStore = v
		if v then Loop("AutoStore", function() Fire("StoreFruit") task.wait(1) end, 1.2) end
	end,
})
TabRaid:Toggle({
	Title = "Auto Random Fruit",
	Value = false,
	Callback = function(v)
		Flags.AutoRandom = v
		if v then Loop("AutoRandom", function() Fire("Cousin", "Buy") task.wait(2) end, 2.5) end
	end,
})

-- SHOP (completo)
TabShop:Section({ Title = "Fighting Styles" })
for _, item in ipairs({
	{"Superhuman", "BuySuperhuman"},
	{"Death Step", "BuyDeathStep"},
	{"Sharkman Karate", "BuySharkmanKarate"},
	{"Electric Claw", "BuyElectricClaw"},
	{"Dragon Talon", "BuyDragonTalon"},
	{"GodHuman", "BuyGodhuman"},
	{"Sanguine Art", "BuySanguineArt"},
}) do
	local title, remote = item[1], item[2]
	TabShop:Button({ Title = "Buy " .. title, Callback = function() Fire(remote) end })
end

TabShop:Section({ Title = "Haki / Abilities" })
TabShop:Button({ Title = "Buy Buso", Callback = function() Fire("BuyHaki", "Buso") end })
TabShop:Button({ Title = "Buy Geppo", Callback = function() Fire("BuyHaki", "Geppo") end })
TabShop:Button({ Title = "Buy Soru", Callback = function() Fire("BuyHaki", "Soru") end })
TabShop:Button({ Title = "Buy Ken", Callback = function() Fire("KenTalk", "Buy") end })

TabShop:Section({ Title = "Team / Race / Misc" })
TabShop:Button({ Title = "Join Pirates", Callback = function() Fire("SetTeam", "Pirates") end })
TabShop:Button({ Title = "Join Marines", Callback = function() Fire("SetTeam", "Marines") end })
TabShop:Button({ Title = "Reroll Race", Callback = function() Fire("BlackbeardReward", "Reroll", "2") end })
TabShop:Button({ Title = "Reset Stats", Callback = function() Fire("BlackbeardReward", "Refund", "2") end })
TabShop:Button({ Title = "Buy Cyborg Race", Callback = function() Fire("CyborgTrainer", "Buy") end })
TabShop:Button({ Title = "Buy Ghoul Race", Callback = function() Fire("Ectoplasm", "Change", 4) end })
TabShop:Toggle({
	Title = "Auto Buy Legendary Sword",
	Value = false,
	Callback = function(v)
		Flags.AutoLegend = v
		if v then Loop("AutoLegend", function() Fire("LegendarySwordDealer", "2") task.wait(2) end, 2.5) end
	end,
})

-- ESP completo
TabESP:Section({ Title = "ESP" })
TabESP:Toggle({
	Title = "ESP Players",
	Value = false,
	Callback = function(v)
		Flags.ESPPlayer = v
		if not v then ClearESP("Player") return end
		Loop("ESPPlayer", function()
			ClearESP("Player")
			if not Flags.ESPPlayer then return end
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
					Billboard(plr.Character.HumanoidRootPart, plr.DisplayName, Color3.fromRGB(100, 180, 255), "Player")
				end
			end
		end, 1.5)
	end,
})
TabESP:Toggle({
	Title = "ESP Devil Fruit",
	Value = false,
	Callback = function(v)
		Flags.ESPFruit = v
		if not v then ClearESP("Fruit") return end
		Loop("ESPFruit", function()
			ClearESP("Fruit")
			if not Flags.ESPFruit then return end
			for _, obj in ipairs(workspace:GetChildren()) do
				if obj:IsA("Tool") and obj:FindFirstChild("Handle") and string.find(string.lower(obj.Name), "fruit") then
					Billboard(obj.Handle, obj.Name, Color3.fromRGB(255, 100, 220), "Fruit")
				end
			end
		end, 2)
	end,
})
TabESP:Toggle({
	Title = "ESP Chest",
	Value = false,
	Callback = function(v)
		Flags.ESPChest = v
		if not v then ClearESP("Chest") return end
		Loop("ESPChest", function()
			ClearESP("Chest")
			if not Flags.ESPChest then return end
			for _, o in ipairs(workspace:GetDescendants()) do
				if o:IsA("BasePart") and string.find(string.lower(o.Name), "chest") then
					Billboard(o, "Chest", Color3.fromRGB(255, 200, 60), "Chest")
				end
			end
		end, 3)
	end,
})
TabESP:Toggle({
	Title = "ESP Island (Mirage/Kitsune)",
	Value = false,
	Callback = function(v)
		Flags.ESPIsland = v
		if not v then ClearESP("Island") return end
		Loop("ESPIsland", function()
			ClearESP("Island")
			if not Flags.ESPIsland then return end
			local map = workspace:FindFirstChild("Map")
			if not map then return end
			for _, name in ipairs({ "MirageIsland", "Mirage", "KitsuneIsland", "PrehistoricIsland" }) do
				local inst = map:FindFirstChild(name)
				if inst then
					local p = inst:IsA("BasePart") and inst or inst:FindFirstChildWhichIsA("BasePart", true)
					if p then Billboard(p, name, Color3.fromRGB(120, 255, 160), "Island") end
				end
			end
		end, 2)
	end,
})

-- TELEPORT
TabTP:Section({ Title = "Seas" })
TabTP:Button({ Title = "First Sea", Callback = function() Fire("TravelMain") end })
TabTP:Button({ Title = "Second Sea", Callback = function() Fire("TravelDressrosa") end })
TabTP:Button({ Title = "Third Sea", Callback = function() Fire("TravelZou") end })
TabTP:Section({ Title = "Server" })
TabTP:Button({
	Title = "Hop Server",
	Callback = function()
		pcall(function()
			local pid = game.PlaceId
			local data = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. pid .. "/servers/Public?sortOrder=Asc&limit=100"))
			for _, s in ipairs(data.data or {}) do
				if s.playing < s.maxPlayers and s.id ~= game.JobId then
					TeleportService:TeleportToPlaceInstance(pid, s.id, LP)
					break
				end
			end
		end)
	end,
})
TabTP:Button({ Title = "Rejoin", Callback = function() TeleportService:Teleport(game.PlaceId, LP) end })

-- MISC completo
TabMisc:Section({ Title = "Player" })
TabMisc:Toggle({
	Title = "Auto Haki",
	Value = true,
	Callback = function(v)
		Flags.AutoHaki = v
		if v then
			Loop("AutoHaki", function()
				local ch = LP.Character
				if ch and not ch:FindFirstChild("HasBuso") then Fire("Buso") end
			end, 1.2)
		end
	end,
})
TabMisc:Toggle({
	Title = "Speed Hack",
	Value = false,
	Callback = function(v)
		Flags.Speed = v
		local h = Hum()
		if h then h.WalkSpeed = v and 50 or 16 end
		if v then Loop("Speed", function() local h2 = Hum() if h2 then h2.WalkSpeed = 50 end end, 0.5) end
	end,
})
TabMisc:Toggle({
	Title = "Infinite Zoom",
	Value = false,
	Callback = function(v)
		pcall(function()
			LP.CameraMaxZoomDistance = v and 10000 or 128
		end)
	end,
})
TabMisc:Toggle({
	Title = "Remove Fog",
	Value = false,
	Callback = function(v)
		pcall(function()
			local light = game:GetService("Lighting")
			if v then
				light.FogEnd = 100000
				for _, c in ipairs(light:GetChildren()) do
					if c:IsA("Atmosphere") then c.Density = 0 end
				end
			end
		end)
	end,
})
TabMisc:Button({
	Title = "FPS Boost",
	Callback = function()
		pcall(function()
			local light = game:GetService("Lighting")
			for _, c in ipairs(light:GetChildren()) do
				if c:IsA("BlurEffect") or c:IsA("SunRaysEffect") or c:IsA("DepthOfFieldEffect") then
					c.Enabled = false
				end
			end
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		Notify("Misc", "FPS Boost aplicado")
	end,
})
TabMisc:Button({
	Title = "Redeem All Codes",
	Callback = function()
		pcall(function()
			local codes = loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/main/Codes_BloxFruit"))()
			for _, code in pairs(codes or {}) do
				Fire("Redeem", code)
				task.wait(0.45)
			end
		end)
		Notify("Codes", "Redeem enviado")
	end,
})
TabMisc:Button({
	Title = "Stop All Farms",
	Callback = function()
		for k in pairs(Flags) do Flags[k] = false end
		CancelTween()
		ClearESP()
		Notify("Hub", "Todos os farms parados")
	end,
})

TabMisc:Section({ Title = "Stats" })
for _, stat in ipairs({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
	TabMisc:Toggle({
		Title = "Auto " .. stat,
		Value = false,
		Callback = function(v)
			Flags["Auto" .. stat] = v
			if v then
				Loop("Auto" .. stat, function()
					Fire("AddPoint", stat, 1)
					task.wait(0.35)
				end, 0.4)
			end
		end,
	})
end

-- CONFIG
TabCfg:Section({ Title = "Farm Config" })
TabCfg:Dropdown({
	Title = "Farm Distance",
	Values = { "10","15","20","25","30","40","50" },
	Value = "20",
	Callback = function(v) Settings["Farm Distance"] = tonumber(type(v) == "table" and v[1] or v) or 20 end,
})
TabCfg:Dropdown({
	Title = "Tween Speed",
	Values = { "150","200","250","300","400","500" },
	Value = "300",
	Callback = function(v) Settings["Tween Speed"] = tonumber(type(v) == "table" and v[1] or v) or 300 end,
})
TabCfg:Dropdown({
	Title = "Bring Mob Radius",
	Values = { "100","150","200","250","300","400" },
	Value = "250",
	Callback = function(v) Settings["Bring Mob Radius"] = tonumber(type(v) == "table" and v[1] or v) or 250 end,
})
TabCfg:Section({ Title = "Info" })
TabCfg:Paragraph({
	Title = "WindUI Hub",
	Desc = "Interface WindUI + logicas Banana Cat core.\nBotao Open Hub / tecla do WindUI para abrir-fechar.",
})

Notify("WindUI Hub", "Carregado com sucesso!")
print("[WindUI Hub] Complete loaded")
