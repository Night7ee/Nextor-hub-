--[[
  Blox Fruits · Night Hub COMPLETE
  Carrega o paste inteiro: https://doitenroi.win/paste/DXKB0w
  Ícone toggle: rbxassetid://107419122770609
]]

repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer

local TOGGLE_ICON = "rbxassetid://107419122770609"
local PASTE_URL = "https://doitenroi.win/paste/DXKB0w/raw"
local PASTE_URL_ALT = "https://doitenroi.win/paste/DXKB0w"

local function notify(title, text, dur)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = title or "Night Hub",
			Text = text or "",
			Duration = dur or 5,
		})
	end)
end

local function applyIcon()
	local CoreGui = game:GetService("CoreGui")
	local LP = game.Players.LocalPlayer
	for _ = 1, 30 do
		task.wait(0.4)
		local found = false
		local roots = { CoreGui }
		pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
		pcall(function() if gethui then table.insert(roots, gethui()) end end)
		pcall(function() table.insert(roots, LP:FindFirstChild("PlayerGui")) end)
		for _, root in ipairs(roots) do
			if root then
				for _, d in ipairs(root:GetDescendants()) do
					if d:IsA("ImageLabel") or d:IsA("ImageButton") then
						local img = tostring(d.Image or "")
						-- ícone padrão NightZ / logo
						if img:find("93076575693709") or img:find("nighthub") or (d.Name:lower():find("logo") and img ~= "") then
							d.Image = TOGGLE_ICON
							found = true
						end
					end
				end
			end
		end
		if found then break end
	end
end

notify("Night Hub", "Carregando paste completo...", 4)

local src
local ok, err = pcall(function()
	src = game:HttpGet(PASTE_URL)
end)
if not ok or not src or #src < 1000 then
	ok, err = pcall(function()
		src = game:HttpGet(PASTE_URL_ALT)
	end)
end
if not ok or not src or #src < 1000 then
	notify("Erro", "Não baixou o paste: " .. tostring(err), 12)
	error("[Night Hub] HttpGet failed: " .. tostring(err))
end

local fn, loadErr = loadstring(src)
if not fn then
	notify("Erro", "loadstring falhou: " .. tostring(loadErr), 12)
	error("[Night Hub] loadstring: " .. tostring(loadErr))
end

local runOk, runErr = pcall(fn)
if not runOk then
	notify("Erro", "Script crash: " .. tostring(runErr), 12)
	warn("[Night Hub] runtime:", runErr)
else
	notify("Night Hub", "Paste completo carregado!", 5)
	task.spawn(applyIcon)
end
