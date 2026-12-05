if shared.MenuTongCleanup then pcall(shared.MenuTongCleanup) end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local Teams = game:GetService("Teams")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

for _, n in ipairs({"MenuTong", "MenuTongOverlay"}) do
	local old = playerGui:FindFirstChild(n)
	if old then old:Destroy() end
end

local function sysFn(name)
	local ok, v = pcall(function() return getfenv()[name] end)
	if ok and type(v) == "function" then return v end
	return nil
end
local fpp = sysFn("fireproximityprompt")
local fclick = sysFn("fireclickdetector")
local ftouch = sysFn("firetouchinterest")

local ICON_ASSET = "rbxassetid://115357609157125"
local ICON_LEN, ICON_SUM = 3279, 1157114171
local ICON_B64 = table.concat({
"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",
})

local function loadIcon(force)
	if ICON_ASSET ~= "" and not force then return ICON_ASSET end
	local wf = sysFn("writefile")
	local gca = sysFn("getcustomasset") or sysFn("getsynasset")
	if not (wf and gca) then return nil end
	local ok, res = pcall(function()
		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local lookup = {}
		for i = 1, #chars do lookup[chars:byte(i)] = i - 1 end
		local out = {}
		for i = 1, #ICON_B64, 4 do
			local a, b, c, d = ICON_B64:byte(i, i + 3)
			local v = lookup[a] * 262144 + lookup[b] * 4096 + lookup[c] * 64 + lookup[d]
			out[#out + 1] = string.char(v // 65536, (v // 256) % 256, v % 256)
		end
		local data = table.concat(out)
		if #data ~= ICON_LEN then error("size") end
		local s1, s2 = 1, 0
		for i = 1, #data do
			s1 = (s1 + data:byte(i)) % 65521
			s2 = (s2 + s1) % 65521
		end
		if s2 * 65536 + s1 ~= ICON_SUM then error("checksum") end
		wf("menuhub_icon.png", data)
		return gca("menuhub_icon.png")
	end)
	if ok and res and res ~= "" then return res end
	return nil
end

local state = {
	ESP = false, Box = false, Tracer = false, TeamCheck = false, Cross = false,
	Speed = false, Jump = false, InfJump = false,
	Fly = false, Noclip = false, Gravity = false, AntiVoid = false,
	Sang = false, Time = false, FOV = false, Zoom = false, FPS = false,
	ClickTP = false, AntiAFK = true,
	AutoClick = false, SmartClick = true, IgnorePlayers = true,
	AutoEquip = false, FloatAC = true,
	AutoCollect = false, CollectReturn = true, CollectPrompts = true,
	CollectTools = true, CollectTouch = false, CollectClicks = false,
	Dodge = false, DodgeEnemies = true, DodgeProjectiles = true,
	DodgeIgnorePlayers = true, DodgeFlash = true, AutoJumpObs = false,
	AutoFight = false, FightBasic = true, FightSkill = true, SmartRange = true,
	FaceTarget = true, Chase = false, AimCam = false, FightEquip = true,
	SkillGui = true, SkillBound = true, SkillTools = false,
}
local values = {
	Speed = 50, Jump = 120, FlySpeed = 60, FOV = 90,
	Range = 1500, Gravity = 60, Time = 14, CrossSize = 16,
	CPS = 10, ClickRange = 20,
	CollectRange = 80, CollectEvery = 5, CollectDelay = 0.25,
	DodgeRange = 28, DodgeCooldown = 0.8, DodgePower = 70, DodgeStyle = 1,
	FightRange = 40, AttackRange = 12, FightCPS = 8,
	SkillGap = 0.6, SkillRepeat = 3, SkillRange = 30, RotateEvery = 3,
}
local defaults = {}
local holds = {Up = false, Down = false}
local conns = {}
local alive = true

local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(conns, c)
	return c
end

local themes = {
	{bg = Color3.fromRGB(17, 20, 24), accent = Color3.fromRGB(46, 204, 113)},
	{bg = Color3.fromRGB(20, 17, 30), accent = Color3.fromRGB(155, 100, 255)},
	{bg = Color3.fromRGB(15, 20, 30), accent = Color3.fromRGB(56, 152, 255)},
	{bg = Color3.fromRGB(28, 16, 19), accent = Color3.fromRGB(255, 82, 96)},
	{bg = Color3.fromRGB(28, 22, 14), accent = Color3.fromRGB(255, 165, 50)},
}
local theme = themes[1]
local repaints = {}
local setters = {}
local capInfo, capUi, autoOff = {}, {}, {}
local charInfo = {checked = false, hum = false, root = false}

local COL = {
	row = Color3.fromRGB(30, 31, 41),
	rowHover = Color3.fromRGB(40, 42, 55),
	text = Color3.fromRGB(236, 237, 245),
	sub = Color3.fromRGB(150, 152, 172),
	off = Color3.fromRGB(70, 72, 90),
}

local function tween(inst, props, t)
	TweenService:Create(inst, TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function cam() return workspace.CurrentCamera end
local function getChar() return player.Character end
local function getHum()
	local c = player.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function getRoot()
	local c = player.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end

local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Exclude
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.RespectCanCollide = true

local function refreshFilters()
	local char = getChar()
	local list = char and {char} or {}
	overlapParams.FilterDescendantsInstances = list
	rayParams.FilterDescendantsInstances = list
end

local charParts = {}
local charConns = {}

local function rebuildCharParts(char)
	for _, c in ipairs(charConns) do pcall(function() c:Disconnect() end) end
	table.clear(charConns)
	table.clear(charParts)
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then table.insert(charParts, d) end
	end
	table.insert(charConns, char.DescendantAdded:Connect(function(d)
		if d:IsA("BasePart") then table.insert(charParts, d) end
	end))
end

local function captureDefaults()
	local hum = getHum()
	if not hum then return end
	defaults.Walk = hum.WalkSpeed
	defaults.UseJP = hum.UseJumpPower
	defaults.JP = hum.JumpPower
	defaults.JH = hum.JumpHeight
	defaults.AutoRotate = hum.AutoRotate
end

local function findHumModel(part)
	local m = part.Parent
	for _ = 1, 4 do
		if not m or m == workspace then return nil end
		local h = m:FindFirstChildOfClass("Humanoid")
		if h then return m, h end
		m = m.Parent
	end
	return nil
end

local badNames = {"kill", "lava", "damage", "lethal", "death", "spawn", "teleport", "portal", "trap", "void", "hurt", "acid"}

local function badName(inst)
	if not inst then return false end
	local n = inst.Name:lower()
	for _, w in ipairs(badNames) do
		if n:find(w, 1, true) then return true end
	end
	return false
end

local function getTarget(p, myRoot)
	if p == player then return end
	local char = p.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	local head = char:FindFirstChild("Head")
	if not (hum and root and head) or hum.Health <= 0 then return end
	local dist = myRoot and (root.Position - myRoot.Position).Magnitude or 0
	if dist > values.Range then return end
	if state.TeamCheck and p.Team ~= nil and p.Team == player.Team then return end
	return char, root, head, hum, dist
end

local function playerColor(p)
	if p.Team ~= nil then return p.TeamColor.Color end
	return Color3.fromRGB(255, 60, 60)
end

local lastCF
local waypoints = {}

local function rememberPos()
	local root = getRoot()
	if root then lastCF = root.CFrame end
end

local function teleportTo(p)
	local char, root = getChar(), getRoot()
	local tRoot = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
	if not char or not root or not tRoot then return false end
	rememberPos()
	char:PivotTo(tRoot.CFrame * CFrame.new(0, 0, 4))
	root.AssemblyLinearVelocity = Vector3.zero
	return true
end

local function nearestPlayer()
	local myRoot = getRoot()
	if not myRoot then return nil end
	local best, bestDist
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			local root = p.Character:FindFirstChild("HumanoidRootPart")
			local hum = p.Character:FindFirstChildOfClass("Humanoid")
			if root and hum and hum.Health > 0 then
				local d = (root.Position - myRoot.Position).Magnitude
				if not bestDist or d < bestDist then
					best, bestDist = p, d
				end
			end
		end
	end
	return best
end

local function raycastTeleport(ray)
	local char = getChar()
	if not char then return end
	local r = workspace:Raycast(ray.Origin, ray.Direction * 3000, rayParams)
	if r then
		rememberPos()
		char:PivotTo(CFrame.new(r.Position + Vector3.new(0, 4, 0)))
	end
end

local function goTo(cf)
	local char, root = getChar(), getRoot()
	if not (char and root and cf) then return false end
	local cur = root.CFrame
	char:PivotTo(cf)
	root.AssemblyLinearVelocity = Vector3.zero
	lastCF = cur
	return true
end

local collecting = false
local cancelCollect = false
local collectTimer = 0
local collectCount = 0
local collectStatus = "idle"
local collectedAt = setmetatable({}, {__mode = "k"})
local collectWarned = false

local function promptPos(prompt)
	local par = prompt.Parent
	if par and par:IsA("Attachment") then return par.WorldPosition end
	if par and par:IsA("BasePart") then return par.Position end
	return nil
end

local function scanContainer(container, out, seen)
	for _, c in ipairs(container:GetChildren()) do
		if c:IsA("ProximityPrompt") then
			if state.CollectPrompts and c.Enabled and not seen[c] then
				seen[c] = true
				local pos = promptPos(c)
				if pos then table.insert(out, {kind = "prompt", inst = c, pos = pos}) end
			end
		elseif c:IsA("ClickDetector") then
			if state.CollectClicks and fclick and container:IsA("BasePart") and not seen[c] then
				seen[c] = true
				table.insert(out, {kind = "click", inst = c, pos = container.Position})
			end
		elseif c:IsA("Attachment") then
			scanContainer(c, out, seen)
		end
	end
end

local function gatherTargets()
	local root, char = getRoot(), getChar()
	if not root or not char then return {} end
	local parts = workspace:GetPartBoundsInRadius(root.Position, values.CollectRange, overlapParams)
	local out, seen = {}, {}
	local limit = math.min(#parts, 3000)
	for i = 1, limit do
		local part = parts[i]
		local model = part:FindFirstAncestorOfClass("Model")
		local owner = model and Players:GetPlayerFromCharacter(model)
		if not owner then
			scanContainer(part, out, seen)
			local par = part.Parent
			if par and par ~= workspace and par:IsA("Model") then
				scanContainer(par, out, seen)
			end
			if par and par:IsA("Tool") then
				if state.CollectTools and part.Name == "Handle" and not seen[par] then
					seen[par] = true
					table.insert(out, {kind = "touch", inst = par, part = part, pos = part.Position})
				end
			elseif state.CollectTouch and part:FindFirstChild("TouchInterest") and not seen[part] then
				if not part.CanCollide and part.Size.Magnitude < 8 and not badName(part) and not badName(par) then
					seen[part] = true
					table.insert(out, {kind = "touch", inst = part, part = part, pos = part.Position})
				end
			end
		end
	end

	local now = os.clock()
	local filtered = {}
	for _, t in ipairs(out) do
		local last = collectedAt[t.inst]
		if not last or now - last > 20 then
			t.dist = (t.pos - root.Position).Magnitude
			table.insert(filtered, t)
		end
	end
	table.sort(filtered, function(a, b) return a.dist < b.dist end)
	return filtered
end

local function collectOne(t, char, root)
	if t.kind == "prompt" then
		local prompt = t.inst
		if fpp then
			pcall(fpp, prompt)
		else
			char:PivotTo(CFrame.new(t.pos + Vector3.new(0, 3, 0)))
			root.AssemblyLinearVelocity = Vector3.zero
			task.wait(0.1)
			local los = prompt.RequiresLineOfSight
			pcall(function() prompt.RequiresLineOfSight = false end)
			pcall(function() prompt:InputHoldBegin() end)
			task.wait(math.max(prompt.HoldDuration, 0) + 0.05)
			pcall(function() prompt:InputHoldEnd() end)
			pcall(function() prompt.RequiresLineOfSight = los end)
		end
	elseif t.kind == "click" then
		pcall(fclick, t.inst)
	elseif t.kind == "touch" then
		local part = t.part or t.inst
		if ftouch then
			pcall(function()
				ftouch(root, part, 0)
				ftouch(root, part, 1)
			end)
		else
			char:PivotTo(CFrame.new(part.Position + Vector3.new(0, 2, 0)))
			root.AssemblyLinearVelocity = Vector3.zero
			task.wait(0.15)
		end
	end
	collectedAt[t.inst] = os.clock()
	collectCount += 1
end

local function runCollect()
	if collecting then return end
	local char, root, hum = getChar(), getRoot(), getHum()
	if not (char and root and hum) or hum.Health <= 0 then return end
	collecting = true
	cancelCollect = false
	local origin = root.CFrame
	local aborted = false

	local ok, err = pcall(function()
		local targets = gatherTargets()
		local total = #targets
		collectStatus = "found " .. total
		local n = 0
		for _, t in ipairs(targets) do
			if cancelCollect or not alive then break end
			if t.inst.Parent then
				local c, r, h = getChar(), getRoot(), getHum()
				if c ~= char or not (r and h) or h.Health <= 0 then
					aborted = true
					break
				end
				collectOne(t, c, r)
				n += 1
				collectStatus = n .. "/" .. total
				task.wait(values.CollectDelay)
			end
		end
	end)

	if not ok and not collectWarned then
		collectWarned = true
		warn("[MenuHub] Collect: " .. tostring(err))
	end

	local r, c = getRoot(), getChar()
	if state.CollectReturn and not aborted and c == char and r then
		c:PivotTo(origin)
		r.AssemblyLinearVelocity = Vector3.zero
	end
	collecting = false
	collectStatus = "idle"
end

local fly = {}
local smoothVel = Vector3.zero

local function stopFly()
	for _, k in ipairs({"att", "lv", "ao"}) do
		if fly[k] then fly[k]:Destroy() end
		fly[k] = nil
	end
	smoothVel = Vector3.zero
	local hum = getHum()
	if hum then hum.PlatformStand = false end
end

local function startFly()
	local root, hum = getRoot(), getHum()
	if not root or not hum then return end
	stopFly()
	local att = Instance.new("Attachment")
	att.Name = "FlyAtt"
	att.Parent = root
	local lv = Instance.new("LinearVelocity")
	lv.Attachment0 = att
	lv.MaxForce = 1e9
	lv.RelativeTo = Enum.ActuatorRelativeTo.World
	lv.VectorVelocity = Vector3.zero
	lv.Parent = root
	local ao = Instance.new("AlignOrientation")
	ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
	ao.Attachment0 = att
	ao.MaxTorque = 1e9
	ao.Responsiveness = 40
	ao.CFrame = root.CFrame.Rotation
	ao.Parent = root
	fly.att, fly.lv, fly.ao = att, lv, ao
	hum.PlatformStand = true
end

local ncOrig = setmetatable({}, {__mode = "k"})

local function restoreNoclip()
	for part in pairs(ncOrig) do
		if part.Parent then part.CanCollide = true end
	end
	table.clear(ncOrig)
end

local lightOrig
local function setSang(on)
	if on then
		if not lightOrig then
			lightOrig = {
				B = Lighting.Brightness, C = Lighting.ClockTime, F = Lighting.FogEnd,
				A = Lighting.Ambient, O = Lighting.OutdoorAmbient, S = Lighting.GlobalShadows,
			}
		end
	elseif lightOrig then
		Lighting.Brightness = lightOrig.B
		Lighting.ClockTime = lightOrig.C
		Lighting.FogEnd = lightOrig.F
		Lighting.Ambient = lightOrig.A
		Lighting.OutdoorAmbient = lightOrig.O
		Lighting.GlobalShadows = lightOrig.S
		lightOrig = nil
	end
end

local timeOrig
local function setTime(on)
	if on then
		timeOrig = timeOrig or Lighting.ClockTime
	elseif timeOrig then
		Lighting.ClockTime = timeOrig
		timeOrig = nil
	end
end

local fovOrig
local function setFOV(on)
	local c = cam()
	if on then
		if c then fovOrig = fovOrig or c.FieldOfView end
	else
		if c then c.FieldOfView = fovOrig or 70 end
		fovOrig = nil
	end
end

local gravOrig
local function setGravity(on)
	if on then
		gravOrig = gravOrig or workspace.Gravity
	else
		if gravOrig then workspace.Gravity = gravOrig end
		gravOrig = nil
	end
end

local zoomOrig
local function setZoom(on)
	if on then
		if not zoomOrig then
			zoomOrig = {max = player.CameraMaxZoomDistance, min = player.CameraMinZoomDistance}
		end
		player.CameraMaxZoomDistance = 2000
		player.CameraMinZoomDistance = 0.5
	elseif zoomOrig then
		player.CameraMaxZoomDistance = zoomOrig.max
		player.CameraMinZoomDistance = zoomOrig.min
		zoomOrig = nil
	end
end

local fpsOrig
local function setFPS(on)
	if on then
		if fpsOrig then return end
		fpsOrig = {fx = {}}
		pcall(function()
			fpsOrig.q = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		for _, e in ipairs(Lighting:GetChildren()) do
			if e:IsA("PostEffect") and e.Enabled then
				fpsOrig.fx[e] = true
				e.Enabled = false
			end
		end
	elseif fpsOrig then
		if fpsOrig.q then
			pcall(function() settings().Rendering.QualityLevel = fpsOrig.q end)
		end
		for e in pairs(fpsOrig.fx) do
			if e.Parent then e.Enabled = true end
		end
		fpsOrig = nil
	end
end

local spectating
local function stopSpectate()
	spectating = nil
	local hum, c = getHum(), cam()
	if hum and c then c.CameraSubject = hum end
end

local function spectate(p)
	if spectating == p then
		stopSpectate()
		return
	end
	local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
	local c = cam()
	if hum and c then
		spectating = p
		c.CameraSubject = hum
	end
end

local function spectateNext()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then
			table.insert(list, p)
		end
	end
	table.sort(list, function(a, b) return a.Name < b.Name end)
	if #list == 0 then stopSpectate() return false end
	local idx = table.find(list, spectating) or 0
	idx += 1
	if idx > #list then idx = 1 end
	spectating = nil
	spectate(list[idx])
	return true
end

local scanSkills
local releaseRotate
local skills = {}
local manualKeys = {}
local fightTarget
local toolCount = 0

local digitNames = {
	["0"] = "Zero", ["1"] = "One", ["2"] = "Two", ["3"] = "Three", ["4"] = "Four",
	["5"] = "Five", ["6"] = "Six", ["7"] = "Seven", ["8"] = "Eight", ["9"] = "Nine",
}

local function keyFromText(t)
	if type(t) ~= "string" then return nil end
	local s = t:upper():gsub("[%[%]%(%)%s]", "")
	if #s ~= 1 then return nil end
	if s:match("%u") then return Enum.KeyCode[s] end
	if s:match("%d") then return Enum.KeyCode[digitNames[s]] end
	return nil
end

local function parseKey(tok)
	local k = keyFromText(tok)
	if k then return k end
	local ok, v = pcall(function() return Enum.KeyCode[tok] end)
	if ok and typeof(v) == "EnumItem" then return v end
	return nil
end

local gui = Instance.new("ScreenGui")
gui.Name = "MenuTong"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local overlay = Instance.new("ScreenGui")
overlay.Name = "MenuTongOverlay"
overlay.ResetOnSpawn = false
overlay.IgnoreGuiInset = true
overlay.DisplayOrder = -1
overlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
overlay.Parent = playerGui

local cross = Instance.new("Frame")
cross.AnchorPoint = Vector2.new(0.5, 0.5)
cross.Position = UDim2.fromScale(0.5, 0.5)
cross.BackgroundTransparency = 1
cross.Visible = false
cross.Parent = overlay
local crossH = Instance.new("Frame", cross)
crossH.AnchorPoint = Vector2.new(0.5, 0.5)
crossH.Position = UDim2.fromScale(0.5, 0.5)
crossH.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
crossH.BorderSizePixel = 0
local crossV = Instance.new("Frame", cross)
crossV.AnchorPoint = Vector2.new(0.5, 0.5)
crossV.Position = UDim2.fromScale(0.5, 0.5)
crossV.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
crossV.BorderSizePixel = 0

local function applyCross()
	local s = values.CrossSize
	cross.Size = UDim2.fromOffset(s * 2, s * 2)
	crossH.Size = UDim2.new(1, 0, 0, 2)
	crossV.Size = UDim2.new(0, 2, 1, 0)
	cross.Visible = state.Cross
end

local flash = Instance.new("Frame")
flash.Size = UDim2.fromScale(1, 1)
flash.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
flash.BackgroundTransparency = 1
flash.BorderSizePixel = 0
flash.Active = false
flash.Parent = overlay

local function flashScreen()
	flash.BackgroundTransparency = 0.82
	tween(flash, {BackgroundTransparency = 1}, 0.3)
end

local iconAsset = loadIcon()

local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.fromOffset(54, 54)
openBtn.Position = UDim2.new(0, 10, 0.5, -27)
openBtn.Text = iconAsset and "" or "MENU"
openBtn.TextColor3 = Color3.new(1, 1, 1)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 12
openBtn.AutoButtonColor = false
openBtn.ClipsDescendants = true
openBtn.Parent = gui
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1, 0)
local openStroke = Instance.new("UIStroke", openBtn)
openStroke.Color = Color3.new(1, 1, 1)
openStroke.Transparency = 0.75
openStroke.Thickness = 1.2

if iconAsset then
	local img = Instance.new("ImageLabel")
	img.Size = UDim2.fromScale(1, 1)
	img.BackgroundTransparency = 1
	img.Image = iconAsset
	img.ScaleType = Enum.ScaleType.Crop
	img.Active = false
	img.Parent = openBtn
	Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
	task.spawn(function()
		pcall(function() game:GetService("ContentProvider"):PreloadAsync({img}) end)
		if alive and img.Parent and not img.IsLoaded then
			local alt = loadIcon(true)
			if alt then
				img.Image = alt
			else
				img.Visible = false
				openBtn.Text = "MENU"
			end
		end
	end)
end

local acBtn = Instance.new("TextButton")
acBtn.Size = UDim2.fromOffset(44, 44)
acBtn.Position = UDim2.new(0, 30, 0.5, 30)
acBtn.Text = "AC"
acBtn.TextColor3 = Color3.new(1, 1, 1)
acBtn.Font = Enum.Font.GothamBold
acBtn.TextSize = 13
acBtn.AutoButtonColor = false
acBtn.Visible = state.FloatAC
acBtn.Parent = gui
Instance.new("UICorner", acBtn).CornerRadius = UDim.new(1, 0)
local acStroke = Instance.new("UIStroke", acBtn)
acStroke.Color = Color3.new(1, 1, 1)
acStroke.Transparency = 0.75
acStroke.Thickness = 1.2

local function paintAC()
	acBtn.BackgroundColor3 = state.AutoClick and theme.accent or COL.off
end
table.insert(repaints, paintAC)

local window = Instance.new("CanvasGroup")
window.Size = UDim2.new(0, 290, 0.8, 0)
window.Position = UDim2.new(0, 104, 0.1, 0)
window.BorderSizePixel = 0
window.Visible = false
window.GroupTransparency = 1
window.Parent = gui
Instance.new("UICorner", window).CornerRadius = UDim.new(0, 14)
local winStroke = Instance.new("UIStroke", window)
winStroke.Thickness = 1.5
winStroke.Transparency = 0.45
local winScale = Instance.new("UIScale", window)
winScale.Scale = 0.94
local winLimit = Instance.new("UISizeConstraint", window)
winLimit.MaxSize = Vector2.new(290, 520)
winLimit.MinSize = Vector2.new(250, 260)

local menuOpen = false
local function toggleMenu()
	menuOpen = not menuOpen
	if menuOpen then
		window.Visible = true
		window.GroupTransparency = 1
		winScale.Scale = 0.94
		tween(window, {GroupTransparency = 0}, 0.18)
		tween(winScale, {Scale = 1}, 0.18)
	else
		tween(window, {GroupTransparency = 1}, 0.12)
		tween(winScale, {Scale = 0.94}, 0.12)
		task.delay(0.13, function()
			if not menuOpen and window.Parent then window.Visible = false end
		end)
	end
end
openBtn.Activated:Connect(toggleMenu)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundColor3 = Color3.new(1, 1, 1)
header.BorderSizePixel = 0
header.Parent = window
local headerGrad = Instance.new("UIGradient", header)
headerGrad.Rotation = 20

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -60, 0, 24)
titleLbl.Position = UDim2.fromOffset(14, 6)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "MENU HUB"
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextSize = 17
titleLbl.TextColor3 = Color3.new(1, 1, 1)
titleLbl.Parent = header

local infoLbl = Instance.new("TextLabel")
infoLbl.Size = UDim2.new(1, -60, 0, 24)
infoLbl.Position = UDim2.fromOffset(14, 30)
infoLbl.BackgroundTransparency = 1
infoLbl.Font = Enum.Font.Gotham
infoLbl.TextSize = 11
infoLbl.TextXAlignment = Enum.TextXAlignment.Left
infoLbl.TextYAlignment = Enum.TextYAlignment.Top
infoLbl.TextColor3 = Color3.fromRGB(235, 235, 245)
infoLbl.TextTransparency = 0.1
infoLbl.Text = "FPS --  |  Ping --\nX --  Y --  Z --"
infoLbl.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 8)
closeBtn.Text = "×"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.BackgroundColor3 = Color3.new(0, 0, 0)
closeBtn.BackgroundTransparency = 0.6
closeBtn.AutoButtonColor = false
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)
closeBtn.Activated:Connect(function() if menuOpen then toggleMenu() end end)

local tabBar = Instance.new("ScrollingFrame")
tabBar.Position = UDim2.fromOffset(8, 64)
tabBar.Size = UDim2.new(1, -16, 0, 30)
tabBar.BackgroundTransparency = 1
tabBar.BorderSizePixel = 0
tabBar.ScrollBarThickness = 0
tabBar.ScrollingDirection = Enum.ScrollingDirection.X
tabBar.CanvasSize = UDim2.new()
tabBar.AutomaticCanvasSize = Enum.AutomaticSize.X
tabBar.Parent = window
local tabLayout = Instance.new("UIListLayout", tabBar)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 6)
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(0, 100)
scroll.Size = UDim2.new(1, 0, 1, -104)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.CanvasSize = UDim2.new()
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = window

local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local pad = Instance.new("UIPadding", scroll)
pad.PaddingTop = UDim.new(0, 4)
pad.PaddingBottom = UDim.new(0, 12)

local order = 0
local function nextOrder() order += 1 return order end

local activeDrag
connect(UIS.InputChanged, function(input)
	if activeDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		activeDrag(input)
	end
end)

local function beginDrag(input, fn)
	activeDrag = fn
	input.Changed:Connect(function()
		if input.UserInputState == Enum.UserInputState.End and activeDrag == fn then
			activeDrag = nil
			scroll.ScrollingEnabled = true
		end
	end)
end

local function makeDraggable(handle, target)
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local startInput, startPos = input.Position, target.Position
			beginDrag(input, function(cur)
				local d = cur.Position - startInput
				target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end)
		end
	end)
end
makeDraggable(header, window)

local tabNames = {"VISUAL", "MOVE", "WORLD", "TELEPORT", "PLAYERS", "AUTO", "FIGHT", "DODGE", "MISC"}
local tabItems = {}
local tabButtons = {}
local currentTab = tabNames[1]
local buildTab = tabNames[1]

local function paintTabs()
	for name, b in pairs(tabButtons) do
		local active = name == currentTab
		tween(b, {
			BackgroundColor3 = active and theme.accent or COL.row,
			TextColor3 = active and Color3.new(1, 1, 1) or COL.sub,
		}, 0.15)
	end
end
table.insert(repaints, paintTabs)

local function showTab(name)
	currentTab = name
	for tab, list in pairs(tabItems) do
		for _, inst in ipairs(list) do
			inst.Visible = (tab == name)
		end
	end
	scroll.CanvasPosition = Vector2.zero
	paintTabs()
end

local function reg(inst)
	tabItems[buildTab] = tabItems[buildTab] or {}
	table.insert(tabItems[buildTab], inst)
	inst.Visible = (buildTab == currentTab)
end

for _, name in ipairs(tabNames) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(#name > 6 and 82 or 66, 26)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 11
	b.TextColor3 = COL.sub
	b.BackgroundColor3 = COL.row
	b.AutoButtonColor = false
	b.Text = name
	b.Parent = tabBar
	Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
	b.Activated:Connect(function() showTab(name) end)
	tabButtons[name] = b
end

local function newRow(height, className)
	local r = Instance.new(className or "Frame")
	r.Size = UDim2.new(1, -14, 0, height)
	r.BackgroundColor3 = COL.row
	r.BorderSizePixel = 0
	r.LayoutOrder = nextOrder()
	r.Parent = scroll
	if className == "TextButton" then
		r.AutoButtonColor = false
		r.Text = ""
	end
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 9)
	reg(r)
	return r
end

local function addHover(btn)
	btn.MouseEnter:Connect(function() tween(btn, {BackgroundColor3 = COL.rowHover}, 0.1) end)
	btn.MouseLeave:Connect(function() tween(btn, {BackgroundColor3 = COL.row}, 0.1) end)
end

local function makeSection(text)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, -14, 0, 26)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder()
	holder.Parent = scroll
	reg(holder)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 20)
	l.Position = UDim2.fromOffset(4, 4)
	l.BackgroundTransparency = 1
	l.Text = text
	l.Font = Enum.Font.GothamBold
	l.TextSize = 11
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = holder

	local line = Instance.new("Frame")
	line.Size = UDim2.new(1, 0, 0, 1)
	line.Position = UDim2.new(0, 0, 1, -1)
	line.BorderSizePixel = 0
	line.BackgroundTransparency = 0.6
	line.Parent = holder

	table.insert(repaints, function()
		l.TextColor3 = theme.accent
		line.BackgroundColor3 = theme.accent
	end)
end

local function makeButton(text, callback)
	local b = newRow(36, "TextButton")
	b.Font = Enum.Font.GothamMedium
	b.TextSize = 13
	b.TextColor3 = COL.text
	b.Text = text
	addHover(b)
	b.Activated:Connect(function() callback(b) end)
	return b
end

local function flashButton(btn, original, msg)
	btn.Text = msg
	task.delay(1.5, function()
		if btn.Parent then btn.Text = original end
	end)
end

local function isBlocked(key)
	local info = key and capInfo[key]
	return info ~= nil and info.kind == "block"
end

local function attachCap(key, row, lbl, label, blockOnly)
	local shade
	local last = ""
	if lbl then lbl.TextTruncate = Enum.TextTruncate.AtEnd end
	capUi[key] = capUi[key] or {}
	table.insert(capUi[key], function(info)
		if blockOnly and info and info.kind ~= "block" then info = nil end
		local sig = info and (info.kind .. info.reason) or ""
		if sig == last then return end
		last = sig
		local blocked = info ~= nil and info.kind == "block"
		if blocked and not shade then
			shade = Instance.new("Frame")
			shade.Name = "CapShade"
			shade.Size = UDim2.fromScale(1, 1)
			shade.BackgroundColor3 = Color3.fromRGB(12, 13, 18)
			shade.BackgroundTransparency = 0.35
			shade.BorderSizePixel = 0
			shade.Active = true
			shade.ZIndex = 6
			shade.Parent = row
			Instance.new("UICorner", shade).CornerRadius = UDim.new(0, 9)
		end
		if shade then shade.Visible = blocked end
		if lbl then
			if info then
				lbl.Text = label .. "  · " .. (blocked and "n/a: " or "") .. info.reason
				lbl.TextColor3 = COL.sub
			else
				lbl.Text = label
				lbl.TextColor3 = COL.text
			end
		end
	end)
end

local function capButton(key, text, callback)
	local b = makeButton(text, function(btn)
		if isBlocked(key) then return end
		callback(btn)
	end)
	attachCap(key, b, b, text)
	return b
end

local sliderOwner = {
	Speed = "Speed", Jump = "Jump", FlySpeed = "Fly",
	CPS = "AutoClick", ClickRange = "AutoClick",
	CollectRange = "AutoCollect", CollectEvery = "AutoCollect", CollectDelay = "AutoCollect",
	DodgeRange = "Dodge", DodgeCooldown = "Dodge", DodgePower = "Dodge",
	AttackRange = "AutoFight", FightRange = "AutoFight", FightCPS = "AutoFight",
	SkillRange = "FightSkill", SkillGap = "FightSkill", SkillRepeat = "FightSkill",
	RotateEvery = "SkillTools",
}

local function makeToggle(label, key, onChange)
	local row = newRow(38, "TextButton")
	addHover(row)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -70, 1, 0)
	lbl.Position = UDim2.fromOffset(12, 0)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 13
	lbl.TextColor3 = COL.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Text = label
	lbl.Parent = row

	local track = Instance.new("Frame")
	track.Size = UDim2.fromOffset(40, 20)
	track.Position = UDim2.new(1, -52, 0.5, -10)
	track.BorderSizePixel = 0
	track.Parent = row
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(16, 16)
	knob.BackgroundColor3 = Color3.new(1, 1, 1)
	knob.BorderSizePixel = 0
	knob.Parent = track
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local function paint(animate)
		local on = state[key]
		local trackColor = on and theme.accent or COL.off
		local knobPos = on and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2)
		if animate then
			tween(track, {BackgroundColor3 = trackColor}, 0.15)
			tween(knob, {Position = knobPos}, 0.15)
		else
			track.BackgroundColor3 = trackColor
			knob.Position = knobPos
		end
	end
	table.insert(repaints, function() paint(false) end)

	local function set(v)
		if v and isBlocked(key) then return end
		state[key] = v
		paint(true)
		if onChange then onChange(v) end
	end
	setters[key] = set
	attachCap(key, row, lbl, label)
	row.Activated:Connect(function() set(not state[key]) end)
	paint(false)
end

local function makeSlider(label, key, min, max, step, onChange)
	local row = newRow(52)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -80, 0, 18)
	lbl.Position = UDim2.fromOffset(12, 7)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 13
	lbl.TextColor3 = COL.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Text = label
	lbl.Parent = row

	local valueLbl = Instance.new("TextLabel")
	valueLbl.Size = UDim2.fromOffset(60, 18)
	valueLbl.Position = UDim2.new(1, -72, 0, 7)
	valueLbl.BackgroundTransparency = 1
	valueLbl.Font = Enum.Font.GothamBold
	valueLbl.TextSize = 13
	valueLbl.TextXAlignment = Enum.TextXAlignment.Right
	valueLbl.Parent = row
	table.insert(repaints, function() valueLbl.TextColor3 = theme.accent end)

	local track = Instance.new("Frame")
	track.Position = UDim2.new(0, 12, 0, 36)
	track.Size = UDim2.new(1, -24, 0, 6)
	track.BackgroundColor3 = COL.off
	track.BorderSizePixel = 0
	track.Parent = row
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BorderSizePixel = 0
	fill.Parent = track
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
	table.insert(repaints, function() fill.BackgroundColor3 = theme.accent end)

	local knob = Instance.new("Frame")
	knob.AnchorPoint = Vector2.new(0.5, 0.5)
	knob.Size = UDim2.fromOffset(14, 14)
	knob.Position = UDim2.fromScale(0, 0.5)
	knob.BackgroundColor3 = Color3.new(1, 1, 1)
	knob.BorderSizePixel = 0
	knob.ZIndex = 2
	knob.Parent = track
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local owner = sliderOwner[key]
	if owner then attachCap(owner, row, lbl, label, true) end

	local function render()
		local rel = math.clamp((values[key] - min) / (max - min), 0, 1)
		fill.Size = UDim2.fromScale(rel, 1)
		knob.Position = UDim2.fromScale(rel, 0.5)
		valueLbl.Text = tostring(values[key])
	end

	local function setFromX(x)
		local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		local v = min + (max - min) * rel
		v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
		v = tonumber(string.format("%.2f", v)) or v
		values[key] = v
		render()
		if onChange then onChange(v) end
	end

	row.InputBegan:Connect(function(input)
		if isBlocked(owner) then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			scroll.ScrollingEnabled = false
			setFromX(input.Position.X)
			beginDrag(input, function(cur) setFromX(cur.Position.X) end)
		end
	end)
	render()
end

local function makeFlyBtn(text, yOff, flag)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(64, 56)
	b.Position = UDim2.new(1, -84, 0.5, yOff)
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 13
	b.TextColor3 = Color3.new(1, 1, 1)
	b.BackgroundColor3 = Color3.new(0, 0, 0)
	b.BackgroundTransparency = 0.4
	b.AutoButtonColor = false
	b.Visible = false
	b.Parent = gui
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", b)
	st.Color = Color3.new(1, 1, 1)
	st.Transparency = 0.75
	b.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			holds[flag] = true
		end
	end)
	b.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			holds[flag] = false
		end
	end)
	return b
end
local flyUpBtn = makeFlyBtn("UP", -64, "Up")
local flyDownBtn = makeFlyBtn("DOWN", 6, "Down")

buildTab = "VISUAL"
makeSection("PLAYER ESP")
makeToggle("ESP + health", "ESP")
makeToggle("ESP box", "Box")
makeToggle("Tracers", "Tracer")
makeToggle("Ignore teammates", "TeamCheck")
makeSlider("ESP range", "Range", 100, 3000, 50)
makeSection("CROSSHAIR")
makeToggle("Show crosshair", "Cross", applyCross)
makeSlider("Crosshair size", "CrossSize", 6, 40, 1, applyCross)

buildTab = "MOVE"
makeSection("MOVEMENT")
makeToggle("Speed (V)", "Speed")
makeSlider("Walk speed", "Speed", 16, 200, 1)
makeToggle("High jump", "Jump")
makeSlider("Jump power", "Jump", 50, 300, 5)
makeToggle("Infinite jump", "InfJump")
makeToggle("Fly (F)", "Fly", function(on)
	if on then startFly() else stopFly() end
	local show = on and UIS.TouchEnabled
	flyUpBtn.Visible = show
	flyDownBtn.Visible = show
end)
makeSlider("Fly speed", "FlySpeed", 20, 200, 5)
makeToggle("Noclip (N)", "Noclip", function(on)
	if not on then restoreNoclip() end
end)
makeToggle("Custom gravity", "Gravity", setGravity)
makeSlider("Gravity", "Gravity", 10, 300, 5)
makeToggle("Anti void", "AntiVoid")

buildTab = "WORLD"
makeSection("LIGHTING")
makeToggle("Fullbright", "Sang", setSang)
makeToggle("Custom time", "Time", setTime)
makeSlider("Hour", "Time", 0, 24, 0.5)
makeSection("CAMERA")
makeToggle("Custom FOV", "FOV", setFOV)
makeSlider("FOV", "FOV", 40, 120, 1)
makeToggle("Unlock zoom", "Zoom", setZoom)
makeSection("PERFORMANCE")
makeToggle("FPS boost", "FPS", setFPS)

buildTab = "TELEPORT"
makeSection("TELEPORT")
makeToggle("Click teleport", "ClickTP")
local nearestText = "Teleport to nearest player"
capButton("Players", nearestText, function(btn)
	local target = nearestPlayer()
	local ok = target and teleportTo(target)
	flashButton(btn, nearestText, ok and ("Teleported: " .. target.Name) or "No players found")
end)
local backText = "Return to previous position"
capButton("Back", backText, function(btn)
	if not lastCF then flashButton(btn, backText, "No previous position") return end
	goTo(lastCF)
end)
local spawnText = "Go to spawn"
capButton("Spawn", spawnText, function(btn)
	local sp = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
	if sp then goTo(sp.CFrame + Vector3.new(0, 5, 0))
	else flashButton(btn, spawnText, "Spawn not found") end
end)

makeSection("WAYPOINTS")
for i = 1, 3 do
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -14, 0, 36)
	row.BackgroundTransparency = 1
	row.LayoutOrder = nextOrder()
	row.Parent = scroll
	reg(row)

	local saveText, goText = "Save " .. i, "Go " .. i
	local saveB = Instance.new("TextButton")
	saveB.Size = UDim2.new(0.5, -3, 1, 0)
	saveB.BackgroundColor3 = COL.row
	saveB.Font = Enum.Font.GothamMedium
	saveB.TextSize = 13
	saveB.TextColor3 = COL.text
	saveB.AutoButtonColor = false
	saveB.Text = saveText
	saveB.Parent = row
	Instance.new("UICorner", saveB).CornerRadius = UDim.new(0, 9)
	addHover(saveB)

	local goB = Instance.new("TextButton")
	goB.Position = UDim2.new(0.5, 3, 0, 0)
	goB.Size = UDim2.new(0.5, -3, 1, 0)
	goB.BackgroundColor3 = COL.row
	goB.Font = Enum.Font.GothamMedium
	goB.TextSize = 13
	goB.TextColor3 = COL.text
	goB.AutoButtonColor = false
	goB.Text = goText
	goB.Parent = row
	Instance.new("UICorner", goB).CornerRadius = UDim.new(0, 9)
	addHover(goB)

	saveB.Activated:Connect(function()
		local root = getRoot()
		if root then
			waypoints[i] = root.CFrame
			flashButton(saveB, saveText, "Saved")
		end
	end)
	goB.Activated:Connect(function()
		if waypoints[i] then goTo(waypoints[i])
		else flashButton(goB, goText, "Empty") end
	end)
end

buildTab = "PLAYERS"
makeSection("PLAYER LIST")

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -14, 0, 34)
searchBox.BackgroundColor3 = COL.row
searchBox.BorderSizePixel = 0
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 13
searchBox.TextColor3 = COL.text
searchBox.PlaceholderText = "Search players..."
searchBox.PlaceholderColor3 = COL.sub
searchBox.Text = ""
searchBox.ClearTextOnFocus = false
searchBox.LayoutOrder = nextOrder()
searchBox.Parent = scroll
Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 9)
reg(searchBox)

local specNextText = "Spectate next player"
capButton("Players", specNextText, function(btn)
	if not spectateNext() then flashButton(btn, specNextText, "No players found") end
end)
makeButton("Stop spectating", function() stopSpectate() end)

local listHolder = Instance.new("Frame")
listHolder.Size = UDim2.new(1, -14, 0, 0)
listHolder.AutomaticSize = Enum.AutomaticSize.Y
listHolder.BackgroundTransparency = 1
listHolder.LayoutOrder = nextOrder()
listHolder.Parent = scroll
reg(listHolder)
local listLayout = Instance.new("UIListLayout", listHolder)
listLayout.Padding = UDim.new(0, 5)
listLayout.SortOrder = Enum.SortOrder.Name

local rows, rowBtns = {}, {}
local searchText = ""

local function matches(p)
	if searchText == "" then return true end
	return p.Name:lower():find(searchText, 1, true) ~= nil
		or p.DisplayName:lower():find(searchText, 1, true) ~= nil
end

local function applyFilter()
	for p, row in pairs(rows) do
		row.Visible = matches(p)
	end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	searchText = searchBox.Text:lower()
	applyFilter()
end)

local function rebuildList()
	for _, c in ipairs(listHolder:GetChildren()) do
		if not c:IsA("UIListLayout") then c:Destroy() end
	end
	table.clear(rows)
	table.clear(rowBtns)
	local n = 0
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			n += 1
			local row = Instance.new("Frame")
			row.Name = p.Name
			row.Size = UDim2.new(1, 0, 0, 34)
			row.BackgroundTransparency = 1
			row.Visible = matches(p)
			row.Parent = listHolder

			local nameBtn = Instance.new("TextButton")
			nameBtn.Size = UDim2.new(1, -58, 1, 0)
			nameBtn.BackgroundColor3 = COL.row
			nameBtn.Font = Enum.Font.GothamMedium
			nameBtn.TextSize = 12
			nameBtn.TextColor3 = COL.text
			nameBtn.TextTruncate = Enum.TextTruncate.AtEnd
			nameBtn.AutoButtonColor = false
			nameBtn.Text = "TP: " .. p.DisplayName
			nameBtn.Parent = row
			Instance.new("UICorner", nameBtn).CornerRadius = UDim.new(0, 9)
			addHover(nameBtn)
			nameBtn.Activated:Connect(function() teleportTo(p) end)

			local eyeBtn = Instance.new("TextButton")
			eyeBtn.Size = UDim2.new(0, 52, 1, 0)
			eyeBtn.Position = UDim2.new(1, -52, 0, 0)
			eyeBtn.BackgroundColor3 = COL.row
			eyeBtn.Font = Enum.Font.GothamMedium
			eyeBtn.TextSize = 12
			eyeBtn.TextColor3 = COL.text
			eyeBtn.AutoButtonColor = false
			eyeBtn.Text = "View"
			eyeBtn.Parent = row
			Instance.new("UICorner", eyeBtn).CornerRadius = UDim.new(0, 9)
			addHover(eyeBtn)
			eyeBtn.Activated:Connect(function() spectate(p) end)

			rows[p] = row
			rowBtns[p] = nameBtn
		end
	end
	if n == 0 then
		local e = Instance.new("TextLabel")
		e.Name = "Empty"
		e.Size = UDim2.new(1, 0, 0, 24)
		e.BackgroundTransparency = 1
		e.Font = Enum.Font.Gotham
		e.TextSize = 12
		e.TextColor3 = COL.sub
		e.Text = "No other players"
		e.Parent = listHolder
	end
end
rebuildList()

buildTab = "AUTO"
makeSection("AUTO CLICK")
makeToggle("Auto click (C)", "AutoClick", function() paintAC() end)
makeSlider("Clicks per second", "CPS", 1, 30, 1)
makeToggle("Smart mode", "SmartClick")
makeSlider("Target range", "ClickRange", 5, 60, 1)
makeToggle("Ignore players", "IgnorePlayers")
makeToggle("Auto equip tool", "AutoEquip")
makeToggle("Floating AC button", "FloatAC", function(on) acBtn.Visible = on end)

makeSection("AUTO COLLECT")
makeToggle("Auto collect nearby", "AutoCollect", function(on)
	if on then
		collectTimer = values.CollectEvery
	else
		cancelCollect = true
		collectTimer = 0
	end
end)
makeToggle("Return to start position", "CollectReturn")
makeSlider("Collect range", "CollectRange", 10, 300, 5)
makeSlider("Repeat every (sec)", "CollectEvery", 1, 30, 1)
makeSlider("Delay per item (sec)", "CollectDelay", 0.05, 1, 0.05)
makeToggle("Proximity prompts", "CollectPrompts")
makeToggle("Dropped tools", "CollectTools")
makeToggle("Touch items", "CollectTouch")
makeToggle("Click detectors", "CollectClicks")
local collectNowText = "Collect now (B)"
makeButton(collectNowText, function(btn)
	if collecting then flashButton(btn, collectNowText, "Already collecting") return end
	task.spawn(runCollect)
end)
makeButton("Stop collecting", function() cancelCollect = true end)

makeSection("STATUS")
local statusRow = newRow(58)
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -24, 1, -8)
statusLbl.Position = UDim2.fromOffset(12, 4)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 12
statusLbl.TextColor3 = COL.sub
statusLbl.TextWrapped = true
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextYAlignment = Enum.TextYAlignment.Center
statusLbl.Text = "Tool: none  |  Target: no\nCollect: idle  |  Total: 0"
statusLbl.Parent = statusRow

buildTab = "FIGHT"
makeSection("AUTO FIGHT")
makeToggle("Auto fight (G)", "AutoFight", function(on)
	fightTarget = nil
	if on then
		if scanSkills then scanSkills() end
	elseif releaseRotate then
		releaseRotate()
	end
end)
makeToggle("Auto basic attack", "FightBasic")
makeToggle("Auto skills", "FightSkill")
makeToggle("Smart attack range", "SmartRange")
makeSlider("Manual attack range", "AttackRange", 4, 60, 1)
makeSlider("Target search range", "FightRange", 10, 150, 5)
makeSlider("Basic attacks per sec", "FightCPS", 1, 20, 1)
makeToggle("Auto equip weapon", "FightEquip")
makeSection("TARGETING")
makeToggle("Face target", "FaceTarget")
makeToggle("Chase target", "Chase", function(on)
	if not on then
		local hum, root = getHum(), getRoot()
		if hum and root then hum:MoveTo(root.Position) end
	end
end)
makeToggle("Aim camera at target", "AimCam")
makeSection("SKILLS")
makeToggle("Use GUI skill buttons", "SkillGui", function() if scanSkills then scanSkills() end end)
makeToggle("Use bound skill keys", "SkillBound", function() if scanSkills then scanSkills() end end)
makeToggle("Rotate tools", "SkillTools")
makeSlider("Skill range", "SkillRange", 5, 80, 1)
makeSlider("Gap between skills (sec)", "SkillGap", 0.2, 5, 0.1)
makeSlider("Repeat each skill (sec)", "SkillRepeat", 0.5, 20, 0.5)
makeSlider("Tool rotate (sec)", "RotateEvery", 1, 10, 0.5)

local keysBox = Instance.new("TextBox")
keysBox.Size = UDim2.new(1, -14, 0, 34)
keysBox.BackgroundColor3 = COL.row
keysBox.BorderSizePixel = 0
keysBox.Font = Enum.Font.Gotham
keysBox.TextSize = 13
keysBox.TextColor3 = COL.text
keysBox.PlaceholderText = "Manual skill keys: Z X C 1 2"
keysBox.PlaceholderColor3 = COL.sub
keysBox.Text = ""
keysBox.ClearTextOnFocus = false
keysBox.LayoutOrder = nextOrder()
keysBox.Parent = scroll
Instance.new("UICorner", keysBox).CornerRadius = UDim.new(0, 9)
reg(keysBox)
keysBox.FocusLost:Connect(function()
	table.clear(manualKeys)
	for tok in keysBox.Text:gmatch("%S+") do
		local k = parseKey(tok)
		if k then table.insert(manualKeys, k) end
	end
	if scanSkills then scanSkills() end
end)

local rescanText = "Rescan skills"
makeButton(rescanText, function(btn)
	if scanSkills then scanSkills() end
	flashButton(btn, rescanText, "Found " .. #skills .. " skills")
end)

makeSection("STATUS")
local fightRow = newRow(70)
local fightLbl = Instance.new("TextLabel")
fightLbl.Size = UDim2.new(1, -24, 1, -8)
fightLbl.Position = UDim2.fromOffset(12, 4)
fightLbl.BackgroundTransparency = 1
fightLbl.Font = Enum.Font.Gotham
fightLbl.TextSize = 12
fightLbl.TextColor3 = COL.sub
fightLbl.TextWrapped = true
fightLbl.TextXAlignment = Enum.TextXAlignment.Left
fightLbl.TextYAlignment = Enum.TextYAlignment.Center
fightLbl.Text = "Target: none\nSkills: 0  |  Tools: 0\nInput: --  |  OFF"
fightLbl.Parent = fightRow

local dodgeStyles = {"Dash", "Blink", "Jump"}

buildTab = "DODGE"
makeSection("AUTO DODGE")
makeToggle("Auto dodge (X)", "Dodge")
makeButton("Dodge style: " .. dodgeStyles[values.DodgeStyle], function(btn)
	values.DodgeStyle = values.DodgeStyle % #dodgeStyles + 1
	btn.Text = "Dodge style: " .. dodgeStyles[values.DodgeStyle]
end)
makeSlider("Detect range", "DodgeRange", 8, 60, 1)
makeSlider("Cooldown (sec)", "DodgeCooldown", 0.3, 3, 0.1)
makeSlider("Dash power", "DodgePower", 40, 140, 5)
makeSection("THREAT TYPES")
makeToggle("Enemy attacks", "DodgeEnemies")
makeToggle("Projectiles / fast hazards", "DodgeProjectiles")
makeToggle("Ignore players", "DodgeIgnorePlayers")
makeToggle("Screen flash", "DodgeFlash")
makeSection("OBSTACLES")
makeToggle("Auto jump obstacles", "AutoJumpObs")
makeSection("STATUS")
local dodgeRow = newRow(46)
local dodgeLbl = Instance.new("TextLabel")
dodgeLbl.Size = UDim2.new(1, -24, 1, -8)
dodgeLbl.Position = UDim2.fromOffset(12, 4)
dodgeLbl.BackgroundTransparency = 1
dodgeLbl.Font = Enum.Font.Gotham
dodgeLbl.TextSize = 12
dodgeLbl.TextColor3 = COL.sub
dodgeLbl.TextWrapped = true
dodgeLbl.TextXAlignment = Enum.TextXAlignment.Left
dodgeLbl.TextYAlignment = Enum.TextYAlignment.Center
dodgeLbl.Text = "Threats: 0  |  ready\nDodged: 0  |  OFF"
dodgeLbl.Parent = dodgeRow

buildTab = "MISC"
makeSection("UTILITIES")
makeToggle("Anti AFK", "AntiAFK")
capButton("Reset", "Reset character", function()
	local hum = getHum()
	if hum then hum.Health = 0 end
end)
local featureKeys = {
	"ESP", "Box", "Tracer", "Cross", "Speed", "Jump", "InfJump", "Fly", "Noclip",
	"Gravity", "AntiVoid", "Sang", "Time", "FOV", "Zoom", "FPS", "ClickTP",
	"AutoClick", "AutoEquip", "AutoCollect", "Dodge", "AutoJumpObs", "AutoFight",
}
makeButton("Disable all features", function()
	for _, key in ipairs(featureKeys) do
		local set = setters[key]
		if set and state[key] then set(false) end
	end
	stopSpectate()
end)
local rejoinText = "Rejoin server"
capButton("Rejoin", rejoinText, function(btn)
	local ok = pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
	end)
	if not ok then flashButton(btn, rejoinText, "Rejoin failed") end
end)

makeSection("COMPATIBILITY")
local compatRow = newRow(74)
local compatLbl = Instance.new("TextLabel")
compatLbl.Size = UDim2.new(1, -24, 1, -8)
compatLbl.Position = UDim2.fromOffset(12, 4)
compatLbl.BackgroundTransparency = 1
compatLbl.Font = Enum.Font.Gotham
compatLbl.TextSize = 12
compatLbl.TextColor3 = COL.sub
compatLbl.TextWrapped = true
compatLbl.TextXAlignment = Enum.TextXAlignment.Left
compatLbl.TextYAlignment = Enum.TextYAlignment.Center
compatLbl.Text = "Scanning..."
compatLbl.Parent = compatRow

makeSection("THEME")
local colorRow = Instance.new("Frame")
colorRow.Size = UDim2.new(1, -14, 0, 36)
colorRow.BackgroundTransparency = 1
colorRow.LayoutOrder = nextOrder()
colorRow.Parent = scroll
reg(colorRow)
local rowLayout = Instance.new("UIListLayout", colorRow)
rowLayout.FillDirection = Enum.FillDirection.Horizontal
rowLayout.Padding = UDim.new(0, 10)
rowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
rowLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local function applyTheme(t)
	theme = t
	window.BackgroundColor3 = t.bg
	winStroke.Color = t.accent
	headerGrad.Color = ColorSequence.new(t.accent, t.bg)
	openBtn.BackgroundColor3 = t.accent
	for _, fn in ipairs(repaints) do fn() end
end

for _, t in ipairs(themes) do
	local sw = Instance.new("TextButton")
	sw.Size = UDim2.fromOffset(30, 30)
	sw.Text = ""
	sw.AutoButtonColor = false
	sw.BackgroundColor3 = t.accent
	sw.Parent = colorRow
	Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
	local st = Instance.new("UIStroke", sw)
	st.Color = Color3.new(1, 1, 1)
	st.Transparency = 0.7
	sw.Activated:Connect(function() applyTheme(t) end)
end

acBtn.Activated:Connect(function()
	if setters.AutoClick then setters.AutoClick(not state.AutoClick) end
end)

applyTheme(theme)
showTab(tabNames[1])
applyCross()

local visuals = {}
local tracers = {}
local MAX_HIGHLIGHTS = 30

local function makeHL(char)
	local hl = Instance.new("Highlight")
	hl.FillColor = Color3.fromRGB(255, 60, 60)
	hl.FillTransparency = 0.5
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Parent = char
	return hl
end

local function buildESP(p, head)
	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.fromOffset(120, 44)
	bb.StudsOffset = Vector3.new(0, 3, 0)
	bb.AlwaysOnTop = true
	bb.Adornee = head
	bb.Parent = head

	local nameLbl = Instance.new("TextLabel", bb)
	nameLbl.Size = UDim2.new(1, 0, 0, 16)
	nameLbl.BackgroundTransparency = 1
	nameLbl.TextColor3 = Color3.new(1, 1, 1)
	nameLbl.TextStrokeTransparency = 0
	nameLbl.TextSize = 13
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.Text = p.Name

	local barBg = Instance.new("Frame", bb)
	barBg.Position = UDim2.fromOffset(0, 18)
	barBg.Size = UDim2.new(1, 0, 0, 8)
	barBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	barBg.BorderSizePixel = 0
	local fill = Instance.new("Frame", barBg)
	fill.Size = UDim2.fromScale(1, 1)
	fill.BorderSizePixel = 0

	local hpLbl = Instance.new("TextLabel", bb)
	hpLbl.Position = UDim2.fromOffset(0, 28)
	hpLbl.Size = UDim2.new(1, 0, 0, 14)
	hpLbl.BackgroundTransparency = 1
	hpLbl.TextColor3 = Color3.new(1, 1, 1)
	hpLbl.TextStrokeTransparency = 0
	hpLbl.TextSize = 12
	hpLbl.Font = Enum.Font.Gotham

	return {hl = nil, bb = bb, name = nameLbl, fill = fill, hp = hpLbl}
end

local function buildBox(char)
	local sb = Instance.new("SelectionBox")
	sb.Adornee = char
	sb.Color3 = Color3.fromRGB(255, 230, 60)
	sb.LineThickness = 0.04
	sb.SurfaceTransparency = 1
	sb.Parent = char
	return sb
end

local function dropESP(v)
	if v.esp then
		if v.esp.hl then v.esp.hl:Destroy() end
		v.esp.bb:Destroy()
		v.esp = nil
	end
end

local function dropBox(v)
	if v.box then
		v.box:Destroy()
		v.box = nil
	end
end

local function destroyVisual(p)
	local v = visuals[p]
	if v then
		dropESP(v)
		dropBox(v)
		visuals[p] = nil
	end
end

local function destroyTracer(p)
	local l = tracers[p]
	if l then
		l:Destroy()
		tracers[p] = nil
	end
end

local function updateVisuals()
	if not state.ESP and not state.Box then
		for p in pairs(visuals) do destroyVisual(p) end
		return
	end
	local myRoot = getRoot()
	local cands = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			local char, _, head, hum, dist = getTarget(p, myRoot)
			local v = visuals[p]
			if v and v.char ~= char then
				destroyVisual(p)
			end
			if char then
				table.insert(cands, {p = p, char = char, head = head, hum = hum, dist = dist})
			end
		end
	end
	table.sort(cands, function(a, b) return a.dist < b.dist end)

	for i, t in ipairs(cands) do
		local v = visuals[t.p]
		if not v then
			v = {char = t.char}
			visuals[t.p] = v
		end
		if state.ESP then
			if not v.esp then v.esp = buildESP(t.p, t.head) end
			local esp = v.esp
			local wantHL = i <= MAX_HIGHLIGHTS
			if wantHL and not esp.hl then
				esp.hl = makeHL(t.char)
			elseif not wantHL and esp.hl then
				esp.hl:Destroy()
				esp.hl = nil
			end
			if esp.hl then esp.hl.FillColor = playerColor(t.p) end
			local ratio = math.clamp(t.hum.Health / math.max(t.hum.MaxHealth, 1), 0, 1)
			esp.fill.Size = UDim2.fromScale(ratio, 1)
			esp.fill.BackgroundColor3 = Color3.fromHSV(ratio * 0.33, 0.9, 0.95)
			esp.hp.Text = "HP: " .. math.floor(t.hum.Health) .. "/" .. math.floor(t.hum.MaxHealth)
			esp.name.Text = t.p.DisplayName .. " [" .. math.floor(t.dist) .. "m]"
		else
			dropESP(v)
		end
		if state.Box then
			if not v.box then v.box = buildBox(t.char) end
		else
			dropBox(v)
		end
	end
end

local function updateTracers()
	local c = cam()
	if not state.Tracer or not c then
		for p in pairs(tracers) do destroyTracer(p) end
		return
	end
	local vp = c.ViewportSize
	local origin = Vector2.new(vp.X / 2, vp.Y)
	local myRoot = getRoot()
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			local char, root = getTarget(p, myRoot)
			local show = false
			if char then
				local pos = c:WorldToViewportPoint(root.Position)
				if pos.Z > 0 then
					show = true
					local line = tracers[p]
					if not line then
						line = Instance.new("Frame")
						line.AnchorPoint = Vector2.new(0.5, 0.5)
						line.BorderSizePixel = 0
						line.Parent = overlay
						tracers[p] = line
					end
					local target = Vector2.new(pos.X, pos.Y)
					local delta = target - origin
					line.Size = UDim2.fromOffset(delta.Magnitude, 1.5)
					line.Position = UDim2.fromOffset((origin.X + target.X) / 2, (origin.Y + target.Y) / 2)
					line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
					line.BackgroundColor3 = playerColor(p)
				end
			end
			if not show then destroyTracer(p) end
		end
	end
end

local failures = {}
local function safe(name, fn, keysToDisable)
	local ok, err = pcall(fn)
	if ok then
		failures[name] = 0
		return
	end
	failures[name] = (failures[name] or 0) + 1
	if failures[name] == 1 then
		warn("[MenuHub] " .. name .. ": " .. tostring(err))
	end
	if failures[name] >= 10 and keysToDisable then
		failures[name] = 0
		local list = type(keysToDisable) == "table" and keysToDisable or {keysToDisable}
		warn("[MenuHub] " .. name .. " disabled after repeated errors")
		for _, k in ipairs(list) do
			if setters[k] and state[k] then pcall(setters[k], false) end
		end
	end
end

local function updateFly()
	local c = cam()
	if not (state.Fly and fly.lv and fly.lv.Parent and c) then return end
	local hum = getHum()
	local move = hum and hum.MoveDirection or Vector3.zero
	local cf = c.CFrame
	local look, right = cf.LookVector, cf.RightVector
	local dir = Vector3.zero
	if move.Magnitude > 0.05 then
		local flat = Vector3.new(look.X, 0, look.Z)
		local rflat = Vector3.new(right.X, 0, right.Z)
		if flat.Magnitude > 0.05 and rflat.Magnitude > 0.05 then
			dir = look * move:Dot(flat.Unit) + right * move:Dot(rflat.Unit)
		else
			dir = move
		end
	end
	local typing = UIS:GetFocusedTextBox() ~= nil
	if holds.Up or (not typing and UIS:IsKeyDown(Enum.KeyCode.Space)) then dir += Vector3.yAxis end
	if holds.Down or (not typing and UIS:IsKeyDown(Enum.KeyCode.LeftShift)) then dir -= Vector3.yAxis end
	local target = dir.Magnitude > 0.05 and dir.Unit * values.FlySpeed or Vector3.zero
	smoothVel = smoothVel:Lerp(target, 0.25)
	fly.lv.VectorVelocity = smoothVel
	local flatLook = Vector3.new(look.X, 0, look.Z)
	if fly.ao and flatLook.Magnitude > 0.05 then
		fly.ao.CFrame = CFrame.lookAt(Vector3.zero, flatLook.Unit)
	end
end

connect(RunService.RenderStepped, function()
	safe("ESP", updateVisuals, {"ESP", "Box"})
	safe("Tracer", updateTracers, "Tracer")
	safe("Fly", updateFly, "Fly")
	local c = cam()
	if c and state.FOV then c.FieldOfView = values.FOV end
end)

local aimName = "MenuHubAim"
pcall(function() RunService:UnbindFromRenderStep(aimName) end)
RunService:BindToRenderStep(aimName, Enum.RenderPriority.Camera.Value + 1, function()
	if not (state.AutoFight and state.AimCam and fightTarget) then return end
	pcall(function()
		local c = cam()
		local r = fightTarget.root
		if c and r and r.Parent then
			c.CFrame = CFrame.lookAt(c.CFrame.Position, r.Position)
		end
	end)
end)

local clickAcc, scanAcc, targetCache = 0, 0, false

local function scanTarget()
	local root, char = getRoot(), getChar()
	if not root or not char then return false end
	local parts = workspace:GetPartBoundsInRadius(root.Position, values.ClickRange, overlapParams)
	local limit = math.min(#parts, 300)
	for i = 1, limit do
		local m, h = findHumModel(parts[i])
		if h and h.Health > 0 and not (state.IgnorePlayers and Players:GetPlayerFromCharacter(m)) then
			return true
		end
	end
	return false
end

local function stepClick(dt)
	if not state.AutoClick or state.AutoFight then
		clickAcc = 0
		return
	end
	local hum, char = getHum(), getChar()
	if not hum or not char or hum.Health <= 0 then return end
	if UIS:GetFocusedTextBox() then return end
	if collecting then return end

	local tool = char:FindFirstChildOfClass("Tool")
	if not tool then
		if state.AutoEquip then
			local bp = player:FindFirstChildOfClass("Backpack")
			local t = bp and bp:FindFirstChildOfClass("Tool")
			if t then hum:EquipTool(t) end
		end
		return
	end

	if state.SmartClick then
		if menuOpen or spectating then return end
		scanAcc += dt
		if scanAcc >= 0.15 then
			scanAcc = 0
			targetCache = scanTarget()
		end
		if not targetCache then return end
	end

	clickAcc += dt
	local interval = 1 / values.CPS
	if clickAcc >= interval then
		clickAcc = math.min(clickAcc - interval, interval)
		tool:Activate()
	end
end

local attackWords = {"attack", "slash", "swing", "punch", "hit", "strike", "smash", "bite", "claw", "stab", "shoot", "cast", "skill", "combo", "slam", "kick"}
local attackPriorities = {
	[Enum.AnimationPriority.Action] = true,
	[Enum.AnimationPriority.Action2] = true,
	[Enum.AnimationPriority.Action3] = true,
	[Enum.AnimationPriority.Action4] = true,
}

local function isAttacking(hum)
	local animator = hum:FindFirstChildOfClass("Animator")
	if not animator then return false end
	for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
		local n = track.Name:lower()
		for _, w in ipairs(attackWords) do
			if n:find(w, 1, true) then return true end
		end
		if attackPriorities[track.Priority] and not track.Looped and track.Speed > 0 and track.Length < 3 then
			return true
		end
	end
	return false
end

local threats = {}
local threatCount = 0
local lastDodge, dodgeCount = 0, 0
local dashDir, dashEnd = nil, 0
local dodgeScanAcc = 0
local DASH_TIME = 0.2

local function flatUnit(v)
	local f = Vector3.new(v.X, 0, v.Z)
	if f.Magnitude < 0.05 then return nil end
	return f.Unit
end

local function blinkDistance()
	return math.clamp(values.DodgePower / 8, 6, 16)
end

local function scanThreats()
	table.clear(threats)
	local char, root, hum = getChar(), getRoot(), getHum()
	if not (char and root and hum) then return end
	local myPos = root.Position
	local myVel = root.AssemblyLinearVelocity
	local range = values.DodgeRange
	local parts = workspace:GetPartBoundsInRadius(myPos, range, overlapParams)
	local seen = {}
	local limit = math.min(#parts, 500)
	for i = 1, limit do
		local part = parts[i]
		local model, mh = findHumModel(part)
		if mh then
			if state.DodgeEnemies and not seen[model] then
				seen[model] = true
				local isPlayer = Players:GetPlayerFromCharacter(model) ~= nil
				if mh.Health > 0 and not (isPlayer and state.DodgeIgnorePlayers) then
					local eroot = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
					if eroot then
						local off = myPos - eroot.Position
						local dist = off.Magnitude
						if dist > 0.5 and dist <= range then
							local dir = off / dist
							local flatLook = flatUnit(eroot.CFrame.LookVector)
							local flatDir = flatUnit(dir)
							local facing = 0
							if flatLook and flatDir then facing = flatLook:Dot(flatDir) end
							local approach = (eroot.AssemblyLinearVelocity - myVel):Dot(dir)
							local attacking = dist <= math.min(range, 20) and facing > 0.2 and isAttacking(mh)
							local charging = approach > 14 and facing > 0.3
							local contact = dist < 6 and facing > 0.5 and approach > 2
							if attacking or charging or contact then
								table.insert(threats, {kind = "enemy", pos = eroot.Position, dir = dir, urgency = 1 - dist / range})
							end
						end
					end
				end
			end
		elseif state.DodgeProjectiles and not part.Anchored and (part.CanTouch or part.CanCollide) then
			local rel = part.AssemblyLinearVelocity - myVel
			local speed = rel.Magnitude
			if speed >= 25 then
				local r = myPos - part.Position
				local t = r:Dot(rel) / (speed * speed)
				if t > 0 and t < 1.2 then
					local closest = (r - rel * t).Magnitude
					local hitR = 5 + math.min(part.Size.Magnitude * 0.3, 6)
					if closest < hitR then
						table.insert(threats, {kind = "projectile", pos = part.Position, dir = rel.Unit, urgency = 1 - t / 1.2})
					end
				end
			end
		end
	end
	table.sort(threats, function(a, b) return a.urgency > b.urgency end)
end

local function pickDodge(top)
	local root = getRoot()
	if not root then return nil end
	local a = flatUnit(top.dir) or Vector3.new(0, 0, 1)
	local perp = Vector3.new(-a.Z, 0, a.X)
	local cands = {perp, -perp}
	if top.kind == "enemy" then
		table.insert(cands, (perp * 0.75 + a * 0.66).Unit)
		table.insert(cands, (-perp * 0.75 + a * 0.66).Unit)
		table.insert(cands, a)
	end
	local dist = values.DodgeStyle == 2 and blinkDistance() or (values.DodgePower * DASH_TIME + 2)
	local origin = root.Position
	local best, bestScore
	for _, d in ipairs(cands) do
		local wall = workspace:Raycast(origin, d * dist, rayParams)
		if not wall then
			local landing = origin + d * dist
			local ground = workspace:Raycast(landing, Vector3.new(0, -14, 0), rayParams)
			if ground and not badName(ground.Instance) and not badName(ground.Instance.Parent) then
				local score = 0
				for i = 1, math.min(#threats, 3) do
					local t = threats[i]
					if t.kind == "enemy" then
						score += (landing - t.pos).Magnitude
					else
						local rel = landing - t.pos
						score += (rel - t.dir * rel:Dot(t.dir)).Magnitude
					end
				end
				if not bestScore or score > bestScore then
					best, bestScore = d, score
				end
			end
		end
	end
	return best
end

local function doDodge()
	local char, root, hum = getChar(), getRoot(), getHum()
	if not (char and root and hum) then return end
	local top = threats[1]
	if not top then return end
	local style = values.DodgeStyle
	local d
	if style ~= 3 then d = pickDodge(top) end
	if style == 3 or not d then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	elseif style == 1 then
		dashDir = d
		dashEnd = os.clock() + DASH_TIME
	else
		char:PivotTo(char:GetPivot() + d * blinkDistance())
		local v = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
	end
	lastDodge = os.clock()
	dodgeCount += 1
	if state.DodgeFlash then flashScreen() end
end

local function dodgeTick(dt)
	if not state.Dodge then
		threatCount = 0
		return
	end
	local hum, root = getHum(), getRoot()
	if not hum or not root or hum.Health <= 0 then return end
	if state.Fly or collecting or hum.Sit or hum.PlatformStand then return end
	dodgeScanAcc += dt
	if dodgeScanAcc < 0.06 then return end
	dodgeScanAcc = 0
	scanThreats()
	threatCount = #threats
	if threatCount == 0 then return end
	if os.clock() - lastDodge < values.DodgeCooldown then return end
	doDodge()
end

local lastObsJump = 0

local function obstacleTick()
	if not state.AutoJumpObs then return end
	local hum, root = getHum(), getRoot()
	if not hum or not root or hum.Health <= 0 or state.Fly or hum.Sit then return end
	local md = hum.MoveDirection
	if md.Magnitude < 0.1 then return end
	local now = os.clock()
	if now - lastObsJump < 0.45 then return end
	local st = hum:GetState()
	if st ~= Enum.HumanoidStateType.Running and st ~= Enum.HumanoidStateType.RunningNoPhysics then return end
	local dir = Vector3.new(md.X, 0, md.Z).Unit
	local low = workspace:Raycast(root.Position + Vector3.new(0, -1.5, 0), dir * 3.5, rayParams)
	if not low then return end
	local high = workspace:Raycast(root.Position + Vector3.new(0, 2, 0), dir * 3.5, rayParams)
	if high then return end
	if badName(low.Instance) or badName(low.Instance.Parent) then return end
	hum:ChangeState(Enum.HumanoidStateType.Jumping)
	lastObsJump = now
end

local skillWords = {"skill", "ability", "abilit", "move", "spell", "power", "ult", "special", "combo", "magic", "jutsu", "technique", "hotkey", "attack", "arts"}
local menuWords = {"shop", "setting", "close", "menu", "inventory", "store", "buy", "gamepass", "codes", "teleport", "trade", "quest", "map", "emote", "friend", "mute", "chat", "robux", "premium", "reset", "leaderboard", "rebirth", "upgrade", "spin", "hotbar", "backpack", "settings", "claim", "reward", "daily"}
local npcSkipWords = {"shop", "merchant", "vendor", "quest", "trader", "dealer", "banker", "seller", "store", "tutorial"}
local weaponWords = {"sword", "blade", "katana", "axe", "spear", "bow", "gun", "staff", "wand", "fist", "weapon", "knife", "dagger", "hammer", "club", "scythe", "pistol", "rifle", "claw", "glove"}
local junkWords = {"potion", "food", "heal", "fruit", "key", "map", "camera", "build", "bandage", "bread", "apple", "coin"}
local rangedWords = {"gun", "pistol", "rifle", "bow", "sniper", "staff", "wand", "magic", "launcher", "blaster", "cannon", "spell", "crossbow", "shotgun"}

local function hasWord(text, list)
	for _, w in ipairs(list) do
		if text:find(w, 1, true) then return true end
	end
	return false
end

local VIM
pcall(function() VIM = game:GetService("VirtualInputManager") end)
local fsig = sysFn("firesignal")
local fgetconn = sysFn("getconnections")
local inputFail = {key = false, mouse = false}
local ignoreInputUntil = 0

local function canKey() return VIM ~= nil and not inputFail.key end
local function canMouse() return VIM ~= nil and not inputFail.mouse end

local function pressKey(code)
	if not canKey() then return false end
	ignoreInputUntil = os.clock() + 0.4
	task.spawn(function()
		local ok = pcall(function()
			VIM:SendKeyEvent(true, code, false, game)
			task.wait(0.04)
			VIM:SendKeyEvent(false, code, false, game)
		end)
		if not ok then inputFail.key = true end
	end)
	return true
end

local function clickScreen(x, y)
	if not canMouse() then return false end
	ignoreInputUntil = os.clock() + 0.4
	task.spawn(function()
		local ok = pcall(function()
			VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
			task.wait(0.04)
			VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
		end)
		if not ok then inputFail.mouse = true end
	end)
	return true
end

local function guiCenter(btn)
	local p = btn.AbsolutePosition + btn.AbsoluteSize / 2
	local sg = btn:FindFirstAncestorOfClass("ScreenGui")
	if sg and not sg.IgnoreGuiInset then
		local inset = GuiService:GetGuiInset()
		p = p + inset
	end
	return p.X, p.Y
end

local function fireButton(btn)
	if not fsig then return false end
	local sigs = {btn.MouseButton1Click, btn.Activated}
	if fgetconn then
		for _, s in ipairs(sigs) do
			local ok, cs = pcall(fgetconn, s)
			if ok and cs and #cs > 0 then
				pcall(fsig, s)
				return true
			end
		end
	end
	pcall(fsig, btn.MouseButton1Click)
	return true
end

local function collectTools()
	local out = {}
	local bp = player:FindFirstChildOfClass("Backpack")
	if bp then
		for _, t in ipairs(bp:GetChildren()) do
			if t:IsA("Tool") then table.insert(out, t) end
		end
	end
	local char = getChar()
	if char then
		for _, t in ipairs(char:GetChildren()) do
			if t:IsA("Tool") then table.insert(out, t) end
		end
	end
	table.sort(out, function(a, b) return a.Name < b.Name end)
	return out
end

local function visibleChain(g)
	local cur = g
	while cur and cur ~= playerGui do
		if cur:IsA("GuiObject") and not cur.Visible then return false end
		if cur:IsA("ScreenGui") and not cur.Enabled then return false end
		cur = cur.Parent
	end
	return true
end

local function keyFromGui(btn)
	if btn:IsA("TextButton") then
		local k = keyFromText(btn.Text)
		if k then return k end
	end
	local count = 0
	for _, d in ipairs(btn:GetDescendants()) do
		count += 1
		if count > 30 then break end
		if d:IsA("TextLabel") or d:IsA("TextButton") then
			local k = keyFromText(d.Text)
			if k then return k end
		end
	end
	local par = btn.Parent
	if par then
		for _, s in ipairs(par:GetChildren()) do
			if s ~= btn and s:IsA("TextLabel") then
				local k = keyFromText(s.Text)
				if k then return k end
			end
		end
	end
	return nil
end

local function coolingObj(d)
	if not d:IsA("GuiObject") or not d.Visible then return false end
	local n = d.Name:lower()
	if n:find("cooldown", 1, true) or n:find("timer", 1, true) or n == "cd" or n:sub(1, 2) == "cd" then
		if d:IsA("TextLabel") or d:IsA("TextButton") then
			return d.Text ~= "" and d.TextTransparency < 0.9
		end
		local big = d.AbsoluteSize.X > 3 and d.AbsoluteSize.Y > 3
		if d:IsA("ImageLabel") then
			return big and d.ImageTransparency < 0.98
		end
		return big and d.BackgroundTransparency < 0.98
	end
	if d:IsA("TextLabel") then
		local t = d.Text
		if t:match("^%s*%d+%.%d+%s*s?%s*$") or t:match("^%s*%d+%s*[sS]%s*$") then return true end
	end
	return false
end

local function guiCooling(btn)
	if btn:GetAttribute("OnCooldown") == true then return true end
	local cdn = btn:GetAttribute("Cooldown")
	if type(cdn) == "number" and cdn > 0 then return true end
	local roots = {btn}
	local par = btn.Parent
	if par then
		local sibs = par:GetChildren()
		if #sibs <= 8 then
			for _, s in ipairs(sibs) do
				if s ~= btn and s:IsA("GuiObject") and not s:IsA("GuiButton") then
					table.insert(roots, s)
				end
			end
		end
	end
	for _, r in ipairs(roots) do
		if coolingObj(r) then return true end
		local count = 0
		for _, d in ipairs(r:GetDescendants()) do
			count += 1
			if count > 40 then break end
			if coolingObj(d) then return true end
		end
	end
	return false
end

local lastUse = {}

scanSkills = function()
	local list = {}
	local seenKeys = {}

	for _, k in ipairs(manualKeys) do
		if not seenKeys[k] then
			seenKeys[k] = true
			table.insert(list, {kind = "key", key = k, id = "key:" .. k.Name, name = k.Name})
		end
	end

	if state.SkillBound then
		pcall(function()
			local info = ContextActionService:GetAllBoundActionInfo()
			for name, data in pairs(info) do
				local ln = name:lower()
				if hasWord(ln, skillWords) and not hasWord(ln, menuWords) and data.inputTypes then
					for _, it in ipairs(data.inputTypes) do
						if typeof(it) == "EnumItem" and it.EnumType == Enum.KeyCode and not seenKeys[it] then
							seenKeys[it] = true
							table.insert(list, {kind = "key", key = it, id = "key:" .. it.Name, name = name})
						end
					end
				end
			end
		end)
	end

	if state.SkillGui then
		local scanned = 0
		for _, d in ipairs(playerGui:GetDescendants()) do
			scanned += 1
			if scanned > 4000 or #list >= 14 then break end
			if d:IsA("GuiButton") and not d:IsDescendantOf(gui) and not d:IsDescendantOf(overlay) then
				local sx, sy = d.AbsoluteSize.X, d.AbsoluteSize.Y
				if sx >= 18 and sx <= 220 and sy >= 18 and sy <= 220 and visibleChain(d) then
					local par = d.Parent
					local gp = par and par.Parent
					local text = d.Name:lower() .. " " .. (d:IsA("TextButton") and d.Text:lower() or "")
						.. " " .. (par and par.Name:lower() or "") .. " " .. (gp and gp.Name:lower() or "")
					if not hasWord(text, menuWords) then
						local key = keyFromGui(d)
						local named = hasWord(text, skillWords)
						if named or (key and sx <= 130 and sy <= 130) then
							if not (key and seenKeys[key]) then
								if key then seenKeys[key] = true end
								table.insert(list, {kind = "gui", btn = d, key = key, id = d, name = d.Name})
							end
						end
					end
				end
			end
		end
	end

	skills = list
	toolCount = #collectTools()
end

local function skillReady(sk, now)
	local last = lastUse[sk.id]
	if last and now - last < values.SkillRepeat then return false end
	if sk.kind == "gui" then
		if not sk.btn.Parent or not visibleChain(sk.btn) then return false end
		if guiCooling(sk.btn) then return false end
	end
	return true
end

local function useSkill(sk, now)
	local used = false
	if sk.kind == "gui" then
		if sk.key and pressKey(sk.key) then
			used = true
		elseif fireButton(sk.btn) then
			used = true
		elseif canMouse() then
			local x, y = guiCenter(sk.btn)
			used = clickScreen(x, y)
		end
	elseif sk.kind == "key" then
		used = pressKey(sk.key)
	end
	if used then lastUse[sk.id] = now end
	return used
end

local skillIdx = 0

local function pickSkill(now)
	local n = #skills
	if n == 0 then return nil end
	for i = 1, n do
		local idx = (skillIdx + i - 1) % n + 1
		local sk = skills[idx]
		if skillReady(sk, now) then
			skillIdx = idx
			return sk
		end
	end
	return nil
end

local radiusCache = setmetatable({}, {__mode = "k"})
local promptCache = setmetatable({}, {__mode = "k"})

local function readHealth(m)
	for _, n in ipairs({"Health", "HP", "health", "hp", "CurrentHealth"}) do
		local a = m:GetAttribute(n)
		if type(a) == "number" then return a end
	end
	for _, c in ipairs(m:GetChildren()) do
		if c:IsA("NumberValue") or c:IsA("IntValue") then
			local ln = c.Name:lower()
			if ln == "health" or ln == "hp" or ln == "currenthealth" then return c.Value end
		end
	end
	return nil
end

local function skipModel(m)
	local ln = m.Name:lower()
	if hasWord(ln, npcSkipWords) then return true end
	if ln:find(player.Name:lower(), 1, true) then return true end
	local owner = m:GetAttribute("Owner")
	if owner == player.Name or owner == player.UserId then return true end
	if m:FindFirstChildOfClass("ForceField") then return true end
	local cached = promptCache[m]
	if cached == nil then
		cached = m:FindFirstChildWhichIsA("ProximityPrompt", true) ~= nil
		promptCache[m] = cached
	end
	return cached
end

local function makeTarget(m, part, hum)
	if not radiusCache[m] then
		local ok, size = pcall(function() return m:GetExtentsSize() end)
		radiusCache[m] = ok and math.clamp(size.Magnitude / 4, 1.5, 10) or 3
	end
	return {
		model = m, hum = hum, part = part,
		root = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or part,
		radius = radiusCache[m],
	}
end

local function resolveTarget(part, char)
	local m = part.Parent
	for _ = 1, 5 do
		if not m or m == workspace then return nil end
		if m:IsA("Model") then
			if m == char then return nil end
			local hum = m:FindFirstChildOfClass("Humanoid")
			if hum then
				if Players:GetPlayerFromCharacter(m) then return nil end
				if hum.Health <= 0 then return nil end
				if skipModel(m) then return nil end
				return makeTarget(m, part, hum)
			end
			local hp = readHealth(m)
			if hp and hp > 0 and not skipModel(m) then
				return makeTarget(m, part, nil)
			end
		end
		m = m.Parent
	end
	return nil
end

local function targetAlive(t)
	if not t.model.Parent then return false end
	if not t.root or not t.root.Parent then
		t.root = t.model.PrimaryPart or t.part
		if not t.root or not t.root.Parent then return false end
	end
	if t.hum then return t.hum.Parent ~= nil and t.hum.Health > 0 end
	local hp = readHealth(t.model)
	return hp ~= nil and hp > 0
end

local function findFightTarget()
	local root, char = getRoot(), getChar()
	if not root or not char then return nil end
	local parts = workspace:GetPartBoundsInRadius(root.Position, values.FightRange, overlapParams)
	local best, bestDist
	local seen = {}
	local limit = math.min(#parts, 600)
	for i = 1, limit do
		local part = parts[i]
		local m = part.Parent
		if m and not seen[m] then
			seen[m] = true
			local t = resolveTarget(part, char)
			if t and t.root then
				local d = (t.root.Position - root.Position).Magnitude
				if not bestDist or d < bestDist then
					best, bestDist = t, d
				end
			end
		end
	end
	return best
end

local function pickWeapon()
	local bp = player:FindFirstChildOfClass("Backpack")
	if not bp then return nil end
	local best, bestScore
	for _, t in ipairs(bp:GetChildren()) do
		if t:IsA("Tool") then
			local ln = t.Name:lower()
			local score = 0
			if hasWord(ln, weaponWords) then score += 2 end
			if hasWord(ln, junkWords) then score -= 3 end
			if t:FindFirstChild("Handle") then score += 1 end
			if not bestScore or score > bestScore then
				best, bestScore = t, score
			end
		end
	end
	return best
end

local function computeRange(tool)
	if not tool then return 8 end
	local attr = tool:GetAttribute("Range") or tool:GetAttribute("AttackRange")
	if type(attr) == "number" then return math.clamp(attr, 4, 120) end
	local rv = tool:FindFirstChild("Range")
	if rv and (rv:IsA("NumberValue") or rv:IsA("IntValue")) then return math.clamp(rv.Value, 4, 120) end
	if hasWord(tool.Name:lower(), rangedWords) then return 70 end
	local h = tool:FindFirstChild("Handle")
	local len = h and h:IsA("BasePart") and h.Size.Magnitude or 4
	return math.clamp(len + 7, 9, 22)
end

local function basicAttack(tool)
	if tool then
		tool:Activate()
		return
	end
	if canMouse() then
		local c = cam()
		if c then
			local vp = c.ViewportSize
			clickScreen(vp.X / 2, vp.Y / 2)
			return
		end
	end
	pcall(function()
		local c = cam()
		VirtualUser:ClickButton1(Vector2.new(0, 0), c and c.CFrame or CFrame.new())
	end)
end

local autoRotateHeld = false

releaseRotate = function()
	if not autoRotateHeld then return end
	autoRotateHeld = false
	local hum = getHum()
	if hum then
		local v = defaults.AutoRotate
		hum.AutoRotate = v == nil and true or v
	end
end

local fightAcc, fightScanAcc, basicAcc, chaseAcc = 0, 0, 0, 0
local lastSkillAt, lastRotate, lastEquip = 0, 0, 0
local skillScanAcc = 0
local fightKills = 0
local fightName, fightDist = "none", 0
local chasing = false

local function fightTick(dt)
	if not state.AutoFight then
		if fightTarget then fightTarget = nil end
		releaseRotate()
		return
	end
	local hum, root, char = getHum(), getRoot(), getChar()
	if not (hum and root and char) or hum.Health <= 0 then
		fightTarget = nil
		return
	end
	if UIS:GetFocusedTextBox() or collecting or menuOpen or spectating or hum.Sit then return end
	if dashDir then return end

	fightAcc += dt
	if fightAcc < 0.05 then return end
	local step = fightAcc
	fightAcc = 0
	local now = os.clock()

	if state.FightSkill then
		skillScanAcc += step
		if skillScanAcc >= 3 then
			skillScanAcc = 0
			scanSkills()
		end
	end

	if fightTarget and not targetAlive(fightTarget) then
		fightKills += 1
		fightTarget = nil
	end

	fightScanAcc += step
	if not fightTarget and fightScanAcc >= 0.2 then
		fightScanAcc = 0
		fightTarget = findFightTarget()
	end

	local t = fightTarget
	if not t then
		fightName, fightDist = "searching", 0
		releaseRotate()
		if chasing then
			chasing = false
			hum:MoveTo(root.Position)
		end
		return
	end

	local rp = root.Position
	local tp = t.root.Position
	local dist = (tp - rp).Magnitude
	if dist > values.FightRange * 1.3 then
		fightTarget = nil
		return
	end
	local eff = math.max(0, dist - t.radius)
	fightName, fightDist = t.model.Name, dist

	local tool = char:FindFirstChildOfClass("Tool")
	if not tool and state.FightEquip and now - lastEquip > 0.6 then
		lastEquip = now
		local w = pickWeapon()
		if w then
			hum:EquipTool(w)
			return
		end
	end

	local attackRange = state.SmartRange and computeRange(tool) or values.AttackRange
	local inRange = eff <= attackRange

	if state.FaceTarget and not state.Fly and not hum.PlatformStand then
		if not autoRotateHeld then
			autoRotateHeld = true
			hum.AutoRotate = false
		end
		local look = Vector3.new(tp.X, rp.Y, tp.Z)
		if (look - rp).Magnitude > 0.1 then
			root.CFrame = CFrame.lookAt(rp, look)
		end
	else
		releaseRotate()
	end

	if state.Chase then
		chaseAcc += step
		if eff > attackRange * 0.85 then
			if chaseAcc >= 0.25 then
				chaseAcc = 0
				chasing = true
				hum:MoveTo(tp)
			end
		elseif chasing then
			chasing = false
			hum:MoveTo(rp)
		end
	end

	if state.SkillTools and now - lastRotate >= values.RotateEvery then
		local list = collectTools()
		if #list >= 2 then
			local idx = 0
			for i, tl in ipairs(list) do
				if tl == tool then idx = i break end
			end
			local nxt = list[idx % #list + 1]
			lastRotate = now
			if nxt and nxt.Enabled then
				hum:EquipTool(nxt)
				task.delay(0.15, function()
					pcall(function() nxt:Activate() end)
				end)
			end
		end
	end

	if state.FightSkill and eff <= values.SkillRange and now - lastSkillAt >= values.SkillGap then
		local sk = pickSkill(now)
		if sk and useSkill(sk, now) then
			lastSkillAt = now
		end
	end

	if state.FightBasic and inRange then
		basicAcc += step
		local interval = 1 / values.FightCPS
		if basicAcc >= interval then
			basicAcc = math.min(basicAcc - interval, interval)
			basicAttack(tool)
		end
	end
end

local function mark(v) return v and "OK" or "--" end

local flySupported = pcall(function()
	Instance.new("LinearVelocity"):Destroy()
	Instance.new("AlignOrientation"):Destroy()
end)
local spawnFound, spawnCheckAt = true, 0
local blockedCount = 0

local function gate(key, reason, kind)
	if reason then
		capInfo[key] = {kind = kind or "block", reason = reason}
	else
		capInfo[key] = nil
	end
end

local function evalCaps()
	local now = os.clock()
	local noHum = charInfo.checked and not charInfo.hum
	local noRoot = charInfo.checked and not charInfo.root
	local noBody = (noHum and "no humanoid") or (noRoot and "no root part") or nil

	local hum = getHum()
	local jumpOff = false
	if hum then
		local ok, enabled = pcall(function() return hum:GetStateEnabled(Enum.HumanoidStateType.Jumping) end)
		jumpOff = ok and enabled == false
	end
	local jumpWhy = noBody or (jumpOff and "jump disabled") or nil

	local others = #Players:GetPlayers() - 1
	local lonely = others <= 0 and "no players" or nil
	local nTools = #collectTools()
	local noTool = nTools == 0 and "no tool" or nil
	local anyInput = canKey() or fsig ~= nil or canMouse()
	local c = cam()
	local scripted = c ~= nil and c.CameraType == Enum.CameraType.Scriptable
	local deadY = workspace.FallenPartsDestroyHeight
	local noVoid = deadY ~= deadY or deadY < -1e6

	if now - spawnCheckAt > 5 then
		spawnCheckAt = now
		local ok, sp = pcall(function() return workspace:FindFirstChildWhichIsA("SpawnLocation", true) end)
		spawnFound = ok and sp ~= nil
	end

	gate("Speed", noBody)
	gate("Jump", jumpWhy)
	gate("InfJump", jumpWhy)
	gate("Fly", noBody or (not flySupported and "no constraints") or nil)
	gate("AntiVoid", noBody or (noVoid and "no void kill") or nil)
	gate("ClickTP", not (UIS.MouseEnabled or UIS.TouchEnabled) and "no mouse/touch" or nil)
	gate("Zoom", (scripted and "camera locked") or (player.CameraMode == Enum.CameraMode.LockFirstPerson and "first person lock") or nil)
	gate("AimCam", scripted and "camera locked" or nil)

	gate("ESP", lonely, "idle")
	gate("Box", lonely, "idle")
	gate("Tracer", lonely, "idle")
	gate("TeamCheck", #Teams:GetTeams() == 0 and "no teams" or nil, "idle")

	gate("AutoClick", noTool, "idle")
	gate("AutoEquip", noTool, "idle")
	gate("FightEquip", noTool, "idle")
	gate("SkillTools", nTools < 2 and "needs 2+ tools" or nil, "idle")

	gate("AutoCollect", noBody)
	gate("CollectClicks", not fclick and "no fireclick" or nil)
	gate("Dodge", noBody)
	gate("AutoJumpObs", jumpWhy)
	gate("AutoFight", noBody)
	gate("FightSkill", not anyInput and "no input method" or nil)
	gate("SkillGui", not anyInput and "no input method" or nil)
	gate("SkillBound", not canKey() and "no key input" or nil)

	gate("Players", lonely)
	gate("Back", (noRoot and "no root part") or (not lastCF and "no saved position") or nil)
	gate("Spawn", (noRoot and "no root part") or (not spawnFound and "no spawn point") or nil)
	gate("Reset", noHum and "no humanoid" or nil)
	gate("Rejoin", (RunService:IsStudio() or game.JobId == "") and "not in a server" or nil)

	blockedCount = 0
	for key, uis in pairs(capUi) do
		local info = capInfo[key]
		if info and info.kind == "block" then
			blockedCount += 1
			if state[key] and setters[key] then
				autoOff[key] = true
				pcall(setters[key], false)
			end
		elseif autoOff[key] then
			autoOff[key] = nil
			if setters[key] and state[key] == false then pcall(setters[key], true) end
		end
		for _, fn in ipairs(uis) do fn(info) end
	end
end

local frames = 0
local safeCF, lastSafeT = nil, 0
local stepDt = 0

local function heartbeatStep()
	local hum = getHum()
	local root = getRoot()

	if hum then
		if state.Speed then
			hum.WalkSpeed = values.Speed
			defaults.speedOn = true
		elseif defaults.speedOn then
			hum.WalkSpeed = defaults.Walk or 16
			defaults.speedOn = false
		end

		if state.Jump then
			hum.UseJumpPower = true
			hum.JumpPower = values.Jump
			defaults.jumpOn = true
		elseif defaults.jumpOn then
			if defaults.UseJP ~= nil then hum.UseJumpPower = defaults.UseJP end
			if defaults.JP then hum.JumpPower = defaults.JP end
			if defaults.JH then hum.JumpHeight = defaults.JH end
			defaults.jumpOn = false
		end
	end

	if dashDir then
		if root and os.clock() < dashEnd then
			local v = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(dashDir.X * values.DodgePower, v.Y, dashDir.Z * values.DodgePower)
		else
			dashDir = nil
		end
	end

	if state.AntiVoid and root and hum and not collecting then
		local deadY = workspace.FallenPartsDestroyHeight
		local now = os.clock()
		if hum.FloorMaterial ~= Enum.Material.Air and root.Position.Y > deadY + 100 then
			if now - lastSafeT > 0.5 then
				safeCF = root.CFrame
				lastSafeT = now
			end
		elseif safeCF and root.Position.Y < deadY + 60 then
			local char = getChar()
			if char then
				char:PivotTo(safeCF + Vector3.new(0, 5, 0))
				root.AssemblyLinearVelocity = Vector3.zero
			end
		end
	end

	if state.Gravity then workspace.Gravity = values.Gravity end

	if state.Sang and lightOrig then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.FogEnd = 1e6
		Lighting.Ambient = Color3.fromRGB(200, 200, 200)
		Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
		Lighting.GlobalShadows = false
	end
	if state.Time and timeOrig then
		Lighting.ClockTime = values.Time
	end

	if spectating then
		local c = cam()
		local th = spectating.Parent and spectating.Character and spectating.Character:FindFirstChildOfClass("Humanoid")
		if not th then
			stopSpectate()
		elseif c and c.CameraSubject ~= th then
			c.CameraSubject = th
		end
	end
end

local function clickWrapper() stepClick(stepDt) end
local function dodgeWrapper() dodgeTick(stepDt) end
local function fightWrapper() fightTick(stepDt) end

local function collectTick()
	if not state.AutoCollect or collecting then return end
	collectTimer += stepDt
	if collectTimer >= values.CollectEvery then
		collectTimer = 0
		task.spawn(runCollect)
	end
end

connect(RunService.Heartbeat, function(dt)
	frames += 1
	stepDt = math.min(dt, 0.1)
	safe("Heartbeat", heartbeatStep)
	safe("Dodge", dodgeWrapper, "Dodge")
	safe("Fight", fightWrapper, "AutoFight")
	safe("ObstacleJump", obstacleTick, "AutoJumpObs")
	safe("AutoClick", clickWrapper, "AutoClick")
	safe("CollectTick", collectTick, "AutoCollect")
end)

connect(RunService.Stepped, function()
	safe("Noclip", function()
		if not state.Noclip then return end
		for i = #charParts, 1, -1 do
			local part = charParts[i]
			if not part.Parent then
				table.remove(charParts, i)
			elseif part.CanCollide then
				ncOrig[part] = true
				part.CanCollide = false
			end
		end
	end, "Noclip")
end)

connect(UIS.InputBegan, function(i, gp)
	if os.clock() < ignoreInputUntil then return end
	if gp then return end
	if i.KeyCode == Enum.KeyCode.RightShift then
		toggleMenu()
	elseif i.KeyCode == Enum.KeyCode.F and setters.Fly then
		setters.Fly(not state.Fly)
	elseif i.KeyCode == Enum.KeyCode.N and setters.Noclip then
		setters.Noclip(not state.Noclip)
	elseif i.KeyCode == Enum.KeyCode.V and setters.Speed then
		setters.Speed(not state.Speed)
	elseif i.KeyCode == Enum.KeyCode.C and setters.AutoClick then
		setters.AutoClick(not state.AutoClick)
	elseif i.KeyCode == Enum.KeyCode.X and setters.Dodge then
		setters.Dodge(not state.Dodge)
	elseif i.KeyCode == Enum.KeyCode.G and setters.AutoFight then
		setters.AutoFight(not state.AutoFight)
	elseif i.KeyCode == Enum.KeyCode.B then
		if not collecting and not isBlocked("AutoCollect") then task.spawn(runCollect) end
	elseif state.ClickTP and i.UserInputType == Enum.UserInputType.MouseButton1
		and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
		local c = cam()
		if not c then return end
		local m = UIS:GetMouseLocation()
		raycastTeleport(c:ViewportPointToRay(m.X, m.Y))
	end
end)

connect(UIS.JumpRequest, function()
	if not state.InfJump then return end
	local hum = getHum()
	if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

connect(UIS.TouchTapInWorld, function(pos, processed)
	if processed or not state.ClickTP then return end
	local c = cam()
	if not c then return end
	raycastTeleport(c:ScreenPointToRay(pos.X, pos.Y))
end)

connect(player.Idled, function()
	if not state.AntiAFK then return end
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.zero)
	end)
end)

local function onCharacter(char)
	charInfo.checked = false
	local hum = char:WaitForChild("Humanoid", 10)
	local rootPart = char:WaitForChild("HumanoidRootPart", 10)
	if not alive then return end
	defaults.speedOn = false
	defaults.jumpOn = false
	captureDefaults()
	charInfo.hum = hum ~= nil
	charInfo.root = rootPart ~= nil
	charInfo.checked = true
	table.clear(ncOrig)
	refreshFilters()
	rebuildCharParts(char)
	if hum then
		table.insert(charConns, hum.Died:Connect(function()
			cancelCollect = true
			dashDir = nil
			threatCount = 0
			fightTarget = nil
			chasing = false
		end))
	end
	safeCF = nil
	targetCache = false
	dashDir = nil
	lastDodge = 0
	fightTarget = nil
	autoRotateHeld = false
	chasing = false
	stopSpectate()
	if state.Fly then startFly() end
	task.delay(1, function()
		if alive and scanSkills then pcall(scanSkills) end
	end)
end
connect(player.CharacterAdded, onCharacter)
refreshFilters()
if player.Character then task.spawn(onCharacter, player.Character) end

connect(Players.PlayerAdded, function() task.defer(rebuildList) end)
connect(Players.PlayerRemoving, function(p)
	destroyVisual(p)
	destroyTracer(p)
	if spectating == p then stopSpectate() end
	task.defer(rebuildList)
end)

task.spawn(function()
	local last = os.clock()
	while gui.Parent do
		task.wait(0.5)
		safe("Caps", evalCaps)
		local now = os.clock()
		local fps = math.floor(frames / math.max(now - last, 0.001) + 0.5)
		frames = 0
		last = now
		local ok, ping = pcall(function()
			return math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
		end)
		local root = getRoot()
		local posText = root and string.format("X %d  Y %d  Z %d",
			root.Position.X, root.Position.Y, root.Position.Z) or "X --  Y --  Z --"
		infoLbl.Text = "FPS " .. fps .. "  |  Ping " .. (ok and (ping .. " ms") or "--") .. "\n" .. posText

		local char = getChar()
		local tool = char and char:FindFirstChildOfClass("Tool")
		local targetText = state.SmartClick and (targetCache and "yes" or "no") or "off"
		statusLbl.Text = "Tool: " .. (tool and tool.Name or "none")
			.. "  |  Target: " .. targetText
			.. "  |  Click " .. (state.AutoClick and "ON" or "OFF")
			.. "\nCollect: " .. collectStatus
			.. "  |  Total: " .. collectCount
			.. "  |  " .. (state.AutoCollect and "ON" or "OFF")

		local cd = math.max(0, values.DodgeCooldown - (os.clock() - lastDodge))
		dodgeLbl.Text = "Threats: " .. threatCount
			.. "  |  " .. (cd > 0 and string.format("cooldown %.1fs", cd) or "ready")
			.. "\nDodged: " .. dodgeCount
			.. "  |  " .. (state.Dodge and "ON" or "OFF")

		local methods = (canKey() and "key" or "-")
			.. " / " .. (fsig and "signal" or "-")
			.. " / " .. (canMouse() and "mouse" or "-")
		fightLbl.Text = "Target: " .. fightName
			.. (fightTarget and string.format(" (%.0fm)", fightDist) or "")
			.. "  |  Kills: " .. fightKills
			.. "\nSkills: " .. #skills .. "  |  Tools: " .. toolCount
			.. "\nInput: " .. methods
			.. "  |  " .. (state.AutoFight and "ON" or "OFF")

		compatLbl.Text = "Prompt " .. mark(fpp) .. "  |  Click " .. mark(fclick) .. "  |  Touch " .. mark(ftouch)
			.. "\nSignal " .. mark(fsig) .. "  |  Key " .. mark(canKey()) .. "  |  Mouse " .. mark(canMouse())
			.. "\nN/A features: " .. blockedCount .. "  |  Other players: " .. math.max(#Players:GetPlayers() - 1, 0)

		if root then
			for p, btn in pairs(rowBtns) do
				if btn.Parent then
					local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
					if r then
						btn.Text = "TP: " .. p.DisplayName .. " [" .. math.floor((r.Position - root.Position).Magnitude) .. "m]"
					else
						btn.Text = "TP: " .. p.DisplayName
					end
				end
			end
		end
	end
end)

shared.MenuTongCleanup = function()
	alive = false
	cancelCollect = true
	dashDir = nil
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	table.clear(conns)
	for _, c in ipairs(charConns) do pcall(function() c:Disconnect() end) end
	table.clear(charConns)
	pcall(function() RunService:UnbindFromRenderStep(aimName) end)

	state.Noclip = false
	state.AutoClick = false
	state.AutoCollect = false
	state.Dodge = false
	state.AutoJumpObs = false
	state.AutoFight = false
	fightTarget = nil
	releaseRotate()
	local h0, r0 = getHum(), getRoot()
	if chasing and h0 and r0 then h0:MoveTo(r0.Position) end
	restoreNoclip()
	stopFly()
	stopSpectate()
	setTime(false)
	setSang(false)
	setFOV(false)
	setGravity(false)
	setZoom(false)
	setFPS(false)

	local hum = getHum()
	if hum then
		if defaults.speedOn then hum.WalkSpeed = defaults.Walk or 16 end
		if defaults.jumpOn then
			if defaults.UseJP ~= nil then hum.UseJumpPower = defaults.UseJP end
			if defaults.JP then hum.JumpPower = defaults.JP end
			if defaults.JH then hum.JumpHeight = defaults.JH end
		end
	end

	for p in pairs(visuals) do destroyVisual(p) end
	for p in pairs(tracers) do destroyTracer(p) end
	gui:Destroy()
	overlay:Destroy()
	shared.MenuTongCleanup = nil
end
