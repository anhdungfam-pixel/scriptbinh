--[[ Made by Stizzyyy · https://rscripts.net/@Stizzyyy
     Script của tôi LUÔN miễn phí và không cần key (keyless).
     Nếu bạn thấy tính năng hoặc code của tôi bị khóa sau hệ thống key, đó là bản sao ăn cắp, không phải của tôi. ]]
local CHANGELOG = {
	{ "2026-12-18", "Đã phát hành." },
}
local function set3d(on) -- Tắt 3D: Roblox hiển thị nền trắng phía sau menu, nên đặt một màn hình đen ở dưới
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
local require = (function(load) -- game modules load on their own thread: a require a lighter executor refuses would take this thread's permissions with it
	return function(m) local done, ok, r = false task.spawn(function() ok, r = pcall(load, m) done = true end) while not done do task.wait() end if not ok then error(r, 2) end return r end
end)(require)
--[[ Build an AI Hub · PC
     RightShift = ẩn/hiện menu · F6 = tạm dừng tất cả
     Bảng công ty, ESP thế giới (hộp, máy móc, linh kiện, dây cáp), thông báo, chống AFK, công cụ server. ]]

if game.GameId ~= 10776505075 then return end -- Ugc only
if not game:IsLoaded() then game.Loaded:Wait() end
local G = getgenv()
if G.HBAI and G.HBAI.Unload then pcall(G.HBAI.Unload) end
local H = {conns = {}, insts = {}, alive = true}
G.HBAI = H
function H.Unload() H.alive = false for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end end -- replaced once fully loaded

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")
local RunS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
while not Players.LocalPlayer do task.wait() end
local LP = Players.LocalPlayer
local okHui, HUI = pcall(function() return gethui and gethui() end)
if not (okHui and HUI) then HUI = game:GetService("CoreGui") end

local function conn(sig, f) local c = sig:Connect(function(...) pcall(f, ...) end) H.conns[#H.conns + 1] = c return c end
local function inst(cls, p, parent) local i = Instance.new(cls) for k, v in pairs(p or {}) do i[k] = v end if parent then i.Parent = parent end return i end
local function loop(dt, f) task.spawn(function() while H.alive do pcall(f) task.wait(type(dt) == "function" and dt() or dt) end end) end

----------------------------------------------------------------- cài đặt (tự động lưu)
local S = {
	-- hình ảnh
	ESP = false, ESPBoxes = true, ESPMachines = true, ESPParts = true, ESPCables = true, ESPInteract = true, ESPVehicles = true, ESPPlayers = true,
	ESPNames = true, ESPDistance = true, ESPMax = 500,
	-- thông tin
	Panel = true, Alerts = true,
	-- farm
	AutoTrain = false, TrainSpareOnly = false, AutoPower = false, AutoBoxes = false, AutoFlatten = false, AutoBreaker = false, AutoCrate = false, AutoRecycle = false, AutoCodes = false, AutoBuild = false, AutoUpgrade = false, AutoElectrical = false, MaxPCs = 4, AutoSell = false, AutoPremises = false, AutoArchitect = false, AutoDesert = false, CrewSize = 0, AutoFarm = true, KeepCash = 0, BuyCapPct = 35, LoopDelay = 2,
	-- mở rộng
	AntiAFK = true, Notify = true, ReloadTP = true, No3D = false,
}
local CFG = "BuildAnAIHub.json"
pcall(function() local t = Http:JSONDecode(readfile(CFG)) for k, v in pairs(t) do if S[k] ~= nil and type(v) == type(S[k]) then S[k] = v end end end)
H.S = S
local function save() pcall(function() writefile(CFG, Http:JSONEncode(S)) end) end
-- chống AFK: game kích hoạt Idled khi Roblox sắp kick bạn; giả lập một cú click để đặt lại bộ đếm
do
	local vu = game:GetService("VirtualUser")
	conn(LP.Idled, function()
		if not S.AntiAFK then return end
		pcall(function() vu:CaptureController() vu:ClickButton2(Vector2.new()) end)
	end)
end
----------------------------------------------------------------- thư viện UI (kính mờ) · giao diện dùng chung cho mọi hub của Stizzyyy
-- dark glassmorphism window + soft glass cards + liquid glass pills
-- C keeps the same keys the hubs already use (clay = primary accent); C.accent2 = secondary accent
local C = {}
local PRESETS = {
	{name = "Claude Glass",   bg = "141311", side = "1E1C1A", card = "2A2724", stroke = "4A453F", text = "F2EEE6", muted = "9A948A", primary = "D97757", secondary = "F2B880"},
	{name = "ChatGPT / Codex", bg = "0D0D0D", side = "171717", card = "212121", stroke = "3A3A3A", text = "ECECEC", muted = "8E8EA0", primary = "10A37F", secondary = "74AA9C"},
	{name = "Nebula",         bg = "0E0B16", side = "161224", card = "201A33", stroke = "3B3157", text = "F1EEFA", muted = "A39BBF", primary = "9D5CFF", secondary = "5B8CFF"},
	{name = "Discord",        bg = "1E1F22", side = "2B2D31", card = "313338", stroke = "45474E", text = "F2F3F5", muted = "B5BAC1", primary = "5865F2", secondary = "EB459E"},
	{name = "Netflix",        bg = "0B0B0B", side = "141414", card = "1F1F1F", stroke = "363636", text = "FFFFFF", muted = "B3B3B3", primary = "E50914", secondary = "B81D24"},
	{name = "Grok",           bg = "000000", side = "0A0A0A", card = "151515", stroke = "2F2F2F", text = "FFFFFF", muted = "8B8B8B", primary = "E7E9EA", secondary = "6E6E6E"},
}
local THEME_FILE = "StizzyyyUI.json"
local TH = {preset = "Claude Glass", glass = 20}
pcall(function() local t = Http:JSONDecode(readfile(THEME_FILE)) for k, v in pairs(t) do TH[k] = v end end)
TH.glass = math.clamp(tonumber(TH.glass) or 20, 20, 45) -- below 20% the glass loses its depth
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

-- every themed property is registered, so switching theme recolours the whole menu live
local themed, painters = {}, {}
local function th(i, prop, role) themed[#themed + 1] = {i, prop, role} i[prop] = C[role] return i end
local function painter(f) painters[#painters + 1] = f f() return f end
local grads = {}
local function accentGrad(parent, rot)
	local g = inst("UIGradient", {Rotation = rot or 0, Color = ColorSequence.new(C.clay, C.accent2)}, parent)
	grads[#grads + 1] = g
	return g
end
local glassParts = {} -- {instance, extra transparency}
local function glassy(i, extra) glassParts[#glassParts + 1] = {i, extra or 0} i.BackgroundTransparency = math.clamp(TH.glass / 100 + (extra or 0), 0, 0.95) return i end

local Gui = inst("ScreenGui", {Name = "HBAIUI" .. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50}, HUI)
H.insts[#H.insts + 1] = Gui
local function corner(p, r) inst("UICorner", {CornerRadius = r == "pill" and UDim.new(1, 0) or UDim.new(0, r or 8)}, p) end
local function stroke(p, c)
	local s = inst("UIStroke", {Color = c or C.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.25}, p)
	if not c then themed[#themed + 1] = {s, "Color", "stroke"} end
	return s
end
-- dark glass edge: one thin, even, light outline
local function rim(p, t)
	return inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = t or 0.8}, p)
end
-- liquid glass: clear pill, light gathering at both rounded ends, and a crisp highlight line along the inside top edge
local function liquid(p, strong)
	p.BackgroundColor3 = WHITE
	glassy(p, strong and 0.74 or 0.82)
	local s = inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.2, 0.72), NumberSequenceKeypoint.new(0.5, 0.86),
		NumberSequenceKeypoint.new(0.8, 0.72), NumberSequenceKeypoint.new(1, 0.3)})}, s)
	-- a soft vertical sheen: the top of the glass catches more light than the bottom
	local sheen = inst("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.45)})}, p)
	local shine = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -18, 0, 1), BackgroundTransparency = 0.45, ZIndex = p.ZIndex}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1)})}, shine)
	return s, shine, sheen
end
-- motion helpers
local function tween(i, t, props, style, dir) local tw = TS:Create(i, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props) tw:Play() return tw end
local function pressable(b)
	local sc = inst("UIScale", {}, b)
	b.MouseButton1Down:Connect(function() tween(sc, 0.08, {Scale = 0.96}) end)
	b.MouseButton1Up:Connect(function() tween(sc, 0.25, {Scale = 1}, Enum.EasingStyle.Back) end)
	b.MouseLeave:Connect(function() tween(sc, 0.2, {Scale = 1}) end)
end
-- thin line that fades out at both ends (the dividers in the dark glass panel)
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

----------------------------------------------------------------- cửa sổ chính (dark glassmorphism)
local Win = inst("Frame", {Size = UDim2.fromOffset(620, 430), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0, Active = true, BackgroundColor3 = WHITE}, Gui)
glassy(Win)
corner(Win, 12) rim(Win, 0.72)
-- smoked glass: a lighter grey at the top fading to near black at the bottom
local winGrad = inst("UIGradient", {Rotation = 90}, Win)
painter(function() winGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, C.bg:Lerp(WHITE, 0.2)), ColorSequenceKeypoint.new(0.45, C.bg:Lerp(WHITE, 0.07)), ColorSequenceKeypoint.new(1, C.bg)}) end)
-- soft drop shadow so the panel floats (a sibling behind the window that follows it)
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
th(inst("TextLabel", {Text = "Build an AI Hub", FontFace = face(BOLD), TextSize = 19, BackgroundTransparency = 1,
	Position = UDim2.fromOffset(20, 30), Size = UDim2.new(0, 360, 0, 26), TextXAlignment = Enum.TextXAlignment.Left}, Top), "TextColor3", "text")
th(inst("TextLabel", {Text = UIS.KeyboardEnabled and "RightShift để ẩn · F6 tạm dừng" or "", FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -20, 0, 30), Size = UDim2.new(0, 240, 0, 26), TextXAlignment = Enum.TextXAlignment.Right}, Top), "TextColor3", "muted")
-- window state: body parts (hidden while minimised), sizes, mode, scale target
local WS = {parts = {}, sizes = {normal = Vector2.new(620, 430), big = Vector2.new(780, 540)}, mode = "normal", min = false, fit = 1, anim = false}
WS.parts[1] = divider(Win, UDim2.fromOffset(20, 66), UDim2.new(1, -40, 0, 1))
-- shrink to fit small windows
local fit = inst("UIScale", {}, Win)
local function refit()
	local v = workspace.CurrentCamera.ViewportSize
	local sz = WS.sizes[WS.mode]
	WS.fit = math.clamp(math.min((v.Y - 80) / sz.Y, (v.X - 20) / sz.X), 0.45, 1)
	if not WS.anim then fit.Scale = WS.fit end
end
refit() conn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), refit)
dragify(Top, Win)
-- các nút điều khiển cửa sổ kiểu Mac: đỏ = ẩn menu, vàng = thu gọn, xanh = phóng to
do
	-- chú thích ngắn cho ba nút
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
	-- the symbols show while the mouse is over the buttons
	local over = 0
	local function showMarks(on) for _, m in ipairs(marks) do tween(m, 0.15, {TextTransparency = on and 0.45 or 1}) end end
	for _, d in ipairs(dots) do
		d.MouseEnter:Connect(function() over += 1 showMarks(true) end)
		d.MouseLeave:Connect(function() over = math.max(0, over - 1) task.delay(0.05, function() if over == 0 then showMarks(false) end end) end)
	end
	local function setParts(on) for _, o in ipairs(WS.parts) do o.Visible = on end end
	-- resize around the top edge, so the title bar stays where it is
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
-- open / close motion: the panel eases in from slightly smaller and lower, and eases out the same way
-- (hubs just set Win.Visible, so this watches that property)
do
local function openAnim()
	local pos = Win.Position
	WS.anim = true
	fit.Scale = WS.fit * 0.92
	Win.Position = pos + UDim2.fromOffset(0, 14)
	tween(fit, 0.32, {Scale = WS.fit}, Enum.EasingStyle.Back)
	tween(Win, 0.32, {Position = pos}).Completed:Connect(function() WS.anim = false end)
end
-- our own Visible changes are skipped (signals can arrive late, so count them instead of using a flag)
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


-- floating liquid glass button to bring the menu back on phones (no RightShift there)
-- phones/tablets only: a round glass button with a menu icon; tap = show/hide, drag = move it
local Tog = th(inst("TextButton", {Text = "≡", FontFace = face(SEMI), TextSize = 28, AutoButtonColor = false,
	Position = UDim2.new(0, 14, 0.5, -26), Size = UDim2.fromOffset(52, 52), Visible = UIS.TouchEnabled and not UIS.KeyboardEnabled}, Gui), "TextColor3", "text")
corner(Tog, "pill") liquid(Tog, true) pressable(Tog)
-- it glows in the theme colour while the menu is hidden, so it's easy to spot
local togGlow = inst("UIStroke", {Color = C.clay, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, Tog)
themed[#themed + 1] = {togGlow, "Color", "clay"}
conn(Win:GetPropertyChangedSignal("Visible"), function() tween(togGlow, 0.3, {Transparency = Win.Visible and 1 or 0.3}) end)
dragify(Tog, Tog)
local togAt
Tog.InputBegan:Connect(function() togAt = Tog.AbsolutePosition end)
Tog.Activated:Connect(function() if togAt and (Tog.AbsolutePosition - togAt).Magnitude > 6 then return end Win.Visible = not Win.Visible end)
H.Tog = Tog

-- sidebar: "MENU" list straight on the glass, active item marked by an accent bar on the window edge
-- it scrolls (clipped above the account card) once a hub has more tabs than fit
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
-- account card at the bottom, like the profile row in the glass sidebar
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

local UI = {refresh = {}, el = {}, repaint = {}, toggles = {}}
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
	-- the accent bar sits on the window's left edge (inside the scroll area so it isn't clipped)
	local bar = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -14, 0.5, 0), Size = UDim2.fromOffset(3, 22), Visible = false}, btn)
	accentGrad(bar, 90)
	local chev = th(inst("TextLabel", {Text = "›", FontFace = face(SEMI), TextSize = 18, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, -1),
		Size = UDim2.fromOffset(16, 20), Visible = false}, btn), "TextColor3", "text")
	local page = inst("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false}, Pages)
	th(page, "ScrollBarImageColor3", "stroke")
	inst("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, page)
	-- a little room on every side so the cards' outlines are never clipped by the scroll area
	inst("UIPadding", {PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 9), PaddingBottom = UDim.new(0, 8), PaddingTop = UDim.new(0, 3)}, page)
	local t = setmetatable({page = page, btn = btn, bar = bar, chev = chev, n = 0}, {__index = UI.el})
	local function select()
		if page.Visible then return end
		for _, o in ipairs(tabs) do o.page.Visible = false end
		page.Visible = true
		paintTabs()
		-- the new page glides up into place and the accent bar grows in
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
-- rounded translucent card with a soft tonal gradient, tinted by the ambient theme colour on the left
local function card(f)
	f.BackgroundColor3 = WHITE
	glassy(f, 0.22)
	corner(f, 14)
	rim(f, 0.9)
	local g = inst("UIGradient", {Rotation = 0}, f)
	painter(function() g.Color = ColorSequence.new(C.card:Lerp(C.clay, 0.16), C.card) end)
	-- the card brightens a touch under the mouse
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
-- grey second line under a control's name; the card grows with the text
local function desc(f, l, text, rightPad)
	if not text then return end
	l.Position, l.Size = UDim2.fromOffset(16, 7), UDim2.new(1, -rightPad, 0, 18)
	th(inst("TextLabel", {Text = text, FontFace = face(), TextSize = 11, BackgroundTransparency = 1, TextWrapped = true,
		Position = UDim2.fromOffset(16, 26), Size = UDim2.new(1, -rightPad, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, f), "TextColor3", "muted")
	f.AutomaticSize = Enum.AutomaticSize.Y
	inst("UIPadding", {PaddingBottom = UDim.new(0, 10)}, f)
end
-- liquid glass switch; when on it fills with the accent and glows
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
		-- the knob stretches a little while it slides, like a drop of liquid
		if not first then
			tween(knob, 0.1, {Size = UDim2.fromOffset(24, 18)}).Completed:Connect(function() tween(knob, 0.18, {Size = UDim2.fromOffset(18, 18)}) end)
		end
		tween(knob, t + 0.06, {Position = on and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)})
		first = false
	end
	local group = UI.toggles[key] or {} UI.toggles[key] = group group[#group + 1] = paint
	inst("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}, f).MouseButton1Click:Connect(function()
		S[key] = not S[key] for _, p in ipairs(group) do p() end if cb then cb(S[key]) end
	end)
	paint()
	UI.refresh[#UI.refresh + 1] = function() paint() if cb then cb(S[key]) end end
	UI.repaint[#UI.repaint + 1] = paint
end
-- slim track with a glowing accent fill (like the progress ring in the soft glass widget)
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
-- liquid glass pill that cycles through the options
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
-- full-width liquid glass pill button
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

----------------------------------------------------------------- thông báo (soft glass cards)
local Toasts = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 70), Size = UDim2.fromOffset(420, 500), BackgroundTransparency = 1}, Gui)
inst("UIListLayout", {Padding = UDim.new(0, 10), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, Toasts)
local toastN = 0
-- one card for every notification: top centre, newest on top, colours + glass from the chosen preset
local function toastCard(title, text, col)
	toastN += 1
	local holder = inst("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = -toastN}, Toasts)
	local f = inst("Frame", {Size = UDim2.new(1, 0, 0, 0), Position = UDim2.fromOffset(0, -20), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0}, holder)
	corner(f, 18) local st = rim(f, 0.82)
	inst("UIGradient", {Rotation = 90, Color = ColorSequence.new(C.bg:Lerp(WHITE, 0.14), C.bg)}, f)
	inst("UIPadding", {PaddingTop = UDim.new(0, 13), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 44), PaddingRight = UDim.new(0, 18)}, f)
	-- the padding moves children too, so the dot sits at a negative x to land in the left margin, level with the title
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
-- anything a hub puts in the GUI (stat panels, timers, warnings) gets the same glass, outline, corners and font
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
		-- smoked glass, lighter at the top
		local g = inst("UIGradient", {Rotation = 90}, o)
		painter(function() g.Color = ColorSequence.new(C.bg:Lerp(WHITE, 0.16), C.bg) end)
	else
		-- text panels: a gradient would also tint the text, so these get the flat glass tone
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

----------------------------------------------------------------- tab giao diện (luôn ở cuối cùng)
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
	T:section("Mẫu có sẵn")
	local names = {} for _, p in ipairs(PRESETS) do names[#names + 1] = p.name end
	local repaintPickers = {}
	T:choice("Giao diện", "preset", names, function()
		TH.primary, TH.secondary = nil, nil -- a new preset brings its own accents
		applyTheme()
		for _, f in ipairs(repaintPickers) do f() end
	end, "Dùng chung cho tất cả hub: chọn một lần, mọi hub sẽ áp dụng.", TH)
	T:slider("Độ trong suốt kính (%)", "glass", 20, 45, 1, function() applyTheme() end, nil, TH)
	-- bộ chọn màu: thanh trượt hue / saturation / brightness và ô mã hex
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
		paints[#paints + 1] = T:slider("Sắc độ (Hue)", "h", 0, 360, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Độ bão hòa", "s", 0, 100, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Độ sáng", "v", 0, 100, 1, fromHSV, nil, hsv)
		box.FocusLost:Connect(function() local c = hex((box.Text:gsub("#", ""))) if c then push(c) readHSV() for _, p in ipairs(paints) do p() end end end)
		local function repaint() readHSV() for _, p in ipairs(paints) do p() end sw.BackgroundColor3 = cur() box.Text = "#" .. cur():ToHex():upper() end
		repaint()
		repaintPickers[#repaintPickers + 1] = repaint
	end
	picker("Màu chính", "primary")
	picker("Màu phụ", "secondary")
	T:button("Khôi phục màu mặc định", function() TH.primary, TH.secondary = nil, nil applyTheme() for _, f in ipairs(repaintPickers) do f() end end)
	paintTabs()
end)
-- end of UI library
local function HubBody() -- own 200-local budget, apart from the menu library
----------------------------------------------------------------- trạng thái công ty trực tiếp (replicated attributes)
local A = {}
local function refreshAttrs() local t = {} for k, v in pairs(LP:GetAttributes()) do t[k] = v end A = t end
refreshAttrs()
conn(LP.AttributeChanged, function() refreshAttrs() end)
local function num(k) return tonumber(A[k]) or 0 end
local function txt(k) return tostring(A[k] == nil and "" or A[k]) end

-- tiền chỉ hiển thị trên HUD nên đọc từ nhãn ngân hàng
local cashLabel
local function findCash()
	local rig = LP.PlayerGui:FindFirstChild("HudRig")
	local cluster = rig and rig:FindFirstChild("Root") and rig.Root:FindFirstChild("Cluster")
	for _, d in ipairs(cluster and cluster:GetDescendants() or {}) do
		if d:IsA("TextLabel") and d.Text:find("$", 1, true) and #d.Text <= 20 then cashLabel = d return end
	end
end
loop(2, function() if not cashLabel then findCash() end end)
local function cashText() return cashLabel and cashLabel.Text or "không có" end

----------------------------------------------------------------- chỉ mục thế giới (đối tượng Uid)
local world = setmetatable({}, {__mode = "k"}) -- instance -> kind
local function kindOf(d)
	local kind = d:GetAttribute("Kind")
	local cable = d:GetAttribute("CableId") or d:GetAttribute("Cable")
	local intent = d:GetAttribute("Intent")
	if cable then return "Cable" end
	if kind == "Box" then return "Box" end
	if d:GetAttribute("HostKind") == "Machine" or kind == "Case" then return "Machine" end
	if d:GetAttribute("Machine") then return "Part" end
	if intent or kind == "RecycleBin" or (d:GetAttribute("Circuit") and d.Name:match("^Breaker")) then return "Interact" end
	if d:IsA("Model") and d:FindFirstAncestor("Vehicles") then return "Vehicle" end
	if d:GetAttribute("Uid") then return "Part" end
end
local function index(d)
	if d:GetAttribute("Uid") or d:GetAttribute("CableId") or d:GetAttribute("Kind") == "RecycleBin" or (d:GetAttribute("Circuit") and d.Name:match("^Breaker")) then
		local k = kindOf(d)
		if k then world[d] = k end
	end
end
for _, d in ipairs(workspace:GetDescendants()) do index(d) end
conn(workspace.DescendantAdded, index)
conn(workspace.DescendantRemoving, function(d) world[d] = nil end)

----------------------------------------------------------------- ESP
local espGui = inst("ScreenGui", {Name = "HBAI_ESP", ResetOnSpawn = false, DisplayOrder = 49, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, HUI)
H.insts[#H.insts + 1] = espGui
local COLORS = {
	Box = Color3.fromRGB(255, 205, 70), Machine = Color3.fromRGB(90, 230, 130), Part = Color3.fromRGB(235, 235, 245),
	Cable = Color3.fromRGB(80, 160, 255), Interact = Color3.fromRGB(200, 120, 255), Vehicle = Color3.fromRGB(255, 150, 60), Player = Color3.fromRGB(255, 80, 70),
}
local drawn = setmetatable({}, {__mode = "k"}) -- target -> {text = BillboardGui, hi = Highlight}
local function espOn(kind)
	if not S.ESP then return false end
	if kind == "Box" then return S.ESPBoxes elseif kind == "Machine" then return S.ESPMachines elseif kind == "Part" then return S.ESPParts
	elseif kind == "Cable" then return S.ESPCables elseif kind == "Interact" then return S.ESPInteract elseif kind == "Vehicle" then return S.ESPVehicles elseif kind == "Player" then return S.ESPPlayers end
	return false
end
local function anchorOf(d) return d:IsA("BasePart") and d or (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart", true)) end
local function clearOne(d)
	local t = drawn[d]
	if t then
		if t.text then t.text:Destroy() end
		if t.hi then t.hi:Destroy() end
		drawn[d] = nil
	end
end
local function drawOne(d, kind, dist, hiBudget)
	local t = drawn[d]
	if not t then t = {} drawn[d] = t end
	local col = COLORS[kind] or Color3.new(1, 1, 1)
	local anchor = anchorOf(d)
	if not anchor then return end
	local label = (d:GetAttribute("Title") or d.Name) .. (S.ESPDistance and string.format("  [%dm]", math.floor(dist)) or "")
	if t.text and t.text.Adornee ~= anchor then t.text:Destroy() t.text = nil end
	if not t.text then
		local bb = inst("BillboardGui", {Adornee = anchor, Size = UDim2.fromOffset(200, 20), StudsOffset = Vector3.new(0, 2, 0), AlwaysOnTop = true, MaxDistance = S.ESPMax, LightInfluence = 0}, espGui)
		inst("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, TextScaled = true, FontFace = Font.fromEnum(Enum.Font.GothamBold), TextColor3 = col, TextStrokeTransparency = 0.4, Text = label}, bb)
		t.text = bb
	end
	if S.ESPNames ~= false and t.text then
		local l = t.text:FindFirstChildWhichIsA("TextLabel")
		if l then l.Text = label l.TextColor3 = col end
	end
	t.text.MaxDistance = S.ESPMax
	if hiBudget and hiBudget > 0 and not t.hi then
		t.hi = inst("Highlight", {Adornee = d, FillTransparency = 0.85, OutlineColor = col, FillColor = col, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop}, espGui)
	elseif (not hiBudget or hiBudget <= 0) and t.hi then
		t.hi:Destroy() t.hi = nil
	end
	return 1
end
loop(0.35, function()
	local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	if not S.ESP then
		for d in pairs(drawn) do clearOne(d) end
		return
	end
	-- nearest first, so the ~28 highlight cap goes to what you can actually see
	local cands = {}
	for d, kind in pairs(world) do
		if d.Parent and espOn(kind) then
			local anchor = anchorOf(d)
			if anchor then
				local dist = (anchor.Position - root.Position).Magnitude
				if dist <= S.ESPMax then cands[#cands + 1] = {d = d, kind = kind, dist = dist} end
			end
		end
	end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LP and espOn("Player") and p.Character then
			local a = p.Character:FindFirstChild("HumanoidRootPart")
			if a then
				local dist = (a.Position - root.Position).Magnitude
				if dist <= S.ESPMax then cands[#cands + 1] = {d = p.Character, kind = "Player", dist = dist, name = p.Name} end
			end
		end
	end
	table.sort(cands, function(x, y) return x.dist < y.dist end)
	local keep = {}
	local hi = 28
	for i = 1, math.min(#cands, 120) do
		local c = cands[i]
		keep[c.d] = true
		hi = hi - (drawOne(c.d, c.kind, c.dist, hi) or 0)
	end
	for d in pairs(drawn) do if not keep[d] then clearOne(d) end end
end)

----------------------------------------------------------------- cảnh báo (từ thay đổi trạng thái replicated)
local ALERT_KEYS = {Glitch = "Có lỗi (Glitch) xuất hiện", GlitchAt = "Thời gian Glitch", RunRate = "Tốc độ huấn luyện", Grade = "Hạng điện năng",
	DemandCap = "Giới hạn nhu cầu", BillPerMin = "Tiền điện/phút", TrainPhase = "Giai đoạn huấn luyện", SiteLive = "Địa điểm", BuildPhase = "Giai đoạn xây dựng",
	StaffHired = "Nhân viên đã thuê", AwayCompute = "Compute khi vắng mặt"}
local lastAlert = {}
loop(0.5, function()
	if not S.Alerts then return end
	for k, label in pairs(ALERT_KEYS) do
		local v = A[k]
		if v ~= nil and lastAlert[k] ~= nil and tostring(v) ~= tostring(lastAlert[k]) then
			local t = os.clock()
			if t - (lastAlertAt or 0) > 4 then
				lastAlertAt = t
				notify("Thông báo", label .. ": " .. tostring(lastAlert[k]) .. " -> " .. tostring(v), GOLD)
			end
		end
		if v ~= nil then lastAlert[k] = v end
	end
end)

----------------------------------------------------------------- farm (chỉ sử dụng các lời gọi gốc của game)
local NET = RS.Shared.RBXUtil.Net
local function invoke(name, ...)
 if not H.alive or H.paused or (H.actions and H.actions.active and not H.actions.active()) then return false,"Cancelled" end
 local prior=G.BuildAIRequestRecord
 if prior and not prior.done then return false,"Error","Một yêu cầu server đang chờ xử lý" end
	local r = NET:FindFirstChild("RF/" .. name, true)
	if not r then return false, "NoRemote" end
	local args = table.pack(...)
 local request={name=name,done=false}
 G.BuildAIRequestRecord=request
 task.spawn(function()request.result=table.pack(pcall(function()return r:InvokeServer(table.unpack(args,1,args.n))end))request.done=true end)
 local stop=os.clock()+8 -- matches Services' normal local request deadline; late work retains its ownership
 while not request.done and H.alive and os.clock()<stop do task.wait(.05) end
 if not request.done then return false,"Error","Kết quả server đang chờ" end
 if G.BuildAIRequestRecord==request then G.BuildAIRequestRecord=nil end
 if not request.result[1]then return false,"Error",tostring(request.result[2])end
 return table.unpack(request.result,2,request.result.n)
end
local farmWhy = "đang nghỉ"
local trainTry, crateTry = {}, {}
local powerTry, breakerTry, boxTry, flattenTry = {}, {}, setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"})
local actions = {busy = false}
H.actions = actions
function actions.active()
 return H.alive and not H.paused and (not actions.farmKey or (S.AutoFarm and S[actions.farmKey]))
end
-- Game modules are isolated: a refused require must not strip the hub thread's permissions.
local function side(fn, ...)
 local args, result, done = table.pack(...), nil, false
 task.spawn(function()
  result = table.pack(pcall(function()
   if setthreadidentity then setthreadidentity(2) end
   return fn(table.unpack(args, 1, args.n))
  end))
  done = true
 end)
 while not done and H.alive do task.wait() end
 if not result then return false, "Unloaded" end
 return table.unpack(result, 1, result.n)
end
local native
local function hands()
 if native then return native end
 if not getgc then return nil end -- live module sharing needs a stronger executor
 local ok, value = side(function()
  for _, m in ipairs(LP.PlayerScripts:GetDescendants()) do
   if m:IsA("ModuleScript") and m.Name == "InteractionController" then return require(m) end
  end
 end)
 if ok then native = value end
 return native
end
local function myLot()
 local street = workspace:FindFirstChild("Street")
 local lots = street and street:FindFirstChild("Lots")
 for _, lot in ipairs(lots and lots:GetChildren() or {}) do
  if lot:GetAttribute("OwnerUserId") == LP.UserId then return lot end
 end
end
local function heldPart()
 for d in pairs(world) do
  if d.Parent and d:GetAttribute("Holder") == LP.UserId and d:GetAttribute("State") == "Held" then return d end
 end
end
local function hum() return LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") end
local function root() return LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") end
local function walkTo(pos, dist, secs)
 local hh, rr = hum(), root()
 if not (hh and rr) or not H.alive or H.paused then return math.huge end
 local deadline = os.clock() + math.max(secs,30)
  local function active() return actions.active() and hum()==hh and root()==rr and hh.Health>0 and os.clock()<deadline end
 local function reached() return (rr.Position-pos).Magnitude<=dist end
 if not reached() then
  local ray = RaycastParams.new() ray.FilterType=Enum.RaycastFilterType.Exclude ray.FilterDescendantsInstances={LP.Character} ray.RespectCanCollide=true
  local hit=workspace:Raycast(rr.Position,pos-rr.Position,ray)
  local lot=myLot()
  local door=hit and hit.Instance:FindFirstAncestor("FrontDoor")
  if door and lot and door:IsDescendantOf(lot) then
   local loaded,config=side(function() return require(RS.Balancing.Core.Doors) end)
   if loaded and door:GetAttribute(config.Attributes.Open)~=true then
    local leaf=hit.Instance
    hh:MoveTo(leaf.Position)
    local stop=os.clock()+8
    while active() and os.clock()<stop and (rr.Position-leaf.Position).Magnitude>6 do task.wait(.1) end
    hh:MoveTo(rr.Position)
    if active() and (rr.Position-leaf.Position).Magnitude<=8 then
     local remote=NET:FindFirstChild("RE/DoorIntent")
     if remote then remote:FireServer(door) end -- DoorController.Send / RemoteEvent("DoorIntent")
     local untilAt=os.clock()+3
     repeat task.wait(.1) until not active() or door:GetAttribute(config.Attributes.Open)==true or os.clock()>untilAt
    end
   end
  end
  local path = game:GetService("PathfindingService"):CreatePath({AgentRadius=1.5,AgentHeight=5,AgentCanJump=true,WaypointSpacing=4})
  local ray = RaycastParams.new() ray.FilterType=Enum.RaycastFilterType.Exclude ray.FilterDescendantsInstances={LP.Character}
   -- Deliveries can block the inner approach ring; the outer ring remains within normal interaction reach.
   for _, off in ipairs({Vector3.zero,Vector3.new(3,0,0),Vector3.new(-3,0,0),Vector3.new(0,0,3),Vector3.new(0,0,-3),Vector3.new(6,0,0),Vector3.new(-6,0,0),Vector3.new(0,0,6),Vector3.new(0,0,-6)}) do
   if not active() or reached() then break end
   local floor=workspace:Raycast(pos+off+Vector3.new(0,3,0),Vector3.new(0,-12,0),ray)
   local goal=floor and floor.Position or pos+off
   local ok=pcall(function() path:ComputeAsync(rr.Position,goal) end)
   if ok and path.Status==Enum.PathStatus.Success then
     local waypoints=path:GetWaypoints()
     for i, wp in ipairs(waypoints) do
     if not active() or reached() then break end
     hh:MoveTo(wp.Position)
     if wp.Action==Enum.PathWaypointAction.Jump then hh:ChangeState(Enum.HumanoidStateType.Jumping) end
      local stop=os.clock()+4
      local tolerance=i==#waypoints and .5 or 2
      local height=hh.HipHeight+rr.Size.Y*.5
      local leg=LP.Character and LP.Character:FindFirstChild("Left Leg")
      if leg then height+=leg.Size.Y end
      while active() and not reached() and os.clock()<stop and (Vector3.new(rr.Position.X-wp.Position.X,0,rr.Position.Z-wp.Position.Z).Magnitude>tolerance or math.abs(rr.Position.Y-height-wp.Position.Y)>2) do task.wait(.1) end
    end
    if reached() then break end
   end
  end
 end
 hh:MoveTo(rr.Position)
 task.wait(.4)
 return (rr.Position-pos).Magnitude
end
local function nativeTap(target, point, key, expected)
 local ic = hands()
 if not ic then return false, "Cần executor mạnh hơn" end
 if not H.alive or H.paused or UIS:GetFocusedTextBox() then return false, "Đã tạm dừng" end
 local cam, old = workspace.CurrentCamera, workspace.CurrentCamera.CFrame
 RunS:BindToRenderStep("HBAI_aim", Enum.RenderPriority.Camera.Value + 1, function()
  if H.alive and not H.paused then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, point) end
 end)
 local ok, why = pcall(function()
  task.wait(0.6)
  if not H.alive or H.paused then return "Đã tạm dừng" end
  local checked, matched = side(function()
   if target:IsA("Attachment") then
    local held = heldPart()
    if not held then return false end
    if held:GetAttribute("Kind") == "Plug" then
     return not target:GetAttribute("Plugged") and target:GetAttribute("PortType") == held:GetAttribute("PortType")
    end
    return held:GetAttribute("Kind") ~= "Box"
   end
   local t = ic.Target()
   return t and (t == target or (typeof(t) == "Instance" and (t:IsDescendantOf(target) or (target:GetAttribute("Kind") == "Box" and target:GetAttribute("Content") == t:GetAttribute("Uid")))))
  end)
  if not (checked and matched) then return "Một mục khác đang được chọn" end
  if expected then
   local hud = LP.PlayerGui:FindFirstChild("InteractHud")
   local found = false
   for _, d in ipairs(hud and hud:GetDescendants() or {}) do
    if d:IsA("TextLabel") and d.Visible and d.Text:lower():find(expected, 1, true) then found = true break end
   end
   if not found then return "Không thấy thông báo tương tác dự kiến" end
  end
  local called, err = side(ic.Tap, key)
  return called and "Sent" or tostring(err)
 end)
 RunS:UnbindFromRenderStep("HBAI_aim")
 if cam == workspace.CurrentCamera then cam.CFrame = old end
 return ok and why == "Sent", tostring(why)
end
local function interactWith(part, dist, target, expected)
 if not (part and root()) then return false, "Không có mục tiêu" end
 if walkTo(part.Position, dist or 5, 15) > 8 then return false, "Quá xa" end
 return nativeTap(target or part, part.Position, "Use", expected)
end
function actions.pickup(d)
 if heldPart() then return false, "Tay đang bận" end
 if not (d and d.Parent and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("State") == "Loose") then return false, "Không phải linh kiện rời của bạn" end
 local a = anchorOf(d)
 if not a or walkTo(a.Position, 4.5, 15) > 6 then return false, "Không thể đi tới linh kiện" end
 local target, point = d, a.Position
 for box, kind in pairs(world) do
  if kind == "Box" and box.Parent and box:GetAttribute("Owner") == LP.UserId and box:GetAttribute("Open") == true and box:GetAttribute("Content") == d:GetAttribute("Uid") then
   local ba = anchorOf(box)
   if ba then target, point = box, ba.Position end
   break
  end
 end
 local sent, why = nativeTap(target, point, "Grab") -- FocusController -> InteractionController.Tap
 if not sent then return false, why end
 local t = os.clock()
 repeat task.wait(0.1) until not H.alive or H.paused or not d.Parent or d:GetAttribute("State") == "Held" or os.clock()-t > 3
 if d.Parent ~= nil and d:GetAttribute("State") == "Held" and d:GetAttribute("Holder") == LP.UserId then return true end
 return false, "Chưa xác nhận nhặt đồ"
end
function actions.recycle()
 local d, lot = heldPart(), myLot()
 if not d or d:GetAttribute("Owner") ~= LP.UserId then return false, "Hãy cầm một linh kiện của bạn trước" end
 local bin = lot and lot:FindFirstChild("RecycleBin", true)
 local a = bin and anchorOf(bin)
 if not a or walkTo(a.Position, 4, 15) > 6 then return false, "Không thể đi tới thùng tái chế" end
 if H.paused or not H.alive or heldPart() ~= d then return false, "Đã hủy" end
 local accepted, why = invoke("PartIntent", "Recycle") -- GrabController.recycle
 if accepted ~= true then return false, tostring(why) end
 local t = os.clock()
 repeat task.wait(0.1) until not d.Parent or os.clock()-t > 3
 if d.Parent == nil then return true end
 return false, "Chưa xác nhận tái chế"
end
function actions.connectLead()
 local lot, d = myLot(), heldPart()
 if not lot then return false, "Không tìm thấy lô đất của bạn" end
 if d and d:GetAttribute("Kind") ~= "Plug" then return false, "Tay đang cầm linh kiện khác" end
 local plug, socket, distance = nil, nil, math.huge
 for _, p in ipairs(lot:GetDescendants()) do
  if p:GetAttribute("Kind") == "Plug" and p:GetAttribute("Owner") == LP.UserId and (p == d or (not d and p:GetAttribute("State") == "Loose")) then
   local a = anchorOf(p)
   for _, port in ipairs(lot:GetDescendants()) do
    if a and port:IsA("Attachment") and port.Parent:IsA("BasePart") and port:GetAttribute("PortType") == p:GetAttribute("PortType") and not port:GetAttribute("Plugged")
     and (p:GetAttribute("Fits") == "Any" or p:GetAttribute("Fits") == port:GetAttribute("PortRole")) then
     local dd = (a.Position-port.WorldPosition).Magnitude
     local withinLength = true
     for _, other in ipairs(p.Parent:GetChildren()) do
      if other ~= p and other:GetAttribute("Kind") == "Plug" and other:GetAttribute("State") == "Plugged" then
       local anchor = anchorOf(other)
       withinLength = anchor ~= nil and (anchor.Position-port.WorldPosition).Magnitude <= (tonumber(p:GetAttribute("Length")) or 0)
      end
     end
     if dd < distance and withinLength then plug, socket, distance = p, port, dd end
    end
   end
  end
 end
 if not plug then return false, "Không có cổng cắm trống tương thích trong tầm dây" end
 if not d then local ok, why = actions.pickup(plug) if not ok then return false, why end end
 local pos = socket.WorldPosition
 if walkTo(pos, 4.5, 15) > 7 then return false, "Không thể đi tới cổng cắm" end
 -- GrabController.plugIn sends Plug through the lead's own Intent; do not use PartIntent.SeatFrom.
 local sent, why = nativeTap(socket, pos, "Grab", "plug in")
 if not sent then return false, why end
 local t = os.clock()
 repeat task.wait(0.1) until not H.alive or H.paused or plug:GetAttribute("State") == "Plugged" or os.clock()-t > 3
 if plug:GetAttribute("State") == "Plugged" and socket:GetAttribute("Plugged") == plug:GetAttribute("Uid") then return true end
 return false, "Chưa xác nhận kết nối dây"
end
local SOCKET_FOR = {Ram = "Ram", Gpu = "Gpu", Cpu = "Cpu", Cooler = "Cooler", Fan = "Fan", Psu = "Psu", Storage = "Drive", Motherboard = "Board"}
local BOARD_KINDS = {Ram = true, Cpu = true, Gpu = true, Cooler = true, Motherboard = true}
local function onBoard(att)
	local a = att.Parent
	while a do
		if a:GetAttribute("Kind") == "Motherboard" then return true end
		a = a.Parent
	end
	return false
end
local function socketPath(att)
	local n = att.Name
	if n:sub(1, 7) == "Socket_" then n = n:sub(8) end
	if onBoard(att) then return "Board/" .. n end
	return n
end
function actions.seat()
	local d = heldPart()
	if not d then return false, "Hãy cầm một linh kiện của bạn trước" end
	local kind = tostring(d:GetAttribute("Kind"))
	local want = SOCKET_FOR[kind]
	if not want then return false, "Không có loại khe cắm cho " .. kind end
	local lot = myLot()
	if not lot then return false, "Không tìm thấy lô đất của bạn" end
	local function machineRoot(d)
		local a = d
		while a do
			if a:GetAttribute("Kind") == "Case" then return a end
			a = a.Parent
		end
	end
	local function freeIn(machine, path)
		for _, p in ipairs(machine:GetDescendants()) do
			if p:GetAttribute("Socket") == path then return false end
		end
		return true
	end
	local best
	for _, att in ipairs(lot:GetDescendants()) do
		if att:IsA("Attachment") and att.Name:find(want, 1, true) then
			-- a motherboard seats into the case's own Socket_Board; card-like parts seat onto the board
			local placeOk
			if kind == "Motherboard" then
				placeOk = not onBoard(att)
			else
				placeOk = onBoard(att) == (BOARD_KINDS[kind] == true)
			end
			local mr = machineRoot(att)
			if placeOk and mr and freeIn(mr, socketPath(att)) then best = att break end
		end
	end
	if not best then return false, "Không còn khe cắm " .. want .. " trống" end
	local pos = best.WorldPosition
	if walkTo(pos, 4.5, 15) > 7 then return false, "Không thể đi tới khe cắm" end
	local sent, why = nativeTap(best, pos, "Grab")
	if not sent then return false, why end
	local t = os.clock()
	repeat task.wait(0.1) until not H.alive or H.paused or d:GetAttribute("Socket") ~= nil or os.clock() - t > 3
	if d:GetAttribute("Socket") then return true end
	return false, "Chưa xác nhận lắp đặt"
end
function actions.drop()
	local ok, r = side(function()
		for _, m in ipairs(LP.PlayerScripts:GetDescendants()) do
			if m:IsA("ModuleScript") and m.Name == "GrabController" then return require(m).PutDownNear() end
		end
		return false
	end)
	return ok == true and r == true
end
-- freeHands: PutDownNear can refuse (Glide/Trailing); retry it instead of giving up after one try
function actions.freeHands()
	for i = 1, 6 do
		local hd = heldPart()
		if not hd then return true end
		actions.drop()
		task.wait(0.7)
	end
	return heldPart() == nil
end
-- CableController.PortFor performs the game's compatibility, length and clearance checks.
-- Never blind-tap: that can take a component out of an adjacent tower.
function actions.plugAt(port, tries)
  if not (port and port:IsA("Attachment") and port.Parent) then return false, "Không có cổng" end
  if port:GetAttribute("Plugged") then return true, "Đã kết nối" end
  if not actions.active() then return false, "Đã tạm dừng" end
 local ok, result, why = side(function()
  local gc, cc
  for _, m in ipairs(LP.PlayerScripts:GetDescendants()) do
   if m:IsA("ModuleScript") then
    if m.Name == "GrabController" then gc = require(m)
    elseif m.Name == "CableController" then cc = require(m) end
   end
  end
  local held = heldPart()
  if not (held and held:GetAttribute("Kind") == "Plug" and held:GetAttribute("Owner") == LP.UserId) then return false, "Hãy cầm một đầu dây của bạn" end
  local point = port.WorldPosition
  local target = cc and cc.PortFor(held, CFrame.lookAt(point + port.WorldCFrame.LookVector * 3, point), 8)
  if not target then return false, "Không có cổng tương thích" end
  if not target.Ok then return false, tostring(target.Text or "Cổng bị từ chối") end
   if not (typeof(target.Host) == "Instance" and port:IsDescendantOf(target.Host) and target.Port == port.Name:sub(6)) then return false, "Một cổng khác đang được chọn" end
   if not actions.active() then return false, "Đã tạm dừng" end
  -- CableController.BoxRun: Intent("Plug", selectedUid, BoxAim.Host, BoxAim.Port).
  return cc.Intent("Plug", held:GetAttribute("Uid"), target.Host, target.Port)
 end)
 if not ok or result ~= true then return false, tostring(why or result) end
 local deadline = os.clock() + 3
 repeat task.wait(0.1) until not H.alive or port:GetAttribute("Plugged") or os.clock() >= deadline
 return port:GetAttribute("Plugged") ~= nil, port:GetAttribute("Plugged") and "Đã xác nhận kết nối" or "Chưa xác nhận kết nối"
end
function actions.hireArchitect()
	if A.Hired ~= nil then return false, "Đã thuê kiến trúc sư rồi" end
	local ok, r, why = invoke("ArchitectIntent", "Hire") -- ArchitectController: pcall(Remote.InvokeServer, Remote, "Hire")
	return ok == true, why or r
end
function actions.buyPremises()
	local okm, shop = side(function() return require(RS.Balancing.Core.Shop) end)
	local order = okm and type(shop) == "table" and shop.PremisesOrder
	local cur, now = tostring(A.CratePremises or ""), 0
	for i, name in ipairs(order or {}) do if tostring(name) == cur then now = i end end
	local nxt = order and order[now + 1]
	if not nxt then return false, now == 0 and "Danh sách mặt bằng không khả dụng" or "Đã ở mặt bằng lớn nhất" end
	local cash = tonumber((tostring(cashText()):gsub("[^%d%.]", ""))) or 0
	if cash <= (tonumber(S.KeepCash) or 0) then return false, "Đang giữ tiền mặt" end
	local ok, r, why = invoke("PremisesIntent", "Buy", nxt) -- Listing: pcall(Remote.InvokeServer, Remote, "Buy", Tier)
	return ok == true, why or r or ("đã đặt " .. tostring(nxt))
end
local function desertAnchor()
	local portal = workspace:FindFirstChild("PortalDesert", true)
	return portal and (portal:IsA("BasePart") and portal or (portal.PrimaryPart or portal:FindFirstChildWhichIsA("BasePart", true)))
end
-- the town<->desert tunnel teleports you at its middle: walk east past the town mouth and you arrive at the desert side
function actions.walkDesert(secs)
	local hh, deadline = hum(), os.clock() + (secs or 45)
	if not (hh and root()) then return false, "Không có nhân vật" end
	local function leg(goal, stop, untilCheck)
		local last, still = nil, 0
		while os.clock() < deadline and H.alive and not H.paused do
			local rr = root()
			if not rr then return false end
			if untilCheck and untilCheck(rr) then return true end
			local d = (goal - rr.Position) * Vector3.new(1, 0, 1)
			if d.Magnitude <= (stop or 8) then return true end
			hh:MoveTo(rr.Position + d.Unit * math.min(30, d.Magnitude))
			if last and (rr.Position - last).Magnitude < 0.3 then
				still += 0.4
				if still >= 1.6 then hh:ChangeState(Enum.HumanoidStateType.Jumping) still = 0 end -- doorway/unstick hop
			else
				still = 0
			end
			last = rr.Position
			task.wait(0.4)
		end
		return false
	end
	local rr = root()
	if rr.Position.Z < 0 then -- already on the desert side
		local pa = desertAnchor()
		return pa and leg(pa.Position, 10) or false, "thiếu điểm neo sa mạc"
	end
	leg(Vector3.new(300, 8.4, 6000), 8) -- town tunnel mouth
	leg(Vector3.new(900, 8, 6000), 6, function(r) return r.Position.Z < 0 end) -- through the bore: the middle teleports you
	local pa = desertAnchor()
	if pa then leg(pa.Position, 10) end
	local rr2 = root()
	return rr2 ~= nil and (pa == nil or (rr2.Position - pa.Position).Magnitude <= 60), "đã đi tới " .. tostring(rr2 and rr2.Position)
end
function actions.desertBuild()
	local pa = desertAnchor()
	local rr = root()
	if not (pa and rr) then return false, "Không có cổng sa mạc" end
	if (pa.Position - rr.Position).Magnitude > 60 then
		local walked, where = actions.walkDesert(45)
		rr = root()
		if not walked or not rr or (pa.Position - rr.Position).Magnitude > 60 then return false, "Hãy đi tới khu sa mạc trước (" .. tostring(where) .. ")" end
	end
	local phase = tonumber(A.BuildPhase) or 0
	if phase == 0 then
		local crew = math.max(1, math.floor(tonumber(A.BuildCrew) or 4))
		local ok, r, why = invoke("BuildIntent", "Start", crew) -- BuildMenuController: ask(SitesUi.Remotes.Build, nil, "Start", u7.Pick or B.Crew)
		return ok == true, why or r or ("đã bắt đầu với đội " .. crew)
	end
	local want = math.floor(tonumber(S.CrewSize) or 0)
	if want > 0 and want ~= (tonumber(A.BuildCrew) or 0) then
		local ok, r, why = invoke("BuildIntent", "Crew", want) -- BuildMenuController: ask(SitesUi.Remotes.Build, nil, "Crew", u57)
		return ok == true, why or r or ("đã đặt đội thành " .. want)
	end
	return false, "giai đoạn " .. phase .. " đang chạy · đội " .. tostring(A.BuildCrew)
end
-- safe sell: the Shop's Sell tab calls ShopIntent("Sell", uid[, qty]) (Sell_62). Never sell anything a machine can use.
local KEEP_KINDS = {Ram = true, Gpu = true, Cpu = true, Cooler = true, Fan = true, Psu = true, Storage = true, Motherboard = true, Case = true, Plug = true, Box = true, Trophy = true}
function actions.sellPart(uid)
	if type(uid) ~= "string" then return false, "Không có uid" end
	local d
	for x in pairs(world) do
		if x.Parent and x:GetAttribute("Uid") == uid then d = x break end
	end
	if not d then return false, "Không tìm thấy linh kiện trong thế giới" end
	if d:GetAttribute("Owner") ~= LP.UserId then return false, "Không phải của bạn" end
	if d:GetAttribute("State") ~= "Loose" then return false, "Không phải đồ rời - giữ lại" end
	local kind = tostring(d:GetAttribute("Kind"))
	if KEEP_KINDS[kind] then return false, "Giữ lại " .. kind .. " - không bao giờ tự bán" end
	local ok, r, why = invoke("ShopIntent", "Sell", uid)
	if type(r) == "table" and r.Ok ~= nil then ok = r.Ok == true why = r.Text or r.Code end
	return ok == true, why or r
end
local function runAction(fn)
 if actions.busy or H.paused or not H.alive then return end
 actions.busy = true
 local ok, result, why = pcall(fn)
 actions.busy = false
 farmWhy = ok and result and "đã xác nhận hành động" or tostring(ok and why or result)
 return ok and result, why
end
local function nearestClosedBox()
	local rr = root()
	if not rr then return end
	local best, bd = nil, math.huge
	for d, k in pairs(world) do
		if d.Parent and k == "Box" and d:GetAttribute("Open") == false and d:GetAttribute("Owner") == LP.UserId and os.clock() >= (boxTry[d] or 0) then
			local a = anchorOf(d)
			if a then local dd = (a.Position - rr.Position).Magnitude if dd < bd then best, bd = d, dd end end
		end
	end
	return best
end
local forceAt = 0
local function canTry(t, k)
	if forceAt > os.clock() then return true end
	return os.clock() >= (t[k] or 0)
end
local farmSteps = {}
local function step(key, pri, fn) farmSteps[#farmSteps + 1] = {key = key, pri = pri, fn = fn} end
step("AutoBreaker", 1, function()
	-- the game announces a tripped breaker in HudAlert ("Breaker 2 is off: reset it at the panel")
	local n = tonumber(tostring(A.HudAlert or ""):match("Breaker (%d+) is off"))
	if not (n and canTry(breakerTry, n)) then return end
	breakerTry[n] = os.clock() + 60
	local myLot
	for _, lot in ipairs(workspace.Street.Lots:GetChildren()) do if lot:GetAttribute("OwnerUserId") == LP.UserId then myLot = lot end end
	local panel = myLot and myLot:FindFirstChild("Building") and myLot.Building:FindFirstChild("Panel")
	local br = panel and (panel:FindFirstChild("Breaker" .. n) or (panel:FindFirstChild("Breakers") and panel.Breakers:FindFirstChild("Breaker" .. n)))
	local rr, hh = root(), hum()
	if not (br and rr and hh) then return end
	local PS = game:GetService("PathfindingService")
	for _, off in ipairs({Vector3.new(-4, -2, 0), Vector3.new(0, -2, -4), Vector3.new(4, -2, 0), Vector3.new(0, -2, 4)}) do
		local path = PS:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true})
		pcall(function() path:ComputeAsync(rr.Position, br.Position + off) end)
		if path.Status == Enum.PathStatus.Success then
			for _, wp in ipairs(path:GetWaypoints()) do
				if not H.alive or H.paused then break end
				hh:MoveTo(wp.Position)
				if wp.Action == Enum.PathWaypointAction.Jump then hh:ChangeState(Enum.HumanoidStateType.Jumping) end
				local t = os.clock()
				while H.alive and not H.paused and os.clock() - t < 8 and Vector3.new(rr.Position.X-wp.Position.X, 0, rr.Position.Z-wp.Position.Z).Magnitude > 2.5 do task.wait(0.15) end
			end
			break
		end
	end
	-- the breaker only answers under ~8 studs
	local t = os.clock()
	hh:MoveTo(br.Position)
	while H.alive and not H.paused and os.clock() - t < 8 and (rr.Position - br.Position).Magnitude > 6 do task.wait(0.15) end
	hh:MoveTo(rr.Position)
	task.wait(0.4)
	local ok, r, why
	if H.alive and not H.paused and S.AutoBreaker then ok, r, why = invoke("BreakerIntent", n, true) end
	farmWhy = (ok == true) and ("đã bật lại cầu dao " .. n) or ("cầu dao bị từ chối: " .. tostring(why or r))
	task.wait(1)
end)
step("AutoPower", 2, function()
 if S.AutoBuild then return end -- the growth owner handles power; two toggle writers would turn a new PC back off
	for d, k in pairs(world) do
		if d.Parent and k == "Machine" and d:GetAttribute("Running") == false and d:GetAttribute("Owner") == LP.UserId then
			local uid = d:GetAttribute("Uid")
			local a = anchorOf(d)
			if a and root() and canTry(powerTry, uid) then
				powerTry[uid] = os.clock() + 60 -- the Running attribute lags: never hammer the same machine
				walkTo(a.Position, 6, 20)
				local ok, r, why
				if H.alive and not H.paused and S.AutoPower then ok, r, why = invoke("PartIntent", "Power", uid) end
				farmWhy = (ok == true) and ("đã bật nguồn " .. d.Name) or ("bật nguồn bị từ chối: " .. tostring(why or r))
				task.wait(1)
			end
			break
		end
	end
end)
step("AutoCrate", 3, function()
	local at = tonumber(A.DailyCrateAt) or 0
	if not (os.time() >= at and canTry(crateTry, "n")) then return end
	crateTry.n = os.clock() + 60
	local crate = workspace:FindFirstChild("ShopCrate_Daily", true)
	local part = crate and (crate.PrimaryPart or crate:FindFirstChildWhichIsA("BasePart", true))
	if part then
		local before = LP:GetAttribute("DailyCrateAt")
		local sent, why = interactWith(part, 5, crate, "crate")
		task.wait(1)
		farmWhy = LP:GetAttribute("DailyCrateAt") ~= before and "đã nhận rương hằng ngày" or ("chưa xác nhận rương: " .. tostring(why or sent))
	end
end)
step("AutoTrain", 4, function()
	if (tonumber(A.SiteTrainTF) or 0) ~= 0 or not canTry(trainTry, "n") then return end
	if S.TrainSpareOnly and not (num("SiteCompute") > num("DemandCap")) then farmWhy = "đang chờ compute dư" return end
	trainTry.n = os.clock() + 45
	local ok, r, why = invoke("TrainingIntent", "StartRun")
	if ok == true then
		farmWhy = "đã bắt đầu đợt huấn luyện"
	else
		farmWhy = "huấn luyện bị từ chối: " .. tostring(why or r) -- the attribute lags behind the server: back off instead of hammering
	end
	task.wait(3)
end)
step("AutoBoxes", 5, function()
	local box = nearestClosedBox()
	if not box then return end
	local a = anchorOf(box)
	if not (a and root()) or not canTry(boxTry, box) then return end
	boxTry[box] = os.clock() + 45
	walkTo(a.Position, 5, 15)
	local ok, r, why
	if H.alive and not H.paused and S.AutoBoxes then ok, r, why = invoke("PartIntent", "OpenBox", box:GetAttribute("Uid")) end
	farmWhy = (ok == true) and ("đã mở " .. tostring(box:GetAttribute("Title"))) or ("mở hộp bị từ chối: " .. tostring(why or r))
	task.wait(1)
end)
step("AutoFlatten", 6, function()
	local flat
	for d, k in pairs(world) do
		if d.Parent and k == "Box" and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("Open") == true and d:GetAttribute("Flat") ~= true
			and (tonumber(d:GetAttribute("Count")) or 0) == 0 and d:GetAttribute("Content") == nil
			and not tostring(d:GetAttribute("Title")):lower():find("pallet") and canTry(flattenTry, d) then flat = d break end
	end
	if not flat then return end
	flattenTry[flat] = os.clock() + 45
	local a = anchorOf(flat)
	if a and root() then
		walkTo(a.Position, 6, 20)
		local ok, r, why
		if H.alive and not H.paused and S.AutoFlatten then ok, r, why = invoke("PartIntent", "Flatten", flat:GetAttribute("Uid")) end
		farmWhy = (ok == true) and "đã làm phẳng một hộp rỗng" or ("làm phẳng bị từ chối: " .. tostring(why or r))
		task.wait(1)
	end
end)
step("AutoRecycle", 7, function()
	local held = heldPart()
	if held and held:GetAttribute("Owner") == LP.UserId then
		-- only flat cartons are ever recycled automatically, never a real part
		if held:GetAttribute("Kind") ~= "Box" or held:GetAttribute("Flat") ~= true then return end
		local lot = myLot()
		local bin = lot and lot:FindFirstChild("RecycleBin", true)
		local a = bin and anchorOf(bin)
		if not (a and canTry(boxTry, bin)) then return end
		boxTry[bin] = os.clock() + 45
		if walkTo(a.Position, 4, 15) > 6 then return end
		local ok, r, why = invoke("PartIntent", "Recycle")
		farmWhy = (ok == true) and "đã tái chế một bìa các-tông" or ("tái chế bị từ chối: " .. tostring(why or r))
		task.wait(1)
		return
	end
	local flat
	for d, k in pairs(world) do
		if d.Parent and k == "Box" and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("Flat") == true and canTry(boxTry, d) then flat = d break end
	end
	if flat then
		boxTry[flat] = os.clock() + 45
		local ok, why = actions.pickup(flat)
		farmWhy = ok and "đã nhặt một bìa các-tông" or ("nhặt bìa bị từ chối: " .. tostring(why))
	end
end)
-- Growth owns one transaction at a time; the existing farm lock serializes it.
local growth = {pending = {}, retry = {}, phase = "Đang kiểm tra", controllers = {}}
H.growth = growth
local resume=G.BuildAIGrowthResume
G.BuildAIGrowthResume=nil
if resume and resume.job==game.JobId and resume.upgrading and resume.upgrading.rig and resume.upgrading.rig.Parent and resume.upgrading.rig:GetAttribute("Owner")==LP.UserId then growth.upgrading=resume.upgrading end
pcall(function()
  local saved=Http:JSONDecode(readfile("BuildAnAIHub.orders.json"))
  if type(saved)=="table" then
   for id,at in pairs(saved.pending or saved) do
    if type(id)=="string" and (type(at)=="table" or type(at)=="number") then growth.pending[id]=at end
   end
   if saved.upgrade and not growth.upgrading then growth.upgrading=saved.upgrade end
  end
end)
function growth.persist()
 local u=growth.upgrading
 local saved={pending=growth.pending,upgrade=u and {uid=u.uid or (u.rig and u.rig:GetAttribute("Uid")),gpu={Id=u.gpu.Id},psu=u.psu and {Id=u.psu.Id},ram=u.ram and {Id=u.ram.Id},ramPath=u.ramPath}}
 local ok=pcall(function() writefile("BuildAnAIHub.orders.json",Http:JSONEncode(saved)) end)
 growth.saveFailed=not ok
 if not ok then growth.phase="Không thể lưu tiến trình farm" end
 return ok
end
function growth.native(name, method, ...)
 local args = table.pack(...)
 return side(function()
  local controller = growth.controllers[name]
  if not controller then
   for _, m in ipairs(LP.PlayerScripts:GetDescendants()) do
    if m:IsA("ModuleScript") and m.Name == name then controller = require(m) break end
   end
   growth.controllers[name] = controller
  end
  assert(controller and type(controller[method]) == "function", "Controller không khả dụng")
  return controller[method](table.unpack(args, 1, args.n))
 end)
end
function growth.take(d)
  if not actions.active() then return false end
 local held = heldPart()
 if held == d then return true end
 if held then growth.native("GrabController", "PutDownNear") task.wait(0.8) return false end
 local a = anchorOf(d)
 if not a then return false end
 walkTo(a.Position, 5, 15)
 local checked,near=side(function()return root() and require(RS.Shared.Core.Handling).InReach(root().Position,d,0)end)
 if not checked or not near then growth.phase="Không thể với tới "..tostring(d:GetAttribute("Title")or d.Name) return false end
  if not actions.active() then return false end
 local called, confirmed = side(function()
  local gc=growth.controllers.GrabController
  if not gc then for _,m in ipairs(LP.PlayerScripts:GetDescendants()) do if m:IsA("ModuleScript") and m.Name=="GrabController" then gc=require(m) growth.controllers.GrabController=gc break end end end
  if not gc or not gc.Taken then return false end
  local taken=false
  local c=gc.Taken:Connect(function(model) if model==d then taken=true end end)
  local ok,started=pcall(gc.Take,d)
  local stop=os.clock()+4
   while ok and started and not taken and actions.active() and os.clock()<stop do task.wait(.1) end
  c:Disconnect()
  return taken
 end)
 if not called or not confirmed then growth.phase="Chưa xác nhận nhặt đồ" return false end
 local untilAt = os.clock() + 3
 repeat task.wait(0.1) until not H.alive or H.paused or d:GetAttribute("Holder") == LP.UserId or os.clock() >= untilAt
 return d:GetAttribute("Holder") == LP.UserId
end
function growth.cash()
 local ok,rep=growth.native("DataController","GetLocalData")
 if ok and rep and rep.Data and rep.Data.Economy and type(rep.Data.Economy.Cash)=="number" then return rep.Data.Economy.Cash,rep.Data.Economy end
 return tonumber((cashText():gsub("[^%d%.]",""))) or 0
end
function growth.stock(lot,id)
 local found={}
 for _,d in ipairs(lot and lot:GetDescendants() or {}) do
  if d:GetAttribute("Owner")==LP.UserId and d:GetAttribute("Uid") and
   ((d:GetAttribute("PartId")==id and not d:GetAttribute("Socket")) or (d:GetAttribute("Contains")==id and d:GetAttribute("Flat")~=true) or d:GetAttribute("Sells")==id) then found[d:GetAttribute("Uid")]=true end
 end
 return found
end
function growth.buy(id)
 local pending=growth.pending[id]
 if type(pending)=="table" then
  local arrived=false
  for uid in pairs(growth.stock(myLot(),id)) do if pending.before and not pending.before[uid] then arrived=true break end end
  if arrived then growth.pending[id]=nil growth.persist() return false,"Hàng đã tới: "..id end
  return false,(pending.state=="unknown" and "Mua hàng cần đối chiếu: " or "Đang chờ giao hàng: ")..id
 elseif type(pending)=="number" and os.time()<pending then return false,"Đang chờ giao hàng: "..id end
 local cash,data=growth.cash()
 for _,order in pairs(data and data.Orders or {}) do if order.Id==id or order.Item==id then return false,"Đang chờ giao hàng: "..id end end
 local loaded,eligible,price=side(function()
  local economy=require(RS.Shared.Core.Economy)
  local item=economy.Item(id)
  if not item or item.Exclusive or (item.Row and (item.Row.Exclusive or item.Row.ProductId or item.Row.PassId or item.Row.GamePassId or item.Row.Robux)) then return false,"Không phải món đồ mua bằng tiền thường: "..id end
  local yes,cost,why=economy.CanBuy(id,1,{Gen=num("Gen"),Premises=txt("CratePremises"),Cash=math.max(0,cash-S.KeepCash),Pending=data and data.Orders and #data.Orders or 0})
  return yes,yes and cost or tostring(why or cost)
 end)
 if not loaded or not eligible then return false,tostring(price or eligible) end
 if price<0 or price~=price or price==math.huge or cash-price<S.KeepCash or price>cash*S.BuyCapPct/100 then return false,"Đang tiết kiệm tiền cho "..id end
 if not H.alive or H.paused or not S.AutoFarm or not S.AutoBuild then return false,"Đã tạm dừng" end
 growth.pending[id]={state="unknown",at=os.time(),before=growth.stock(myLot(),id)}
  if not growth.persist() then growth.pending[id]=nil return false,"Không thể lưu ý định mua" end
 -- Apps.Shop / ShopBuy: Invoke("ShopIntent", "Buy", item.Id, quantity, ownerNil).
 local accepted,reply,why=invoke("ShopIntent","Buy",id,1,nil)
 if accepted==true then growth.pending[id].state="ordered" growth.pending[id].at=type(reply)=="table" and reply.At or os.time()
 elseif accepted==false and reply~="Error" and reply~="NoRemote" then growth.pending[id]=os.time()+60 end
 growth.persist()
 return accepted==true,accepted==true and ("Đã đặt mua "..id) or tostring(why or reply)
end
function growth.loose(lot, id)
 for _, d in ipairs(lot:GetDescendants()) do
  if d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("PartId") == id and (d:GetAttribute("State") == "Loose"or (d:GetAttribute("State")=="Held"and d:GetAttribute("Holder")==LP.UserId))then return d end
 end
end
function growth.installed(rig, path)
 for _, d in ipairs(rig:GetDescendants()) do if d:GetAttribute("Socket") == path then return d end end
end
growth.recipe = {{"Board", "BoardStarter"}, {"Psu", "PsuStarter"}, {"Board/Cpu", "CpuStarter"}, {"Board/Cooler", "CoolerStarter"}, {"Board/Ram1", "Ram8"}, {"Board/Gpu1", "GpuBudget"}, {"Drive1", "Drive250"}, {"Fan1", "Fan120"}, {"Fan2", "Fan120"}}
function growth.complete(rig, lot)
 for _, item in ipairs(growth.recipe) do
  if not growth.installed(rig, item[1]) then
   local d = growth.loose(lot, item[2])
   growth.phase = "Đang lắp đặt " .. item[1]
   if not d then
    for _, box in ipairs(lot:GetDescendants()) do
     if box:GetAttribute("Kind") == "Box" and box:GetAttribute("Contains") == item[2] and box:GetAttribute("Flat") ~= true then
      if box:GetAttribute("Open") ~= true then
       local a = anchorOf(box)
       if a and walkTo(a.Position, 5, 15) <= 7 and H.alive and not H.paused then invoke("PartIntent", "OpenBox", box:GetAttribute("Uid")) end
      end
      return false
     end
    end
    local _, why = growth.buy(item[2]) growth.phase = why return false
   end
   if not growth.take(d) then return false end
   local a = anchorOf(rig)
   if not a or walkTo(a.Position, 5, 15) > 7 or H.paused or not H.alive then return false end
   -- GrabController.seat: send(held, "Seat", held.Uid, caseUid, socketPath).
   local accepted, _, why = invoke("PartIntent", "Seat", d:GetAttribute("Uid"), rig:GetAttribute("Uid"), item[1])
   growth.phase = accepted and ("Đã lắp đặt " .. item[1]) or tostring(why)
   task.wait(0.8)
   return false
  end
 end
 return true
end
function growth.sources(lot, kind)
  local found = {}
  local live=lot.Building:GetAttribute("LiveCircuits")
  for _, p in ipairs(lot.Building:GetDescendants()) do
   if p:IsA("Attachment") and p:GetAttribute("PortType") == kind and p:GetAttribute("PortRole") == "Source" and not p:GetAttribute("Plugged")
    and p.Parent:IsA("BasePart") and p.Parent.Transparency < 0.95 then
     local circuit=p.Parent:GetAttribute("Circuit")
     if kind~="Power"or not circuit or (type(live)=="string"and live:find(","..tostring(circuit)..",",1,true))then found[#found+1] = p end
    end
 end
 return found
end
function growth.electrical(capacity)
 if not S.AutoElectrical or os.clock()<(growth.retry.electrical or 0) then return false end
 local cash=tonumber((cashText():gsub("[^%d%.]",""))) or 0
 local loaded, id=side(function()
  local core=require(RS.Shared.Core.Contractor)
  local cfg=require(RS.Balancing.Core.Contractor)
  local job=txt("ContractorJob")
  local profile={Loaded=true,Premises=txt("CratePremises"),Owned=txt("ContractorOwned"),Active=job~="" and job or nil,Cash=cash-S.KeepCash}
  local best,price
  for key,spec in pairs(cfg.Jobs) do
   if (not capacity or spec.Circuit) and #(spec.Outlets or {})>0 and spec.Price<=cash*S.BuyCapPct/100 and core.CanOrder(key,profile)==true then
    if not price or spec.Price<price then best,price=key,spec.Price end
   end
  end
  return best
 end)
 if not loaded or not id then growth.phase="Công việc điện không khả dụng hoặc đang giữ tiền" return false end
 growth.retry.electrical=os.clock()+120
 -- Services.Order: invoke("Order", job.Id), resolved to ContractorIntent.
 local accepted,_,why=invoke("ContractorIntent","Order",id)
 growth.phase=accepted and ("Đã gọi thợ điện: "..id) or tostring(why)
 return accepted==true
end

function growth.wire(rig, lot, kind)
 local sink = rig:FindFirstChild("Port_" .. kind, true)
 if not sink then growth.phase = "Thiếu cổng " .. kind return false end
 local uid = sink:GetAttribute("Plugged")
 local cable
  if uid then
   for _, d in ipairs(lot.Cables:GetDescendants()) do if d:GetAttribute("Uid") == uid then cable = d.Parent break end end
   if not cable then growth.phase="Đang chờ đồng bộ dây cáp" return false end
   for _,d in ipairs(cable:GetChildren())do
    if d:GetAttribute("Kind")=="Plug"and d:GetAttribute("Uid")~=uid and d:GetAttribute("State")=="Plugged"then
     for _,p in ipairs(lot.Building:GetDescendants())do
      if p:IsA("Attachment")and p:GetAttribute("PortRole")=="Source"and p:GetAttribute("PortType")==kind and p:GetAttribute("Plugged")==d:GetAttribute("Uid")then return true end
     end
    end
   end
  end
  local source, plug, best = nil, nil, math.huge
  local available=growth.sources(lot,kind)
  if #available==0 then growth.phase="Không có nguồn "..kind.." trống" if kind=="Power" then growth.electrical(false) end return false end
  local function choose(group,role,freeOnly)
   for _,port in ipairs(available)do
    local dist=(port.WorldPosition-sink.WorldPosition).Magnitude
    for _,d in ipairs(group:GetDescendants())do
     if d:GetAttribute("Kind")=="Plug"and d:GetAttribute("Owner")==LP.UserId and d:GetAttribute("PortType")==kind
      and (d:GetAttribute("State")=="Loose"or d:GetAttribute("State")=="Held")
      and (d:GetAttribute("Fits")=="Any"or d:GetAttribute("Fits")==role)
      and tonumber(d:GetAttribute("Length"))and d:GetAttribute("Length")>=dist and dist<best then
      local free=true
      if freeOnly then for _,other in ipairs(d.Parent:GetChildren())do if other:GetAttribute("Kind")=="Plug"and other:GetAttribute("State")=="Plugged"then free=false break end end end
      if free then source,plug,best=port,d,dist end
     end
    end
   end
  end
  if cable then choose(cable,"Source",false)end
  if not plug then choose(lot.Cables,"Sink",true)end
  if not plug then
   local _, why = growth.buy(kind == "Power" and "PowerLeadLong" or "NetLeadLong") growth.phase = why return false
  end
  if uid and plug.Parent~=cable then
   if os.clock()<(growth.retry[uid]or 0)then growth.phase="Đang chờ xác nhận rút dây" return false end
   if walkTo(sink.WorldPosition,5,15)>7 or not actions.active()then return false end
   growth.retry[uid]=os.clock()+8
   -- CableController.unplug: preserve the old lead; release only this PC's sink after a replacement exists.
   local ok,_,why=invoke("PowerIntent","Unplug",uid)
   growth.phase=ok and ("Đang thay dây "..kind.." ngắn")or tostring(why)
   task.wait(.8)
   return false
  end
 if not growth.take(plug) then return false end
 local port = uid and source or sink
 if walkTo(port.WorldPosition, 5, 15) > 7 then return false end
 if os.clock()<(growth.retry[port] or 0) then growth.phase="Đang chờ sau khi cổng bị từ chối" return false end
 local ok, why = actions.plugAt(port)
 if not ok then growth.retry[port]=os.clock()+45 end
 growth.phase = ok and ("Đã kết nối " .. kind) or tostring(why)
 return false
end
function growth.layout(rig, lot)
  local power,net=rig:FindFirstChild("Port_Power",true),rig:FindFirstChild("Port_Net",true)
  if not power or not net then growth.phase="Đang chờ cổng máy" return false end
  if power:GetAttribute("Plugged") or net:GetAttribute("Plugged") then return true end
  for _,kind in ipairs({"Power","Net"})do
   if #growth.sources(lot,kind)==0 then growth.phase="Không có nguồn "..kind.." trống khả dụng" if kind=="Power"then growth.electrical(false)end return false end
   local sample
   for _,d in ipairs(lot.Cables:GetDescendants())do if d:GetAttribute("Kind")=="Plug"and d:GetAttribute("PortType")==kind and (d:GetAttribute("Fits")=="Any"or d:GetAttribute("Fits")=="Sink")then sample=d break end end
   if not sample then local _,why=growth.buy(kind=="Power"and "PowerLeadLong"or "NetLeadLong")growth.phase=why return false end
  end
  local body=anchorOf(rig)
  local origin=body.CFrame
  local pivot=origin:ToObjectSpace(rig:GetPivot())
  local ok, resting = side(function()
   local handling = require(RS.Shared.Core.Handling)
   local cables = require(RS.Balancing.Core.Cables)
   local function clear(candidate)
    for _, kind in ipairs({"Power", "Net"}) do
     local port = rig:FindFirstChild("Port_" .. kind, true)
    local fits, plug = kind == "Power" and "Sink" or "Any", nil
    for _, d in ipairs(lot.Cables:GetDescendants()) do
     if d:GetAttribute("Kind") == "Plug" and d:GetAttribute("PortType") == kind and d:GetAttribute("Fits") == fits then plug = d break end
    end
    if not plug then return false end
    local rootPart = anchorOf(plug)
    local pin = rootPart:FindFirstChild("Pin")
    if not pin or not pin:IsA("Attachment") then return false end
     local cf = candidate*origin:ToObjectSpace(port.WorldCFrame)
    local seat = pin.CFrame:Inverse()
    local extent = ((cf * seat).Position-cf.Position):Dot(cf.LookVector) + rootPart.Size.Z*0.5
    if extent > 0.05 and not handling.Clear(cf*CFrame.new(0,0,-(extent*0.5+(cables.Clearance and cables.Clearance.Gap or 0))),Vector3.new(rootPart.Size.X,rootPart.Size.Y,extent),{rig,plug,LP.Character}) then return false end
    local reach = false
    for _, source in ipairs(growth.sources(lot, kind)) do if (source.WorldPosition-cf.Position).Magnitude <= 24 then reach = true break end end
    if not reach then return false end
   end
   return true
  end
   if clear(origin) then return origin end
   local centers={origin.Position}
   for _,other in ipairs(lot.Objects:GetChildren())do if other~=rig and other:GetAttribute("Kind")=="Case"then centers[#centers+1]=anchorOf(other).Position end end
   for _,p in ipairs(growth.sources(lot,"Power"))do centers[#centers+1]=p.WorldPosition end
   -- ponytail: bounded local placement candidates; a larger floor planner is only needed for dense rack layouts.
   for _,center in ipairs(centers)do for _,x in ipairs({0,5,-5,10,-10})do for _,z in ipairs({0,5,-5,10,-10})do
    local drop=handling.Drop(Vector3.new(center.X+x,origin.Y+4,center.Z+z),12,{rig,LP.Character})
    if drop and math.abs(drop.Position.Y-(origin.Y-body.Size.Y/2))<4 then
     local candidate=handling.Settle(CFrame.new(drop.Position+Vector3.new(0,body.Size.Y/2,0))*handling.Upright(origin).Rotation,body.Size,{rig,LP.Character})
     if candidate and clear(candidate)then return candidate end
    end
   end end end
  end)
  if not ok or not resting then growth.phase = not ok and ("Kiểm tra vị trí: "..tostring(resting)) or "Không có vị trí đủ khoảng trống đầu cắm và tầm dây" return false end
  if (resting.Position-origin.Position).Magnitude < 0.01 then return true end
  if not growth.take(rig) then return false end
  if walkTo(resting.Position,5,20)>7 or not H.alive or H.paused then return false end
  -- GrabController.PutDownNear: resting bounds CFrame * Held.Base -> model transform.
  local accepted, _, why = invoke("PartIntent", "PutDown", rig:GetAttribute("Uid"), resting*pivot, nil)
  growth.phase = accepted and "Đã đặt vỏ máy có đủ khoảng trống" or tostring(why)
  task.wait(1)
  return false
end

function growth.buildPayback(lot)
 local cash=growth.cash()
 local ok,cost,watts,compute=side(function()
  local machine=require(RS.Shared.Core.Machine)
  local economy=require(RS.Shared.Core.Economy)
  local total,draw=0,0
  local needed={CaseStarter=1}
  for _,row in ipairs(growth.recipe)do needed[row[2]]=(needed[row[2]]or 0)+1 end
  for id,n in pairs(needed)do
   local spec=machine.Part(id)
   local have=0
   for _,d in ipairs(lot:GetDescendants())do if d:GetAttribute("PartId")==id and d:GetAttribute("Owner")==LP.UserId and d:GetAttribute("State")=="Loose"and not d:GetAttribute("Socket")then have+=1 end end
   local missing=math.max(0,n-have)
   if missing>0 then
    local yes,price=economy.CanBuy(id,1,{Gen=num("Gen"),Premises=txt("CratePremises"),Cash=math.max(0,cash-S.KeepCash),Pending=0})
    if not yes or price>cash*S.BuyCapPct/100 then return math.huge,0,0 end
    total+=missing*price
   end
   draw+=n*(spec.Watts or 0)
   end
   local shop=require(RS.Balancing.Core.Shop)
   for _,id in ipairs({"PowerLeadLong","NetLeadLong"})do
    local price=shop.Prices[id]or 0
    if price>cash*S.BuyCapPct/100 then return math.huge,0,0 end
    total+=price
   end
   return total,economy.BillPerMinute(draw),machine.Part("GpuBudget").Compute
  end)
 local gain=math.min(compute or 0,math.max(0,num("DemandCap")-num("SiteCompute")))*num("IncomePerMin")/math.max(num("SiteCompute"),1)-(watts or 0)
 return ok and cost<=cash-S.KeepCash and gain>0 and cost/gain or math.huge
end

function growth.upgrade(rigs, lot, preview)
 if not S.AutoUpgrade then growth.phase = "Các PC hiện có đang chạy; đã tạm dừng nâng cấp" return end
 local loaded, hw = side(function() return require(RS.Balancing.Core.Hardware) end)
 if not loaded then return end
  local function unlocked(spec)
   if spec.Exclusive or spec.ProductId or spec.PassId or spec.GamePassId or spec.Robux or spec.Sold == false then return false end
  for k,v in pairs(spec.Unlock or {}) do
   if k == "Gen" then if num("Gen") < v then return false end
    elseif k == "Premises" then
     local _,shop=side(function()return require(RS.Balancing.Core.Shop)end)
     local have,want=0,math.huge
     for i,name in ipairs(shop and shop.PremisesOrder or {})do if name==txt("CratePremises")then have=i end if name==v then want=i end end
     if have<want then return false end
   else return false end
  end
  return true
 end
  local choice, score
  local cash=growth.cash()
  local costs={}
  local function cashCost(spec)
   if costs[spec.Id]~=nil then return costs[spec.Id]end
   if growth.loose(lot,spec.Id)then costs[spec.Id]=0 return 0 end
   local ok,price=side(function()
    local e=require(RS.Shared.Core.Economy)
    local yes,amount=e.CanBuy(spec.Id,1,{Gen=num("Gen"),Premises=txt("CratePremises"),Cash=math.max(0,cash-S.KeepCash),Pending=0})
    return yes and type(amount)=="number"and amount>=0 and amount<=cash*S.BuyCapPct/100 and amount or math.huge
   end)
   costs[spec.Id]=ok and price or math.huge
   return costs[spec.Id]
  end
  local _,machine=side(function()return require(RS.Shared.Core.Machine)end)
  local billReady,billPerWatt=side(function()return require(RS.Shared.Core.Economy).BillPerMinute(1)end)
  if not billReady or not machine then growth.phase="Đang chờ dữ liệu kinh tế" return end
  local revenue=num("IncomePerMin")/math.max(num("SiteCompute"),1)
  if revenue<=0 then revenue=1 end
 for _, rig in ipairs(rigs) do
  local gpu, psu = growth.installed(rig,"Board/Gpu1"), growth.installed(rig,"Psu")
  if gpu and psu then
   local _, current = side(function() return require(RS.Shared.Core.Machine).Part(gpu:GetAttribute("PartId")) end)
   local _, supply = side(function() return require(RS.Shared.Core.Machine).Part(psu:GetAttribute("PartId")) end)
   local watts, ram = 0, 0
   for _, d in ipairs(rig:GetDescendants()) do
    if d:GetAttribute("Socket") then
     local _, spec = side(function() return require(RS.Shared.Core.Machine).Part(d:GetAttribute("PartId")) end)
     if spec then watts += spec.Watts or 0 ram += spec.RamGB or 0 end
    end
   end
   if current and supply then
    for _, spec in pairs(hw.Parts) do
       if spec.Kind == "Gpu" and not spec.Form and unlocked(spec) and spec.Compute > (current.Compute or 0) and cashCost(spec)<math.huge then
       local memory,ramPath,ramPrice,ramWatts=nil,nil,0,0
       if (spec.RamNeedGB or 0)>ram then
        ramPrice=math.huge
        for _,path in ipairs({"Board/Ram1","Board/Ram2"})do
         local old=growth.installed(rig,path)
         local oldSpec=old and machine.Part(old:GetAttribute("PartId"))
         for _,candidate in pairs(hw.Parts)do
           if candidate.Kind=="Ram" and not candidate.Form and unlocked(candidate) and ram-(oldSpec and oldSpec.RamGB or 0)+(candidate.RamGB or 0)>=(spec.RamNeedGB or 0) and cashCost(candidate)<ramPrice then
            memory,ramPath,ramPrice,ramWatts=candidate,path,cashCost(candidate),(candidate.Watts or 0)-(oldSpec and oldSpec.Watts or 0)
          end
         end
        end
       end
       local need = watts-(current.Watts or 0)+(spec.Watts or 0)+ramWatts
      local extra, extraPrice = nil, math.huge
      if need <= supply.CapacityWatts then extraPrice = 0 else
       for _, candidate in pairs(hw.Parts) do
          if candidate.Kind == "Psu" and not candidate.Form and unlocked(candidate) and candidate.CapacityWatts >= need and cashCost(candidate) < extraPrice then extra,extraPrice = candidate,cashCost(candidate) end
       end
      end
      local gain = math.min(spec.Compute-current.Compute,math.max(0,num("DemandCap")-num("SiteCompute")))
       if extraPrice < math.huge and ramPrice < math.huge and gain > 0 then
         local net=gain*revenue-math.max(0,need-watts)*billPerWatt
         local purchaseCost=cashCost(spec)+extraPrice+ramPrice
         local cost = net>0 and purchaseCost<=cash-S.KeepCash and purchaseCost/net or math.huge
         if cost<math.huge and (not score or cost < score) then score,choice = cost,{rig=rig,gpu=spec,psu=extra,ram=memory,ramPath=ramPath,payback=cost,netGain=net} end
      end
     end
    end
   end
  end
 end
  if preview then return choice,score end
  choice = growth.upgrading or choice
  if not choice then growth.phase = "Không có bản nâng cấp compute nào đã mở khóa & tương thích" return end
  if not choice.rig then for _,rig in ipairs(rigs)do if rig:GetAttribute("Uid")==choice.uid then choice.rig=rig break end end end
  if not choice.rig or not choice.rig.Parent then growth.phase="Đang chờ PC cần nâng cấp tải xong" return end
  for _,key in ipairs({"gpu","psu","ram"})do if choice[key]then for _,spec in pairs(hw.Parts)do if spec.Id==choice[key].Id then choice[key]=spec break end end end end
  if choice.ram then local fitted=growth.installed(choice.rig,choice.ramPath)if fitted and fitted:GetAttribute("PartId")==choice.ram.Id then choice.ram=nil end end
  if choice.psu then
   local fitted=growth.installed(choice.rig,"Psu")
   if fitted and fitted:GetAttribute("PartId")==choice.psu.Id then choice.psu=nil end
  end
  local fitted=growth.installed(choice.rig,"Board/Gpu1")
   if not choice.psu and not choice.ram and fitted and fitted:GetAttribute("PartId")==choice.gpu.Id then growth.upgrading=nil growth.persist() growth.phase="Đã lắp nâng cấp; đang chờ bật nguồn" return end
  growth.upgrading=choice
  if not growth.persist()then return end
  -- Buy the replacement before interrupting an earning PC. Preserve every removed part.
  local gpuInstalled=growth.installed(choice.rig,"Board/Gpu1")
  if not (gpuInstalled and gpuInstalled:GetAttribute("PartId")==choice.gpu.Id) and not growth.loose(lot,choice.gpu.Id) then local _,why=growth.buy(choice.gpu.Id) growth.phase=why return end
  if choice.psu and not growth.loose(lot,choice.psu.Id) then local _,why=growth.buy(choice.psu.Id) growth.phase=why return end
  if choice.ram and not growth.loose(lot,choice.ram.Id) then local _,why=growth.buy(choice.ram.Id) growth.phase=why return end
  local target, path = choice.psu or choice.ram or choice.gpu, choice.psu and "Psu" or (choice.ram and choice.ramPath or "Board/Gpu1")
 local replacement = growth.loose(lot,target.Id)
 if not replacement then local _,why = growth.buy(target.Id) growth.phase=why return end
  growth.upgrading = choice
  if not growth.persist() then return end
 local rig = choice.rig
 if rig:GetAttribute("Running") == true then
  local uid=rig:GetAttribute("Uid")
  if os.clock() >= (growth.retry[uid] or 0) then
   growth.retry[uid]=os.clock()+60
   if walkTo(anchorOf(rig).Position,5,15)<=7 and H.alive and not H.paused then invoke("PartIntent","Power",uid) end
  end
  growth.phase="Đang tắt PC để thay linh kiện đã sở hữu" return
 end
 local old=growth.installed(rig,path)
 if old then
  if growth.take(old) then growth.native("GrabController","PutDownNear") end
  growth.phase="Đang giữ lại linh kiện cũ "..path return
 end
 if not growth.take(replacement) then return end
 if walkTo(anchorOf(rig).Position,5,15)<=7 and H.alive and not H.paused then
  local ok,_,why=invoke("PartIntent","Seat",replacement:GetAttribute("Uid"),rig:GetAttribute("Uid"),path)
  growth.phase=ok and "Đã lắp nâng cấp; đang kiểm tra khởi động lại" or tostring(why)
   if ok then growth.retry[rig:GetAttribute("Uid")]=0 end -- reconcile the installed socket on the next tick, including after reload
 end
end

function growth.tick()
  if not H.alive or H.paused or not S.AutoFarm or not S.AutoBuild then return end
  if growth.saveFailed and not growth.persist()then return end
  local lot = myLot()
  if not lot then return end
  local settled=false
  for id,pending in pairs(growth.pending)do
   if type(pending)=="table" and pending.before then for uid in pairs(growth.stock(lot,id))do if not pending.before[uid]then growth.pending[id]=nil settled=true break end end
   elseif type(pending)=="number"and pending<os.time()then growth.pending[id]=nil settled=true end
  end
  if settled and not growth.persist()then return end
 local box = nearestClosedBox()
 if box then
  boxTry[box]=os.clock()+45
  if walkTo(anchorOf(box).Position,5,15)<=7 and H.alive and not H.paused then invoke("PartIntent","OpenBox",box:GetAttribute("Uid")) end
  growth.phase="Đang mở kiện hàng" return
 end
 local rigs = {}
 for _, d in ipairs(lot.Objects:GetChildren()) do if d:GetAttribute("Kind") == "Case" and d:GetAttribute("Owner") == LP.UserId then rigs[#rigs+1] = d end end
 table.sort(rigs, function(a,b) return a:GetAttribute("Uid") < b:GetAttribute("Uid") end)
 if growth.upgrading then growth.upgrade(rigs,lot) return end
 for _, rig in ipairs(rigs) do
  if rig:GetAttribute("Running") ~= true then
   if not growth.layout(rig, lot) then return end
   if not growth.complete(rig, lot) then return end
   if not growth.wire(rig, lot, "Power") then return end
   if not growth.wire(rig, lot, "Net") then return end
   local uid = rig:GetAttribute("Uid")
   if os.clock() >= (growth.retry[uid] or 0) then
    growth.retry[uid] = os.clock() + 60
    if walkTo(anchorOf(rig).Position, 5, 15) <= 7 and H.alive and not H.paused then
     local ok, _, why = invoke("PartIntent", "Power", uid)
     growth.phase = ok and "Đang chờ máy hoạt động" or tostring(why)
     if not ok and tostring(why):lower():find("power",1,true) then growth.electrical(true) end
    end
   end
   return
  end
 end
   if #rigs < S.MaxPCs then
    local candidate,payback=growth.upgrade(rigs,lot,true)
    local build=growth.buildPayback(lot)
    if build<math.huge and (not candidate or (payback or math.huge)>=build)then local _,why=growth.buy("CaseStarter") growth.phase=why return end
    if not candidate then growth.phase="Đang tiết kiệm cho bản build hoặc nâng cấp khả thi" return end
   end
 growth.upgrade(rigs,lot)
end

step("AutoBuild",8,function() growth.tick() farmWhy = growth.phase end)
step("AutoArchitect", 10, function()
	if A.Hired ~= nil or not canTry(powerTry, "arch") then return end
	powerTry.arch = os.clock() + 120
	local ok, why = actions.hireArchitect()
	farmWhy = ok and "đã thuê kiến trúc sư" or ("kiến trúc sư: " .. tostring(why))
end)
step("AutoDesert", 11, function()
	if not canTry(powerTry, "desert") then return end
	powerTry.desert = os.clock() + 120
	local ok, why = actions.desertBuild()
	farmWhy = (ok and "sa mạc: " or "sa mạc: ") .. tostring(why)
end)
step("AutoPremises", 12, function()
	if not canTry(powerTry, "prem") then return end
	powerTry.prem = os.clock() + 300
	local ok, why = actions.buyPremises()
	farmWhy = ok and ("mặt bằng: " .. tostring(why)) or ("mặt bằng: " .. tostring(why))
end)
table.sort(farmSteps, function(a, b) return a.pri < b.pri end)
local function farmTick()
	if H.paused or not S.AutoFarm then return end
 if G.BuildAIRequestRecord and not G.BuildAIRequestRecord.done then farmWhy="Đang chờ yêu cầu server hoàn tất" return end
	for _, st in ipairs(farmSteps) do
		if S[st.key] and H.alive and not H.paused then
			actions.farmKey=st.key
			local ok, err = pcall(st.fn)
			actions.farmKey=nil
			if not ok then farmWhy = "Đã dừng: " .. tostring(err) end
		end
	end
end
-- finish tracker: every system and its live state, for the Finish tab and the goal loop
local finishRows = {}
local function addSystem(def) finishRows[#finishRows + 1] = def end
local function countOwned(pred)
	local n = 0
	for d, k in pairs(world) do if d.Parent and pred(d, k) then n += 1 end end
	return n
end
addSystem({id = "breaker", name = "Cầu dao (Breakers)", key = "AutoBreaker", pri = 1, status = function()
	local n = tonumber(tostring(A.HudAlert or ""):match("Breaker (%d+) is off"))
	return n and "blocked" or "active", n and ("Cầu dao " .. n .. " đang tắt") or "tất cả đều bật"
end})
addSystem({id = "power", name = "Nguồn máy móc", key = "AutoPower", pri = 2, status = function()
	local off = countOwned(function(d, k) return k == "Machine" and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("Running") == false end)
	return off > 0 and "blocked" or "active", off > 0 and (off .. " máy đang tắt") or "tất cả đang chạy"
end})
addSystem({id = "crate", name = "Rương hằng ngày", key = "AutoCrate", pri = 3, status = function()
	local at = tonumber(A.DailyCrateAt) or 0
	if os.time() >= at then return "blocked", "sẵn sàng nhận" end
	return "active", string.format("sau %.1f giờ", (at - os.time()) / 3600)
end})
addSystem({id = "train", name = "Huấn luyện (Training)", key = "AutoTrain", pri = 4, status = function()
	if (tonumber(A.SiteTrainTF) or 0) == 0 then return "blocked", "không có đợt nào đang chạy" end
	return "active", txt("TrainPhase") .. " · tốc độ " .. tostring(num("RunRate"))
end})
addSystem({id = "boxes", name = "Mở hộp", key = "AutoBoxes", pri = 5, status = function()
	local n = countOwned(function(d, k) return k == "Box" and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("Open") == false end)
	return n > 0 and "blocked" or "active", n > 0 and (n .. " hộp đang chờ") or "không có hộp nào"
end})
addSystem({id = "flatten", name = "Làm phẳng hộp", key = "AutoFlatten", pri = 6, status = function()
	local n = countOwned(function(d, k) return k == "Box" and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("Open") == true and d:GetAttribute("Flat") ~= true and (tonumber(d:GetAttribute("Count")) or 0) == 0 and d:GetAttribute("Content") == nil end)
	return n > 0 and "blocked" or "active", n > 0 and (n .. " hộp rỗng") or "không có"
end})
addSystem({id = "recycle", name = "Tái chế", key = "AutoRecycle", pri = 7, status = function()
	local held = heldPart()
	if held and held:GetAttribute("Owner") == LP.UserId then
		if held:GetAttribute("Kind") == "Box" and held:GetAttribute("Flat") == true then return "blocked", "đang cầm bìa các-tông" end
		return "active", "đang cầm " .. tostring(held:GetAttribute("Title") or held.Name) .. " (giữ lại)"
	end
	local n = countOwned(function(d, k) return k == "Box" and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("Flat") == true end)
	return n > 0 and "blocked" or "active", n > 0 and (n .. " bìa cần tái chế") or "không có gì để tái chế"
end})
addSystem({id = "codes", name = "Mã code", key = "AutoCodes", pri = 8, status = function() return "unknown", "nhập theo yêu cầu" end})
addSystem({id = "build", name = "Lắp ráp, đi dây & mở rộng PC", key = "AutoBuild", pri = 9, status = function()
 local lot=myLot() local online=0
 for _,rig in ipairs(lot and lot.Objects:GetChildren() or {}) do if rig:GetAttribute("Kind")=="Case" and rig:GetAttribute("Running")==true then online+=1 end end
 return online>=S.MaxPCs and not growth.upgrading and "done" or "blocked",tostring(online).."/"..tostring(S.MaxPCs).." trực tuyến · "..tostring(growth.phase)
end})
addSystem({id = "premises", name = "Nâng cấp mặt bằng", key = "AutoPremises", pri = 12, status = function()
	return "active", "mặt bằng " .. tostring(A.CratePremises or "?")
end})
addSystem({id = "architect", name = "Kiến trúc sư", key = "AutoArchitect", pri = 13, status = function()
	if A.Hired ~= nil then return "active", "đã thuê" end
	return "blocked", "chưa thuê"
end})
addSystem({id = "desert", name = "Khu sa mạc", key = "AutoDesert", pri = 14, status = function()
	local phase = tonumber(A.BuildPhase) or 0
	if phase > 0 then return "active", "giai đoạn " .. phase .. " · đội " .. tostring(A.BuildCrew) end
	local portal, rr = workspace:FindFirstChild("PortalDesert", true), root()
	local pa = portal and (portal:IsA("BasePart") and portal or (portal.PrimaryPart or portal:FindFirstChildWhichIsA("BasePart", true)))
	local near = pa and rr and (pa.Position - rr.Position).Magnitude <= 60
	return near and "blocked" or "active", near and "tại khu vực · sẵn sàng bắt đầu" or "không ở khu sa mạc"
end})
addSystem({id = "sell", name = "Bán linh kiện rời", pri = 15, status = function()
	local n, sellable = 0, 0
	for d in pairs(world) do
		if d.Parent and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("State") == "Loose" then
			n += 1
			if not KEEP_KINDS[tostring(d:GetAttribute("Kind"))] then sellable += 1 end
		end
	end
	return "active", n .. " rời · " .. sellable .. " bán được · " .. (n - sellable) .. " giữ lại"
end})
addSystem({id="wiring",name="Đi dây PC",status=function()
 local lot=myLot() local missing=0
 for _,rig in ipairs(lot and lot.Objects:GetChildren() or {}) do if rig:GetAttribute("Kind")=="Case" then
  for _,kind in ipairs({"Power","Net"}) do local p=rig:FindFirstChild("Port_"..kind,true) if not p or not p:GetAttribute("Plugged") then missing+=1 end end
 end end
 return missing==0 and "done" or "blocked",missing==0 and "đã kết nối cổng máy" or (missing.." cổng máy chưa kết nối")
end})
addSystem({id="purchases",name="Đơn hàng thiếu linh kiện",status=function() local n=0 for _,at in pairs(growth.pending) do if type(at)=="table" or at>os.time() then n+=1 end end return n==0 and "done" or "active",n.." đơn đang chờ giao" end})
for _, nm in ipairs({"Đội ngũ (Crew)", "Kệ máy (Racks)", "Cà phê (Coffee)"}) do
	addSystem({id = nm, name = nm, status = function() return "unknown", "chưa được ánh xạ" end})
end
loop(function() return S.LoopDelay end, function()
 if H.paused or actions.busy then return end
 actions.busy = true
 local ok, err = pcall(farmTick)
 actions.busy = false
 if not ok then farmWhy = "Đã dừng: " .. tostring(err) end
end)

----------------------------------------------------------------- menu
local T = UI.tab("Chính")
T:section("Trạng thái")
local status = T:label("…")
T:section("Giới thiệu")
T:label("Tạo bởi Stizzyyy · luôn miễn phí & không cần key.\nThấy script này bị khóa sau key? Đó là bản sao ăn cắp.")
T:label("Trạng thái được đọc từ thuộc tính replicated của game. Tự động hóa chỉ sử dụng đường dẫn tương tác gốc của game.")

T = UI.tab("Hiển thị")
T:section("ESP")
T:toggle("Bật ESP tổng​​", "ESP", save, "Hiển thị tên và khoảng cách trên các vật thể có thể tương tác, kèm viền mờ cho vật ở gần.")
T:toggle("Hộp hàng​​", "ESPBoxes", save)
T:toggle("Máy móc​​", "ESPMachines", save)
T:toggle("Linh kiện rời​​", "ESPParts", save)
T:toggle("Dây cáp​​", "ESPCables", save)
T:toggle("Vật tương tác​​", "ESPInteract", save)
T:toggle("Phương tiện​​", "ESPVehicles", save)
T:toggle("Người chơi​​", "ESPPlayers", save)
T:toggle("Hiện tên​​", "ESPNames", save)
T:toggle("Hiện khoảng cách​​", "ESPDistance", save)
T:slider("Khoảng cách tối đa", "ESPMax", 50, 2000, 25, save)

T = UI.tab("Farm")
T:section("Huấn luyện")
T:toggle("Tự động huấn luyện\u{200B}\u{200B}", "AutoTrain", save, "Bắt đầu thế hệ mới ngay khi xong thế hệ trước và tiếp tục đợt đang tạm dừng.")
T:toggle("Chỉ chạy khi dư compute\u{200B}\u{200B}", "TrainSpareOnly", save, "Chỉ bắt đầu chạy khi compute cao hơn giới hạn nhu cầu, tránh lãng phí tài nguyên có thể bán.")
T:toggle("Nâng cấp compute\u{200B}\u{200B}", "AutoUpgrade", save, "Chọn gói nâng cấp GPU, RAM và PSU tương thích theo thời gian hoàn vốn ước tính. Giữ lại linh kiện cũ.")
T:toggle("Mở rộng hệ thống điện\u{200B}\u{200B}", "AutoElectrical", save, "Đặt lịch thợ điện khi thiếu ổ cắm hoặc công suất. Tuân thủ giới hạn tiền mặt đã cài.")
T:slider("Mục tiêu số PC", "MaxPCs", 1, 8, 1, save, "Phát triển đến số lượng PC này, so sánh giữa lắp máy mới và nâng cấp.")
T:section("Linh kiện và dây cáp")
T:button("Nhặt linh kiện rời gần nhất", function() task.spawn(function() runAction(function()
 local best, dist = nil, math.huge
 for d in pairs(world) do
  if d.Parent and d:GetAttribute("Owner") == LP.UserId and d:GetAttribute("State") == "Loose" and d:GetAttribute("Kind") ~= "Case" and d:GetAttribute("Kind") ~= "Box" then
   local a, r = anchorOf(d), root()
   if a and r and (a.Position-r.Position).Magnitude < dist then best, dist = d, (a.Position-r.Position).Magnitude end
  end
 end
 return actions.pickup(best)
end) end) end, "Đi tới linh kiện rời gần nhất và nhặt lên. Cần executor mạnh hơn.")
T:button("Cắm một đầu dây rời", function() task.spawn(function() runAction(actions.connectLead) end) end, "Kết nối đầu dây rời của bạn vào cổng trống tương thích trong tầm dây. Cần executor mạnh hơn.")
T:button("Tái chế linh kiện đang cầm (sẽ xóa)", function() task.spawn(function() runAction(actions.recycle) end) end, "Tái chế vĩnh viễn linh kiện bạn đang cầm tại thùng rác. Không tự chọn thay bạn.")
T:section("Máy móc")
T:toggle("Tự động bật nguồn\u{200B}\u{200B}", "AutoPower", save, "Đi tới từng máy đang tắt và bật nguồn lên.")
T:section("Hộp hàng")
T:toggle("Tự động mở hộp\u{200B}\u{200B}", "AutoBoxes", save, "Đi tới từng hộp giao hàng và mở ra; tự lùi lại nếu bị từ chối.")
T:toggle("Tự động làm phẳng hộp\u{200B}\u{200B}", "AutoFlatten", save, "Làm phẳng các hộp rỗng đã mở để lô đất gọn gàng.")
T:section("Phần thưởng")
T:toggle("Tự nhận rương hằng ngày\u{200B}\u{200B}", "AutoCrate", save, "Đi tới rương hằng ngày và nhận ngay khi sẵn sàng (mỗi 20 giờ).")
T:section("Điện năng")
T:toggle("Tự bật lại cầu dao\u{200B}\u{200B}", "AutoBreaker", save, "Khi cầu dao bị ngắt, tự động đi tới và bật lại.")
T:slider("Độ trễ vòng lặp (giây)", "LoopDelay", 0.5, 10, 0.5, save, "Thời gian nghỉ giữa các bước farm.")
local farmInfo = T:label("…")
T = UI.tab("Hoàn thành")
T:section("Tổng điều khiển")
T:toggle("Auto farm (tổng)\u{200B}\u{200B}", "AutoFarm", save, "Vòng lặp mục tiêu. Tắt = dừng toàn bộ tự động hóa bên dưới; trình theo dõi vẫn chạy.")
T:section("Tiến độ")
local prog = row(T, 60)
local progTxt = th(inst("TextLabel", {Text = "…", FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 8), Size = UDim2.new(1, -32, 0, 20), TextXAlignment = Enum.TextXAlignment.Left}, prog), "TextColor3", "text")
local barBg = inst("Frame", {Position = UDim2.new(0, 16, 0, 38), Size = UDim2.new(1, -32, 0, 8), BackgroundColor3 = WHITE, BackgroundTransparency = 0.85, BorderSizePixel = 0}, prog)
corner(barBg, "pill")
local barFill = inst("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0}, barBg)
corner(barFill, "pill") accentGrad(barFill, 0)
T:section("Trở ngại tiếp theo")
local nextLbl = T:label("…")
T:section("Hệ thống")
local DOT = {blocked = Color3.fromRGB(255, 95, 87), active = Color3.fromRGB(40, 200, 64), done = Color3.fromRGB(90, 200, 255), unknown = Color3.fromRGB(130, 130, 140)}
local finishPaint = {}
local function miniToggle(f, key)
	local b = th(inst("TextButton", {FontFace = face(SEMI), TextSize = 11, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -84, 0.5, 0), Size = UDim2.fromOffset(52, 22), AutoButtonColor = false}, f), "TextColor3", "text")
	corner(b, "pill") liquid(b) pressable(b)
	local function paint()
		local on = S[key] == true
		b.Text = on and "BẬT" or "TẮT"
		b.BackgroundTransparency = on and 0.05 or math.clamp(TH.glass / 100 + 0.82, 0, 0.95)
	end
	local group = UI.toggles[key] or {} UI.toggles[key] = group group[#group + 1] = paint
	b.MouseButton1Click:Connect(function() S[key] = not S[key] for _, p in ipairs(group) do p() end save() end)
	paint()
	return b
end
for _, sys in ipairs(finishRows) do
	local f = row(T, 52)
	local dot = inst("Frame", {Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(16, 21), BackgroundColor3 = DOT.unknown, BorderSizePixel = 0}, f)
	corner(dot, "pill")
	th(inst("TextLabel", {Text = sys.name, FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, Position = UDim2.fromOffset(34, 7), Size = UDim2.new(1, -150, 0, 17), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f), "TextColor3", "text")
	local det = th(inst("TextLabel", {Text = "…", FontFace = face(), TextSize = 11, BackgroundTransparency = 1, Position = UDim2.fromOffset(34, 26), Size = UDim2.new(1, -150, 0, 15), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f), "TextColor3", "muted")
	local fx
	if sys.key then
		miniToggle(f, sys.key)
		fx = th(inst("TextButton", {Text = "Sửa", FontFace = face(SEMI), TextSize = 11, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(48, 22), AutoButtonColor = false}, f), "TextColor3", "text")
		corner(fx, "pill") liquid(fx) pressable(fx)
		fx.MouseButton1Click:Connect(function() forceAt = os.clock() + 4 S[sys.key] = true for _, p in ipairs(UI.toggles[sys.key] or {}) do p() end save() end)
	end
	finishPaint[#finishPaint + 1] = function()
		local st, d = sys.status()
		dot.BackgroundColor3 = DOT[st] or DOT.unknown
		det.Text = d
		if fx then fx.Text = st == "blocked" and "Sửa" or "·" fx.TextTransparency = st == "blocked" and 0 or 0.6 end
	end
end
local function finishRefresh()
	for _, p in ipairs(finishPaint) do pcall(p) end
	local c = {done = 0, active = 0, blocked = 0, unknown = 0}
	for _, sys in ipairs(finishRows) do local st = sys.status() c[st] = (c[st] or 0) + 1 end
	local total = #finishRows
	barFill.Size = UDim2.fromScale(math.clamp((c.done or 0) / math.max(total, 1), 0, 1), 1)
	progTxt.Text = string.format("%d/%d hoàn tất · %d bị chặn · %d chưa rõ", c.done or 0, total, c.blocked or 0, c.unknown or 0)
	local blocked = {}
	for _, sys in ipairs(finishRows) do
		local st, d = sys.status()
		if st == "blocked" then blocked[#blocked + 1] = {pri = sys.pri or 99, s = sys.name .. ": " .. d} end
	end
	table.sort(blocked, function(a, b) return a.pri < b.pri end)
	local lines = {}
	for i = 1, math.min(#blocked, 3) do lines[#lines + 1] = i .. ". " .. blocked[i].s end
	nextLbl(#lines > 0 and table.concat(lines, "\n") or "Hiện tại không có gì bị chặn.")
end
loop(1.5, finishRefresh)
T:section("Đội sa mạc")
T:slider("Số lượng đội cần đặt", "CrewSize", 0, 4, 1, save, "0 = giữ nguyên đội. Nếu khác 0, bước sa mạc sẽ chỉnh theo số này.")
T:section("Chi tiêu")
T:slider("Giữ lại số tiền mặt này", "KeepCash", 0, 200000, 500, save, "Ngừng mua sắm khi tiền mặt dưới mức này.")
T:slider("% tiền mặt tối đa mỗi lần mua", "BuyCapPct", 5, 100, 5, save)
T:section("Nhật ký phiên")
local ledgerSc = T:list(150)
local ledgerLog = {}
local function ledgerAdd(text)
	ledgerLog[#ledgerLog + 1] = text
	if #ledgerLog > 40 then table.remove(ledgerLog, 1) end
	for _, c in ipairs(ledgerSc:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
	for i = #ledgerLog, 1, -1 do listItem(ledgerSc, ledgerLog[i], nil, nil, #ledgerLog - i) end
end
local lastCash
loop(2, function()
	local parsed = tonumber((tostring(cashText()):gsub("[^%d%.]", "")))
	if parsed and lastCash and math.abs(parsed - lastCash) >= 10 then
		local d = parsed - lastCash
		ledgerAdd(string.format("%s%d · %s", d > 0 and "+$" or "-$", math.abs(math.floor(d + 0.5)), farmWhy))
	end
	if parsed then lastCash = parsed end
end)

T = UI.tab("Thông tin")
T:section("Cảnh báo")
T:toggle("Bảng tin cảnh báo​​", "Alerts", save, "Thông báo khi trạng thái game thay đổi: glitch, cầu dao, huấn luyện, nhu cầu, nhân viên…")

T = UI.tab("Mở rộng")
T:section("Chung")
T:toggle("Chống AFK​​", "AntiAFK", save, "Ngăn Roblox kick bạn vì treo máy quá lâu.")
T:toggle("Thông báo​​", "Notify", save)
T:toggle("Tự tải lại hub sau khi teleport​​", "ReloadTP", save, queue_on_teleport and nil or "Không hoạt động trên executor này.")
T:section("Hiệu năng")
T:toggle("Tắt kết xuất 3D​​", "No3D", save, "Màn hình đen và giảm tải GPU tối đa khi treo máy AFK.")
T:section("Mã code")
T:button("Nhập tất cả mã code", function()
	task.spawn(function()
		local okf, body = pcall(game.HttpGet, game, "https://robloxden.com/game-codes/build-an-ai")
		if not okf or type(body) ~= "string" then notify("Mã code", "Không thể tải danh sách code.", RED) return end
		local rf = RS.Shared.RBXUtil.Net:FindFirstChild("RF/RedeemCodeRF", true)
		if not rf then notify("Mã code", "Game này không có remote nhập code.", RED) return end
		local seen, n, okc = {}, 0, 0
		for tok in body:gmatch(">([A-Z0-9][A-Z0-9]-)<") do
			if #tok >= 4 and #tok <= 12 and tok ~= "GAME" and tok ~= "REDEEM" and not tok:match("^%d+$") and not seen[tok] then
				seen[tok] = true
				n += 1
				local okr, r = pcall(function() return rf:InvokeServer(tok) end)
				local msg = type(r) == "table" and (r.Message or tostring(r.Success)) or tostring(r)
				if okr and type(r) == "table" and r.Success == true then okc += 1 notify("Mã code", tok .. " đã nhập thành công", GREEN) else notify("Mã code", tok .. ": " .. msg, GOLD) end
				task.wait(1)
			end
		end
		notify("Mã code", "Đã nhập " .. okc .. "/" .. n .. " mã code.", GREEN)
	end)
end, "Đọc danh sách code công khai và tự động nhập mọi mã chưa sử dụng.")
T:input("Nhập mã code này", "Code + Enter", function(t, enter)
	if not (enter and #t >= 3) then return end
	local rf = RS.Shared.RBXUtil.Net:FindFirstChild("RF/RedeemCodeRF", true)
	if not rf then notify("Mã code", "Game này không có remote nhập code.", RED) return end
	local okr, r = pcall(function() return rf:InvokeServer(t) end)
	notify("Mã code", type(r) == "table" and (r.Message or tostring(r.Success)) or tostring(r), okr and type(r) == "table" and r.Success and GREEN or GOLD)
end)
T:section("Server")
local function hop(mode)
	local TP = game:GetService("TeleportService")
	if mode == "rejoin" then notify("Server", "Đang vào lại…") pcall(TP.TeleportToPlaceInstance, TP, game.PlaceId, game.JobId, LP) return end
	local max = Players.MaxPlayers
	local lo = max <= 6 and 1 or 2
	local hi = math.min(5, math.max(lo, math.floor(max / 2)))
	local picks, cursor, reached = {}, nil, false
	for _ = 1, 3 do
		local ok, body = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=" .. (mode == "small" and "Asc" or "Desc") .. "&excludeFullGames=true&limit=100" .. (cursor and ("&cursor=" .. cursor) or ""))
		local ok2, t = pcall(Http.JSONDecode, Http, ok and body or "")
		if not (ok2 and type(t) == "table") then break end
		reached = true
		for _, sv in ipairs(t.data or {}) do
			local free = (sv.maxPlayers or 0) - (sv.playing or 0)
			if sv.id ~= game.JobId and free > 0 and (mode ~= "full" or (free >= lo and free <= hi)) then picks[#picks + 1] = sv end
		end
		cursor = t.nextPageCursor
		if #picks > 0 or not cursor then break end
	end
	if not reached then notify("Server", "Không thể tìm server trên executor này.") return end
	if #picks == 0 then notify("Server", mode == "full" and "Hiện không có server nào sắp đầy." or "Hiện không tìm thấy server khác.") return end
	if mode == "small" then table.sort(picks, function(x, y) return (x.playing or 0) < (y.playing or 0) end) end
	local pick = mode == "small" and picks[1] or picks[math.random(#picks)]
	notify("Server", "Đang tham gia…")
	if not pcall(TP.TeleportToPlaceInstance, TP, game.PlaceId, pick.id, LP) then notify("Server", "Không thể vào server đó, hãy thử lại.") end
end
T:button("Vào lại server (Rejoin)", function() hop("rejoin") end)
T:button("Đổi server (Server hop)", function() hop("any") end)
T:button("Vào server ít người", function() hop("small") end)
T:button("Vào server đông người", function() hop("full") end, "Server còn rất ít chỗ trống")
T:input("Vào bằng ID server", "Job ID + Enter", function(t, enter) if enter and #t > 10 then pcall(game:GetService("TeleportService").TeleportToPlaceInstance, game:GetService("TeleportService"), game.PlaceId, t, LP) end end)
T:button("Sao chép ID server này", function() if setclipboard then setclipboard(game.JobId) notify("Server", "Đã sao chép") end end)
T:button("Gỡ bỏ Hub (Unload)", function() H.Unload() end, "Dừng mọi thứ và xóa menu")
T:section("Nhật ký cập nhật")
T:label((function() local t = {} for _, e in ipairs(CHANGELOG) do t[#t + 1] = "<b>" .. e[1] .. "</b>  " .. e[2] end return #t > 0 and table.concat(t, string.char(10)) or "Chưa có nhật ký cập nhật." end)())

----------------------------------------------------------------- bảng thông số + trạng thái
local panel = inst("Frame", {Size = UDim2.fromOffset(280, 150), Position = UDim2.new(0, 16, 0.5, -75), BackgroundColor3 = C.bg, BackgroundTransparency = 0.15, BorderSizePixel = 0, Active = true}, Gui)
inst("UICorner", {CornerRadius = UDim.new(0, 12)}, panel)
inst("UIStroke", {Color = C.stroke, Transparency = 0.3}, panel)
local pl = inst("TextLabel", {Size = UDim2.new(1, -24, 1, -16), Position = UDim2.fromOffset(12, 8), BackgroundTransparency = 1, TextColor3 = C.text, RichText = true,
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, FontFace = Font.new("rbxasset://fonts/families/Montserrat.json"), TextSize = 13, LineHeight = 1.15}, panel)
do -- drag
	local drag, start, from
	conn(panel.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, start, from = true, i.Position, panel.Position end end)
	conn(UIS.InputChanged, function(i) if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local d = i.Position - start panel.Position = UDim2.new(from.X.Scale, from.X.Offset + d.X, from.Y.Scale, from.Y.Offset + d.Y) end end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
end
conn(UIS.InputBegan, function(i, gp)
	if gp then return end
	if i.KeyCode == Enum.KeyCode.RightShift then Win.Visible = not Win.Visible
	elseif i.KeyCode == Enum.KeyCode.F6 then H.paused = not H.paused notify("Build an AI Hub", H.paused and "Đã tạm dừng · F6 để tiếp tục" or "Đã tiếp tục", C.clay) end
end)
local frames = 0
conn(RunS.RenderStepped, function() frames += 1 end)
loop(1, function()
	local fps = frames frames = 0
	panel.Visible = S.Panel
	panel.BackgroundColor3, pl.TextColor3 = C.bg, C.text
	local hex = "#" .. C.clay:ToHex()
	pl.Text = string.format("<b><font color=\"%s\">Build an AI Hub</font></b>\nTiền mặt %s\nThu nhập %s/phút · Hóa đơn %s/phút\nCompute %s · Watts %s · Nhu cầu %s\nHạng %s · %s · Nhân viên %s\nHuấn luyện %s · Tốc độ %s\n%d FPS · %d ms",
		hex, cashText(), tostring(num("IncomePerMin")), tostring(num("BillPerMin")), tostring(num("SiteCompute")), tostring(num("SiteWatts")), tostring(num("DemandCap")),
		txt("Grade"), txt("CratePremises"), tostring(num("StaffHired")), txt("TrainPhase"), tostring(num("RunRate")), fps, math.floor(LP:GetNetworkPing() * 1000))
	status(string.format("<b>%s</b> · Khu %s\nTiền mặt %s · Thu nhập %s/phút\nCompute %s · Watts %s · %s",
		txt("Company") ~= "" and txt("Company") or "Công ty của tôi", txt("SiteLive"), cashText(), tostring(num("IncomePerMin")), tostring(num("SiteCompute")), tostring(num("SiteWatts")), H.paused and "<b>Đã tạm dừng</b> (F6)" or ""))
	farmInfo("Đang làm: " .. farmWhy)
end)

function H.Unload()
 growth.persist()
 G.BuildAIGrowthResume={job=game.JobId,upgrading=growth.upgrading}
	H.alive = false
	RunS:UnbindFromRenderStep("HBAI_aim")
	local hh, rr = hum(), root()
	if hh and rr then hh:MoveTo(rr.Position) end
	set3d(true)
	for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end
	for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end
	if G.HBAI == H then G.HBAI = nil end
end
notify("Build an AI Hub", UIS.KeyboardEnabled and "Sẵn sàng · RightShift mở menu · F6 tạm dừng" or "Sẵn sàng · chạm nút menu", C.clay)
print("[Build an AI Hub] bởi Stizzyyy · luôn miễn phí & không cần key · rscripts.net/@Stizzyyy | Release stz-ee4bc8269d9c2f00 | Author stz-auth-v1")

end
HubBody()