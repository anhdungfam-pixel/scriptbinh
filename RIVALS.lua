--[[ Made by Stizzyyy · https://rscripts.net/@Stizzyyy
     My scripts are ALWAYS free and keyless.
     If you find my features or code behind a key system, it's a stolen re-upload, not mine. ]]
local CHANGELOG = {
	{"2026-12-22", "Phát hành: hỗ trợ ngắm, tự bắn, ESP, cảnh báo, nhìn rõ, thẻ kẻ địch, người xem và tiện ích trận đấu."},
}
local function set3d(on) -- tắt 3D: Roblox hiện nền trắng sau menu nên đặt màn đen bên dưới
	local RunS3 = game:GetService("RunService") pcall(RunS3.Set3dRenderingEnabled, RunS3, on)
	local G = getgenv and getgenv() or _G
	if on then if G.StizzyyyBlack then pcall(G.StizzyyyBlack.Destroy, G.StizzyyyBlack) G.StizzyyyBlack = nil end return end
	if G.StizzyyyBlack and G.StizzyyyBlack.Parent then return end
	pcall(function()
		local ok, root = pcall(function() return gethui and gethui() end)
		local sg = Instance.new("ScreenGui") sg.Name = "StizzyyyBlack" sg.IgnoreGuiInset = true sg.ResetOnSpawn = false sg.DisplayOrder = -1
		local f = Instance.new("Frame") f.Size = UDim2.fromScale(1, 1) f.BackgroundColor3 = Color3.new(0, 0, 0) f.BorderSizePixel = 0 f.Parent = sg
		sg.Parent = ok and root or game:GetService("CoreGui") G.StizzyyyBlack = sg
	end)
end

if game.GameId ~= 6035872082 then return end -- chỉ dành cho RIVALS

local G = getgenv()
if G.RVH and G.RVH.Unload then pcall(G.RVH.Unload) end
local H = {conns = {}, draws = {}, insts = {}, alive = true}
G.RVH = H

local Players = game:GetService("Players")
local Run = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera
local HUI = (gethui and gethui()) or game:GetService("CoreGui")

local function conn(sig, f) local c = sig:Connect(f) H.conns[#H.conns + 1] = c return c end
local function newDraw(t, p) local d = Drawing.new(t) for k, v in pairs(p) do d[k] = v end H.draws[#H.draws + 1] = d return d end
local function inst(cls, p, parent) local i = Instance.new(cls) for k, v in pairs(p or {}) do i[k] = v end if parent then i.Parent = parent end return i end

----------------------------------------------------------------- settings / config
local S = {
	Aim = false, AimKey = "RMB", AimPart = "Closest", Priority = "Crosshair", Smooth = 0.4, MaxTurn = 500, React = 80, FOV = 110, ShowFOV = true, AimRange = 500,
	Sticky = true, WallCheck = true, Lead = true, Dummies = true,
	Trigger = false, TrigKey = "Always", TrigMode = "Tap", TrigDelay = 80, TrigJitter = 40, TrigRange = 500, TrigHead = false,
	AntiKatana = true, AutoDeflect = false, DeflectRange = 80,
	ESP = true, Box = true, Names = true, Health = true, Weapon = true, Distance = true, Level = false, Skeleton = false, Tracers = false, Arrows = true, ArrowRadius = 180,
	Chams = false, ChamsFill = 0.7, VisColor = true, ShowTeam = false, MaxDist = 1000, Alerts = true, LowHP = 40, ThrowESP = true,
	NoFlash = true, NoSmoke = true, Bright = false, NoFog = false, CustomTime = false, Time = 14,
	Crosshair = false, CrossShape = "Cross", CrossSize = 8, CrossGap = 4, Hitmarker = true, DmgNumbers = true, HitSound = false, HitVolume = 0.5,
	Card = true, SpecList = true, SpecNotify = true,
	AutoQueue = false, Queue = "1v1", AfterMatch = "Nothing", AutoRespawn = false,
	AutoVote = false, MapList = "", AutoBan = false, BanList = "", AutoPick = false, PickList = "",
	Notify = true,
}
local DEFAULTS = table.clone(S)

local DIR = "RivalsHub"
pcall(function() if not isfolder(DIR) then makefolder(DIR) end if not isfolder(DIR .. "/configs") then makefolder(DIR .. "/configs") end end)
local function readJSON(p) local ok, r = pcall(function() return Http:JSONDecode(readfile(p)) end) return ok and r or nil end
local function writeJSON(p, t) pcall(function() writefile(p, Http:JSONEncode(t)) end) end
local META = DIR .. "/meta.json"
local meta = readJSON(META) or {autoload = true}

----------------------------------------------------------------- helpers
local C = {}
local PRESETS = {
	{name = "Claude Glass",   bg = "141311", side = "1E1C1A", card = "2A2724", stroke = "4A453F", text = "F2EEE6", muted = "9A948A", primary = "D97757", secondary = "F2B880"},
	{name = "ChatGPT / Codex", bg = "0D0D0D", side = "171717", card = "212121", stroke = "3A3A3A", text = "ECECEC", muted = "8E8EA0", primary = "10A37F", secondary = "74AA9C"},
	{name = "Solara",         bg = "0E0B16", side = "161224", card = "201A33", stroke = "3B3157", text = "F1EEFA", muted = "A39BBF", primary = "9D5CFF", secondary = "5B8CFF"},
	{name = "Kính Tối",        bg = "1E1F22", side = "2B2D31", card = "313338", stroke = "45474E", text = "F2F3F5", muted = "B5BAC1", primary = "5865F2", secondary = "EB459E"},
	{name = "Netflix",        bg = "0B0B0B", side = "141414", card = "1F1F1F", stroke = "363636", text = "FFFFFF", muted = "B3B3B3", primary = "E50914", secondary = "B81D24"},
	{name = "Grok",           bg = "000000", side = "0A0A0A", card = "151515", stroke = "2F2F2F", text = "FFFFFF", muted = "8B8B8B", primary = "E7E9EA", secondary = "6E6E6E"},
}
local THEME_FILE = "StizzyyyUI.json"
local TH = {preset = "Claude Glass", glass = 20}
pcall(function() local t = Http:JSONDecode(readfile(THEME_FILE)) for k, v in pairs(t) do TH[k] = v end end)
TH.glass = math.clamp(tonumber(TH.glass) or 20, 20, 45)
local function presetOf(n) for _, p in ipairs(PRESETS) do if p.name == n then return p end end return PRESETS[1] end
local function hex(h) local ok, c = pcall(Color3.fromHex, tostring(h or "")) return ok and c or nil end
local function loadTheme()
	local p = presetOf(TH.preset)
	for _, k in ipairs({"bg", "side", "card", "stroke", "text", "muted"}) do C[k] = hex(p[k]) end
	C.clay = hex(TH.primary) or hex(p.primary)
	C.accent2 = hex(TH.secondary) or hex(p.secondary)
	C.primary, C.secondary = C.clay, C.accent2
end
loadTheme()
local WHITE = Color3.new(1, 1, 1)
local function face(w) return Font.new("rbxasset://fonts/families/Montserrat.json", w or Enum.FontWeight.Regular) end
local MED, SEMI, BOLD = Enum.FontWeight.Medium, Enum.FontWeight.SemiBold, Enum.FontWeight.Bold

local themed, painters = {}, {}
local function th(i, prop, role) themed[#themed + 1] = {i, prop, role} i[prop] = C[role] return i end
local function painter(f) painters[#painters + 1] = f f() return f end
local grads = {}
local function accentGrad(parent, rot)
	local g = inst("UIGradient", {Rotation = rot or 0, Color = ColorSequence.new(C.clay, C.accent2)}, parent)
	grads[#grads + 1] = g
	return g
end
local glassParts = {}
local function glassy(i, extra) glassParts[#glassParts + 1] = {i, extra or 0} i.BackgroundTransparency = math.clamp(TH.glass / 100 + (extra or 0), 0, 0.95) return i end

local Gui = inst("ScreenGui", {Name = "RVH" .. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50}, HUI)
H.insts[#H.insts + 1] = Gui
local function corner(p, r) inst("UICorner", {CornerRadius = r == "pill" and UDim.new(1, 0) or UDim.new(0, r or 8)}, p) end
local function stroke(p, c)
	local s = inst("UIStroke", {Color = c or C.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.25}, p)
	if not c then themed[#themed + 1] = {s, "Color", "stroke"} end
	return s
end
local function rim(p, t)
	return inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = t or 0.8}, p)
end
local function liquid(p, strong)
	p.BackgroundColor3 = WHITE
	glassy(p, strong and 0.74 or 0.82)
	local s = inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.2, 0.72), NumberSequenceKeypoint.new(0.5, 0.86),
		NumberSequenceKeypoint.new(0.8, 0.72), NumberSequenceKeypoint.new(1, 0.3)})}, s)
	local sheen = inst("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.45)})}, p)
	local shine = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -18, 0, 1), BackgroundTransparency = 0.45, ZIndex = p.ZIndex}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1)})}, shine)
	return s, shine, sheen
end
local function tween(i, t, props, style, dir) local tw = TS:Create(i, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props) tw:Play() return tw end
local function pressable(b)
	local sc = inst("UIScale", {}, b)
	b.MouseButton1Down:Connect(function() tween(sc, 0.08, {Scale = 0.96}) end)
	b.MouseButton1Up:Connect(function() tween(sc, 0.25, {Scale = 1}, Enum.EasingStyle.Back) end)
	b.MouseLeave:Connect(function() tween(sc, 0.2, {Scale = 1}) end)
end
local function divider(parent, pos, size, vertical)
	local d = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = pos, Size = size, BackgroundTransparency = 0.55}, parent)
	inst("UIGradient", {Rotation = vertical and 90 or 0, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1)})}, d)
	return d
end
local function dragify(handle, frame)
	local drag, start, pos
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, start, pos = true, i.Position, frame.Position end
	end)
	conn(UIS.InputChanged, function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - start
			frame.Position = UDim2.new(pos.X.Scale, pos.X.Offset + d.X, pos.Y.Scale, pos.Y.Offset + d.Y)
		end
	end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
end

----------------------------------------------------------------- window (dark glassmorphism)
local Win = inst("Frame", {Size = UDim2.fromOffset(620, 430), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0, Active = true, BackgroundColor3 = WHITE}, Gui)
glassy(Win)
corner(Win, 12) rim(Win, 0.72)
local winGrad = inst("UIGradient", {Rotation = 90}, Win)
painter(function() winGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, C.bg:Lerp(WHITE, 0.2)), ColorSequenceKeypoint.new(0.45, C.bg:Lerp(WHITE, 0.07)), ColorSequenceKeypoint.new(1, C.bg)}) end)
local Shadow = inst("ImageLabel", {Image = "rbxassetid://6015897843", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = 0.78, BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0}, Gui)
do
local function syncShadow()
	Shadow.Visible = Win.Visible
	Shadow.Position = UDim2.fromOffset(Win.AbsolutePosition.X - 22, Win.AbsolutePosition.Y - 14)
	Shadow.Size = UDim2.fromOffset(Win.AbsoluteSize.X + 44, Win.AbsoluteSize.Y + 44)
end
for _, p in ipairs({"AbsolutePosition", "AbsoluteSize", "Visible"}) do conn(Win:GetPropertyChangedSignal(p), syncShadow) end
task.defer(syncShadow)
end

local Top = inst("Frame", {Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1}, Win)
th(inst("TextLabel", {Text = "RIVALS Hub", FontFace = face(BOLD), TextSize = 19, BackgroundTransparency = 1,
	Position = UDim2.fromOffset(20, 30), Size = UDim2.new(0, 360, 0, 26), TextXAlignment = Enum.TextXAlignment.Left}, Top), "TextColor3", "text")
th(inst("TextLabel", {Text = UIS.KeyboardEnabled and "RightShift để ẩn · F6 tạm dừng" or "", FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -20, 0, 30), Size = UDim2.new(0, 240, 0, 26), TextXAlignment = Enum.TextXAlignment.Right}, Top), "TextColor3", "muted")
local WS = {parts = {}, sizes = {normal = Vector2.new(620, 430), big = Vector2.new(780, 540)}, mode = "normal", min = false, fit = 1, anim = false}
WS.parts[1] = divider(Win, UDim2.fromOffset(20, 66), UDim2.new(1, -40, 0, 1))
local fit = inst("UIScale", {}, Win)
local function refit()
	local v = workspace.CurrentCamera.ViewportSize
	local sz = WS.sizes[WS.mode]
	WS.fit = math.clamp(math.min((v.Y - 80) / sz.Y, (v.X - 20) / sz.X), 0.45, 1)
	if not WS.anim then fit.Scale = WS.fit end
end
refit() conn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), refit)
dragify(Top, Win)
do
	th(inst("TextLabel", {RichText = true, FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
		Text = '<font color="#FF5F57">●</font> ẩn   <font color="#FEBC2E">●</font> thu gọn   <font color="#28C840">●</font> phóng to',
		Position = UDim2.new(1, -20, 0, 8), Size = UDim2.new(0, 240, 0, 22), TextXAlignment = Enum.TextXAlignment.Right}, Top), "TextColor3", "muted")
	local dots, marks = {}, {}
	for i, col in ipairs({Color3.fromRGB(255, 95, 87), Color3.fromRGB(254, 188, 46), Color3.fromRGB(40, 200, 64)}) do
		local d = inst("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = col, BorderSizePixel = 0, Position = UDim2.fromOffset(16 + (i - 1) * 18, 14), Size = UDim2.fromOffset(12, 12)}, Top)
		corner(d, "pill")
		marks[i] = inst("TextLabel", {Text = ({"×", "–", "+"})[i], FontFace = face(BOLD), TextSize = 11, TextColor3 = Color3.new(0, 0, 0), TextTransparency = 1,
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, -1)}, d)
		pressable(d)
		dots[i] = d
	end
	local over = 0
	local function showMarks(on) for _, m in ipairs(marks) do tween(m, 0.15, {TextTransparency = on and 0.45 or 1}) end end
	for _, d in ipairs(dots) do
		d.MouseEnter:Connect(function() over += 1 showMarks(true) end)
		d.MouseLeave:Connect(function() over = math.max(0, over - 1) task.delay(0.05, function() if over == 0 then showMarks(false) end end) end)
	end
	local function setParts(on) for _, o in ipairs(WS.parts) do o.Visible = on end end
	local function resizeTo(size, keepTop)
		local old = Win.AbsoluteSize / math.max(fit.Scale, 0.01)
		local shift = keepTop and (size.Y - old.Y) / 2 * fit.Scale or 0
		tween(Win, 0.35, {Size = UDim2.fromOffset(size.X, size.Y), Position = Win.Position + UDim2.fromOffset(0, shift)})
	end
	dots[1].Activated:Connect(function() Win.Visible = false end)
	dots[2].Activated:Connect(function()
		WS.min = not WS.min
		local full = WS.sizes[WS.mode]
		if WS.min then
			setParts(false)
			resizeTo(Vector2.new(full.X, 64), true)
		else
			resizeTo(full, true)
			task.delay(0.22, function() if not WS.min then setParts(true) end end)
		end
	end)
	dots[3].Activated:Connect(function()
		WS.mode = WS.mode == "normal" and "big" or "normal"
		refit()
		if WS.min then WS.min = false task.delay(0.22, function() if not WS.min then setParts(true) end end) end
		resizeTo(WS.sizes[WS.mode], false)
		tween(fit, 0.35, {Scale = WS.fit})
	end)
end
do
local function openAnim()
	local pos = Win.Position
	WS.anim = true
	fit.Scale = WS.fit * 0.92
	Win.Position = pos + UDim2.fromOffset(0, 14)
	tween(fit, 0.32, {Scale = WS.fit}, Enum.EasingStyle.Back)
	tween(Win, 0.32, {Position = pos}).Completed:Connect(function() WS.anim = false end)
end
local ignoreVis = 0
local function setVis(v) if Win.Visible ~= v then ignoreVis += 1 Win.Visible = v end end
conn(Win:GetPropertyChangedSignal("Visible"), function()
	if ignoreVis > 0 then ignoreVis -= 1 return end
	if WS.anim then return end
	if Win.Visible then openAnim() return end
	WS.anim = true
	setVis(true)
	local pos = Win.Position
	tween(fit, 0.16, {Scale = WS.fit * 0.92}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	tween(Win, 0.16, {Position = pos + UDim2.fromOffset(0, 14)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Connect(function()
		setVis(false)
		Win.Position, fit.Scale = pos, WS.fit
		WS.anim = false
	end)
end)
task.defer(openAnim)end

local Tog = th(inst("TextButton", {Text = "≡", FontFace = face(SEMI), TextSize = 28, AutoButtonColor = false,
	Position = UDim2.new(0, 14, 0.5, -26), Size = UDim2.fromOffset(52, 52), Visible = UIS.TouchEnabled and not UIS.KeyboardEnabled}, Gui), "TextColor3", "text")
corner(Tog, "pill") liquid(Tog, true) pressable(Tog)
local togGlow = inst("UIStroke", {Color = C.clay, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, Tog)
themed[#themed + 1] = {togGlow, "Color", "clay"}
conn(Win:GetPropertyChangedSignal("Visible"), function() tween(togGlow, 0.3, {Transparency = Win.Visible and 1 or 0.3}) end)
dragify(Tog, Tog)
local togAt
Tog.InputBegan:Connect(function() togAt = Tog.AbsolutePosition end)
Tog.Activated:Connect(function() if togAt and (Tog.AbsolutePosition - togAt).Magnitude > 6 then return end Win.Visible = not Win.Visible end)
H.Tog = Tog

local Side = inst("ScrollingFrame", {Position = UDim2.fromOffset(0, 76), Size = UDim2.new(0, 164, 1, -150), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y}, Win)
th(Side, "ScrollBarImageColor3", "stroke")
inst("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, Side)
inst("UIPadding", {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}, Side)
th(inst("TextLabel", {Text = "MENU", FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = -1,
	TextXAlignment = Enum.TextXAlignment.Left}, Side), "TextColor3", "muted").TextTransparency = 0.1
WS.parts[#WS.parts + 1] = Side
WS.parts[#WS.parts + 1] = divider(Win, UDim2.fromOffset(170, 80), UDim2.new(0, 1, 1, -96), true)
WS.parts[#WS.parts + 1] = divider(Win, UDim2.new(0, 20, 1, -70), UDim2.fromOffset(130, 1))
do
local Acc = inst("Frame", {Position = UDim2.new(0, 16, 1, -62), Size = UDim2.fromOffset(150, 48), BackgroundTransparency = 1}, Win)
WS.parts[#WS.parts + 1] = Acc
local av = inst("ImageLabel", {BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(0, 5),
	Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(game:GetService("Players").LocalPlayer.UserId) .. "&w=48&h=48"}, Acc)
corner(av, "pill") rim(av, 0.35)
th(inst("TextLabel", {Text = game:GetService("Players").LocalPlayer.DisplayName, FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
	Position = UDim2.fromOffset(48, 7), Size = UDim2.new(1, -50, 0, 18), TextXAlignment = Enum.TextXAlignment.Left}, Acc), "TextColor3", "text")
th(inst("TextLabel", {Text = "@" .. game:GetService("Players").LocalPlayer.Name, FontFace = face(), TextSize = 10, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
	Position = UDim2.fromOffset(48, 25), Size = UDim2.new(1, -50, 0, 14), TextXAlignment = Enum.TextXAlignment.Left}, Acc), "TextColor3", "muted")
end
local Pages = inst("Frame", {Position = UDim2.fromOffset(184, 80), Size = UDim2.new(1, -198, 1, -94), BackgroundTransparency = 1}, Win)
WS.parts[#WS.parts + 1] = Pages

local UI = {refresh = {}, el = {}, repaint = {}}
local tabs = {}
local function paintTabs()
	for _, o in ipairs(tabs) do
		local on = o.page.Visible
		o.btn.TextColor3 = on and C.text or C.muted
		o.btn.FontFace = face(on and SEMI or MED)
		o.bar.Visible = on
		o.chev.Visible = on
	end
end
function UI.tab(name, order)
	local btn = inst("TextButton", {Text = name, FontFace = face(MED), TextSize = 13, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34),
		AutoButtonColor = false, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order or #tabs + 1}, Side)
	inst("UIPadding", {PaddingLeft = UDim.new(0, 8)}, btn)
	local bar = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -14, 0.5, 0), Size = UDim2.fromOffset(3, 22), Visible = false}, btn)
	accentGrad(bar, 90)
	local chev = th(inst("TextLabel", {Text = "›", FontFace = face(SEMI), TextSize = 18, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, -1),
		Size = UDim2.fromOffset(16, 20), Visible = false}, btn), "TextColor3", "text")
	local page = inst("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false}, Pages)
	th(page, "ScrollBarImageColor3", "stroke")
	inst("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, page)
	inst("UIPadding", {PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 9), PaddingBottom = UDim.new(0, 8), PaddingTop = UDim.new(0, 3)}, page)
	local t = setmetatable({page = page, btn = btn, bar = bar, chev = chev, n = 0}, {__index = UI.el})
	local function select()
		if page.Visible then return end
		for _, o in ipairs(tabs) do o.page.Visible = false end
		page.Visible = true
		paintTabs()
		page.Position = UDim2.fromOffset(0, 12)
		tween(page, 0.35, {Position = UDim2.new()})
		bar.Size = UDim2.fromOffset(3, 0)
		tween(bar, 0.3, {Size = UDim2.fromOffset(3, 22)}, Enum.EasingStyle.Back)
		chev.Position = UDim2.new(1, -8, 0.5, -1)
		tween(chev, 0.3, {Position = UDim2.new(1, 0, 0.5, -1)})
	end
	btn.MouseButton1Click:Connect(select)
	btn.MouseEnter:Connect(function() if not page.Visible then tween(btn, 0.15, {TextColor3 = C.text}) end end)
	btn.MouseLeave:Connect(function() if not page.Visible then tween(btn, 0.2, {TextColor3 = C.muted}) end end)
	tabs[#tabs + 1] = t
	if #tabs == 1 then select() else paintTabs() end
	return t
end

----------------------------------------------------------------- content (soft glassmorphism cards)
local function card(f)
	f.BackgroundColor3 = WHITE
	glassy(f, 0.22)
	corner(f, 14)
	rim(f, 0.9)
	local g = inst("UIGradient", {Rotation = 0}, f)
	painter(function() g.Color = ColorSequence.new(C.card:Lerp(C.clay, 0.16), C.card) end)
	f.MouseEnter:Connect(function() tween(f, 0.18, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.14, 0, 0.95)}) end)
	f.MouseLeave:Connect(function() tween(f, 0.25, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.22, 0, 0.95)}) end)
	return f
end
local function row(t, h)
	t.n += 1
	return card(inst("Frame", {Size = UDim2.new(1, 0, 0, h or 40), BorderSizePixel = 0, LayoutOrder = t.n}, t.page))
end
local function lbl(parent, text)
	return th(inst("TextLabel", {Text = text, FontFace = face(MED), TextSize = 13, BackgroundTransparency = 1,
		Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -32, 1, 0), TextXAlignment = Enum.TextXAlignment.Left}, parent), "TextColor3", "text")
end
function UI.el:section(text)
	self.n += 1
	local l = th(inst("TextLabel", {Text = string.upper(text), FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 24), TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = self.n}, self.page), "TextColor3", "muted")
	inst("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 8)}, l)
end
local function desc(f, l, text, rightPad)
	if not text then return end
	l.Position, l.Size = UDim2.fromOffset(16, 7), UDim2.new(1, -rightPad, 0, 18)
	th(inst("TextLabel", {Text = text, FontFace = face(), TextSize = 11, BackgroundTransparency = 1, TextWrapped = true,
		Position = UDim2.fromOffset(16, 26), Size = UDim2.new(1, -rightPad, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, f), "TextColor3", "muted")
	f.AutomaticSize = Enum.AutomaticSize.Y
	inst("UIPadding", {PaddingBottom = UDim.new(0, 10)}, f)
end
function UI.el:toggle(text, key, cb, d)
	local f = row(self, d and 58) desc(f, lbl(f, text), d, 78)
	local sw = inst("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(42, 24), BorderSizePixel = 0}, f)
	if d then sw.AnchorPoint, sw.Position = Vector2.new(1, 0), UDim2.new(1, -16, 0, 9) end
	corner(sw, "pill")
	local edge, shine, sheen = liquid(sw)
	local g = accentGrad(sw, 0)
	local glow = inst("UIStroke", {Color = C.clay, Thickness = 3, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, sw)
	themed[#themed + 1] = {glow, "Color", "clay"}
	local knob = inst("Frame", {AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2}, sw)
	corner(knob, "pill")
	local first = true
	local function paint()
		local on = S[key]
		sheen.Enabled, g.Enabled, edge.Enabled, shine.Visible = not on, on, not on, not on
		local t = first and 0 or 0.22
		tween(sw, t, {BackgroundTransparency = on and 0 or math.clamp(TH.glass / 100 + 0.82, 0, 0.95)})
		tween(glow, t + 0.1, {Transparency = on and 0.6 or 1})
		if not first then
			tween(knob, 0.1, {Size = UDim2.fromOffset(24, 18)}).Completed:Connect(function() tween(knob, 0.18, {Size = UDim2.fromOffset(18, 18)}) end)
		end
		tween(knob, t + 0.06, {Position = on and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)})
		first = false
	end
	inst("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}, f).MouseButton1Click:Connect(function()
		S[key] = not S[key] paint() if cb then cb(S[key]) end
	end)
	paint()
	UI.refresh[#UI.refresh + 1] = function() paint() if cb then cb(S[key]) end end
	UI.repaint[#UI.repaint + 1] = paint
end
function UI.el:slider(text, key, min, max, step, cb, d, store)
	store = store or S
	local dy = d and 26 or 0
	local f = row(self, 56 + dy)
	local l = lbl(f, text) l.Size = UDim2.new(1, -32, 0, 32)
	desc(f, l, d, 100)
	local val = th(inst("TextLabel", {FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -16, 0, 0), Size = UDim2.fromOffset(80, 32), TextXAlignment = Enum.TextXAlignment.Right}, f), "TextColor3", "text")
	local bar = inst("Frame", {Position = UDim2.new(0, 16, 0, 38 + dy), Size = UDim2.new(1, -32, 0, 4), BackgroundColor3 = WHITE, BackgroundTransparency = 0.86, BorderSizePixel = 0}, f)
	corner(bar, "pill")
	local fill = inst("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0}, bar)
	corner(fill, "pill") accentGrad(fill, 0)
	local knob = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = WHITE, BorderSizePixel = 0}, fill)
	corner(knob, "pill")
	themed[#themed + 1] = {inst("UIStroke", {Color = C.clay, Thickness = 3, Transparency = 0.55}, knob), "Color", "clay"}
	local hit = inst("TextButton", {Text = "", BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 28 + dy), Size = UDim2.new(1, -16, 0, 22)}, f)
	local function paint() fill.Size = UDim2.fromScale(math.clamp((store[key] - min) / (max - min), 0, 1), 1) val.Text = tostring(store[key]) end
	local dragging = false
	local function set(x)
		local a = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		local v = math.floor((min + (max - min) * a) / step + 0.5) * step
		if step < 1 then v = tonumber(string.format("%.2f", v)) end
		store[key] = v paint() if cb then cb(v) end
	end
	hit.MouseButton1Down:Connect(function(x) dragging = true set(x) end)
	conn(UIS.InputChanged, function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then set(i.Position.X) end end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
	paint()
	UI.refresh[#UI.refresh + 1] = paint
	return paint
end
function UI.el:choice(text, key, opts, cb, d, store)
	store = store or S
	local f = row(self, d and 58) desc(f, lbl(f, text), d, 156)
	local b = th(inst("TextButton", {FontFace = face(MED), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(132, 26), AutoButtonColor = false}, f), "TextColor3", "text")
	if d then b.AnchorPoint, b.Position = Vector2.new(1, 0), UDim2.new(1, -14, 0, 8) end
	corner(b, "pill") liquid(b) pressable(b)
	local function paint() b.Text = tostring(store[key]) .. "  ›" end
	b.MouseButton1Click:Connect(function()
		local i = table.find(opts, store[key]) or 0
		store[key] = opts[i % #opts + 1] paint() if cb then cb(store[key]) end
	end)
	paint()
	UI.refresh[#UI.refresh + 1] = paint
	return paint
end
function UI.el:button(text, fn, d)
	self.n += 1
	local b = th(inst("TextButton", {Text = d and (text .. "\n<font size=\"11\" transparency=\"0.4\">" .. d:gsub("<(%s)", "&lt;%1") .. "</font>") or text, RichText = true, FontFace = face(SEMI),
		TextSize = 13, Size = UDim2.new(1, 0, 0, d and 50 or 38), AutoButtonColor = false, LayoutOrder = self.n}, self.page), "TextColor3", "text")
	corner(b, "pill")
	liquid(b, true) pressable(b)
	b.MouseEnter:Connect(function() tween(b, 0.18, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.62, 0, 0.95)}) end)
	b.MouseLeave:Connect(function() tween(b, 0.25, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.74, 0, 0.95)}) end)
	b.MouseButton1Click:Connect(function() task.spawn(fn) end)
	return b
end
function UI.el:input(text, placeholder, cb)
	local f = row(self) lbl(f, text)
	local box = th(th(inst("TextBox", {PlaceholderText = placeholder, Text = "", FontFace = face(MED), TextSize = 12,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(170, 26), ClearTextOnFocus = false}, f), "TextColor3", "text"), "PlaceholderColor3", "muted")
	corner(box, "pill") liquid(box)
	box.FocusLost:Connect(function(enter) if cb then cb(box.Text, enter) end end)
	return box
end
function UI.el:label(text)
	self.n += 1
	local f = card(inst("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = self.n}, self.page))
	inst("UIPadding", {PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)}, f)
	local l = th(inst("TextLabel", {Text = text, RichText = true, FontFace = face(), TextSize = 13, BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LineHeight = 1.2}, f), "TextColor3", "text")
	return function(s) l.Text = s end
end
function UI.el:list(h)
	local f = row(self, h)
	local sc = th(inst("ScrollingFrame", {Size = UDim2.new(1, -10, 1, -10), Position = UDim2.fromOffset(5, 5), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, f), "ScrollBarImageColor3", "stroke")
	inst("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, sc)
	return sc
end
local function listItem(sc, text, btnText, fn, order)
	local f = inst("Frame", {Size = UDim2.new(1, -6, 0, 32), BorderSizePixel = 0, LayoutOrder = order or 0, BackgroundColor3 = WHITE, BackgroundTransparency = 0.94}, sc)
	corner(f, 12)
	th(inst("TextLabel", {Text = text, FontFace = face(), TextSize = 12, BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -100, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f), "TextColor3", "text")
	if btnText then
		local b = th(inst("TextButton", {Text = btnText, FontFace = face(SEMI), TextSize = 12, BackgroundColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(80, 24), AutoButtonColor = true}, f), "TextColor3", "bg")
		corner(b, "pill") accentGrad(b, 0)
		b.MouseButton1Click:Connect(function() task.spawn(fn) end)
	end
	return f
end

----------------------------------------------------------------- notifications (soft glass cards)
local Toasts = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 70), Size = UDim2.fromOffset(420, 500), BackgroundTransparency = 1}, Gui)
inst("UIListLayout", {Padding = UDim.new(0, 10), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, Toasts)
local toastN = 0
local function toastCard(title, text, col)
	toastN += 1
	local holder = inst("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = -toastN}, Toasts)
	local f = inst("Frame", {Size = UDim2.new(1, 0, 0, 0), Position = UDim2.fromOffset(0, -20), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0}, holder)
	corner(f, 18) local st = rim(f, 0.82)
	inst("UIGradient", {Rotation = 90, Color = ColorSequence.new(C.bg:Lerp(WHITE, 0.14), C.bg)}, f)
	inst("UIPadding", {PaddingTop = UDim.new(0, 13), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 44), PaddingRight = UDim.new(0, 18)}, f)
	local dot = inst("Frame", {Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(-26, 5), BackgroundColor3 = col or C.clay, BorderSizePixel = 0}, f)
	corner(dot, "pill")
	inst("UIStroke", {Color = col or C.clay, Thickness = 3, Transparency = 0.6}, dot)
	local lbl = inst("TextLabel", {Text = "<b>" .. title .. "</b>\n" .. text, RichText = true, FontFace = face(), TextSize = 17, LineHeight = 1.1, TextColor3 = C.text, BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, f)
	tween(f, 0.4, {Position = UDim2.new(), BackgroundTransparency = math.clamp(TH.glass / 100, 0, 0.6)}, Enum.EasingStyle.Back)
	local closed = false
	local function close()
		if closed then return end closed = true
		tween(f, 0.3, {Position = UDim2.fromOffset(0, -20), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		for _, x in ipairs(f:GetDescendants()) do
			if x:IsA("TextLabel") then tween(x, 0.25, {TextTransparency = 1}) elseif x:IsA("UIStroke") then tween(x, 0.25, {Transparency = 1}) elseif x:IsA("Frame") then tween(x, 0.25, {BackgroundTransparency = 1}) end
		end
		task.delay(0.35, function() if holder.Parent then holder:Destroy() end end)
	end
	return lbl, close, st
end
local function notify(title, text, col)
	if not S.Notify then return end
	local _, close = toastCard(title, text, col)
	task.delay(5, close)
end

----------------------------------------------------------------- trackers / panels the hub adds itself
do
local libOwn = {[Win] = true, [Shadow] = true, [Tog] = true, [Toasts] = true}
local MONT = "rbxasset://fonts/families/Montserrat.json"
local function glassify(o)
	if libOwn[o] or not o:IsA("GuiObject") or o:GetAttribute("NoGlass") or o:GetAttribute("Glassed") then return end
	o:SetAttribute("Glassed", true)
	local function refont(d)
		if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then pcall(function() d.FontFace = Font.new(MONT, d.FontFace.Weight, d.FontFace.Style) end) end
	end
	refont(o)
	for _, d in ipairs(o:GetDescendants()) do refont(d) end
	o.DescendantAdded:Connect(function(d) task.defer(refont, d) end)
	if o.BackgroundTransparency >= 0.95 then return end
	o.BackgroundColor3 = WHITE
	glassy(o, 0.04)
	if o:IsA("Frame") then
		local g = inst("UIGradient", {Rotation = 90}, o)
		painter(function() g.Color = ColorSequence.new(C.bg:Lerp(WHITE, 0.16), C.bg) end)
	else
		painter(function() o.BackgroundColor3 = C.bg:Lerp(WHITE, 0.1) end)
	end
	local c = o:FindFirstChildOfClass("UICorner")
	if c then c.CornerRadius = UDim.new(0, 14) else corner(o, 14) end
	for _, s in ipairs(o:GetChildren()) do if s:IsA("UIStroke") then s:Destroy() end end
	rim(o, 0.8)
end
conn(Gui.ChildAdded, function(c) task.defer(glassify, c) end)
task.defer(function() for _, c in ipairs(Gui:GetChildren()) do glassify(c) end end)
end

----------------------------------------------------------------- theme tab (always the last tab)
local function applyTheme()
	loadTheme()
	for _, t in ipairs(themed) do pcall(function() t[1][t[2]] = C[t[3]] end) end
	for _, g in ipairs(grads) do g.Color = ColorSequence.new(C.clay, C.accent2) end
	for _, gp in ipairs(glassParts) do gp[1].BackgroundTransparency = math.clamp(TH.glass / 100 + gp[2], 0, 0.95) end
	for _, f in ipairs(painters) do pcall(f) end
	paintTabs()
	for _, f in ipairs(UI.repaint) do pcall(f) end
	pcall(function() writefile(THEME_FILE, Http:JSONEncode(TH)) end)
end
H.applyTheme = applyTheme
task.defer(function()
	local T = UI.tab("Giao diện", 999)
	T:section("Bộ màu")
	local names = {} for _, p in ipairs(PRESETS) do names[#names + 1] = p.name end
	local repaintPickers = {}
	T:choice("Chủ đề", "preset", names, function()
		TH.primary, TH.secondary = nil, nil
		applyTheme()
		for _, f in ipairs(repaintPickers) do f() end
	end, "Dùng chung cho mọi hub của tôi: chọn một lần là áp dụng.", TH)
	T:slider("Độ trong kính (%)", "glass", 20, 45, 1, function() applyTheme() end, nil, TH)
	local function picker(label, key)
		T:section(label)
		local hsv = {}
		local function cur() return key == "primary" and C.clay or C.accent2 end
		local function readHSV() local h, s, v = cur():ToHSV() hsv.h, hsv.s, hsv.v = math.floor(h * 360 + 0.5), math.floor(s * 100 + 0.5), math.floor(v * 100 + 0.5) end
		readHSV()
		local f = row(T, 40)
		lbl(f, "Màu sắc")
		local sw = inst("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(48, 24), BorderSizePixel = 0, BackgroundColor3 = cur()}, f)
		corner(sw, "pill") rim(sw, 0.55)
		local box = th(inst("TextBox", {Text = "", FontFace = face(MED), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -70, 0.5, 0),
			Size = UDim2.fromOffset(88, 24), ClearTextOnFocus = false}, f), "TextColor3", "text")
		corner(box, "pill") liquid(box)
		local paints = {}
		local function push(c)
			TH[key] = c:ToHex()
			applyTheme()
			sw.BackgroundColor3 = c
			box.Text = "#" .. c:ToHex():upper()
		end
		local function fromHSV() push(Color3.fromHSV(hsv.h / 360, hsv.s / 100, hsv.v / 100)) end
		paints[#paints + 1] = T:slider("Tông màu (Hue)", "h", 0, 360, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Độ bão hòa", "s", 0, 100, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Độ sáng", "v", 0, 100, 1, fromHSV, nil, hsv)
		box.FocusLost:Connect(function() local c = hex((box.Text:gsub("#", ""))) if c then push(c) readHSV() for _, p in ipairs(paints) do p() end end end)
		local function repaint() readHSV() for _, p in ipairs(paints) do p() end sw.BackgroundColor3 = cur() box.Text = "#" .. cur():ToHex():upper() end
		repaint()
		repaintPickers[#repaintPickers + 1] = repaint
	end
	picker("Màu chính", "primary")
	picker("Màu phụ", "secondary")
	T:button("Đặt lại màu mặc định", function() TH.primary, TH.secondary = nil, nil applyTheme() for _, f in ipairs(repaintPickers) do f() end end)
	paintTabs()
end)

----------------------------------------------------------------- config
local function cfgPath(n) return DIR .. "/configs/" .. n .. ".json" end
local function applyConfig(t)
	for k, v in pairs(t or {}) do if S[k] ~= nil and type(v) == type(S[k]) then S[k] = v end end
	for _, f in ipairs(UI.refresh) do pcall(f) end
end
local function saveConfig(n)
	if not n or n == "" then n = "default" end
	n = n:gsub("[^%w_%- ]", "")
	writeJSON(cfgPath(n), S)
	meta.latest = n writeJSON(META, meta)
	notify("Cấu hình", "Đã lưu \"" .. n .. "\"", C.clay)
end
local function loadConfig(n)
	local t = readJSON(cfgPath(n))
	if not t then notify("Cấu hình", "Không thể đọc \"" .. n .. "\"", C.muted) return end
	applyConfig(t)
	meta.latest = n writeJSON(META, meta)
	notify("Cấu hình", "Đã tải \"" .. n .. "\"", C.clay)
end
local function listConfigs()
	local out = {}
	for _, f in ipairs(listfiles(DIR .. "/configs")) do local n = f:match("([^/\\]+)%.json$") if n then out[#out + 1] = n end end
	table.sort(out)
	return out
end

----------------------------------------------------------------- hub body
local function HubBody()
local RS = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Remotes = RS:WaitForChild("Remotes")
local HUB_PLACE = 17625359962
local B = {weapons = {}, targets = {}, hits = 0}
H.B, H.S = B, S
local CAN_MOVE = mousemoverel ~= nil
local CAN_CLICK = mouse1press ~= nil and mouse1release ~= nil
local focused = isrbxactive or function() return true end
local WEAK = "Cần executor mạnh hơn"
local function hexc(r, g, b) return Color3.fromRGB(r, g, b) end
local RED, ORANGE, GREEN, GREY, BLUE = hexc(255, 70, 70), hexc(255, 170, 60), hexc(90, 220, 130), hexc(225, 225, 225), hexc(90, 170, 255)

----------------------------------------------------------------- weapon data (read only, on its own thread)
local anim, items = {}, {}
task.spawn(function()
	B.dataOk, B.dataErr = pcall(function()
		local IL, AL = require(RS.Modules.ItemLibrary), require(RS.Modules.AnimationLibrary)
		for n, v in pairs(IL.Items) do
			items[n] = {class = v.Class, kind = v.Type, proj = v.IsProjectile and v.ProjectileSpeed or nil, grav = v.IsProjectile and v.ProjectileGravity or 0}
		end
		for _, v in pairs(IL.ViewModels) do
			if type(v) == "table" and type(v.Animations) == "table" then
				for key, name in pairs(v.Animations) do
					local state = tostring(key):find("^Deflect") and "deflect" or (tostring(key):find("^Reload") or tostring(key):find("^EmptyReload")) and "reload"
					local info = state and type(name) == "string" and AL.Info[name]
					local id = info and tostring(info.AnimationID):match("%d+")
					if id then anim[id] = state end
				end
			end
		end
	end)
end)

----------------------------------------------------------------- who is who
local function env(i) return i:GetAttribute("EnvironmentID") end
local function team(p) return p:GetAttribute("TeamID") end
local function inDuel() return team(LP) ~= nil and env(LP) ~= nil end
local function sameDuel(p) return team(p) ~= nil and env(p) ~= nil and env(p) == env(LP) end
local function readWeapons()
	local w, vm = {}, workspace:FindFirstChild("ViewModels")
	if vm then
		local function take(m)
			local who, item, skin = m.Name:match("^(.-) %- (.-) %- (.+)$")
			if who then w[who] = {item = item, skin = skin, model = m} end
		end
		for _, m in ipairs(vm:GetChildren()) do
			if m.Name == "FirstPerson" then for _, c in ipairs(m:GetChildren()) do take(c) end else take(m) end
		end
	end
	B.weapons = w
end
local function weaponState(name)
	local w = B.weapons[name]
	local ac = w and w.model and w.model:FindFirstChildOfClass("AnimationController")
	local an = ac and ac:FindFirstChildOfClass("Animator")
	if not an then return end
	local found
	for _, t in ipairs(an:GetPlayingAnimationTracks()) do
		local a = t.Animation
		local st = a and anim[a.AnimationId:match("%d+") or ""]
		if st == "deflect" then return st end
		found = found or st
	end
	return found
end

local losP = RaycastParams.new() losP.FilterType = Enum.RaycastFilterType.Exclude
local function baseIgnore()
	local t = {Cam, workspace:FindFirstChild("ViewModels")}
	for _, p in ipairs(Players:GetPlayers()) do if p.Character then t[#t + 1] = p.Character end end
	return t
end
local ignoreList, ignoreAt = {}, 0
local function canSee(t)
	if os.clock() - ignoreAt > 1 then ignoreList, ignoreAt = baseIgnore(), os.clock() end
	local ig = table.clone(ignoreList)
	ig[#ig + 1] = t.model
	local from = Cam.CFrame.Position
	for _, part in ipairs({t.head, t.root}) do
		local n = #ig
		for _ = 1, 6 do
			losP.FilterDescendantsInstances = ig
			local r = workspace:Raycast(from, part.Position - from, losP)
			if not r then return true end
			if r.Instance.Transparency >= 0.9 or not r.Instance.CanCollide then ig[#ig + 1] = r.Instance else break end
		end
		for i = #ig, n + 1, -1 do ig[i] = nil end
	end
	return false
end

local function readTargets()
	local out = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LP and sameDuel(p) then
			local c = p.Character
			local hum, root, head = c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChild("Head")
			if hum and root and head then
				out[#out + 1] = {key = p, p = p, model = c, hum = hum, root = root, head = head, enemy = inDuel() and team(p) ~= team(LP), name = p.DisplayName, user = p.Name}
			end
		end
	end
	local range = S.Dummies and workspace:FindFirstChild("ShootingRangeEntities")
	if range and env(LP) then
		for _, m in ipairs(range:GetChildren()) do
			local hum = m:FindFirstChildOfClass("Humanoid")
			local root, head = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChild("Head")
			if hum and root and head and env(m) == env(LP) and (root.Position - Cam.CFrame.Position).Magnitude < 400 then
				out[#out + 1] = {key = m, model = m, hum = hum, root = root, head = head, enemy = true, dummy = true, name = m.Name}
			end
		end
	end
	for _, t in ipairs(out) do
		t.seen = canSee(t)
		t.state = t.user and weaponState(t.user) or nil
		local w = t.user and B.weapons[t.user]
		t.weapon = w and w.item
	end
	B.targets = out
end
local function alive(t) return t.hum.Parent ~= nil and t.hum.Health > 0 and t.model:IsDescendantOf(workspace) end
local function targetable(t) return t.enemy and alive(t) and not t.model:FindFirstChildOfClass("ForceField") end
local function center() return UIS.MouseBehavior == Enum.MouseBehavior.LockCenter and Cam.ViewportSize / 2 or UIS:GetMouseLocation() end
local function menuOpen() return Win.Visible end

task.spawn(function()
	while H.alive do
		local ok, e = pcall(function() readWeapons() readTargets() end)
		if not ok then B.err = tostring(e) end
		task.wait(0.1)
	end
end)

----------------------------------------------------------------- aim assist
local function partOf(t)
	if S.AimPart == "Head" then return t.head end
	if S.AimPart == "Chest" then return t.model:FindFirstChild("UpperTorso") or t.root end
	local best, bd
	for _, n in ipairs({"Head", "UpperTorso", "LowerTorso"}) do
		local q = t.model:FindFirstChild(n)
		if q then
			local s, on = Cam:WorldToViewportPoint(q.Position)
			local d = (Vector2.new(s.X, s.Y) - center()).Magnitude
			if on and (not bd or d < bd) then best, bd = q, d end
		end
	end
	return best or t.root
end
local function ping() local ok, v = pcall(LP.GetNetworkPing, LP) return ok and v or 0.05 end
local function aimPos(t, part)
	local pos = part.Position
	local mine = B.weapons[LP.Name]
	local it = S.Lead and mine and items[mine.item]
	if it and it.proj then
		local time = (pos - Cam.CFrame.Position).Magnitude / it.proj + ping()
		local v = t.root.AssemblyLinearVelocity
		pos += Vector3.new(v.X, math.clamp(v.Y, -30, 30) * 0.5, v.Z) * time + Vector3.new(0, 0.5 * workspace.Gravity * it.grav * time * time, 0)
	end
	return pos
end
local function screenDist(t)
	local q = partOf(t)
	local s, on = Cam:WorldToViewportPoint(q.Position)
	return on and (Vector2.new(s.X, s.Y) - center()).Magnitude or math.huge
end
local function pick()
	local best, bs
	for _, t in ipairs(B.targets) do
		if targetable(t) and (t.seen or not S.WallCheck) and not (S.AntiKatana and t.state == "deflect") then
			local d, dist = screenDist(t), (t.root.Position - Cam.CFrame.Position).Magnitude
			if d <= S.FOV and dist <= S.AimRange then
				local score = S.Priority == "Distance" and dist or S.Priority == "Health" and t.hum.Health or d
				if not bs or score < bs then best, bs = t, score end
			end
		end
	end
	return best
end
local function held(k)
	if k == "Always" then return true end
	if k == "RMB" then return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) end
	if k == "LMB" then return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) end
	return UIS:IsKeyDown(Enum.KeyCode[k] or Enum.KeyCode.LeftAlt)
end
local function yawPitch(v) return math.atan2(-v.X, -v.Z), math.asin(math.clamp(v.Y, -1, 1)) end
local function wrapA(a) return (a + math.pi) % (2 * math.pi) - math.pi end

local lockKey, lockAt, carry = nil, 0, Vector2.zero
B.scale = 0.003
local winSent, winSeen, winT, lastYaw = 0, 0, 0, nil
local function current()
	for _, t in ipairs(B.targets) do if t.key == lockKey then return t end end
end
local aimStep = "RVH_Aim" .. math.random(1e5, 1e6)
Run:BindToRenderStep(aimStep, Enum.RenderPriority.Last.Value, function(dt)
	Cam = workspace.CurrentCamera or Cam
	local yaw, pitch = yawPitch(Cam.CFrame.LookVector)
	if lastYaw then winSeen += wrapA(yaw - lastYaw) end
	lastYaw = yaw
	winT += dt
	if winT >= 0.15 then
		if math.abs(winSent) >= 12 then
			local r = -winSeen / winSent
			if r > 0.0001 and r < 0.03 then B.scale += (r - B.scale) * 0.3 end
		end
		winSent, winSeen, winT = 0, 0, 0
	end
	if not (S.Aim and CAN_MOVE and held(S.AimKey) and focused()) or menuOpen() then lockKey, B.lock, carry = nil, nil, Vector2.zero return end
	local t = S.Sticky and current()
	if t and not (targetable(t) and (t.seen or not S.WallCheck) and screenDist(t) <= S.FOV * 1.5) then t = nil end
	if t and S.AntiKatana and t.state == "deflect" then return end
	t = t or pick()
	if not t then lockKey, B.lock = nil, nil return end
	if t.key ~= lockKey then lockKey, lockAt, carry = t.key, os.clock(), Vector2.zero end
	B.lock = t
	if os.clock() - lockAt < S.React / 1000 then return end
	local goal = aimPos(t, partOf(t))
	local a = 1 - math.exp(-dt / (0.015 + S.Smooth * 0.35))
	local mv
	if UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then
		local gy, gp = yawPitch((goal - Cam.CFrame.Position).Unit)
		local dy, dp = wrapA(gy - yaw) * a, (gp - pitch) * a
		local cap = math.rad(S.MaxTurn) * dt
		local len = math.sqrt(dy * dy + dp * dp)
		if len > cap then dy, dp = dy * cap / len, dp * cap / len end
		mv = Vector2.new(-dy / B.scale, -dp / B.scale)
	else
		local s, on = Cam:WorldToViewportPoint(goal)
		if not on then return end
		mv = (Vector2.new(s.X, s.Y) - center()) * a
	end
	mv += carry
	local mx, my = math.clamp(math.round(mv.X), -400, 400), math.clamp(math.round(mv.Y), -400, 400)
	carry = Vector2.new(math.clamp(mv.X - mx, -1, 1), math.clamp(mv.Y - my, -1, 1))
	if mx ~= 0 or my ~= 0 then mousemoverel(mx, my) winSent += mx end
end)

----------------------------------------------------------------- triggerbot
local pressing, onSince, tapAt, shotAt = false, nil, 0, 0
local function release() if pressing then pressing = false pcall(mouse1release) end end
H.release = release
local trigP = RaycastParams.new() trigP.FilterType = Enum.RaycastFilterType.Exclude
local function underAim()
	local c = center()
	local ray = Cam:ViewportPointToRay(c.X, c.Y)
	local ig = {Cam, LP.Character, workspace:FindFirstChild("ViewModels")}
	for _ = 1, 8 do
		trigP.FilterDescendantsInstances = ig
		local r = workspace:Raycast(ray.Origin, ray.Direction * S.TrigRange, trigP)
		if not r then return end
		for _, t in ipairs(B.targets) do
			if r.Instance:IsDescendantOf(t.model) then return t, r.Instance:GetAttribute("IsCritical") == true end
		end
		if r.Instance.Transparency >= 0.9 then ig[#ig + 1] = r.Instance else return end
	end
end
conn(Run.Heartbeat, function()
	if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then shotAt = os.clock() end
	if not (S.Trigger and CAN_CLICK and held(S.TrigKey) and focused()) or menuOpen() then onSince = nil release() return end
	local t, crit = underAim()
	if not t or not targetable(t) or (S.TrigHead and not crit) or (S.AntiKatana and t.state == "deflect") then onSince = nil release() return end
	onSince = onSince or os.clock() + math.random() * S.TrigJitter / 1000
	if os.clock() - onSince < S.TrigDelay / 1000 then return end
	if S.TrigMode == "Hold" then
		if not pressing then pressing = true mouse1press() end
	elseif os.clock() >= tapAt then
		tapAt = os.clock() + 0.09 + math.random() * 0.04
		pressing = true mouse1press()
		task.delay(0.03, release)
	end
	shotAt = os.clock()
end)

----------------------------------------------------------------- Katana auto deflect
local deflectAt = 0
local function facingMe(t)
	local me = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if not me then return false end
	local d = (me.Position - t.root.Position) * Vector3.new(1, 0, 1)
	local l = t.root.CFrame.LookVector * Vector3.new(1, 0, 1)
	return d.Magnitude > 1 and l.Magnitude > 0.1 and d.Unit:Dot(l.Unit) > 0.994
end
task.spawn(function()
	while H.alive do
		task.wait(0.05)
		local mine = B.weapons[LP.Name]
		if S.AutoDeflect and mouse2click and mine and mine.item == "Katana" and focused() and not menuOpen() and os.clock() - deflectAt > 1.2 then
			for _, t in ipairs(B.targets) do
				local it = t.weapon and items[t.weapon]
				if it and it.kind == "Gun" and targetable(t) and t.seen and t.state ~= "reload" and (t.root.Position - Cam.CFrame.Position).Magnitude <= S.DeflectRange and facingMe(t) then
					deflectAt = os.clock() pcall(mouse2click) break
				end
			end
		end
	end
end)

----------------------------------------------------------------- ESP
local ESP, HL = {}, {}
local BONES = {{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"}, {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
	{"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"}, {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"},
	{"LeftLowerLeg", "LeftFoot"}, {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"}}
local function kill(d) pcall(function() d.Visible = false end) pcall(function() d:Remove() end) end
local function text(size, col) return newDraw("Text", {Size = size, Center = true, Outline = true, Font = 2, Visible = false, Color = col or GREY}) end
local function make(k)
	local o = {
		box = newDraw("Square", {Thickness = 1, Filled = false, Visible = false}), name = text(14), info = text(13), alert = text(14, ORANGE),
		hpBg = newDraw("Square", {Filled = true, Color = Color3.new(), Transparency = 0.6, Visible = false}), hp = newDraw("Square", {Filled = true, Visible = false}),
		tracer = newDraw("Line", {Thickness = 1, Visible = false}), arrow = newDraw("Triangle", {Filled = true, Thickness = 1, Transparency = 0.9, Visible = false}),
	}
	for i = 1, #BONES do o["b" .. i] = newDraw("Line", {Thickness = 1.5, Visible = false}) end
	ESP[k] = o
	return o
end
local function hide(o) for _, d in pairs(o) do d.Visible = false end end
local function drop(k)
	if ESP[k] then for _, d in pairs(ESP[k]) do kill(d) local i = table.find(H.draws, d) if i then table.remove(H.draws, i) end end ESP[k] = nil end
	if HL[k] then HL[k]:Destroy() HL[k] = nil end
end
function H.refreshESP() for k in pairs(table.clone(ESP)) do drop(k) end for k in pairs(table.clone(HL)) do drop(k) end end
local fov = newDraw("Circle", {Thickness = 1, Filled = false, Transparency = 0.8, NumSides = 64, Visible = false})
local cross = {} for i = 1, 4 do cross[i] = newDraw("Line", {Thickness = 2, Visible = false}) end
local dot = newDraw("Circle", {Filled = true, Radius = 2, Visible = false})
local mark = {} for i = 1, 4 do mark[i] = newDraw("Line", {Thickness = 2, Visible = false}) end
local dmgText = text(18, Color3.new(1, 1, 1)) dmgText.Center = false
local markUntil, markKill, dmgSum = 0, false, 0
local throwText, throwNames = {}, {}
task.spawn(function()
	local A = LP.PlayerScripts:WaitForChild("Assets", 10)
	for _, f in ipairs({"Throwables", "Projectiles"}) do
		local d = A and A:FindFirstChild(f)
		if d then for _, c in ipairs(d:GetChildren()) do throwNames[c.Name] = true end end
	end
	throwNames["Subspace Tripmine"] = true
end)
local thrown = {}
task.spawn(function()
	while H.alive do
		local t = {}
		if S.ThrowESP and inDuel() then
			for _, c in ipairs(workspace:GetChildren()) do
				if throwNames[c.Name] and (c:IsA("Model") or c:IsA("BasePart")) and #t < 30 then t[#t + 1] = c end
			end
		end
		thrown = t
		task.wait(0.15)
	end
end)

local function v2(v) return Vector2.new(v.X, v.Y) end
local function colorOf(t)
	if not t.enemy then return BLUE end
	if not S.VisColor then return RED end
	return t.seen and GREEN or RED
end
local function drawOne(t, vp, mid)
	local o = ESP[t.key] or make(t.key)
	local dist = (t.root.Position - Cam.CFrame.Position).Magnitude
	local show = S.ESP and alive(t) and dist <= S.MaxDist and (t.enemy or S.ShowTeam)
	local col = colorOf(t)
	local h = HL[t.key]
	if show and S.Chams then
		if not h or h.Adornee ~= t.model then
			if h then h:Destroy() end
			h = inst("Highlight", {Adornee = t.model, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, OutlineTransparency = 0.2}, Gui)
			HL[t.key] = h
		end
		h.Enabled, h.FillColor, h.OutlineColor, h.FillTransparency = true, col, col, S.ChamsFill
	elseif h then h.Enabled = false end
	if not show then hide(o) return end
	local top, on1 = Cam:WorldToViewportPoint(t.root.Position + Vector3.new(0, 3, 0))
	local bot = Cam:WorldToViewportPoint(t.root.Position - Vector3.new(0, 3.2, 0))
	local onScreen = on1 or select(2, Cam:WorldToViewportPoint(t.root.Position))
	if not onScreen or top.Z <= 0 then
		hide(o)
		if S.Arrows and t.enemy then
			local rel = Cam.CFrame:PointToObjectSpace(t.root.Position)
			local dir = Vector2.new(rel.X, rel.Z)
			if dir.Magnitude > 0.1 then
				dir = dir.Unit
				local side, p = Vector2.new(-dir.Y, dir.X), vp / 2 + dir * S.ArrowRadius
				o.arrow.PointA, o.arrow.PointB, o.arrow.PointC, o.arrow.Color, o.arrow.Visible = p + dir * 12, p + side * 8, p - side * 8, col, true
			end
		end
		return
	end
	o.arrow.Visible = false
	local ht = math.max(math.abs(bot.Y - top.Y), 4)
	local w = ht * 0.6
	local x, y = top.X - w / 2, math.min(top.Y, bot.Y)
	o.box.Visible = S.Box
	if S.Box then o.box.Position, o.box.Size, o.box.Color = Vector2.new(x, y), Vector2.new(w, ht), col end
	o.name.Visible = S.Names
	if S.Names then o.name.Text, o.name.Color, o.name.Position = t.name, col, Vector2.new(top.X, y - 18) end
	local bits = {}
	if S.Weapon and t.weapon then bits[#bits + 1] = t.weapon end
	if S.Distance then bits[#bits + 1] = math.floor(dist) .. " studs" end
	if S.Level and t.p then bits[#bits + 1] = "Lv " .. tostring(t.p:GetAttribute("Level") or "?") .. " · chuỗi " .. tostring(t.p:GetAttribute("StatisticDuelsWinStreak") or 0) end
	o.info.Visible = #bits > 0
	if #bits > 0 then o.info.Text, o.info.Position = table.concat(bits, " | "), Vector2.new(top.X, y + ht + 3) end
	local hp, mx, sh = t.hum.Health, math.max(t.hum.MaxHealth, 1), t.hum:GetAttribute("Shield") or 0
	o.hp.Visible, o.hpBg.Visible = S.Health, S.Health
	if S.Health then
		local f = math.clamp(hp / mx, 0, 1)
		o.hpBg.Position, o.hpBg.Size = Vector2.new(x - 7, y - 1), Vector2.new(4, ht + 2)
		o.hp.Position, o.hp.Size, o.hp.Color = Vector2.new(x - 6, y + ht * (1 - f)), Vector2.new(2, ht * f), RED:Lerp(GREEN, f)
	end
	local al = {}
	if S.Alerts and t.enemy then
		if t.state == "deflect" then al[#al + 1] = "ĐANG ĐỠ" elseif t.state == "reload" then al[#al + 1] = "ĐANG NẠP" end
		if hp + sh <= S.LowHP then al[#al + 1] = "MÁU THẤP " .. math.ceil(hp + sh) end
	end
	o.alert.Visible = #al > 0
	if #al > 0 then o.alert.Text, o.alert.Color, o.alert.Position = table.concat(al, " · "), t.state == "deflect" and RED or ORANGE, Vector2.new(top.X, y - 34) end
	o.tracer.Visible = S.Tracers
	if S.Tracers then o.tracer.From, o.tracer.To, o.tracer.Color = Vector2.new(vp.X / 2, vp.Y), Vector2.new(top.X, y + ht), col end
	for i, b in ipairs(BONES) do
		local l = o["b" .. i]
		local p1, p2 = S.Skeleton and t.model:FindFirstChild(b[1]), S.Skeleton and t.model:FindFirstChild(b[2])
		if p1 and p2 then
			local s1, a1 = Cam:WorldToViewportPoint(p1.Position)
			local s2, a2 = Cam:WorldToViewportPoint(p2.Position)
			l.Visible, l.From, l.To, l.Color = a1 and a2, v2(s1), v2(s2), col
		else l.Visible = false end
	end
end
local function xLines(lines, c, gap, len, col, show, diag)
	local dirs = diag and {Vector2.new(1, 1).Unit, Vector2.new(-1, 1).Unit, Vector2.new(1, -1).Unit, Vector2.new(-1, -1).Unit} or {Vector2.new(1, 0), Vector2.new(-1, 0), Vector2.new(0, 1), Vector2.new(0, -1)}
	for i, l in ipairs(lines) do l.Visible = show if show then l.From, l.To, l.Color = c + dirs[i] * gap, c + dirs[i] * (gap + len), col end end
end
conn(Run.RenderStepped, function()
	local ok, e = pcall(function()
		local vp, c = Cam.ViewportSize, center()
		local live = {}
		for _, t in ipairs(B.targets) do live[t.key] = true drawOne(t, vp, c) end
		for k in pairs(ESP) do if not live[k] then drop(k) end end
		fov.Visible = S.Aim and S.ShowFOV and not menuOpen()
		if fov.Visible then fov.Position, fov.Radius, fov.Color = c, S.FOV, B.lock and GREEN or C.clay end
		local x = S.Crosshair and not menuOpen()
		xLines(cross, c, S.CrossGap, S.CrossSize, C.clay, x and S.CrossShape ~= "Dot", S.CrossShape == "X")
		dot.Visible = x and S.CrossShape ~= "X"
		if dot.Visible then dot.Position, dot.Color = c, C.clay end
		local m = os.clock() < markUntil
		xLines(mark, c, 7, 8, markKill and RED or Color3.new(1, 1, 1), m and S.Hitmarker, true)
		dmgText.Visible = m and S.DmgNumbers
		if dmgText.Visible then dmgText.Text, dmgText.Position = "-" .. math.ceil(dmgSum), c + Vector2.new(18, -24) end
		for i, th in ipairs(thrown) do
			local d = throwText[i] or text(13, ORANGE) throwText[i] = d
			local s, on = Vector3.zero, false
			if th.Parent then s, on = Cam:WorldToViewportPoint(th:GetPivot().Position) end
			d.Visible = on
			if on then d.Text, d.Position = "! " .. th.Name, v2(s) end
		end
		for i = #thrown + 1, #throwText do throwText[i].Visible = false end
	end)
	if not ok then B.espErr = tostring(e) end
end)

----------------------------------------------------------------- hit feedback
local lastHP = {}
local snd = inst("Sound", {SoundId = "rbxasset://sounds/electronicpingshort.wav", Volume = 0.5}, Gui)
task.spawn(function()
	while H.alive do
		task.wait(0.03)
		pcall(function()
			for _, t in ipairs(B.targets) do
				local hp, was = t.hum.Health, lastHP[t.key]
				lastHP[t.key] = hp
				if was and hp < was and t.enemy and os.clock() - shotAt < 0.6 then
					local dir = (t.root.Position - Cam.CFrame.Position).Unit
					if dir:Dot(Cam.CFrame.LookVector) > 0.985 or B.lock == t then
						dmgSum = (os.clock() < markUntil and dmgSum or 0) + (was - hp)
						markUntil, markKill = os.clock() + 0.45, hp <= 0
						B.hits += 1
						if S.HitSound then snd.PlaybackSpeed, snd.Volume = hp <= 0 and 0.7 or 1.2, S.HitVolume snd:Play() end
					end
				end
			end
		end)
	end
end)

----------------------------------------------------------------- visuals on your own screen
local PG = LP:WaitForChild("PlayerGui")
conn(PG.ChildAdded, function(c) if S.NoFlash and c.Name == "FlashbangGui" then task.defer(function() c.Enabled = false end) end end)
conn(Lighting.ChildAdded, function(c) if S.NoFlash and c.Name == "Flashbang" then task.defer(function() c.Enabled = false end) end end)
local smokeNames = {Default = true}
pcall(function() for _, c in ipairs(LP.PlayerScripts.Assets.Misc.SmokeClouds:GetDescendants()) do if c:IsA("Model") then smokeNames[c.Name] = true end end end)
local smoked = {}
local function isSmoke(m) return m:IsA("Model") and smokeNames[m.Name] and m:FindFirstChild("Core") ~= nil and not m:FindFirstChildOfClass("Humanoid") end
conn(workspace.ChildAdded, function(c)
	if S.NoFlash and c:IsA("BasePart") and c.Material == Enum.Material.Neon and c.Size.X == 10 and c.Size.Y == 10 and c.Size.Z < 0.1 then c.LocalTransparencyModifier = 1 end
end)
local light
local LPROPS = {"Brightness", "Ambient", "OutdoorAmbient", "FogEnd", "GlobalShadows", "ClockTime"}
local function restoreLight()
	if not light then return end
	for k, v in pairs(light.p) do pcall(function() Lighting[k] = v end) end
	for a, d in pairs(light.a) do pcall(function() a.Density = d end) end
	light = nil
end
task.spawn(function()
	while H.alive do
		pcall(function()
			for _, m in ipairs(workspace:GetChildren()) do
				if S.NoSmoke and isSmoke(m) then
					smoked[m] = true
					for _, d in ipairs(m:GetDescendants()) do if d:IsA("BasePart") then d.LocalTransparencyModifier = 0.85 elseif d:IsA("ParticleEmitter") then d.Enabled = false end end
				end
			end
			for m in pairs(smoked) do
				if not m.Parent then smoked[m] = nil
				elseif not S.NoSmoke then for _, d in ipairs(m:GetDescendants()) do if d:IsA("BasePart") then d.LocalTransparencyModifier = 0 end end smoked[m] = nil end
			end
			if S.Bright or S.NoFog or S.CustomTime then
				if not light then light = {p = {}, a = {}} for _, k in ipairs(LPROPS) do light.p[k] = Lighting[k] end end
				if S.Bright then Lighting.Brightness, Lighting.GlobalShadows = 2.5, false Lighting.Ambient, Lighting.OutdoorAmbient = hexc(170, 170, 170), hexc(170, 170, 170) end
				if S.NoFog then
					Lighting.FogEnd = 1e6
					for _, a in ipairs(Lighting:GetChildren()) do if a:IsA("Atmosphere") then light.a[a] = light.a[a] or a.Density a.Density = 0 end end
				end
				if S.CustomTime then Lighting.ClockTime = S.Time end
			end
		end)
		task.wait(0.25)
	end
end)

----------------------------------------------------------------- info panel
local Panel = inst("Frame", {Name = "Info", Size = UDim2.fromOffset(230, 60), Position = UDim2.new(0, 16, 0.4, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.2, BorderSizePixel = 0, Active = true, Visible = false}, Gui)
inst("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, Panel)
local PL = th(inst("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, RichText = true, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, FontFace = face(MED), Text = ""}, Panel), "TextColor3", "text")
dragify(Panel, Panel)
local function esc(s) return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
local function spectators()
	local id, out = LP:GetAttribute("SpectatingDuelObjectID"), {}
	if id and inDuel() then
		for _, p in ipairs(Players:GetPlayers()) do if p ~= LP and p:GetAttribute("SpectatingDuelObjectID") == id and team(p) == nil then out[#out + 1] = p end end
	end
	return out
end
local watching = {}
task.spawn(function()
	while H.alive do
		task.wait(0.25)
		pcall(function()
			local L = {}
			if S.Card then
				local t = B.lock
				if not t then local bd for _, q in ipairs(B.targets) do if targetable(q) then local d = screenDist(q) if d < 250 and (not bd or d < bd) then t, bd = q, d end end end end
				if t and alive(t) then
					L[#L + 1] = "<b>" .. esc(t.name) .. "</b>"
					L[#L + 1] = "Máu " .. math.ceil(t.hum.Health) .. " / " .. math.ceil(t.hum.MaxHealth) .. (t.weapon and ("\nVũ khí: " .. esc(t.weapon)) or "")
					if t.p then L[#L + 1] = "Cấp " .. tostring(t.p:GetAttribute("Level") or "?") .. " · chuỗi thắng " .. tostring(t.p:GetAttribute("StatisticDuelsWinStreak") or 0) end
				end
			end
			local sp, now = spectators(), {}
			for _, p in ipairs(sp) do
				now[p] = true
				if S.SpecNotify and not watching[p] then notify("Người xem", p.DisplayName .. " đang xem trận của bạn", C.clay) end
			end
			watching = now
			if S.SpecList and #sp > 0 then
				L[#L + 1] = "<b>Đang xem (" .. #sp .. ")</b>"
				for _, p in ipairs(sp) do L[#L + 1] = esc(p.DisplayName) end
			end
			PL.Text = table.concat(L, "\n")
			Panel.Visible = #L > 0
		end)
	end
end)

----------------------------------------------------------------- match helpers
local Main = PG:WaitForChild("MainGui", 20) and PG.MainGui:WaitForChild("MainFrame", 20)
local function shown(g)
	while g and g ~= PG do
		if g:IsA("GuiObject") and not g.Visible then return false end
		if g:IsA("LayerCollector") and not g.Enabled then return false end
		g = g.Parent
	end
	return g ~= nil
end
local function path(root, ...) for _, n in ipairs({...}) do root = root and root:FindFirstChild(n) end return root end
local function words(s) local t = {} for w in tostring(s):gmatch("[^,]+") do w = w:match("^%s*(.-)%s*$") if w ~= "" then t[#t + 1] = w:lower() end end return t end
local function slots(root, kind)
	local t = {}
	for _, d in ipairs(root and root:GetDescendants() or {}) do
		if d.Name == kind and d:IsA("GuiObject") then local ti = path(d, "Button", "Title") if ti and shown(d) then t[ti.Text:lower()] = {name = ti.Text, btn = d.Button, banned = path(d, "Button", "Banned")} end end
	end
	return t
end
local once = {}
local function first(key, on) if not on then once[key] = nil return false end if once[key] then return false end once[key] = true return true end
local QUEUES = {"1v1", "2v2", "3v3", "4v4", "5v5"}
local queueAt = 0
task.spawn(function()
	while H.alive and Main do
		task.wait(0.4)
		local ok, e = pcall(function()
			for _, d in ipairs(Main.DuelInterfaces:GetChildren()) do
				local r = path(d, "Buttons", "Container", "Contents", "RespawnNow")
				local ready = false
				if r and shown(r) then for _, x in ipairs(r:GetDescendants()) do if x:IsA("TextLabel") and x.Text == "Respawn" and shown(x) then ready = true end end end
				if S.AutoRespawn and first(r, ready) then Remotes.Duels.RespawnNow:FireServer() end
				local bar = path(d, "FinalResults", "Buttons", "BottomRight", "Container")
				local again, rem = bar and bar:FindFirstChild("PlayAgain"), bar and bar:FindFirstChild("Rematch")
				local canAgain, canRem = again and shown(again) or false, rem and shown(rem) or false
				if S.AfterMatch == "Rematch" and first(rem, canRem) then Remotes.Duels.Rematch:FireServer() end
				if S.AfterMatch == "Play again" and first(again, canAgain) then Remotes.Matchmaking.PlayAgain:FireServer() end
				local vote = d:FindFirstChild("Voting")
				local maps = (S.AutoVote or S.AutoBan) and vote and shown(vote) and slots(vote, "MapSlot") or {}
				local guns = S.AutoBan and vote and shown(vote) and slots(vote, "WeaponSlot") or {}
				if S.AutoVote and first(vote, next(maps) ~= nil) then
					for _, w in ipairs(words(S.MapList)) do if maps[w] then Remotes.Duels.Vote:FireServer(maps[w].name) break end end
				end
				if S.AutoBan and first(tostring(d) .. "ban", next(guns) ~= nil) then
					for _, w in ipairs(words(S.BanList)) do if guns[w] and not (guns[w].banned and guns[w].banned.Visible) then Remotes.Duels.Vote:FireServer(guns[w].name) break end end
				end
			end
			if S.AutoPick and firesignal then
				local all = slots(Main:FindFirstChild("Pages"), "WeaponSlot")
				if next(all) == nil then once.picked = nil else
					once.picked = once.picked or {}
					for _, w in ipairs(words(S.PickList)) do
						if all[w] and not once.picked[w] then once.picked[w] = true firesignal(all[w].btn.MouseButton1Click) break end
					end
				end
			end
			if S.AutoQueue and game.PlaceId == HUB_PLACE and not env(LP) and not team(LP) and os.clock() - queueAt > 15 then
				local q = path(Main, "Lobby", "Matchmaking", "Container")
				if q and not q.Visible then queueAt = os.clock() task.spawn(function() pcall(Remotes.Matchmaking.JoinQueue.InvokeServer, Remotes.Matchmaking.JoinQueue, S.Queue) end) end
			end
		end)
		if not ok then B.matchErr = tostring(e) end
	end
end)

----------------------------------------------------------------- free mouse while menu open
local freeStep = aimStep .. "F"
local Modal = inst("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.fromOffset(1, 1), Modal = true, Visible = false}, Win)
Run:BindToRenderStep(freeStep, Enum.RenderPriority.Last.Value + 1, function()
	Modal.Visible = Win.Visible
	if Win.Visible and UIS.MouseBehavior ~= Enum.MouseBehavior.Default then UIS.MouseBehavior = Enum.MouseBehavior.Default UIS.MouseIconEnabled = true end
end)
function H.cleanup()
	release()
	pcall(Run.UnbindFromRenderStep, Run, aimStep) pcall(Run.UnbindFromRenderStep, Run, freeStep)
	restoreLight()
	for m in pairs(smoked) do pcall(function() for _, d in ipairs(m:GetDescendants()) do if d:IsA("BasePart") then d.LocalTransparencyModifier = 0 end end end) end
	for _, d in ipairs(H.draws) do kill(d) end
end

----------------------------------------------------------------- tabs
local function saved(T, label, hint, key)
	local box = T:input(label, hint, function(t) S[key] = t end)
	box.Text = S[key]
	UI.refresh[#UI.refresh + 1] = function() box.Text = S[key] end
end
local T = UI.tab("Ngắm")
T:section("Hỗ trợ ngắm")
T:label("Xoay camera bằng chuyển động chuột thật. Nên tập ở trường bắn trước: hoạt động trên cả bia tập.")
T:toggle("Hỗ trợ ngắm​​", "Aim", nil, not CAN_MOVE and WEAK or nil)
T:choice("Phím ngắm", "AimKey", {"RMB", "LMB", "LeftAlt", "E", "Q", "Always"})
T:choice("Ngắm vào", "AimPart", {"Head", "Chest", "Closest"})
T:choice("Ưu tiên mục tiêu", "Priority", {"Crosshair", "Distance", "Health"})
T:slider("Độ mượt", "Smooth", 0, 1, 0.05)
T:slider("Tốc độ xoay tối đa (độ/s)", "MaxTurn", 60, 1500, 20)
T:slider("Thời gian phản xạ (ms)", "React", 0, 400, 10)
T:slider("Bán kính FOV", "FOV", 20, 500, 5)
T:toggle("Hiện vòng FOV​​", "ShowFOV")
T:slider("Tầm ngắm tối đa (studs)", "AimRange", 50, 1000, 25)
T:toggle("Bám mục tiêu​​", "Sticky")
T:toggle("Chỉ khi thấy mục tiêu​​", "WallCheck")
T:toggle("Tính đường đạn phóng​​", "Lead", nil, "Bow, RPG, daggers và các đạn chậm sẽ ngắm đón đầu mục tiêu đang di chuyển.")
T:toggle("Tập trên bia trường bắn​​", "Dummies")
T:button("Preset hợp lý (Legit)", function()
	S.Smooth, S.MaxTurn, S.React, S.FOV, S.AimPart, S.Priority = 0.6, 260, 160, 80, "Closest", "Crosshair"
	S.TrigDelay, S.TrigJitter, S.TrigMode, S.WallCheck, S.Sticky = 110, 70, "Tap", true, true
	for _, f in ipairs(UI.refresh) do pcall(f) end
	notify("Ngắm", "Đã áp dụng preset Legit", C.clay)
end, "Cài đặt ngắm và tự bắn chậm, giống người chơi")
T:section("Tự bắn (Triggerbot)")
T:toggle("Tự bắn​​", "Trigger", function() if not S.Trigger then release() end end, not CAN_CLICK and WEAK or "Tự bắn khi tâm ngắm chạm vào kẻ địch.")
T:choice("Phím tự bắn", "TrigKey", {"Always", "RMB", "LeftAlt", "E", "Q"})
T:choice("Chế độ bắn", "TrigMode", {"Hold", "Tap"}, nil, "Tap nhấp liên tục, phù hợp súng bán tự động")
T:slider("Thời gian phản xạ (ms)", "TrigDelay", 0, 400, 10)
T:slider("Độ trễ ngẫu nhiên (ms)", "TrigJitter", 0, 200, 10)
T:slider("Tầm bắn (studs)", "TrigRange", 10, 1000, 10)
T:toggle("Chỉ bắn đầu​​", "TrigHead")
T:section("Katana")
T:toggle("Ngừng bắn khi địch đỡ Katana​​", "AntiKatana", nil, "Hỗ trợ ngắm và tự bắn sẽ chờ đến khi hết đỡ.")
T:toggle("Tự đỡ đòn (thử nghiệm)​​", "AutoDeflect", nil, not mouse2click and WEAK or "Khi cầm Katana: tự đỡ khi thấy địch cầm súng nhìn thẳng vào bạn.")
T:slider("Tầm tự đỡ", "DeflectRange", 10, 200, 5)

T = UI.tab("ESP")
T:section("Người chơi trong trận")
T:toggle("ESP​​", "ESP")
T:toggle("Khung bao​​", "Box")
T:toggle("Tên​​", "Names")
T:toggle("Thanh máu​​", "Health")
T:toggle("Vũ khí đang cầm​​", "Weapon")
T:toggle("Khoảng cách​​", "Distance")
T:toggle("Cấp và chuỗi thắng​​", "Level")
T:toggle("Khung xương​​", "Skeleton")
T:toggle("Đường chỉ hướng​​", "Tracers")
T:toggle("Mũi tên ngoài màn hình​​", "Arrows")
T:slider("Khoảng cách mũi tên từ tâm", "ArrowRadius", 60, 400, 10)
T:toggle("Chams​​", "Chams")
T:slider("Độ trong Chams", "ChamsFill", 0, 1, 0.05)
T:toggle("Xanh khi thấy, đỏ khi bị che​​", "VisColor")
T:toggle("Hiện đồng đội​​", "ShowTeam")
T:slider("Khoảng cách tối đa", "MaxDist", 50, 2000, 50)
T:button("Làm mới ESP", H.refreshESP, "Xóa các nét vẽ bị kẹt")
T:section("Cảnh báo")
T:toggle("Cảnh báo máu thấp, nạp đạn, đỡ đòn​​", "Alerts")
T:slider("Ngưỡng máu thấp", "LowHP", 5, 100, 5)
T:toggle("Lựu đạn, bẫy và đạn phóng​​", "ThrowESP")

T = UI.tab("Hình ảnh")
T:section("Tầm nhìn rõ (chỉ trên màn hình của bạn)")
T:toggle("Chống choáng (No flash)​​", "NoFlash")
T:toggle("Xóa khói​​", "NoSmoke")
T:toggle("Map sáng rõ​​", "Bright", restoreLight)
T:toggle("Xóa sương mù​​", "NoFog", restoreLight)
T:toggle("Tùy chỉnh thời gian​​", "CustomTime", restoreLight)
T:slider("Giờ trong ngày", "Time", 0, 24, 0.5)
T:section("Tâm ngắm")
T:toggle("Tâm ngắm phụ​​", "Crosshair")
T:choice("Kiểu tâm", "CrossShape", {"Cross", "X", "Dot"})
T:slider("Kích thước", "CrossSize", 2, 30, 1)
T:slider("Khoảng hở", "CrossGap", 0, 20, 1)
T:section("Phản hồi trúng đạn")
T:toggle("Dấu trúng đạn​​", "Hitmarker")
T:toggle("Số sát thương​​", "DmgNumbers")
T:toggle("Âm thanh trúng đạn​​", "HitSound")
T:slider("Âm lượng trúng đạn", "HitVolume", 0, 2, 0.1)
T:section("Bảng thông tin")
T:toggle("Thẻ kẻ địch​​", "Card", nil, "Máu, vũ khí, cấp và chuỗi thắng của người bạn đang ngắm.")
T:toggle("Danh sách người xem​​", "SpecList")
T:toggle("Báo khi có người bắt đầu xem​​", "SpecNotify")

T = UI.tab("Trận đấu")
T:section("Hàng chờ")
T:toggle("Tự tìm trận (thường)​​", "AutoQueue", nil, "Vào từ sảnh khi bạn không ở trong trận đấu hoặc trường bắn.")
T:choice("Chế độ", "Queue", QUEUES)
T:choice("Sau trận", "AfterMatch", {"Nothing", "Play again", "Rematch"})
T:toggle("Tự hồi sinh​​", "AutoRespawn")
T:section("Bình chọn và vũ khí")
T:label("Nhập tên cách nhau bằng dấu phẩy, ưu tiên trước. Ví dụ: Arena, Bridge, Onyx")
T:toggle("Tự bình chọn map​​", "AutoVote")
saved(T, "Danh sách map", "Arena, Bridge", "MapList")
T:toggle("Tự cấm vũ khí​​", "AutoBan")
saved(T, "Vũ khí cần cấm", "Sniper, RPG", "BanList")
T:toggle("Tự chọn vũ khí​​", "AutoPick", nil, not firesignal and WEAK or "Mỗi ô một món. Chỉ chọn vũ khí bạn sở hữu.")
saved(T, "Vũ khí của bạn", "Assault Rifle, Handgun", "PickList")
T:section("Phần thưởng")
T:button("Nhận thưởng đăng nhập ngày", function() Remotes.Data.ClaimLoginReward:FireServer() notify("Phần thưởng", "Đã gửi yêu cầu nhận thưởng hôm nay", C.clay) end)
end
HubBody()

local T = UI.tab("Cài đặt")
T:section("Cấu hình")
local cfgName = T:input("Tên cấu hình", "default")
T:button("Lưu cấu hình", function() saveConfig(cfgName.Text) end)
local cfgList = T:list(130)
local function refreshCfgs()
	for _, c in ipairs(cfgList:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
	for i, n in ipairs(listConfigs()) do
		listItem(cfgList, n .. (meta.latest == n and "  (mới nhất)" or ""), "Tải", function() loadConfig(n) cfgName.Text = n end, i)
	end
end
T:button("Làm mới danh sách cấu hình", refreshCfgs)
local alBtn
alBtn = T:button("Tự tải cấu hình mới nhất: " .. (meta.autoload and "BẬT" or "TẮT"), function()
	meta.autoload = not meta.autoload writeJSON(META, meta)
	alBtn.Text = "Tự tải cấu hình mới nhất: " .. (meta.autoload and "BẬT" or "TẮT")
end)
T:button("Đặt lại mặc định", function() applyConfig(DEFAULTS) end)
do
	local Pl, HS, TP, RunX, LightX = game:GetService("Players"), game:GetService("HttpService"), game:GetService("TeleportService"), game:GetService("RunService"), game:GetService("Lighting")
	local XT = UI.tab("Mở rộng")
	local XF = "StizzyyyExtras_" .. game.GameId .. ".json"
	local XS = {X_AntiAFK = true, X_No3D = false, X_ReloadTP = true}
	pcall(function() for k, v in pairs(HS:JSONDecode(readfile(XF))) do if XS[k] ~= nil and type(v) == type(XS[k]) then XS[k] = v end end end)
	for k, v in pairs(XS) do S[k] = v end
	local function xsave() for k in pairs(XS) do XS[k] = S[k] end pcall(function() writefile(XF, HS:JSONEncode(XS)) end) end
	local function xalive() return Gui ~= nil and Gui.Parent ~= nil end
	XT:section("Chung")
do
(function(ctx)
	local G = getgenv and getgenv() or _G
	if not ctx.isolated and G.StizzyyyAutoReconnect then G.StizzyyyAutoReconnect.stop() end
	local GS = game:GetService("GuiService")
	local TP = game:GetService("TeleportService")
	local HS = game:GetService("HttpService")
	local player = game:GetService("Players").LocalPlayer
	local R = {alive=true,enabled=true,attempts=0,pending=false,links={},nextAt=0,placeId=game.PlaceId}
	local clock = ctx.clock or os.clock
	local cfg = "StizzyyyAutoReconnect.json"
	local names = {DisconnectConnectionLost=true,DisconnectTimeout=true,DisconnectReceivePacketError=true,
		DisconnectReceivePacketStreamError=true,DisconnectSendPacketError=true,DisconnectRaknetErrors=true,
		DisconnectNoResponse=true,DisconnectTransportIoInternetError=true}
	local codes = {}
	pcall(function() for _,e in ipairs(Enum.ConnectionError:GetEnumItems()) do if names[e.Name] then codes[e.Value]=true end end end)
	function R.supported(code)
		if typeof(code)=="EnumItem" then return names[code.Name]==true end
		return codes[tonumber(code)]==true
	end
	local function say(msg)
		R.status=msg
		if ctx.notice then pcall(ctx.notice,msg) end
	end
	local function connect(signal,fn)
		R.links[#R.links+1]=signal:Connect(fn)
	end
	function R.stop()
		R.alive=false R.pending=false
		for _,c in ipairs(R.links) do c:Disconnect() end table.clear(R.links)
		if not ctx.isolated and G.StizzyyyAutoReconnect==R then G.StizzyyyAutoReconnect=nil end
	end
	if not ctx.isolated then G.StizzyyyAutoReconnect=R end
	pcall(function() local t=HS:JSONDecode(readfile(cfg)) if type(t.enabled)=="boolean" then R.enabled=t.enabled end end)
	function R.setEnabled(v)
		R.enabled=v==true R.pending=false R.attempts=0 R.exhausted=false
		if not ctx.isolated then
			local ok=pcall(function() writefile(cfg,HS:JSONEncode({enabled=R.enabled})) end)
			if not ok then say("Cài đặt chỉ áp dụng phiên này; executor không lưu được.") end
		end
	end
	local function getCode()
		if ctx.getCode then return ctx.getCode() end
		local ok,code=pcall(GS.GetErrorCode,GS)
		if ok and code and (typeof(code)~="EnumItem" or code.Value~=0) and code~=0 then return code end
		local prompt=game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
		prompt=prompt and prompt:FindFirstChild("promptOverlay")
		prompt=prompt and prompt:FindFirstChild("ErrorPrompt")
		if prompt and prompt.Visible then
			for _,d in ipairs(prompt:GetDescendants()) do
				if d:IsA("TextLabel") then
					local n=d.Text:match("[Ee]rror [Cc]ode:%s*(%d+)")
					if n then return tonumber(n) end
				end
			end
		end
		return 0
	end
	R.readCode=getCode
	function R.tick()
		if not R.alive then return end
		if not ctx.gui.Parent then R.stop() return end
		if not R.enabled then return end
		local ok,code=pcall(getCode)
		if not ok then R.status="Không hỗ trợ phát hiện mất kết nối trên executor này" return end
		if not R.supported(code) then
			R.pending=false R.attempts=0 R.exhausted=false R.transferring=false return
		end
		if R.exhausted then return end
		local now=clock()
		if not R.pending then R.pending=true R.nextAt=now+5 say("Mất kết nối. Thử kết nối lại sau 5 giây.") end
		if R.transferring and now-(R.transferAt or now)<45 then return end
		if now<R.nextAt then return end
		R.transferring=false R.attempts+=1
		say("Đang kết nối lại ("..R.attempts.."/5). Kiểm tra lại mạng.")
		R.nextAt=now+math.min(60,5*2^R.attempts)
		local good,err=pcall(function()
			if ctx.teleport then ctx.teleport(R.placeId) else TP:Teleport(R.placeId,player) end
		end)
		if not good then R.lastError=tostring(err) end
		if R.attempts>=5 then R.exhausted=true say("Đã hết lượt thử kết nối lại. Hãy vào lại thủ công.") end
	end
	ctx.addToggle(R.enabled,R.setEnabled)
	connect(ctx.gui.AncestryChanged,function() if not ctx.gui.Parent then R.stop() end end)
	if not ctx.manual then
		pcall(function() connect(TP.TeleportInitFailed,function(p)
			if p==player and R.pending then R.transferring=false end
		end) end)
		pcall(function() connect(player.OnTeleport,function(state)
			if R.pending and (state==Enum.TeleportState.Started or state==Enum.TeleportState.InProgress) then
				R.transferring=true R.transferAt=clock()
			elseif state==Enum.TeleportState.Failed then R.transferring=false end
		end) end)
		task.spawn(function()
			local ok,t=pcall(function() return HS:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games?universeIds="..game.GameId)) end)
			if ok and t.data and t.data[1] and t.data[1].id==game.GameId then
				local root=t.data[1].rootPlace
				if root and type(root.id)=="number" then R.placeId=root.id end
			end
		end)
		task.spawn(function() while R.alive do pcall(R.tick) task.wait(1) end end)
	end
	return R
end)({gui=Gui,addToggle=function(enabled,changed) S.X_AutoReconnect=enabled XT:toggle("Tự kết nối lại\u{200B}\u{200B}","X_AutoReconnect",function() changed(S.X_AutoReconnect) end,"Thử lại 5 lần khi mất kết nối hoặc timeout với độ trễ tăng dần. Có thể đưa về sảnh. Cần giữ Roblox và executor mở.") end})
end

	XT:toggle("Tự chạy lại hub sau dịch chuyển​​", "X_ReloadTP", xsave, queue_on_teleport and "Tự khởi động lại hub sau khi đổi server hoặc vào lại." or "Không hỗ trợ trên executor này: hãy đặt hub vào thư mục autoexec.")
	if queue_on_teleport then pcall(queue_on_teleport, 'if not game:IsLoaded() then game.Loaded:Wait() end task.wait(3) local ok, c = pcall(function() return game:GetService("HttpService"):JSONDecode(readfile("' .. XF .. '")) end) if not ok or c.X_ReloadTP ~= false then loadstring(game:HttpGet("https://pastefy.app/i4iMD3AQ/raw?t=" .. os.time()))() end') end
	XT:toggle("Thông báo​​", "Notify")
	XT:toggle("Chống AFK​​", "X_AntiAFK", xsave, "Ngăn Roblox kick do đứng yên quá lâu.")
	local afk afk = Pl.LocalPlayer.Idled:Connect(function()
		if not xalive() then afk:Disconnect() return end
		if S.X_AntiAFK then local VU = game:GetService("VirtualUser") VU:CaptureController() VU:ClickButton2(Vector2.new()) end
	end)
	XT:section("Hiệu năng")
	XT:toggle("Tắt render 3D​​", "X_No3D", xsave, "Màn hình đen và giảm mạnh GPU khi treo máy cày.")
	task.spawn(function()
		local gfx, cap, r3d
		local function ungfx() if gfx then pcall(function() LightX.GlobalShadows = gfx.shadows end) for d in pairs(gfx.fx) do pcall(function() d.Enabled = true end) end gfx = nil end end
		while xalive() do
			if S.X_No3D ~= r3d then r3d = S.X_No3D set3d(not r3d) end
			task.wait(1)
		end
		ungfx() set3d(true)
	end)
	XT:section("Server")
	local function xhop(mode)
		if mode == "rejoin" then notify("Server", "Đang vào lại…") pcall(TP.TeleportToPlaceInstance, TP, game.PlaceId, game.JobId, Pl.LocalPlayer) return end
		local max = Pl.MaxPlayers
		local lo = max <= 6 and 1 or 2
		local hi = math.min(5, math.max(lo, math.floor(max / 2)))
		local picks, cursor, reached = {}, nil, false
		for _ = 1, 3 do
			local ok, body = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=" .. (mode == "small" and "Asc" or "Desc") .. "&excludeFullGames=true&limit=100" .. (cursor and ("&cursor=" .. cursor) or ""))
			local ok2, t = pcall(HS.JSONDecode, HS, ok and body or "")
			if not (ok2 and type(t) == "table") then break end
			reached = true
			for _, sv in ipairs(t.data or {}) do
				local free = (sv.maxPlayers or 0) - (sv.playing or 0)
				if sv.id ~= game.JobId and free > 0 and (mode ~= "full" or (free >= lo and free <= hi)) then picks[#picks + 1] = sv end
			end
			cursor = t.nextPageCursor
			if #picks > 0 or not cursor then break end
		end
		if not reached then notify("Server", "Không thể tra cứu server trên executor này.") if mode ~= "full" then pcall(TP.Teleport, TP, game.PlaceId, Pl.LocalPlayer) end return end
		if #picks == 0 then notify("Server", mode == "full" and "Hiện không có server còn ít slot. Thử lại sau." or "Không tìm thấy server khác lúc này.") return end
		if mode == "small" then table.sort(picks, function(x, y) return (x.playing or 0) < (y.playing or 0) end) end
		local pick = mode == "small" and picks[1] or picks[math.random(#picks)]
		notify("Server", mode == "full" and "Đang vào server còn ít slot…" or mode == "small" and "Đang vào server ít người…" or "Đang đổi server…")
		if not pcall(TP.TeleportToPlaceInstance, TP, game.PlaceId, pick.id, Pl.LocalPlayer) then notify("Server", "Không thể vào server đó, hãy thử lại.") end
	end
	XT:button("Vào lại server", function() xhop("rejoin") end)
	if Pl.MaxPlayers > 1 then
		XT:button("Đổi server", function() xhop("any") end)
		XT:button("Vào server ít người", function() xhop("small") end)
		XT:button("Vào server gần đầy", function() xhop("full") end, "Server còn rất ít chỗ trống")
	end
	XT:input("Vào theo ID server", "Job ID + Enter", function(t, enter) if enter and #t > 10 then pcall(TP.TeleportToPlaceInstance, TP, game.PlaceId, t, Pl.LocalPlayer) end end)
	XT:button("Sao chép ID server này", function() if setclipboard then setclipboard(game.JobId) notify("Server", "Đã sao chép") end end)
	XT:button("Gỡ hub", function() H.Unload() end, "Dừng toàn bộ và xóa menu")
	XT:section("Nhật ký cập nhật")
	XT:label((function() local t = {} for _, e in ipairs(CHANGELOG) do t[#t + 1] = "<b>" .. e[1] .. "</b>  " .. e[2] end return table.concat(t, string.char(10)) end)())
end
refreshCfgs()

conn(UIS.InputBegan, function(i) if i.KeyCode == Enum.KeyCode.RightShift then Win.Visible = not Win.Visible end end)

----------------------------------------------------------------- unload
function H.Unload()
	H.alive = false
	for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end
	if H.cleanup then pcall(H.cleanup) end
	for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end
	pcall(Gui.Destroy, Gui)
	if G.RVH == H then G.RVH = nil end
end

if meta.autoload and meta.latest then
	local t = readJSON(cfgPath(meta.latest))
	if t then applyConfig(t) notify("RIVALS Hub", "Đã tải cấu hình \"" .. meta.latest .. "\"", C.clay) end
end
notify("RIVALS Hub", "Sẵn sàng · RightShift để bật/tắt menu", C.clay)
print("[RIVALS Hub] by Stizzyyy · always free & keyless · rscripts.net/@Stizzyyy | Release stz-ce9f65a86be2e744 | Author stz-auth-v1")
