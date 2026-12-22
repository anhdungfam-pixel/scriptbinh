--[[ Made by Stizzyyy · https://rscripts.net/@Stizzyyy
     My scripts are ALWAYS free and keyless.
     If you find my features or code behind a key system, it's a stolen re-upload, not mine. ]]
local CHANGELOG = {
	{"2026-12-22", "Bản v5: Intro Lamborghini đen-vàng, tối ưu FPS Boost; hiệu chỉnh tên tiền tệ/vật phẩm theo thuật ngữ game, bỏ mã Shop Hội/Đấu trường tự đoán và chỉ dùng danh mục + ID do TokenShop trong game cung cấp."},
	{"2026-12-22", "Bản v4: Nâng cấp Shop Hội & Shop Đấu trường thành công tắc chọn mua trực tiếp (không cần nhập tên tay), hiển thị đúng 100% tên & giá vật phẩm đọc thẳng từ dữ liệu game (TokenShop, Defs, Equip, Crests, Pets, Ramen), thêm nút Chọn/Bỏ chọn tất cả & Mua ngay, thêm bảng tra cứu vật phẩm Shop, nút Thoát khẩn cấp về Vô hạn, nút Nhận mọi phần thưởng ngay, và chế độ Giảm lag FPS Boost."},
	{"2026-12-22", "Bản v3: Gọi đúng tên từng vật phẩm (Tướng, Trang bị, Bùa, Pet, Cuộn XP, Đá/Quặng, Trứng, Chìa khóa, Đồ ăn Ramen, Vật phẩm shop), thêm Quét & hiển thị túi đồ trực tiếp, Lọc vật phẩm theo tên/mã, Tự động nâng cấp/bán thông minh hơn, Watchdog chống kẹt, chạy thử 1 chế độ bỏ qua cooldown, và thống kê KC/giờ trên Panel."},
	{"2026-12-19", "Mới: tự đổi tướng Secret / Divine (chỉ tướng mới, hoặc cả tăng cấp), kiểu đội Cổ điển (1 đỡ đòn, 2 chiến binh, 1 hồi máu), tùy chọn Ưu tiên độ hiếm cao nhất, và trang bị chọn theo vai trò tướng (hỗ trợ nhận chỉ số hỗ trợ, đỡ đòn nhận chỉ số đỡ đòn)."},
	{"2026-12-15", "Dừng tất cả giờ cũng hủy lượt thử lại cốt truyện hoặc trận boss bí mật đang chờ, và reforge hết quặng sẽ thử lại sau thay vì bị đánh dấu xong (bật/tắt lại công tắc sẽ xóa trạng thái này)."},
	{"2026-12-15", "Reforge giờ tôn trọng Giữ quặng và dừng khi món đã hoàn thành (phản hồi hit/out của server), dừng tất cả cũng tắt lặp truyện của game, pet bị từ chối trong bộ đồ sẽ được báo, và lượt hồi sinh đang chờ sẽ bị hủy khi tắt, tạm dừng hoặc gỡ."},
	{"2026-12-15", "Sửa lỗi từ review: reforge không còn lỗi ở bậc, ghép pet nhận đúng mã pet của game, bộ đồ cũng tháo trang bị không có trong bộ đã lưu, dừng tất cả thực sự dừng tốc độ / reset đợt / kết nối lại, hiệu ứng giảm gửi đúng giá trị TẮT của game, gỡ nhanh không còn để lại tab Giao diện, và văn bản triệu hồi miễn phí cùng đợt truyện được hiển thị đúng."},
	{"2026-12-15", "Trang bị: mục tiêu reforge giờ là bậc (C, B, A, S hoặc X) như game dùng, thay vì một số mà server từ chối."},
	{"2026-12-15", "Mã: tùy chọn mới 'lấy mã từ web' đọc danh sách công khai (RobloxDen + Beebom) và thử mã mới; mã cần cấp cao hơn sẽ thử lại sau một giờ."},
	{"2026-12-15", "Bùa: bùa đang chờ được tự xử lý - mặc nếu đạt độ hiếm tối thiểu và không tệ hơn bùa đang mặc, nếu không thì GIỮ CŨ - bằng nút của chính game, nên cửa sổ bùa tự đóng."},
	{"2026-12-15", "Độ hiếm hiển thị bằng tên (Thường, Sử thi, Huyền thoại...) thay vì số, cho bùa và trang bị."},
	{"2026-12-15", "Bùa: tùy chọn mới 'tự mặc bùa mới' - bùa đang chờ được tự mặc lên tướng, với độ hiếm tối thiểu và không bao giờ thay bùa tốt hơn."},
	{"2026-12-15", "Pet: bán / ghép / mặc pet tốt nhất giờ dùng mã pet thay vì vị trí trong túi, nên hoạt động trở lại."},
	{"2026-12-15", "Bùa: roll giờ đọc đúng độ hiếm bùa (trước đây luôn đọc 0), và bạn có thể chọn tướng nào được roll."},
	{"2026-12-15", "Mã: mã chỉ được đánh dấu đã dùng khi server chấp nhận, hiển thị kết quả, và lỗi sẽ thử lại sau 5 phút. Dòng mới được tính như dấu phẩy."},
	{"2026-12-15", "Hướng dẫn: gửi cùng tín hiệu 'xong' như game, ba lần."},
	{"2026-12-15", "Raid: tùy chọn mới để chọn boss raid mạnh nhất mà lực chiến của bạn đánh được."},
	{"2026-12-15", "Khác: nhập / xuất cấu hình, để có thể sao chép và nạp lại toàn bộ thiết lập."},
	{"2026-12-15", "Thứ tự hàng đợi là danh sách thả xuống với thêm / xóa / lên / xuống thay vì gõ tay."},
	{"2026-12-15", "Bộ đồ theo chế độ: lưu đội, pet và trang bị cho từng chế độ và tự chuyển sang khi chế độ bắt đầu."},
	{"2026-12-15", "Kiểu đội: tùy chọn mới 'Ưu tiên buff hợp đội' chọn tướng có buff hợp đội đang bật."},
	{"2026-12-09", "Khác: tự kết nối lại sau khi mất kết nối hoặc hết thời gian, có lưu cài đặt và năm lần thử lại với độ trễ."},
	{"2026-12-08", "Tải lại sau khi dịch chuyển giờ luôn lấy phiên bản mới nhất (trước đây có thể dùng bản cache cũ)."},
	{"2026-12-06", "Phát hành."},
}
local function set3d(on)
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

if game.GameId ~= 10774764208 then return end
if not game:IsLoaded() then game.Loaded:Wait() end
local G = getgenv()
if G.HAPL and G.HAPL.Unload then pcall(G.HAPL.Unload) end
local H = {conns = {}, insts = {}, alive = true, paused = false, queued = false, startedAt = os.clock()}
G.HAPL = H
print("[Anime Pixel Legends Hub] by Stizzyyy · always free & keyless · rscripts.net/@Stizzyyy | Release stz-v5-20261222 | Author stz-auth-v1")
function H.Unload() H.alive = false for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")
while not Players.LocalPlayer do task.wait() end
local LP = Players.LocalPlayer
local okHui, HUI = pcall(function() return gethui and gethui() end)
if not (okHui and HUI) then HUI = game:GetService("CoreGui") end

local function conn(sig, f) local c = sig:Connect(function(...) pcall(f, ...) end) H.conns[#H.conns + 1] = c return c end
local function inst(cls, p, parent) local i = Instance.new(cls) for k, v in pairs(p or {}) do i[k] = v end if parent then i.Parent = parent end return i end
local function loop(dt, f) task.spawn(function() while H.alive do if not H.paused then pcall(f) end local delay = type(dt) == "function" and dt() or dt task.wait(math.max(0.03, tonumber(delay) or 0.1)) end end) end

----------------------------------------------------------------- từ điển tên vật phẩm chuẩn tiếng Việt (kết hợp đọc trực tiếp từ game)
local ITEM_NAMES = {
	-- Tên trường dữ liệu người chơi (giữ đúng thuật ngữ trong game)
	gems = "Gems (Ngọc)",
	ore = "Ore (Quặng)",
	gold = "Gold (Vàng)",
	petEggs = "Pet Eggs (Trứng Pet)",
	beastEggs = "Beast Eggs (Trứng Beast)",
	reviveTokens = "Revive Tokens (Token hồi sinh)",
	crestTokens = "Crest Tokens (Token Crest)",
	lootBags = "Guild Loot Bags (Túi quà Hội)",
	wbBags = "World Boss Loot Bags (Túi quà Boss thế giới)",
	-- Các mã cuộn XP được đọc từ dữ liệu scrolls của game
	s = "Small XP Scroll (Cuộn XP nhỏ)",
	m = "Medium XP Scroll (Cuộn XP vừa)",
	l = "Large XP Scroll (Cuộn XP lớn)",
	-- Độ hiếm
	Common = "Common (Thường)",
	Rare = "Rare (Hiếm)",
	Epic = "Epic (Sử thi)",
	Legendary = "Legendary (Huyền thoại)",
	Mythic = "Mythic (Thần thoại)",
	Limited = "Limited (Giới hạn)",
	Secret = "Secret (Bí mật)",
	Divine = "Divine (Thần thánh)",
}

-- Chỉ dịch phần chú thích; tên tiếng Anh gốc luôn được giữ nguyên như trong game.
-- Các mục này được đối chiếu theo tên hiển thị của Update 4 / Pixelmas.
local GAME_NAME_VI = {
	["gems"] = "Ngọc",
	["ore"] = "Quặng",
	["crest tokens"] = "Token Crest",
	["mythic token"] = "Token Mythic",
	["elemental key"] = "Chìa khóa Nguyên tố",
	["arena ticket"] = "Vé Đấu trường",
	["pet egg"] = "Trứng Pet",
	["small xp scroll"] = "Cuộn XP nhỏ",
	["medium xp scroll"] = "Cuộn XP vừa",
	["large xp scroll"] = "Cuộn XP lớn",
	["frost shards"] = "Mảnh Băng",
	["frost crystal"] = "Tinh thể Băng",
	["winter egg"] = "Trứng Mùa đông",
	["charm capsule"] = "Viên nang Bùa",
	["christmas charm capsule"] = "Viên nang Bùa Giáng sinh",
	["guild loot bag"] = "Túi quà Hội",
	["world boss loot bag"] = "Túi quà Boss thế giới",
}

----------------------------------------------------------------- settings (auto-saved)
local DEFAULT_ORDER = "WorldBoss,GuildBoss,BossRush,Raid,ElemRush,Arena,Dungeon,Story"
local S = {
	AutoSpecials = false, SpeedPick = "Fastest unlocked", WaveReset = 0, LowFx = false, GearAb = false, FpsBoost = false,
	Queue = false, Order = DEFAULT_ORDER,
	Story = "Off", StoryDiff = "Auto", StoryStage = 1, PowerGate = 80,
	Retry = true, RestAfter = 3, RestMins = 10,
	Revive = false, ReviveKeep = 0, ReviveMax = 5,
	Watchdog = true, StuckSecs = 180,
	Raid = false, RaidBoss = "First unlocked", RaidDiff = "NORMAL",
	Rush = false, RushPick = "First", RushBank = 0,
	Elem = false, ElemBoss = "Any",
	WB = false, GBoss = false, SecretFight = false, SecretPower = true,
	Arena = false, ArenaMax = 110,
	Dungeon = false, DungeonDiff = 1,
	Summon = false, Banner = "Standard", Tier = "Normal", Batch = 10, GemReserve = 5000, SummonMax = 0, StopMythic = true, Want = "",
	FreeSummon = false, SkipAnim = false, GemCap = 0,
	BestTeam = false, TeamMode = "Meta (2 front, healer, damage)", SwapLevel = 0, RarityFirst = false,
	UseSecret = false, SecretMode = "New heroes only", SecretLimited = false,
	AutoLevel = false, LevelWho = "Team", TargetLevel = 0, LevelOrder = "Lowest first",
	Awaken = false, Dupes = false, Medals = false, Bond = false, Skill = false, SkillPath = "Branch 1 first",
	ScrollKeep = 0,
	EquipGear = false, GearByRole = true, UpgradeGear = false, UpgradeMin = 1, Reforge = false, ReforgeTier = "A", Salvage = false, SalvageMax = 1, OreKeep = 0,
	Crests = false, CrestRarity = 3, CrestKeep = 0,
	Hatch = false, EggKeep = 0, HatchBatch = 1, Beast = false, EquipPet = false, Fuse = false, SellPets = false, KeepPets = 2, KeepShiny = true,
	Cook = false, Meal = "", MealKeep = 1, Eat = false,
	GuildDaily = false, Donate = 0, GuildClaims = false, GuildShop = false, GuildShopItems = "", GuildShopSel = {}, TokenKeep = 0,
	JoinGuild = false, GuildId = "", Tavern = false, TavernMax = 24, ProtectTeam = true,
	Claims = false, LootBags = false, Codes = "", ArenaShop = false, ArenaShopItems = "", ArenaShopSel = {}, Gifts = false, Tutorial = false,
	QueueEdit = "WorldBoss", AutoLoadout = false, LoadoutMode = "raid", Loadouts = {},
	CrestHeroes = "", RaidAutoBoss = false, CodesRetry = 300, WebCodes = false, CrestAutoEquip = false, CrestEquipMin = 1,
	BagFilter = "",
	Panel = true, Notify = true, AntiAFK = true, ReloadTP = true, No3D = false,
}
local DEFAULT_S = {}
for k, v in pairs(S) do DEFAULT_S[k] = type(v) == "table" and table.clone(v) or v end

local CFG = "AnimePixelLegendsHub.json"
pcall(function() local t = Http:JSONDecode(readfile(CFG)) for k, v in pairs(t) do if S[k] ~= nil and type(v) == type(S[k]) then S[k] = type(v) == "table" and table.clone(v) or v end end end)
H.S = S
local function save() pcall(function() writefile(CFG, Http:JSONEncode(S)) end) end
local function configExport()
	local ok, json = pcall(function() return Http:JSONEncode(S) end)
	return ok and json or nil
end
local function configImport(text)
	local ok, t = pcall(function() return Http:JSONDecode(text) end)
	if not (ok and type(t) == "table") then return false, 0 end
	local n = 0
	for k, v in pairs(t) do if S[k] ~= nil and type(v) == type(S[k]) then S[k] = type(v) == "table" and table.clone(v) or v n += 1 end end
	save()
	return true, n
end
local function side(fn, ...)
	local res
	task.spawn(function(...) res = table.pack(pcall(fn, ...)) end, ...)
	local t0 = os.clock()
	while not res do if os.clock() - t0 > 10 then return nil end task.wait() end
	if not res[1] then return nil end
	return table.unpack(res, 2, res.n)
end

----------------------------------------------------------------- UI library (glass)
local C = {}
local PRESETS = {
	{name = "Claude Glass",   bg = "141311", side = "1E1C1A", card = "2A2724", stroke = "4A453F", text = "F2EEE6", muted = "9A948A", primary = "D97757", secondary = "F2B880"},
	{name = "ChatGPT / Codex", bg = "0D0D0D", side = "171717", card = "212121", stroke = "3A3A3A", text = "ECECEC", muted = "8E8EA0", primary = "10A37F", secondary = "74AA9C"},
	{name = "Solara",         bg = "0E0B16", side = "161224", card = "201A33", stroke = "3B3157", text = "F1EEFA", muted = "A39BBF", primary = "9D5CFF", secondary = "5B8CFF"},
	{name = "Discord",        bg = "1E1F22", side = "2B2D31", card = "313338", stroke = "45474E", text = "F2F3F5", muted = "B5BAC1", primary = "5865F2", secondary = "EB459E"},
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

local Gui = inst("ScreenGui", {Name = "HPUI" .. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50}, HUI)
H.insts[#H.insts + 1] = Gui
local function corner(p, r) inst("UICorner", {CornerRadius = r == "pill" and UDim.new(1, 0) or UDim.new(0, r or 8)}, p) end
local function rim(p, t) return inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = t or 0.8}, p) end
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

----------------------------------------------------------------- Lamborghini intro / splash (v5)
local Intro = inst("Frame", {Name = "LamborghiniIntro", Size = UDim2.fromScale(1, 1), Position = UDim2.fromScale(0, 0),
	BackgroundColor3 = Color3.fromRGB(5, 6, 8), BorderSizePixel = 0, ZIndex = 200}, Gui)
local introGrad = inst("UIGradient", {Rotation = 90, Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 22, 16)),
	ColorSequenceKeypoint.new(0.48, Color3.fromRGB(7, 8, 10)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(1, 2, 4)),
})}, Intro)
local introGlow = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.43),
	Size = UDim2.fromOffset(300, 300), BackgroundColor3 = Color3.fromRGB(190, 145, 42),
	BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 201}, Intro)
corner(introGlow, "pill")
inst("UIStroke", {Color = Color3.fromRGB(218, 176, 78), Thickness = 2, Transparency = 0.45}, introGlow)
local crest = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.22, 0),
	Size = UDim2.fromOffset(96, 112), BackgroundColor3 = Color3.fromRGB(18, 17, 13), BorderSizePixel = 0, ZIndex = 202}, Intro)
corner(crest, 18)
local crestStroke = inst("UIStroke", {Color = Color3.fromRGB(218, 176, 78), Thickness = 2, Transparency = 0.08}, crest)
inst("UIGradient", {Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(64, 51, 25), Color3.fromRGB(10, 10, 10))}, crest)
local crestMark = inst("TextLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
	Text = "♉", Font = Enum.Font.GothamBlack, TextSize = 62, TextColor3 = Color3.fromRGB(235, 195, 105),
	TextStrokeColor3 = Color3.fromRGB(70, 48, 15), TextStrokeTransparency = 0.25, ZIndex = 203}, crest)
local introBrand = inst("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0.52, 0), Size = UDim2.new(0.9, 0, 0, 42),
	Text = "L A M B O R G H I N I", Font = Enum.Font.GothamBlack, TextSize = 25,
	TextColor3 = Color3.fromRGB(235, 195, 105), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 202}, Intro)
local introSub = inst("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0.61, 0), Size = UDim2.new(0.9, 0, 0, 24),
	Text = "ANIME PIXEL LEGENDS  ·  HUB V5", Font = Enum.Font.GothamMedium, TextSize = 12,
	TextColor3 = Color3.fromRGB(190, 183, 164), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 202}, Intro)
local introLine = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.72, 0),
	Size = UDim2.new(0, 0, 0, 3), BackgroundColor3 = Color3.fromRGB(224, 178, 75), BorderSizePixel = 0, ZIndex = 202}, Intro)
corner(introLine, "pill")
local introHint = inst("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0.77, 0), Size = UDim2.new(0.9, 0, 0, 22),
	Text = "ĐANG KHỞI TẠO GIAO DIỆN...", Font = Enum.Font.Gotham, TextSize = 10,
	TextColor3 = Color3.fromRGB(150, 145, 130), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 202}, Intro)
local streaks = {}
for i = 1, 7 do
	local st = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, (i - 4) * 115, 0.9, 0),
		Size = UDim2.fromOffset(42 + i * 8, 1), BackgroundColor3 = Color3.fromRGB(211, 169, 78),
		BackgroundTransparency = 0.72, BorderSizePixel = 0, Rotation = -12, ZIndex = 201}, Intro)
	streaks[#streaks + 1] = st
end
local function playLamborghiniIntro()
	task.spawn(function()
		if not H.alive then return end
		tween(crest, 0.65, {Position = UDim2.new(0.5, 0, 0.19, 0)}, Enum.EasingStyle.Back)
		tween(crest, 0.7, {BackgroundTransparency = 0}, Enum.EasingStyle.Quad)
		tween(introGlow, 1.1, {BackgroundTransparency = 0.82, Size = UDim2.fromOffset(360, 360)})
		tween(introLine, 1.15, {Size = UDim2.new(0.42, 0, 0, 3)}, Enum.EasingStyle.Quart)
		for i, st in ipairs(streaks) do
			tween(st, 0.8 + i * 0.04, {Position = st.Position + UDim2.fromOffset((i - 4) * 28, -24), BackgroundTransparency = 0.9})
		end
		task.wait(2.65)
		if not H.alive or not Intro.Parent then return end
		tween(Intro, 0.45, {BackgroundTransparency = 1})
		for _, o in ipairs(Intro:GetDescendants()) do
			if o:IsA("TextLabel") then tween(o, 0.35, {TextTransparency = 1, TextStrokeTransparency = 1})
			elseif o:IsA("Frame") then tween(o, 0.35, {BackgroundTransparency = 1})
			elseif o:IsA("UIStroke") then tween(o, 0.35, {Transparency = 1}) end
		end
		task.wait(0.5)
		if Intro.Parent then Intro:Destroy() end
	end)
end

----------------------------------------------------------------- window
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
th(inst("TextLabel", {Text = "Lamborghini Hub v5", FontFace = face(BOLD), TextSize = 19, BackgroundTransparency = 1,
	Position = UDim2.fromOffset(20, 30), Size = UDim2.new(0, 360, 0, 26), TextXAlignment = Enum.TextXAlignment.Left}, Top), "TextColor3", "text")
th(inst("TextLabel", {Text = UIS.KeyboardEnabled and "RightShift để ẩn/hiện · F6 tạm dừng" or "", FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1,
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
		Text = '<font color="#FF5F57">●</font> ẩn   <font color="#FEBC2E">●</font> thu   <font color="#28C840">●</font> phóng to',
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
		if WS.min then setParts(false) resizeTo(Vector2.new(full.X, 64), true)
		else resizeTo(full, true) task.delay(0.22, function() if not WS.min then setParts(true) end end) end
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
	task.defer(openAnim)
end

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
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LP.UserId) .. "&w=48&h=48"}, Acc)
	corner(av, "pill") rim(av, 0.35)
	th(inst("TextLabel", {Text = LP.DisplayName, FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(48, 7), Size = UDim2.new(1, -50, 0, 18), TextXAlignment = Enum.TextXAlignment.Left}, Acc), "TextColor3", "text")
	th(inst("TextLabel", {Text = "@" .. LP.Name, FontFace = face(), TextSize = 10, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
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
	inst("UIPadding", {PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 9), PaddingBottom = UDim.new(0, 8), PaddingTop = UDim2.new(0, 3)}, page)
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
local function row(t, h) t.n += 1 return card(inst("Frame", {Size = UDim2.new(1, 0, 0, h or 40), BorderSizePixel = 0, LayoutOrder = t.n}, t.page)) end
local function lbl(parent, text, rightPad)
	return th(inst("TextLabel", {Text = text, FontFace = face(MED), TextSize = 13, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -(rightPad or 32), 1, 0), TextXAlignment = Enum.TextXAlignment.Left}, parent), "TextColor3", "text")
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
function UI.el:toggle(text, key, cb, d, store)
	store = store or S
	local f = row(self, d and 58) desc(f, lbl(f, text, 78), d, 78)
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
		local on = store[key] == true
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
		store[key] = not (store[key] == true) paint() if cb then cb(store[key]) end
	end)
	paint()
	UI.refresh[#UI.refresh + 1] = function() paint() if cb then cb(store[key]) end end
	UI.repaint[#UI.repaint + 1] = paint
	return paint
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
function UI.el:choice(text, key, opts, cb, d, store, names)
	store = store or S
	local f = row(self, d and 58)
	local name = lbl(f, text, 156)
	desc(f, name, d, 156)
	local b = th(inst("TextButton", {FontFace = face(MED), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5), TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(132, 26), AutoButtonColor = false}, f), "TextColor3", "text")
	if d then b.AnchorPoint, b.Position = Vector2.new(1, 0), UDim2.new(1, -14, 0, 8) end
	inst("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, b)
	corner(b, "pill")
	local _, shine = liquid(b) pressable(b)
	shine.Size = UDim2.new(1, 2, 0, 1)
	local TextS = game:GetService("TextService")
	local function fit()
		local ok, sz = pcall(TextS.GetTextSize, TextS, b.Text, 12, Enum.Font.GothamMedium, Vector2.new(2000, 26))
		local maxW = f.AbsoluteSize.X > 0 and math.floor(f.AbsoluteSize.X * 0.6) or 260
		local w = math.clamp((ok and sz.X or 110) + 28, 132, math.max(132, maxW))
		b.Size = UDim2.fromOffset(w, 26)
		name.Size = UDim2.new(1, -(w + 30), name.Size.Y.Scale, name.Size.Y.Offset)
	end
	f:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	local function paint()
		local v = store[key]
		b.Text = ((names and names[v]) or tostring(v)) .. "  ›" fit()
	end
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
		TextSize = 13, Size = UDim2.new(1, 0, 0, d and 50 or 38), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, AutoButtonColor = false, LayoutOrder = self.n}, self.page), "TextColor3", "text")
	inst("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18)}, b)
	corner(b, "pill")
	local _, shine = liquid(b, true) pressable(b)
	shine.Position, shine.Size = UDim2.new(0.5, 0, 0, -7), UDim2.new(1, 18, 0, 1)
	b.MouseEnter:Connect(function() tween(b, 0.18, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.62, 0, 0.95)}) end)
	b.MouseLeave:Connect(function() tween(b, 0.25, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.74, 0, 0.95)}) end)
	b.MouseButton1Click:Connect(function() task.spawn(fn) end)
	return b
end
function UI.el:input(text, placeholder, cb)
	local f = row(self) lbl(f, text)
	local box = th(th(inst("TextBox", {PlaceholderText = placeholder, Text = "", FontFace = face(MED), TextSize = 12,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(170, 26), ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd}, f), "TextColor3", "text"), "PlaceholderColor3", "muted")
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
	if not H.alive then return end
	local T = UI.tab("Giao diện", 999)
	T:section("Mẫu")
	local names = {} for _, p in ipairs(PRESETS) do names[#names + 1] = p.name end
	local repaintPickers = {}
	T:choice("Giao diện", "preset", names, function()
		TH.primary, TH.secondary = nil, nil
		applyTheme()
		for _, f in ipairs(repaintPickers) do f() end
	end, "Dùng chung cho mọi hub: chọn một lần, mọi hub đều dùng.", TH)
	T:slider("Độ trong suốt kính (%)", "glass", 20, 45, 1, function() applyTheme() end, nil, TH)
	local function picker(label, key)
		T:section(label)
		local hsv = {}
		local function cur() return key == "primary" and C.clay or C.accent2 end
		local function readHSV() local h, s, v = cur():ToHSV() hsv.h, hsv.s, hsv.v = math.floor(h * 360 + 0.5), math.floor(s * 100 + 0.5), math.floor(v * 100 + 0.5) end
		readHSV()
		local f = row(T, 40)
		lbl(f, "Màu")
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
		paints[#paints + 1] = T:slider("Sắc độ", "h", 0, 360, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Bão hòa", "s", 0, 100, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Độ sáng", "v", 0, 100, 1, fromHSV, nil, hsv)
		box.FocusLost:Connect(function() local c = hex((box.Text:gsub("#", ""))) if c then push(c) readHSV() for _, p in ipairs(paints) do p() end end end)
		local function repaint() readHSV() for _, p in ipairs(paints) do p() end sw.BackgroundColor3 = cur() box.Text = "#" .. cur():ToHex():upper() end
		repaint()
		repaintPickers[#repaintPickers + 1] = repaint
	end
	picker("Màu chính", "primary")
	picker("Màu phụ", "secondary")
	T:button("Đặt lại về màu của mẫu", function() TH.primary, TH.secondary = nil, nil applyTheme() for _, f in ipairs(repaintPickers) do f() end end)
	paintTabs()
end)

local function HubBody()
----------------------------------------------------------------- game access
local R = RS:WaitForChild("Remotes", 30)
local function call(name, ...)
	if name:find("Admin") then return nil end
	local r = R and R:FindFirstChild(name)
	if not (r and r:IsA("RemoteFunction")) then return nil end
	local ok, res = pcall(r.InvokeServer, r, ...)
	if ok and type(res) == "table" then return res end
	return nil
end
local function fire(name, ...) local r = R and R:FindFirstChild(name) if r and r:IsA("RemoteEvent") then pcall(r.FireServer, r, ...) end end
local function ok(res) return type(res) == "table" and res.ok ~= false end
local function mod(folder, n) local f = RS:FindFirstChild(folder) local m = f and f:FindFirstChild(n) return m and m:IsA("ModuleScript") and side(require, m) or nil end
local function M(t, fn, ...) local f = type(t) == "table" and t[fn] if type(f) ~= "function" then return nil end return side(f, ...) end
local GM = {}
for _, n in ipairs({"Story", "Defs", "Raid", "BossRush", "ElemRush", "WorldBoss", "Tavern", "Ramen", "Pets", "Meta", "Guild", "TokenShop", "SkillTree", "Balance", "Crests", "Equip", "Arena"}) do GM[n] = mod("Shared", n) end
GM.BannerUI = mod("Client", "BannerUI")
local function now() return math.floor(workspace:GetServerTimeNow()) end

local D = {}
do
	local UIm = mod("Client", "UI")
	if UIm and getupvalues then
		pcall(function() for _, x in pairs(getupvalues(UIm.OnData)) do if type(x) == "table" and type(rawget(x, "gems")) == "number" and type(rawget(x, "owned")) == "table" then D = x end end end)
	end
	local ev = R:FindFirstChild("Data")
	if ev then conn(ev.OnClientEvent, function(p) if type(p) == "table" then D = p end end) end
end
local function owned() local t = {} for k in pairs(D.owned or {}) do t[#t + 1] = k end return t end
local function char(k) return GM.Defs and GM.Defs.Chars and GM.Defs.Chars[k] end
local function rarity(k) local c = char(k) return c and c.rarity or 0 end
local function power() return LP:GetAttribute("Power") or 0 end
local function nameOf(k) local c = char(k) return c and c.name or tostring(k) end
local function itemLabel(k) return ITEM_NAMES[k] or tostring(k) end
local function shopItemList(shopKey)
	local shop = GM.TokenShop and GM.TokenShop.Shops and GM.TokenShop.Shops[shopKey]
	local source = shop and shop.items
	if type(source) ~= "table" then return {} end

	-- Hỗ trợ cả danh sách dạng mảng lẫn bảng dạng [itemId] = item.
	local result = {}
	for key, item in pairs(source) do
		if type(item) == "table" then
			local entry = {}
			for k, v in pairs(item) do entry[k] = v end
			entry.id = entry.id or (type(key) == "string" and key or nil)
			if entry.id ~= nil then result[#result + 1] = entry end
		end
	end
	table.sort(result, function(a, b)
			return tostring(a.name or a.title or a.label or a.id):lower() < tostring(b.name or b.title or b.label or b.id):lower()
		end)
	return result
end
local function shopItemExactName(it)
	if type(it) ~= "table" then return tostring(it) end
	local gameName = it.name or it.title or it.label
	if gameName then
		local original = tostring(gameName)
		local viName = GAME_NAME_VI[original:lower()]
		return viName and (original .. " (" .. viName .. ")") or original
	end
	-- Không tự đoán tên từ mã nội bộ; chỉ hiện mã khi game chưa cung cấp tên.
	return tostring(it.id or "Vật phẩm chưa rõ tên")
end
local function gearNameOf(g)
	if type(g) ~= "table" then return "Trang bị không rõ" end
	local nm = g.n or g.name
	if not nm and GM.Equip and GM.Equip.Types and g.t and GM.Equip.Types[g.t] then
		nm = GM.Equip.Types[g.t].name
	end
	local r = tonumber(g.r) or 1
	local rName = (GM.Meta and GM.Meta.GearRarities and GM.Meta.GearRarities[r])
	rName = type(rName) == "table" and rName.name or tostring(rName or r)
	rName = ITEM_NAMES[rName] or rName
	return string.format("%s [%s] +%d", tostring(nm or g.t or "Trang bị"), rName, tonumber(g.l) or 0)
end
local function crestNameOf(cid)
	local def = type(cid) == "string" and GM.Crests and GM.Crests.Defs and GM.Crests.Defs[cid]
	if not def then return tostring(cid or "Trống") end
	local rn = GM.Crests.Rarities and GM.Crests.Rarities[tonumber(def.r) or 0]
	rn = type(rn) == "table" and rn.name or tostring(def.r or "")
	return string.format("%s (%s)", tostring(def.name or cid), ITEM_NAMES[rn] or rn)
end
local function petNameOf(p)
	if type(p) ~= "table" then return "Pet" end
	local k = p.k or p.key
	local def = GM.Pets and GM.Pets.Defs and GM.Pets.Defs[k]
	local nm = type(def) == "table" and def.name or tostring(k or "Pet")
	return (p.sh and "✨ " or "") .. nm .. " (Lv/St " .. tostring(p.st or 1) .. ")"
end
local function hasGearId(slots, id)
	if type(slots) ~= "table" then return false end
	for _, v in pairs(slots) do if v == id then return true end end
	return false
end
local fpsState = {active = false, properties = {}, lighting = nil, added = nil}
local function applyFpsBoost(on)
	local L = game:GetService("Lighting")
	local function reduceEffect(v)
		if not v or not v.Parent then return end
		local supported = v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")
			or v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect")
		if supported then
			if fpsState.properties[v] == nil then fpsState.properties[v] = v.Enabled end
			pcall(function() v.Enabled = false end)
		end
	end
	if on then
		if fpsState.active then return end
		fpsState.active = true
		fpsState.lighting = L.GlobalShadows
		pcall(function() L.GlobalShadows = false end)
		for _, v in ipairs(workspace:GetDescendants()) do reduceEffect(v) end
		for _, v in ipairs(L:GetChildren()) do reduceEffect(v) end
		fpsState.added = workspace.DescendantAdded:Connect(reduceEffect)
	else
		if not fpsState.active then return end
		fpsState.active = false
		if fpsState.added then pcall(function() fpsState.added:Disconnect() end) fpsState.added = nil end
		for v, wasEnabled in pairs(fpsState.properties) do pcall(function() if v.Parent then v.Enabled = wasEnabled end end) end
		table.clear(fpsState.properties)
		if fpsState.lighting ~= nil then pcall(function() L.GlobalShadows = fpsState.lighting end) end
		fpsState.lighting = nil
	end
end

----------------------------------------------------------------- session log
local SES = {gems0 = nil, spent = 0, summons = 0, revives = 0, losses = 0, restUntil = 0, stuckAlerts = 0, log = {}}
local function note(t) table.insert(SES.log, 1, os.date("%H:%M ") .. t) if #SES.log > 10 then table.remove(SES.log) end end
local function canSpend(cost)
	if (D.gems or 0) - cost < S.GemReserve then return false end
	if S.GemCap > 0 and SES.spent + cost > S.GemCap then return false end
	return true
end

----------------------------------------------------------------- battle state
local B = {mode = "infinite", st = nil, since = os.clock(), rushBosses = 0, busy = false, last = {}, lastAlertMode = nil}
local MODE_KEYS = {"story", "raid", "gboss", "erush", "duel", "rush", "dg", "arena", "wb", "sb", "secret"}
local function modeOf(p)
	if type(p) ~= "table" then return "infinite" end
	for _, k in ipairs(MODE_KEYS) do if p[k] then return k end end
	return "infinite"
end
local LEAVE = {rushend = "BossRush", raidend = "Raid", erushend = "Elem", arenaend = "Arena", dgend = "Dungeon"}

----------------------------------------------------------------- gamemode loadouts
local LOAD_MODES = {"raid", "story", "arena", "dungeon", "erush", "rush", "wb", "gboss", "secret", "infinite"}
local LOAD_MODE_VI = {raid = "Raid", story = "Cốt truyện", arena = "Đấu trường", dungeon = "Hầm ngục", erush = "Elemental rush", rush = "Boss rush", wb = "Boss thế giới", gboss = "Boss hội", secret = "Boss bí mật", infinite = "Vô hạn"}
local function captureLoadout()
	local gear = {}
	for k, slots in pairs(type(D.equip) == "table" and D.equip or {}) do if type(slots) == "table" then gear[k] = table.clone(slots) end end
	return {team = table.clone(D.team or {}), pet = D.petId, gear = gear}
end
local function applyLoadout(mode)
	local lo = type(S.Loadouts) == "table" and S.Loadouts[mode]
	if type(lo) ~= "table" then return false end
	local refused = 0
	if type(lo.team) == "table" and #lo.team > 0 then
		local same = #lo.team == #(D.team or {})
		if same then for i, k in ipairs(lo.team) do if D.team[i] ~= k then same = false break end end end
		if not same then
			fire("SetTeam", table.clone(lo.team))
			task.wait(0.6)
			local got = #(D.team or {}) == #lo.team
			if got then for i, k in ipairs(lo.team) do if D.team[i] ~= k then got = false break end end end
			if not got then refused += 1 end
		end
	end
	if type(lo.pet) == "string" and lo.pet ~= D.petId then
		if not ok(call("Pet", "equip", lo.pet)) then refused += 1 end
		task.wait(0.4)
	end
	if type(lo.gear) == "table" then
		local want = {}
		for k, slots in pairs(lo.gear) do
			want[k] = {}
			for slot, id in pairs(slots) do
				if type(id) == "string" and id ~= "" then
					want[k][slot] = id
					if type(D.equip) ~= "table" or type(D.equip[k]) ~= "table" or D.equip[k][slot] ~= id then
						if not ok(call("Gear", "equip", k, slot, id)) then refused += 1 end
						task.wait(0.25)
					end
				end
			end
		end
		for k, slots in pairs(type(D.equip) == "table" and D.equip or {}) do
			for slot, id in pairs(slots) do
				if type(id) == "string" and id ~= "" and not (want[k] and want[k][slot]) then
					if not ok(call("Gear", "unequip", k, slot)) then refused += 1 end
					task.wait(0.25)
				end
			end
		end
	end
	note("Bộ đồ: " .. (LOAD_MODE_VI[mode] or mode))
	return true, refused
end
local handlers = {}
do
	local ev = R:FindFirstChild("Battle")
	if ev then conn(ev.OnClientEvent, function(k, p)
		if k == "state" then
			local m = modeOf(p)
			local wasMode = B.mode
			if m ~= B.mode then B.since = os.clock() B.lastAlertMode = nil if m == "rush" then B.rushBosses = 0 end end
			B.mode, B.st = m, p
			if m ~= wasMode and S.AutoLoadout then task.spawn(function() pcall(applyLoadout, m) end) end
		elseif LEAVE[k] then
			local r = LEAVE[k] == "BossRush" and "Rush" or LEAVE[k]
			task.delay(2.5, function() call(r, "leave") end)
		end
		local h = handlers[k]
		if h then task.spawn(pcall, h, p) end
	end) end
end
local function idle() return B.mode == "infinite" and not B.busy end

----------------------------------------------------------------- game settings
local function opt(key, val) fire("Setting", "opt", {key, val}) if type(D.opts) == "table" then D.opts[key] = val end end
local function speedOptions()
	local mx = tonumber(M(GM.Defs, "MaxSpeed", D)) or 1
	local t = {"Fastest unlocked"} for i = 1, math.max(1, math.floor(mx)) do t[#t + 1] = i .. "x" end
	return t
end
local function applySpeed()
	local mx = tonumber(M(GM.Defs, "MaxSpeed", D)) or 1
	local want = S.SpeedPick == "Fastest unlocked" and mx or (tonumber(S.SpeedPick:match("%d+")) or 1)
	want = math.clamp(want, 1, mx)
	if D.speed ~= want then fire("Setting", "speed", want) end
end

----------------------------------------------------------------- mode queue
local Q = {}
local qNext = {}
local function refuse(n, secs) qNext[n] = os.clock() + (secs or 60) end
local function storyDiffOptions() local t = {"Auto"} for _, d in ipairs(GM.Story and GM.Story.Diffs or {}) do t[#t + 1] = d.name end return t end
local function diffIndex(name, list) for i, d in ipairs(list or {}) do if d.name == name then return i end end return 1 end

Q.Story = {
	on = function() return S.Story ~= "Off" end,
	ready = function() return os.clock() >= SES.restUntil end,
	start = function()
		local St = GM.Story
		if not St then return false end
		local di, stage
		if S.Story == "Progress" then
			if S.StoryDiff == "Auto" then di, stage = M(St, "Continue", D)
			else di = diffIndex(S.StoryDiff, St.Diffs) stage = M(St, "Next", M(St, "Prog", D, di)) end
		else
			di = S.StoryDiff == "Auto" and 1 or diffIndex(S.StoryDiff, St.Diffs)
			stage = S.StoryStage
		end
		di, stage = tonumber(di) or 1, tonumber(stage) or 1
		local rec = tonumber(M(St, "RecPower", stage, di)) or 0
		if rec > 0 and power() < rec * S.PowerGate / 100 then refuse("Story", 120) B.last.Story = "chưa đủ lực chiến: cần " .. math.floor(rec * S.PowerGate / 100) return false end
		local auto = S.Story == "Repeat" and "repeat" or true
		if D.storyAuto ~= auto then fire("Setting", "storyAuto", auto) D.storyAuto = auto end
		local id = St.Diffs and St.Diffs[di] and St.Diffs[di].id or di
		local res = call("Story", "start", stage, id)
		B.last.Story = (ok(res) and "bắt đầu " or "từ chối ") .. "màn " .. stage .. ((res and res.msg) and (" · " .. tostring(res.msg)) or "")
		return ok(res)
	end,
}
Q.Raid = {
	on = function() return S.Raid end,
	ready = function() return true end,
	start = function()
		local Rd = GM.Raid
		if not Rd then return false end
		local boss = S.RaidBoss
		local di = diffIndex(S.RaidDiff, Rd.Diffs)
		local rec = Rd.Diffs and Rd.Diffs[di] and Rd.Diffs[di].rec or 0
		if S.RaidAutoBoss and type(Rd.List) == "table" and type(Rd.Rec) == "function" then
			local best, bestRec = nil, -1
			local weakest, weakestRec = nil, math.huge
			for _, key in ipairs(Rd.List) do
				local r = tonumber(M(Rd, "Rec", key, di)) or 0
				if r > bestRec and r <= power() then best, bestRec = key, r end
				if r < weakestRec then weakest, weakestRec = key, r end
			end
			if best then boss = best elseif weakest then boss = weakest end
		end
		if boss == "First unlocked" or not (Rd.Bosses and Rd.Bosses[boss]) then boss = Rd.List and Rd.List[1] or Rd.BossKey end
		if rec > 0 and power() < rec * S.PowerGate / 100 then refuse("Raid", 300) B.last.Raid = "chưa đủ lực chiến" return false end
		local res = call("Raid", "create", di, boss)
		if ok(res) then task.wait(0.5) res = call("Raid", "start") end
		B.last.Raid = ok(res) and "bắt đầu" or ("từ chối · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.BossRush = {
	on = function() return S.Rush end,
	ready = function() return (tonumber(M(GM.BossRush, "RestLeft", D.rushClearAt, now())) or 0) <= 0 end,
	start = function()
		local list = GM.BossRush and GM.BossRush.Rushes or {}
		local id = list[1] and list[1].id
		for _, r in ipairs(list) do if r.name == S.RushPick or r.id == S.RushPick then id = r.id end end
		if not id then return false end
		local res = call("Rush", "start", id)
		B.last.BossRush = ok(res) and "bắt đầu" or ("từ chối · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.ElemRush = {
	on = function() return S.Elem end,
	ready = function() return true end,
	start = function()
		local E = GM.ElemRush
		if not E then return false end
		local key
		for k, b in pairs(E.Bosses or {}) do
			local bk = type(b) == "table" and (b.key or b.id) or k
			if S.ElemBoss == "Any" or S.ElemBoss == (type(b) == "table" and b.name) or S.ElemBoss == bk then key = key or bk end
		end
		if not key then return false end
		local res = call("Elem", "start", key)
		B.last.ElemRush = ok(res) and "bắt đầu" or ("từ chối · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.WorldBoss = {
	on = function() return S.WB end,
	ready = function() return M(GM.WorldBoss, "Up", now()) == true end,
	start = function()
		local res = call("WorldBoss", "fight")
		B.last.WorldBoss = ok(res) and "đã tham gia" or ("từ chối · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.GuildBoss = {
	on = function() return S.GBoss end,
	ready = function() return type(D.guild) == "string" and D.guild ~= "" end,
	start = function()
		local res = call("Guild", "bossstart")
		B.last.GuildBoss = ok(res) and "bắt đầu" or ("từ chối · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.Arena = {
	on = function() return S.Arena end,
	ready = function() return true end,
	start = function()
		local res = call("Arena", "find")
		if not (ok(res) and type(res.list) == "table") then B.last.Arena = tostring(res and res.msg or "hết lượt đấu") return false end
		if (tonumber(res.left) or 1) <= 0 then B.last.Arena = "hết lượt đấu" return false end
		local best, bp
		for _, o in ipairs(res.list) do
			local p = tonumber(o.power) or math.huge
			if p <= power() * S.ArenaMax / 100 and (not bp or p < bp) then best, bp = o, p end
		end
		if not best then B.last.Arena = "mọi đối thủ đều quá mạnh" return false end
		local r2 = call("Arena", "fight", best.userId)
		B.last.Arena = ok(r2) and ("đang đấu với " .. tostring(best.name or best.userId)) or ("từ chối · " .. tostring(r2 and r2.msg or "?"))
		return ok(r2)
	end,
}
Q.Dungeon = {
	on = function() return S.Dungeon end,
	ready = function() return true end,
	start = function()
		local res = call("Dungeon", "solo", S.DungeonDiff)
		if ok(res) then task.wait(0.5) res = call("Dungeon", "begin", nil) end
		B.last.Dungeon = ok(res) and "bắt đầu" or ("từ chối · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
local function order() local t = {} for n in (S.Order .. ","):gmatch("%s*([^,]-)%s*,") do if Q[n] then t[#t + 1] = n end end return t end
local function runQueueMode(name, ignoreCooldown)
	local q = Q[name]
	if not q or B.busy then return false end
	if not ignoreCooldown and os.clock() < (qNext[name] or 0) then return false end
	if not q.ready() then return false end
	B.busy = true
	local started = false
	pcall(function() started = q.start() end)
	B.busy = false
	if started then
		qNext[name] = nil
		note(name .. " bắt đầu")
		B.since = os.clock()
		refuse(name, 20)
		return true
	end
	refuse(name, name == "WorldBoss" and 30 or 180)
	return false
end
loop(3, function()
	if not S.Queue or not idle() or not D.owned then return end
	if os.clock() - B.since < 4 then return end
	for _, n in ipairs(order()) do
		if Q[n].on() and runQueueMode(n, false) then return end
	end
end)

loop(5, function()
	if not S.Watchdog or B.mode == "infinite" or B.mode == "story" then return end
	if os.clock() - B.since >= (tonumber(S.StuckSecs) or 180) and B.lastAlertMode ~= B.mode then
		B.lastAlertMode = B.mode
		SES.stuckAlerts += 1
		note("Cảnh báo kẹt: " .. B.mode .. " > " .. math.floor(S.StuckSecs) .. "s")
		notify("Watchdog", "Chế độ " .. B.mode .. " kéo dài quá " .. math.floor(S.StuckSecs) .. "s", C.accent2)
	end
end)

handlers.rushwin = function()
	B.rushBosses = B.rushBosses + 1
	task.wait(1.2)
	if not H.alive or H.paused or not S.Rush then return end
	if S.RushBank > 0 and B.rushBosses >= S.RushBank then call("Rush", "quit") note("Boss rush dừng sau " .. B.rushBosses .. " boss")
	else call("Rush", "continue") end
end
handlers.storyend = function(p)
	local won = type(p) == "table" and (p.win or p.won or p.ok or p.cleared)
	if won then SES.losses = 0 return end
	SES.losses = SES.losses + 1
	if S.RestAfter > 0 and SES.losses >= S.RestAfter then
		SES.restUntil = os.clock() + S.RestMins * 60 SES.losses = 0
		note("Nghỉ " .. S.RestMins .. " phút sau " .. S.RestAfter .. " trận thua")
		return
	end
	if S.Retry and S.Story ~= "Off" then
		task.wait(2)
		if not H.alive or H.paused or not S.Retry or S.Story == "Off" then return end
		call("Story", "retry")
	end
end
handlers.defeat = handlers.storyend
handlers.dgchoice = function(p)
	if not S.Dungeon or type(p) ~= "table" or type(p.options) ~= "table" then return end
	local bi, bt = 1, -1
	for i, o in ipairs(p.options) do local t = tonumber(o.tier) or 0 if t > bt then bi, bt = i, t end end
	task.wait(0.8) if not H.alive or H.paused or not S.Dungeon then return end call("Dungeon", "pick", bi)
end
handlers.gbossend = function() if S.GBoss then task.wait(2) if not H.alive or H.paused or not S.GBoss then return end call("Guild", "bossclaim") end end
handlers.rvoffer = function()
	if not S.Revive then return end
	if (D.reviveTokens or 0) <= S.ReviveKeep or SES.revives >= S.ReviveMax then return end
	task.wait(0.6)
	if not H.alive or H.paused or not S.Revive then return end
	if (D.reviveTokens or 0) <= S.ReviveKeep or SES.revives >= S.ReviveMax then return end
	if ok(call("Revive", "token")) then SES.revives = SES.revives + 1 note("Đã dùng Token hồi sinh") end
end
handlers.gearready = function(p) if S.GearAb and type(p) == "table" and p.on then fire("GearAbility", p.id, p.item) end end
handlers.secret = function()
	if not S.SecretFight then return end
	if S.SecretPower then
		local rec = GM.Raid and GM.Raid.Secret and tonumber(GM.Raid.Secret.rec) or 0
		if rec > 0 and power() < rec then note("Bỏ qua boss bí mật: lực chiến quá thấp") return end
	end
	task.wait(1) if not H.alive or H.paused or not S.SecretFight then return end if ok(call("Secret", "fight")) then note("Đang đánh boss bí mật") end
end

----------------------------------------------------------------- summoning
local function bannerOptions()
	local t = {"Standard"}
	local t0 = now()
	for _, b in ipairs(GM.Defs and GM.Defs.Banners or {}) do if M(GM.Defs, "BannerLive", b, t0) then t[#t + 1] = b.name end end
	return t
end
local function tierOptions() local t = {"Normal"} for _, v in ipairs(GM.Defs and GM.Defs.SummonTiers or {}) do if v.cost then t[#t + 1] = v.name end end return t end
local function wantList() local t = {} for w in (S.Want .. ","):gmatch("%s*([^,]-)%s*,") do if w ~= "" then t[#t + 1] = w:lower() end end return t end
local function wantDone()
	local w = wantList()
	if #w == 0 then return false end
	for _, n in ipairs(w) do
		local have = false
		for k in pairs(D.owned or {}) do if k:lower() == n or nameOf(k):lower() == n then have = true end end
		if not have then return false end
	end
	return true
end
local function rollArgs()
	local bannerId, tier
	for _, b in ipairs(GM.Defs and GM.Defs.Banners or {}) do if b.name == S.Banner then bannerId = b.id end end
	for _, v in ipairs(GM.Defs and GM.Defs.SummonTiers or {}) do if v.name == S.Tier then tier = v end end
	local featured = not bannerId and M(GM.BannerUI, "FeaturedNow") or nil
	return bannerId, featured, tier
end
loop(2.5, function()
	if not D.owned then return end
	if S.FreeSummon and (tonumber(M(GM.Defs, "FreeLeft", D, now())) or 1) <= 0 then
		local bannerId, featured = rollArgs()
		if ok(call("Roll", 10, bannerId, "free", featured, nil)) then note("Đã dùng lượt triệu hồi miễn phí") end
	end
	if not S.Summon then return end
	if S.SummonMax > 0 and SES.summons >= S.SummonMax then return end
	if wantDone() then return end
	local bannerId, featured, tier = rollArgs()
	local n = S.Batch
	local cost = tonumber(M(GM.Defs, "SummonCost", D, n, nil, tier)) or math.huge
	if not canSpend(cost) then return end
	local before = {} for k in pairs(D.owned or {}) do before[k] = true end
	local res = call("Roll", n, bannerId, nil, featured, tier and tier.id or nil)
	if not ok(res) then return end
	SES.spent, SES.summons = SES.spent + cost, SES.summons + n
	task.wait(1)
	for k in pairs(D.owned or {}) do
		if not before[k] then
			note("Tướng mới: " .. nameOf(k))
			if S.StopMythic and rarity(k) >= 4 then S.Summon = false save() note("Dừng: Thần thoại mới " .. nameOf(k)) end
		end
	end
end)

----------------------------------------------------------------- heroes
local function heroPower(k)
	local lv = tonumber(D.lv and D.lv[k]) or 1
	local evo = D.evo and D.evo[k] == true
	local atk, hp = M(GM.Defs, "Stats", k, lv, evo)
	local p = (tonumber(atk) or 0) * 8 + (tonumber(hp) or 0) * 0.4
	if S.TeamMode:find("Team up") and GM.Meta then
		local all = M(GM.Meta, "TeamBonusOf", D)
		local mine = type(all) == "table" and all[k]
		if type(mine) == "table" then
			local n = 0
			for _ in pairs(mine) do n += 1 end
			p = p * (1 + math.min(n, 4) * 0.05)
		end
	end
	return p
end
local function roleOf(k) return tostring(M(GM.Defs, "Role", k) or "balanced") end
local function bestTeam()
	local list = {}
	local cap = 0
	for _, k in ipairs(owned()) do
		local lv = tonumber(D.lv and D.lv[k]) or 1
		cap = math.max(cap, lv)
		list[#list + 1] = {k = k, p = heroPower(k), role = roleOf(k), lv = lv}
	end
	if S.SwapLevel > 0 and not S.RarityFirst then
		local keep = {}
		for _, e in ipairs(list) do if e.lv >= cap * S.SwapLevel / 100 or table.find(D.team or {}, e.k) then keep[#keep + 1] = e end end
		list = keep
	end
	if S.RarityFirst then
		for _, e in ipairs(list) do local r = M(GM.Defs, "RarityOf", e.k) e.rank = type(r) == "table" and tonumber(r.stars) or rarity(e.k) end
		table.sort(list, function(a, b) if a.rank ~= b.rank then return a.rank > b.rank end return a.p > b.p end)
	else
		table.sort(list, function(a, b) return a.p > b.p end)
	end
	local team = {}
	local function take(pred, n) for _, e in ipairs(list) do if #team < 4 and n > 0 and not table.find(team, e.k) and pred(e) then team[#team + 1] = e.k n -= 1 end end end
	if S.TeamMode:find("Meta") then
		take(function(e) return e.role == "tank" or e.role == "balanced" end, 2)
		take(function(e) return e.role == "healer" or e.role == "support" end, 1)
		take(function(e) return e.role == "dps" end, 1)
	elseif S.TeamMode:find("Classic") then
		take(function(e) return e.role == "tank" end, 1)
		take(function(e) return e.role == "balanced" end, 2)
		take(function(e) return e.role == "healer" end, 1)
	end
	take(function() return true end, 4)
	return team
end
local function sameTeam(a, b) if #a ~= #b then return false end for _, k in ipairs(a) do if not table.find(b, k) then return false end end return true end
loop(20, function()
	if not (S.BestTeam and D.owned) or not idle() then return end
	local t = bestTeam()
	if #t > 0 and not sameTeam(t, D.team or {}) then
		fire("SetTeam", t)
		note("Đội: " .. table.concat((function() local n = {} for _, k in ipairs(t) do n[#n + 1] = nameOf(k) end return n end)(), ", "))
	end
end)

local SECRET = {stacks = nil, next = 0}
loop(6, function()
	if not (S.UseSecret and D.owned and GM.Pets and GM.Defs) or not idle() or os.clock() < SECRET.next then return end
	if not SECRET.stacks then
		SECRET.stacks = {}
		for _, k in ipairs(GM.Defs.CharKeys or {}) do
			local st = M(GM.Pets, "SecretStack", k)
			if type(st) == "table" and st.key then SECRET.stacks[#SECRET.stacks + 1] = {k = k, key = st.key, limited = false} end
			local lim = GM.Pets.LimitedStacks and GM.Pets.LimitedStacks[k]
			if type(lim) == "table" and lim.key then SECRET.stacks[#SECRET.stacks + 1] = {k = k, key = lim.key, limited = true} end
		end
	end
	local maxStars = tonumber(GM.Defs.MaxStars) or 99
	for _, e in ipairs(SECRET.stacks) do
		if not e.limited or S.SecretLimited then
			local n = tonumber(M(GM.Pets, "Eggs", D, e.key)) or 0
			local grade = D.owned[e.k]
			local maxed = grade ~= nil and (tonumber(grade) or 0) >= maxStars
			if n >= 1 and not maxed and (grade == nil or S.SecretMode ~= "New heroes only") then
				SECRET.next = os.clock() + 3
				local res = call("Level", "secret", e.k)
				if ok(res) then note((grade == nil and "Nhận " or "+1 cấp: ") .. nameOf(e.k)) notify("Đã đổi tướng", nameOf(e.k), C.clay)
				else note("Từ chối đổi: " .. nameOf(e.k) .. " (" .. tostring(res and res.msg or "không phản hồi") .. ")") SECRET.next = os.clock() + 60 end
				return
			end
		end
	end
end)
local function levelTargets()
	if S.LevelWho == "Team" then return table.clone(D.team or {}) end
	return owned()
end
loop(4, function()
	if not D.owned then return end
	for _, k in ipairs(levelTargets()) do
		if S.Awaken and M(GM.Defs, "CanAwaken", D, k) == true then
			local req = M(GM.Defs, "AwakenReq", k)
			local gems = type(req) == "table" and tonumber(req.gems) or 0
			if canSpend(gems) and ok(call("Evolve", k)) then SES.spent += gems note("Đã thức tỉnh " .. nameOf(k)) task.wait(1) end
		end
		if S.Medals and not (D.evo and D.evo[k]) then
			local req = M(GM.Defs, "AwakenReq", k)
			if type(req) == "table" and req.medal and (D.medals and D.medals[k] or 0) < req.medal then
				local cost = tonumber(M(GM.Defs, "MedalCraftCost", k)) or math.huge
				if (D.ore or 0) - cost >= S.OreKeep and ok(call("Evolve", k, "craftmedal")) then note("Đã chế Huy chương cho " .. nameOf(k)) task.wait(0.6) end
			end
		end
	end
	if S.Dupes then for k, n in pairs(D.dupes or {}) do if (tonumber(n) or 0) > 0 and ok(call("Level", "dupe", k)) then note("Đã dùng bản trùng cho " .. nameOf(k)) task.wait(0.6) end end end
	if not S.AutoLevel then return end
	local list = levelTargets()
	table.sort(list, function(a, b)
		local la, lb = tonumber(D.lv and D.lv[a]) or 1, tonumber(D.lv and D.lv[b]) or 1
		if S.LevelOrder == "Lowest first" then return la < lb end
		return la > lb
	end)
	for _, k in ipairs(list) do
		local lv, cap = M(GM.Defs, "LevelOf", D, k)
		lv, cap = tonumber(lv) or 1, tonumber(cap) or 60
		local goal = S.TargetLevel > 0 and math.min(S.TargetLevel, cap) or cap
		if lv < goal then
			for _, sid in ipairs({"s", "m", "l"}) do
				local have = tonumber(D.scrolls and D.scrolls[sid]) or 0
				if have > S.ScrollKeep then
					if ok(call("Level", "scroll", k, sid, 1)) then
						note("Dùng " .. itemLabel(sid) .. " cho " .. nameOf(k))
						return
					end
				end
			end
		end
	end
end)
loop(15, function()
	if not D.owned then return end
	if S.Bond then
		local low, lk
		for _, k in ipairs(D.team or {}) do local b = tonumber(D.bond and D.bond[k]) or 0 if not low or b < low then low, lk = b, k end end
		if lk and D.bondFocus ~= lk then call("Bond", "focus", lk) D.bondFocus = lk end
	end
	if S.Skill and GM.SkillTree then
		for _, k in ipairs(D.team or {}) do
			if (tonumber(M(GM.SkillTree, "Free", D, k)) or 0) > 0 then
				local tree = M(GM.SkillTree, "TreeOf", k)
				if type(tree) == "table" then
					local mine = type(D.skill) == "table" and D.skill[k] or {}
					local order = {}
					for b = 1, #tree do order[#order + 1] = b end
					if S.SkillPath == "Balanced" then table.sort(order, function(a, b2) return (tonumber(mine[a]) or 0) < (tonumber(mine[b2]) or 0) end) end
					for _, b in ipairs(order) do
						local cur = tonumber(type(mine) == "table" and mine[b]) or 0
						local nodes = tree[b] and tree[b].nodes or {}
						if cur < #nodes and ok(call("Skill", "spend", k, b, {b = b, i = math.min(cur + 1, #nodes)})) then note("Điểm kỹ năng: " .. nameOf(k)) break end
					end
				end
			end
		end
	end
end)

----------------------------------------------------------------- gear + crests
local ROLE_W = {
	tank = {hp = 1, dr = 1, dodge = 0.7, ls = 0.5, heal = 0.3, atk = 0.2},
	healer = {heal = 1.2, hp = 0.6, en = 0.6, dr = 0.4, spd = 0.3, atk = 0.2},
	support = {en = 1, heal = 0.6, spd = 0.6, hp = 0.5, dr = 0.5, sp = 0.4, atk = 0.2},
	dps = {atk = 1, crit = 0.9, critDmg = 0.9, spd = 0.8, sp = 0.7, ls = 0.3, hp = 0.2},
	balanced = {atk = 0.8, hp = 0.6, crit = 0.6, critDmg = 0.6, spd = 0.5, ls = 0.5, dr = 0.4, sp = 0.4},
}
local function gearScore(vals, role)
	local W = ROLE_W[role] or ROLE_W.balanced
	local stats = GM.Equip and GM.Equip.Stats or {}
	local sc = 0
	for st, v in pairs(type(vals) == "table" and vals or {}) do
		local hi = type(stats[st]) == "table" and tonumber(stats[st].hi) or 1
		sc += (W[st] or 0.1) * (tonumber(v) or 0) / math.max(hi, 1e-6)
	end
	return sc
end
local function gearList()
	local t = {}
	for id, g in pairs(D.gear or {}) do if type(g) == "table" then t[#t + 1] = {id = id, g = g, r = tonumber(g.r) or 1, l = tonumber(g.l) or 0, worn = M(GM.Meta, "Wearer", D, id)} end end
	return t
end
local reforgeStop, reforgeWait, reforgeWas = {}, {}, false
loop(8, function()
	if not D.owned then return end
	if S.EquipGear and idle() then
		local free = {}
		for _, e in ipairs(gearList()) do if not e.worn or table.find(D.team or {}, e.worn) then free[#free + 1] = e end end
		table.sort(free, function(a, b) if a.r ~= b.r then return a.r > b.r end return a.l > b.l end)
		if S.GearByRole then for _, e in ipairs(free) do e.v = M(GM.Equip, "Value", e.g) or {} end end
		local used, slots = {}, (GM.Meta and GM.Meta.GearSlots or 2)
		if S.GearByRole then
			local want = {}
			for _, k in ipairs(D.team or {}) do
				local role, set, kinds = roleOf(k), {}, {}
				for _ = 1, slots do
					local pick, best
					for _, e in ipairs(free) do
						if not used[e.id] and not kinds[e.g.t] then
							local sc = gearScore(e.v, role)
							if not best or sc > best then pick, best = e, sc end
						end
					end
					if pick then used[pick.id] = true set[pick.id] = true kinds[pick.g.t] = true end
				end
				want[k] = set
			end
			for _, k in ipairs(D.team or {}) do
				local cur, taken = D.equip and D.equip[k] or {}, {}
				for id in pairs(want[k]) do
					if not hasGearId(cur, id) then
						local slot
						for s = 1, slots do if not taken[s] and (not cur[s] or not want[k][cur[s]]) then slot = s break end end
						if slot then
							taken[slot] = true
							for _, h in ipairs(D.team or {}) do
								local hc = D.equip and D.equip[h] or {}
								for s = 1, slots do if h ~= k and hc[s] == id then call("Gear", "unequip", h, s) task.wait(0.4) end end
							end
							call("Gear", "equip", k, slot, id) task.wait(0.4)
						end
					end
				end
			end
		else
			for _, k in ipairs(D.team or {}) do
				local cur, kinds = D.equip and D.equip[k] or {}, {}
				for slot = 1, slots do
					local pick
					for _, e in ipairs(free) do
						if not used[e.id] and not kinds[e.g.t] and (not e.worn or e.worn == k) then pick = e break end
					end
					if pick then
						used[pick.id] = true kinds[pick.g.t] = true
						if cur[slot] ~= pick.id then call("Gear", "equip", k, slot, pick.id) task.wait(0.4) end
					end
				end
			end
		end
	end
	if S.UpgradeGear then
		for _, e in ipairs(gearList()) do
			if e.worn and e.r >= S.UpgradeMin and e.l < (GM.Meta and GM.Meta.GearMaxLevel or 5) then
				local cost = tonumber(M(GM.Meta, "UpgradeCost", e.g)) or math.huge
				if (D.ore or 0) - cost >= S.OreKeep and ok(call("Gear", "upgrade", e.id)) then note("Nâng cấp: " .. gearNameOf(e.g)) return end
			end
		end
	end
	if S.Reforge ~= reforgeWas then
		reforgeWas = S.Reforge
		reforgeStop, reforgeWait = {}, {}
	end
	if S.Reforge then
		for _, e in ipairs(gearList()) do
			if e.worn and reforgeStop[e.id] ~= S.ReforgeTier and os.clock() >= (reforgeWait[e.id] or 0) then
				local price = M(GM.Meta, "ReforgeCostOf", e.g)
				local cost = tonumber(type(price) == "table" and price.ore) or 0
				if (D.ore or 0) - cost >= S.OreKeep then
					local r = call("Gear", "autoreforge", {e.id, S.ReforgeTier})
					if ok(r) then
						note("Reforge: " .. gearNameOf(e.g))
						local extra = type(r) == "table" and r.extra
						if type(extra) == "table" then
							if extra.hit then reforgeStop[e.id] = S.ReforgeTier
							elseif extra.out then reforgeWait[e.id] = os.clock() + 120 end
						end
						return
					end
				end
			end
		end
	end
	if S.Salvage then
		local ids = {}
		for _, e in ipairs(gearList()) do if not e.worn and e.r <= S.SalvageMax and e.l == 0 and not (e.g.lk or e.g.k) then ids[#ids + 1] = e.id end end
		if #ids > 0 and ok(call("Gear", "salvagemany", ids)) then note("Đã phân rã " .. #ids .. " trang bị dư") end
	end
	if S.Crests and (D.crestTokens or 0) > S.CrestKeep then
		local heroes = D.team or {}
		if #S.CrestHeroes > 0 then
			heroes = {}
			for w in (S.CrestHeroes .. ","):gmatch("%s*([^,]-)%s*,") do if w ~= "" then heroes[#heroes + 1] = w end end
		end
		for _, k in ipairs(heroes) do
			local c = type(D.crests) == "table" and D.crests[k]
			local def = type(c) == "string" and GM.Crests and GM.Crests.Defs and GM.Crests.Defs[c]
			local r = type(def) == "table" and tonumber(def.r) or 0
			if r < S.CrestRarity then if ok(call("Crest", "roll", k)) then note("Roll bùa: " .. nameOf(k)) return end end
		end
	end
end)

local crestKeepAt = 0
local function pressCrestButton(which)
	local pg = LP:FindFirstChild("PlayerGui")
	local btn = pg and pg:FindFirstChild(which, true)
	if not (btn and btn.Visible) then return false end
	if getconnections then
		for _, sig in ipairs({btn.Activated, btn.MouseButton1Click}) do
			local okc, conns = pcall(getconnections, sig)
			if okc and type(conns) == "table" then
				for _, c in ipairs(conns) do
					if type(c.Fire) == "function" then
						task.spawn(function() pcall(function() c:Fire() end) end)
						return true
					end
				end
			end
		end
	end
	return false
end
loop(2, function()
	if not S.CrestAutoEquip then return end
	local pend = type(D.crestPending) == "table" and D.crestPending
	if not (pend and pend.k and pend.c) then return end
	local newDef = GM.Crests and GM.Crests.Defs and GM.Crests.Defs[pend.c]
	if not newDef then return end
	local cur = M(GM.Crests, "Of", D, pend.k)
	local curDef = type(cur) == "string" and GM.Crests.Defs[cur]
	local newR = tonumber(newDef.r) or 0
	local oldR = type(curDef) == "table" and tonumber(curDef.r) or 0
	if newR >= S.CrestEquipMin and newR >= oldR then
		if pressCrestButton("EquipNew") or call("Crest", "replace") ~= nil then
			note("Mặc bùa " .. crestNameOf(pend.c) .. " cho " .. nameOf(pend.k))
		end
	elseif os.clock() >= crestKeepAt then
		crestKeepAt = os.clock() + 10
		if pressCrestButton("KeepOld") or call("Crest", "keep") ~= nil then
			note("Giữ bùa cũ (" .. crestNameOf(pend.c) .. " chưa đạt)")
		end
	end
end)

----------------------------------------------------------------- pets
loop(6, function()
	if not D.owned then return end
	if S.Hatch and (D.petEggs or 0) > S.EggKeep then
		local n = math.min(S.HatchBatch, (D.petEggs or 0) - S.EggKeep)
		if n > 0 and ok(call("Pet", "hatch", n)) then note("Ấp " .. n .. "× " .. itemLabel("petEggs")) task.wait(1) end
	end
	if S.Beast and (D.beastEggs or 0) > 0 then if ok(call("Pet", "beast", 1)) then note("Ấp 1× " .. itemLabel("beastEggs")) task.wait(1) end end
	local bag = type(D.petBag) == "table" and D.petBag or {}
	if S.EquipPet and next(bag) ~= nil then
		local list = {}
		for id, p in pairs(bag) do list[#list + 1] = {id = id, key = type(p) == "table" and (p.k or p.key) or nil} end
		local best = M(GM.Pets, "Best", list)
		if best and D.petId ~= best then call("Pet", "equip", best) note("Mặc pet: " .. petNameOf(bag[best])) end
	end
	if S.Fuse then
		local ids = {}
		for id in pairs(bag) do ids[#ids + 1] = id end
		table.sort(ids, function(a, b) return (tonumber(type(bag[a]) == "table" and bag[a].st) or 0) > (tonumber(type(bag[b]) == "table" and bag[b].st) or 0) end)
		for _, i in ipairs(ids) do
			local fod = M(GM.Pets, "Fodder", D, i)
			local list = type(fod) == "table" and fod or (type(fod) == "string" and {fod} or {})
			for _, j in ipairs(list) do
				local p = bag[j]
				if p and not (S.KeepShiny and p.sh) and not p.lk and j ~= D.petId and ok(call("Pet", "fuse", i, j)) then note("Ghép pet: " .. petNameOf(bag[i])) return end
			end
		end
	end
	if S.SellPets then
		local seen, sell = {}, {}
		local sorted = {}
		for id, p in pairs(bag) do if type(p) == "table" then sorted[#sorted + 1] = {id = id, p = p} end end
		table.sort(sorted, function(a, b) return (tonumber(a.p.st) or 0) > (tonumber(b.p.st) or 0) end)
		for _, e in ipairs(sorted) do
			local k = e.p.k or e.p.key
			seen[k] = (seen[k] or 0) + 1
			if seen[k] > S.KeepPets and not (S.KeepShiny and e.p.sh) and not e.p.lk and e.id ~= D.petId then sell[#sell + 1] = e.id end
		end
		if #sell > 0 and ok(call("Pet", "sellmany", sell)) then note("Đã bán " .. #sell .. " pet thừa") end
	end
end)

----------------------------------------------------------------- ramen
local function mealOptions() local t = {} for _, m in ipairs(GM.Ramen and GM.Ramen.Meals or {}) do t[#t + 1] = m.name end if #t == 0 then t[1] = "(chưa có)" end return t end
local function mealId() for _, m in ipairs(GM.Ramen and GM.Ramen.Meals or {}) do if m.name == S.Meal then return m.id end end end
loop(10, function()
	if not D.owned then return end
	local id = mealId()
	if not id then return end
	local have = tonumber(M(GM.Ramen, "Food", D, id)) or 0
	if S.Cook and have < S.MealKeep then
		local n = math.min(tonumber(M(GM.Ramen, "MaxCook", D, id)) or 0, S.MealKeep - have)
		if n > 0 and ok(call("Ramen", "cook", id, n)) then note("Đã nấu " .. n .. "× " .. S.Meal) end
	end
	if S.Eat and have > 0 and not M(GM.Ramen, "Meal", D, now()) then
		if ok(call("Ramen", "eat", id, false)) then note("Đã ăn " .. S.Meal) end
	end
end)

----------------------------------------------------------------- guild + tavern + shop helper
local function inGuild() return type(D.guild) == "string" and D.guild ~= "" end
local function buyShopSelected(shopKey)
	if not GM.TokenShop then return 0 end
	local sel = shopKey == "guild" and S.GuildShopSel or S.ArenaShopSel
	local keep = shopKey == "guild" and (tonumber(S.TokenKeep) or 0) or 0
	local bought = 0
	for _, it in ipairs(shopItemList(shopKey)) do
		if type(it) == "table" and it.id and type(sel) == "table" and sel[it.id] == true then
			local coins = tonumber(M(GM.TokenShop, "Coins", D, shopKey)) or 0
			local price = tonumber(it.price) or 0
			if coins - price >= keep then
				if ok(call("TokenShop", "buy", shopKey, it.id)) then
					bought += 1
					note("Mua shop " .. (shopKey == "guild" and "Hội" or "Đấu trường") .. ": " .. shopItemExactName(it))
				end
			end
		end
	end
	return bought
end
local guildDay = -1
loop(30, function()
	if not D.owned then return end
	if S.JoinGuild and not inGuild() then
		if S.GuildId ~= "" then call("Guild", "join", S.GuildId)
		else
			local res = call("Guild", "browse")
			for _, g in ipairs(type(res) == "table" and (res.list or res.guilds) or {}) do
				if g.id and (g.open ~= false) and ok(call("Guild", "join", g.id)) then note("Đã vào hội") break end
			end
		end
	end
	if not inGuild() then return end
	local today = now() // 86400
	if S.GuildDaily and guildDay ~= today then
		guildDay = today
		call("Guild", "checkin")
		if S.Donate > 0 and canSpend(S.Donate) and ok(call("Guild", "donate", S.Donate)) then SES.spent += S.Donate note("Quyên góp " .. S.Donate .. " " .. itemLabel("gems")) end
	end
	if S.GuildClaims then
		call("Guild", "claim")
		for _, q in ipairs(GM.Guild and GM.Guild.Quests or {}) do call("Guild", "quest", q.id) end
		for _, m in ipairs(GM.Guild and GM.Guild.Milestones or {}) do call("Guild", "milestone", m.id) end
		call("Guild", "bossclaim")
	end
	if S.GuildShop then buyShopSelected("guild") end
end)
loop(20, function()
	if not (S.Tavern and D.owned and GM.Tavern) then return end
	local Tv = GM.Tavern
	local t0 = M(Tv, "Now") or now()
	for _, r in ipairs(M(Tv, "Runs", D, t0) or {}) do
		if type(r) == "table" and (tonumber(r.left) or 1) <= 0 then if ok(call("Tavern", "collect", r.slot)) then note("Đội quán rượu đã về") end end
	end
	local day, re, done = M(Tv, "Today", D, t0)
	local board = M(Tv, "Board", LP.UserId, day, re)
	if type(board) ~= "table" then return end
	local busy = {}
	for _, k in ipairs(owned()) do if M(Tv, "IsAway", D, k, t0) then busy[k] = true end end
	if S.ProtectTeam then for _, k in ipairs(D.team or {}) do busy[k] = true end end
	for i, ms in ipairs(board) do
		local idx = ms.idx or i
		local sent = type(done) == "table" and table.find(done, idx)
		local hours = tonumber(ms.hours or ms.h) or 0
		if not sent and (hours == 0 or hours <= S.TavernMax) then
			local party = {}
			for _, rq in ipairs(ms.reqs or {}) do
				local need = tonumber(rq.n) or 1
				for _, k in ipairs(owned()) do
					if need > 0 and #party < (ms.size or 4) and not busy[k] and not table.find(party, k) and M(Tv, "Fits", rq, k) then party[#party + 1] = k need -= 1 end
				end
			end
			for _, k in ipairs(owned()) do if #party < (ms.size or 4) and not busy[k] and not table.find(party, k) then party[#party + 1] = k end end
			local met = M(Tv, "Met", D, ms, party)
			if type(met) == "table" and met.all and met.full then
				if ok(call("Tavern", "send", idx, party)) then note("Đã gửi đội quán rượu") for _, k in ipairs(party) do busy[k] = true end end
			end
		end
	end
end)

----------------------------------------------------------------- rewards
local function claimAllRewards()
	local cl = M(GM.Meta, "Claimable", D) or {}
	call("Claim", "all")
	if cl.daily ~= false then call("Claim", "daily") end
	call("Claim", "offline")
	call("Claim", "bonus")
	call("Claim", "group")
	for _, m in ipairs(type(cl.missions) == "table" and cl.missions or {}) do if type(m) == "table" and m.id then call("Claim", "mission", m.id) end end
	for _, m in ipairs(type(cl.milestones) == "table" and cl.milestones or {}) do if type(m) == "table" and m.id then call("Claim", "milestone", m.id) end end
end
local function fetchWebCodes()
	local list, seen = {}, {}
	local function add(c)
		c = tostring(c):gsub("&nbsp;", ""):gsub("&amp;", "&")
		c = c:match("^[%w_%-]+") or ""
		if #c > 1 and #c < 40 and not seen[c:lower()] then seen[c:lower()] = true list[#list + 1] = c end
	end
	local ok1, body = pcall(game.HttpGet, game, "https://robloxden.com/game-codes/anime-pixel-legends")
	if ok1 and type(body) == "string" then
		for exp, code in body:gmatch('data%-expired="(%a+)".-data%-copy="([^"]+)"') do if exp == "false" then add(code) end end
	end
	local ok2, b2 = pcall(game.HttpGet, game, "https://beebom.com/anime-pixel-legends-codes/")
	if ok2 and type(b2) == "string" and #b2 > 0 then
		local cut = b2:find("[Ee]xpired [^<]-[Cc]odes")
		for code in (cut and b2:sub(1, cut) or b2):gmatch("<li>%s*<strong>([^<]+)</strong>") do add(code) end
	end
	return list
end
local codesDone = {}
local webCodes, webCodeAt = nil, 0
loop(45, function()
	if not D.owned then return end
	if S.Claims then claimAllRewards() end
	if S.LootBags then
		if (D.lootBags or 0) > 0 then call("Guild", "openbag") note("Mở " .. itemLabel("lootBags")) end
		if (D.wbBags or 0) > 0 then call("WorldBoss", "openbag") note("Mở " .. itemLabel("wbBags")) end
	end
	local function tryCode(c)
		local st = codesDone[c]
		if c == "" or not (st == nil or (st ~= true and os.clock() >= st)) then return end
		local r = call("Code", c)
		if ok(r) then
			codesDone[c] = true
			note("Mã " .. c .. ": đã nhận")
		else
			local msg = tostring(r and r.msg or "")
			local wait = msg:lower():match("wait (%d+)")
			local low = msg:lower()
			local retry = low:find("level") and 3600 or (low:find("slow") and 10) or (wait and (tonumber(wait) + 5) or (tonumber(S.CodesRetry) or 300))
			codesDone[c] = os.clock() + retry
			note("Mã " .. c .. ": " .. (msg ~= "" and msg or "thất bại, sẽ thử lại sau"))
		end
	end
	for c in (tostring(S.Codes or ""):gsub("[\r\n]+", ",") .. ","):gmatch("%s*([^,]-)%s*,") do tryCode(c) task.wait(1.2) end
	if S.WebCodes then
		if os.clock() >= webCodeAt then webCodeAt = os.clock() + 1800 webCodes = fetchWebCodes() end
		for _, c in ipairs(type(webCodes) == "table" and webCodes or {}) do tryCode(c) task.wait(1.2) end
	end
	if S.ArenaShop then buyShopSelected("arena") end
	if S.Gifts then for _, gt in ipairs(type(D.giftTokens) == "table" and D.giftTokens or {}) do if type(gt) == "table" and gt.key then call("Gift", "voucher", gt.key) end end end
	if S.Tutorial and (tonumber(D.tut) or 2) < 2 then
		for _ = 1, 3 do pcall(function() call("Tutorial", "done") end) task.wait(0.6) end
	end
end)

local wrSet = false
loop(5, function()
	if not D.opts then return end
	if S.AutoSpecials and D.auto ~= true then fire("Setting", "auto", true) D.auto = true end
	if S.SpeedPick ~= "Off" then applySpeed() end
	local wr = math.floor(S.WaveReset)
	if (wr > 0 or wrSet) and (tonumber(D.opts.waveReset) or 0) ~= wr then opt("waveReset", wr) wrSet = wr > 0 end
	if S.LowFx and (tonumber(D.opts.fx) or 2) ~= 1 then opt("fx", 1) end
	if S.SkipAnim and D.opts.skipSummon ~= true then opt("skipSummon", true) end
	if S.SecretFight and D.opts.sbAuto ~= true and not S.SecretPower then opt("sbAuto", true) end
	if S.Rush and S.RushBank == 0 and D.opts.rushAuto ~= true then opt("rushAuto", true) end
end)

----------------------------------------------------------------- menu
local hop
local T = UI.tab("Chơi")
T:section("Chiến đấu")
T:toggle("Tự động kỹ năng đặc biệt\u{200B}\u{200B}", "AutoSpecials", save, "Bật kỹ năng đặc biệt tự động của game.")
T:choice("Tốc độ chiến đấu", "SpeedPick", (function() local t = speedOptions() table.insert(t, "Off") return t end)(), save, "Không bao giờ vượt quá mức tốc độ tài khoản đã mở khóa.", nil, {["Fastest unlocked"] = "Nhanh nhất đã mở", Off = "Tắt"})
T:toggle("Tự động kỹ năng trang bị\u{200B}\u{200B}", "GearAb", save, "Bấm kỹ năng trang bị ngay khi sẵn sàng.")
T:toggle("Giảm hiệu ứng chiến đấu\u{200B}\u{200B}", "LowFx", save, "Đặt hiệu ứng của game ở mức thấp nhất.")
T:slider("Farm reset đợt (0 = tắt)", "WaveReset", 0, 500, 5, save, "Tính năng reset đợt của game: chế độ vô hạn sẽ quay lại sau đợt này.")
T:section("Hàng đợi chế độ")
T:toggle("Chạy hàng đợi chế độ\u{200B}\u{200B}", "Queue", save, "Bắt đầu mọi chế độ đã bật bên dưới và ở tab Boss, theo thứ tự bạn đặt, khi đang rảnh ở chế độ vô hạn.")
local queueOrderLabel
local QUEUE_VI = {WorldBoss = "Boss thế giới", GuildBoss = "Boss hội", BossRush = "Boss rush", Raid = "Raid", ElemRush = "Elemental rush", Arena = "Đấu trường", Dungeon = "Hầm ngục", Story = "Cốt truyện"}
local function queueList()
	local t = {}
	for n in (S.Order .. ","):gmatch("%s*([^,]-)%s*,") do if n ~= "" then t[#t + 1] = n end end
	return t
end
local function refreshQueueOrder()
	local t = queueList()
	local shown = {}
	for i, n in ipairs(t) do
		local rem = math.max(0, math.ceil((qNext[n] or 0) - os.clock()))
		shown[i] = (QUEUE_VI[n] or n) .. (rem > 0 and (" (" .. rem .. "s)") or "")
	end
	queueOrderLabel("<b>Thứ tự hàng đợi:</b> " .. (#shown > 0 and table.concat(shown, "  →  ") or "trống"))
end
T:choice("Chế độ muốn sửa", "QueueEdit", {"WorldBoss", "GuildBoss", "BossRush", "Raid", "ElemRush", "Arena", "Dungeon", "Story"}, save, nil, nil, QUEUE_VI)
T:button("Thêm chế độ này vào cuối", function()
	if not table.find(queueList(), S.QueueEdit) then
		S.Order = (#queueList() > 0 and (S.Order .. ",") or "") .. S.QueueEdit
		save() refreshQueueOrder()
	end
end)
T:button("Xóa chế độ này", function()
	local t = {}
	for _, n in ipairs(queueList()) do if n ~= S.QueueEdit then t[#t + 1] = n end end
	S.Order = table.concat(t, ",") save() refreshQueueOrder()
end)
T:button("Đưa chế độ này lên", function()
	local t = queueList()
	for i, n in ipairs(t) do if n == S.QueueEdit and i > 1 then t[i], t[i - 1] = t[i - 1], t[i] break end end
	S.Order = table.concat(t, ",") save() refreshQueueOrder()
end)
T:button("Đưa chế độ này xuống", function()
	local t = queueList()
	for i, n in ipairs(t) do if n == S.QueueEdit and i < #t then t[i], t[i + 1] = t[i + 1], t[i] break end end
	S.Order = table.concat(t, ",") save() refreshQueueOrder()
end)
T:button("Chạy thử chế độ đang chọn ngay", function()
	qNext[S.QueueEdit] = nil
	local okRun = runQueueMode(S.QueueEdit, true)
	refreshQueueOrder()
	notify("Hàng đợi", okRun and ("Đã kích hoạt " .. (QUEUE_VI[S.QueueEdit] or S.QueueEdit)) or ("Chưa thể chạy " .. (QUEUE_VI[S.QueueEdit] or S.QueueEdit)), C.clay)
end)
T:button("Đặt lại thứ tự hàng đợi mặc định", function()
	S.Order = DEFAULT_ORDER
	table.clear(qNext)
	save() refreshQueueOrder()
	notify("Hàng đợi", "Đã khôi phục thứ tự mặc định", C.clay)
end)
queueOrderLabel = T:label("")
refreshQueueOrder()
T:section("Cốt truyện")
T:choice("Tự động cốt truyện", "Story", {"Off", "Progress", "Repeat"}, save, "Tiến trình = màn chưa thắng tiếp theo, qua map liên tục. Lặp lại = farm một màn.", nil, {Off = "Tắt", Progress = "Tiến trình", Repeat = "Lặp lại"})
T:choice("Độ khó", "StoryDiff", storyDiffOptions(), save, "Tự động chuyển sang độ khó tiếp theo khi đã thắng.", nil, {Auto = "Tự động"})
T:slider("Màn lặp lại", "StoryStage", 1, (GM.Story and GM.Story.Count) or 65, 1, save)
T:slider("Ngưỡng lực chiến (%)", "PowerGate", 0, 150, 5, save, "Chỉ bắt đầu màn, raid hoặc boss khi lực chiến đạt mức % này so với đề xuất.")
T:section("Khi thua & chống kẹt")
T:toggle("Thử lại khi thua\u{200B}\u{200B}", "Retry", save)
T:slider("Nghỉ sau số trận thua liên tiếp (0 = không nghỉ)", "RestAfter", 0, 10, 1, save)
T:slider("Thời gian nghỉ (phút)", "RestMins", 1, 60, 1, save)
T:toggle("Dùng Token hồi sinh\u{200B}\u{200B}", "Revive", save, "Chỉ khi được đề nghị hồi sinh.")
T:slider("Giữ Token hồi sinh", "ReviveKeep", 0, 50, 1, save)
T:slider("Số lần hồi sinh mỗi phiên", "ReviveMax", 1, 50, 1, save)
T:toggle("Watchdog cảnh báo kẹt\u{200B}\u{200B}", "Watchdog", save, "Báo nếu chế độ phụ kéo dài quá ngưỡng thời gian.")
T:slider("Ngưỡng kẹt (giây)", "StuckSecs", 60, 900, 30, save)
T:button("Thoát khẩn cấp chế độ phụ về Vô hạn", function()
	for _, r in ipairs({"Raid", "Rush", "Elem", "Arena", "Dungeon"}) do pcall(function() call(r, "leave") end) end
	B.busy = false B.since = os.clock()
	notify("Chống kẹt", "Đã gửi lệnh thoát về Vô hạn", C.clay)
end)

T = UI.tab("Vật phẩm")
T:section("Tra cứu & Quét túi đồ (Gọi đúng tên 100%)")
local bagSummaryLabel = T:label("Bấm nút Quét để xem toàn bộ vật phẩm đang có với tên đầy đủ…")
local function scanInventory()
	local q = tostring(S.BagFilter or ""):lower()
	local lines = {}
	local function addLine(title, val)
		if q == "" or title:lower():find(q, 1, true) then
			lines[#lines + 1] = title .. ": <b>" .. tostring(val) .. "</b>"
		end
	end
	addLine(itemLabel("gems"), D.gems or 0)
	addLine(itemLabel("ore"), D.ore or 0)
	addLine(itemLabel("gold"), D.gold or 0)
	addLine(itemLabel("petEggs"), D.petEggs or 0)
	addLine(itemLabel("beastEggs"), D.beastEggs or 0)
	addLine(itemLabel("reviveTokens"), D.reviveTokens or 0)
	addLine(itemLabel("crestTokens"), D.crestTokens or 0)
	addLine(itemLabel("lootBags"), D.lootBags or 0)
	addLine(itemLabel("wbBags"), D.wbBags or 0)
	for _, sid in ipairs({"s", "m", "l"}) do
		addLine(itemLabel(sid), D.scrolls and D.scrolls[sid] or 0)
	end
	local teamNames = {}
	for _, k in ipairs(D.team or {}) do teamNames[#teamNames + 1] = nameOf(k) end
	if #teamNames > 0 and (q == "" or ("đội hình"):find(q, 1, true)) then
		lines[#lines + 1] = "<b>Đội hình:</b> " .. table.concat(teamNames, ", ")
	end
	local gearCount = 0
	for id, g in pairs(D.gear or {}) do
		if type(g) == "table" then
			gearCount += 1
			if gearCount <= 12 then
				addLine("Trang bị · " .. gearNameOf(g), M(GM.Meta, "Wearer", D, id) and "Đang mặc" or "Trong túi")
			end
		end
	end
	if gearCount > 12 and q == "" then lines[#lines + 1] = "<font transparency=\"0.4\">…và " .. (gearCount - 12) .. " món trang bị khác</font>" end
	local petCount = 0
	for id, p in pairs(type(D.petBag) == "table" and D.petBag or {}) do
		if type(p) == "table" then
			petCount += 1
			if petCount <= 10 then
				addLine("Pet · " .. petNameOf(p), id == D.petId and "Đang mặc" or "Trong túi")
			end
		end
	end
	if petCount > 10 and q == "" then lines[#lines + 1] = "<font transparency=\"0.4\">…và " .. (petCount - 10) .. " pet khác</font>" end
	if #lines == 0 then lines[1] = "Không tìm thấy vật phẩm khớp bộ lọc." end
	bagSummaryLabel(table.concat(lines, "\n"))
end
T:input("Lọc vật phẩm theo tên", "gõ từ khóa + Enter (để trống = tất cả)", function(t, enter)
	if enter then S.BagFilter = t save() scanInventory() end
end)
T:button("Quét & hiển thị túi đồ ngay", function() scanInventory() notify("Vật phẩm", "Đã cập nhật danh sách vật phẩm", C.clay) end)
T:button("Mở nhanh Túi quà Hội & Boss thế giới", function()
	local n = 0
	if (D.lootBags or 0) > 0 then call("Guild", "openbag") n += 1 end
	if (D.wbBags or 0) > 0 then call("WorldBoss", "openbag") n += 1 end
	notify("Túi quà", n > 0 and ("Đã gửi lệnh mở " .. n .. " loại túi quà") or "Không có túi quà nào", C.clay)
end)
T:section("Bảng tên & giá vật phẩm Shop (Đọc từ game)")
local shopCatalogLabel = T:label("Bấm nút bên dưới để xem toàn bộ tên, mã và giá vật phẩm trong Shop Hội & Đấu trường…")
T:button("Cập nhật danh sách vật phẩm Shop", function()
	local out = {"<b>[Shop Hội]</b>"}
	for _, it in ipairs(shopItemList("guild")) do
		out[#out + 1] = string.format("• %s  (mã: %s · giá: %s Token Hội)", shopItemExactName(it), tostring(it.id), tostring(it.price or "?"))
	end
	out[#out + 1] = "\n<b>[Shop Đấu trường]</b>"
	for _, it in ipairs(shopItemList("arena")) do
		out[#out + 1] = string.format("• %s  (mã: %s · giá: %s Token Đấu trường)", shopItemExactName(it), tostring(it.id), tostring(it.price or "?"))
	end
	shopCatalogLabel(table.concat(out, "\n"))
	notify("Shop", "Đã tải đúng tên vật phẩm từ game", C.clay)
end)

T = UI.tab("Boss")
T:section("Raid")
T:toggle("Tự động raid solo\u{200B}\u{200B}", "Raid", save, "Cần bật hàng đợi chế độ.")
T:toggle("Chọn boss mạnh nhất có thể đánh\u{200B}\u{200B}", "RaidAutoBoss", save)
T:choice("Boss", "RaidBoss", (function() local t = {"First unlocked"} for _, k in ipairs(GM.Raid and GM.Raid.List or {}) do t[#t + 1] = k end return t end)(), save, nil, nil, {["First unlocked"] = "Boss đầu tiên đã mở"})
T:choice("Độ khó", "RaidDiff", (function() local t = {} for _, d in ipairs(GM.Raid and GM.Raid.Diffs or {}) do t[#t + 1] = d.name end if #t == 0 then t[1] = "NORMAL" end return t end)(), save)
T:section("Boss rush")
T:toggle("Tự động boss rush\u{200B}\u{200B}", "Rush", save)
T:choice("Rush", "RushPick", (function() local t = {"First"} for _, r in ipairs(GM.BossRush and GM.BossRush.Rushes or {}) do t[#t + 1] = r.name or r.id end return t end)(), save, nil, nil, {First = "Đầu tiên"})
T:slider("Dừng sau boss thứ (0 = không dừng)", "RushBank", 0, 20, 1, save)
T:section("Elemental rush")
T:toggle("Tự động elemental rush\u{200B}\u{200B}", "Elem", save)
T:choice("Boss", "ElemBoss", (function() local t = {"Any"} for k, b in pairs(GM.ElemRush and GM.ElemRush.Bosses or {}) do t[#t + 1] = type(b) == "table" and b.name or tostring(k) end return t end)(), save, nil, nil, {Any = "Bất kỳ"})
T:section("Boss khác")
T:toggle("Tự động boss thế giới\u{200B}\u{200B}", "WB", save)
T:toggle("Tự động boss hội\u{200B}\u{200B}", "GBoss", save)
T:toggle("Tự động đánh boss bí mật\u{200B}\u{200B}", "SecretFight", save)
T:toggle("Kiểm tra lực chiến boss bí mật\u{200B}\u{200B}", "SecretPower", save)
T:section("PvP + hầm ngục")
T:toggle("Tự động đấu trường\u{200B}\u{200B}", "Arena", save)
T:slider("Lực chiến đối thủ tối đa (% của bạn)", "ArenaMax", 50, 200, 5, save)
T:toggle("Tự động hầm ngục (solo)\u{200B}\u{200B}", "Dungeon", save)
T:slider("Độ khó hầm ngục", "DungeonDiff", 1, 5, 1, save)

T = UI.tab("Triệu hồi")
T:section("Triệu hồi tự động")
T:toggle("Triệu hồi tự động\u{200B}\u{200B}", "Summon", save, "Chỉ dùng Kim cương.")
T:choice("Banner", "Banner", bannerOptions(), save, nil, nil, {Standard = "Tiêu chuẩn"})
T:choice("Loại triệu hồi", "Tier", tierOptions(), save, nil, nil, {Normal = "Thường"})
T:choice("Số lượt mỗi lần", "Batch", {1, 10, 50}, save)
T:slider("Giữ tối thiểu (Kim cương)", "GemReserve", 0, 1000000, 1000, save)
T:slider("Số lần triệu hồi mỗi phiên (0 = không giới hạn)", "SummonMax", 0, 5000, 10, save)
T:toggle("Dừng sau khi có Thần thoại mới\u{200B}\u{200B}", "StopMythic", save)
T:input("Dừng khi đã có", "tên tướng, cách nhau bằng dấu phẩy", function(t, enter) if enter then S.Want = t save() notify("Triệu hồi", t ~= "" and ("Dừng khi có: " .. t) or "Không có danh sách dừng") end end)
T:section("Khác")
T:toggle("Triệu hồi miễn phí tự động\u{200B}\u{200B}", "FreeSummon", save)
T:toggle("Bỏ qua hoạt ảnh triệu hồi\u{200B}\u{200B}", "SkipAnim", save)
T:slider("Giới hạn Kim cương cho mọi mục tự động (0 = không)", "GemCap", 0, 5000000, 5000, save)
local luckLabel = T:label("…")

T = UI.tab("Tướng")
T:section("Đội hình")
T:toggle("Tự động đội tốt nhất\u{200B}\u{200B}", "BestTeam", save)
T:choice("Kiểu đội", "TeamMode", {"Meta (2 front, healer, damage)", "Classic (1 tank, 2 fighters, 1 healer)", "Strongest now", "Team up buffs (bonus first)"}, save, nil, nil, {
	["Meta (2 front, healer, damage)"] = "Meta (2 tiền, 1 hồi, 1 sát thương)",
	["Classic (1 tank, 2 fighters, 1 healer)"] = "Cổ điển (1 đỡ đòn, 2 chiến binh, 1 hồi)",
	["Strongest now"] = "Mạnh nhất hiện tại",
	["Team up buffs (bonus first)"] = "Ưu tiên buff hợp đội",
})
T:toggle("Ưu tiên độ hiếm cao nhất\u{200B}\u{200B}", "RarityFirst", save)
T:slider("Tướng mới vào đội khi đạt cấp % (0 = vào ngay)", "SwapLevel", 0, 100, 5, save)
T:section("Tướng Bí mật / Thần thánh")
T:toggle("Tự đổi tướng Secret / Divine\u{200B}\u{200B}", "UseSecret", save)
T:choice("Đổi", "SecretMode", {"New heroes only", "New heroes + extra grades"}, save, nil, nil, {["New heroes only"] = "Chỉ tướng mới", ["New heroes + extra grades"] = "Tướng mới + tăng cấp"})
T:toggle("Cả tướng Mythic giới hạn\u{200B}\u{200B}", "SecretLimited", save)
T:section("Bộ đồ theo chế độ")
T:toggle("Tự đổi theo chế độ\u{200B}\u{200B}", "AutoLoadout", save)
T:choice("Chế độ", "LoadoutMode", LOAD_MODES, save, nil, nil, LOAD_MODE_VI)
T:button("Lưu đội + pet + trang bị hiện tại cho chế độ đó", function()
	S.Loadouts = type(S.Loadouts) == "table" and S.Loadouts or {}
	S.Loadouts[S.LoadoutMode] = captureLoadout()
	save()
	notify("Bộ đồ", "Đã lưu cho " .. (LOAD_MODE_VI[S.LoadoutMode] or S.LoadoutMode))
end)
T:button("Áp dụng bộ của chế độ đó ngay", function()
	local did, refused = applyLoadout(S.LoadoutMode)
	local nm = LOAD_MODE_VI[S.LoadoutMode] or S.LoadoutMode
	if not did then notify("Bộ đồ", "Chưa lưu gì cho " .. nm)
	elseif (tonumber(refused) or 0) > 0 then notify("Bộ đồ", "Đã áp dụng " .. nm .. " · " .. refused .. " yêu cầu bị từ chối", C.accent2)
	else notify("Bộ đồ", "Đã áp dụng " .. nm) end
end)
T:button("Xóa bộ của chế độ đó", function()
	if type(S.Loadouts) == "table" then S.Loadouts[S.LoadoutMode] = nil save() end
	notify("Bộ đồ", "Đã xóa " .. (LOAD_MODE_VI[S.LoadoutMode] or S.LoadoutMode))
end)
T:section("Cấp độ & Phát triển")
T:toggle("Tự động lên cấp bằng Cuộn kinh nghiệm\u{200B}\u{200B}", "AutoLevel", save)
T:choice("Đối tượng", "LevelWho", {"Team", "All owned"}, save, nil, nil, {Team = "Đội hình", ["All owned"] = "Tất cả tướng đang có"})
T:choice("Thứ tự", "LevelOrder", {"Lowest first", "Highest first"}, save, nil, nil, {["Lowest first"] = "Thấp nhất trước", ["Highest first"] = "Cao nhất trước"})
T:slider("Cấp mục tiêu (0 = tối đa)", "TargetLevel", 0, 80, 1, save)
T:slider("Giữ Cuộn kinh nghiệm mỗi loại", "ScrollKeep", 0, 100, 1, save)
T:toggle("Tự thức tỉnh\u{200B}\u{200B}", "Awaken", save)
T:toggle("Tự chế Huy chương bằng Quặng rèn\u{200B}\u{200B}", "Medals", save)
T:toggle("Tự dùng tướng trùng\u{200B}\u{200B}", "Dupes", save)
T:toggle("Tự tập trung Bond\u{200B}\u{200B}", "Bond", save)
T:toggle("Tự điểm kỹ năng\u{200B}\u{200B}", "Skill", save)
T:choice("Nhánh kỹ năng", "SkillPath", {"Branch 1 first", "Balanced"}, save, nil, nil, {["Branch 1 first"] = "Nhánh 1 trước", Balanced = "Cân bằng"})

T = UI.tab("Trang bị")
T:section("Trang bị + nâng cấp")
local gearRarityNames = {}
for i, r in ipairs(GM.Meta and GM.Meta.GearRarities or {}) do gearRarityNames[i] = tostring(type(r) == "table" and r.name or r) end
if #gearRarityNames == 0 then gearRarityNames = {"Common", "Rare", "Epic", "Legendary", "Mythic", "Limited", "Secret", "Divine"} end
local function viNames(list) local t = {} for _, n in ipairs(list) do t[n] = ITEM_NAMES[n] or n end return t end
S.UpgradeMinName = S.UpgradeMinName or gearRarityNames[S.UpgradeMin] or gearRarityNames[1]
S.SalvageMaxName = S.SalvageMaxName or gearRarityNames[S.SalvageMax] or gearRarityNames[1]
T:toggle("Tự mặc trang bị tốt nhất\u{200B}\u{200B}", "EquipGear", save)
T:toggle("Chọn trang bị theo vai trò tướng\u{200B}\u{200B}", "GearByRole", save)
T:toggle("Tự nâng cấp trang bị đang mặc\u{200B}\u{200B}", "UpgradeGear", save)
T:choice("Nâng cấp từ độ hiếm", "UpgradeMinName", gearRarityNames, function(v) S.UpgradeMin = table.find(gearRarityNames, v) or S.UpgradeMin save() end, nil, nil, viNames(gearRarityNames))
T:toggle("Tự reforge trang bị đang mặc\u{200B}\u{200B}", "Reforge", save)
T:choice("Cấp reforge mục tiêu", "ReforgeTier", {"C", "B", "A", "S", "X"}, save)
T:slider("Giữ Quặng rèn (Ore)", "OreKeep", 0, 100000, 100, save)
T:section("Trang bị dư")
T:toggle("Tự phân rã đồ dư\u{200B}\u{200B}", "Salvage", save)
T:choice("Phân rã đến độ hiếm", "SalvageMaxName", gearRarityNames, function(v) S.SalvageMax = table.find(gearRarityNames, v) or S.SalvageMax save() end, nil, nil, viNames(gearRarityNames))
T:section("Bùa (Crest)")
local crestRarityNames = {}
for i, r in ipairs(GM.Crests and GM.Crests.Rarities or {}) do crestRarityNames[i] = tostring(r.name) end
if #crestRarityNames == 0 then crestRarityNames = {"Common", "Epic", "Legendary", "Mythic", "Secret"} end
S.CrestRarityName = S.CrestRarityName or crestRarityNames[S.CrestRarity] or crestRarityNames[#crestRarityNames]
S.CrestEquipName = S.CrestEquipName or crestRarityNames[S.CrestEquipMin] or crestRarityNames[1]
T:toggle("Tự roll Bùa (Crest)\u{200B}\u{200B}", "Crests", save)
T:choice("Độ hiếm Bùa mục tiêu", "CrestRarityName", crestRarityNames, function(v) S.CrestRarity = table.find(crestRarityNames, v) or S.CrestRarity save() end, nil, nil, viNames(crestRarityNames))
T:slider("Giữ Token Bùa", "CrestKeep", 0, 10000, 10, save)
T:input("Tướng Bùa (mã, để trống = đội)", S.CrestHeroes, function(t, enter) if enter then S.CrestHeroes = t save() end end)
T:toggle("Tự mặc Bùa mới\u{200B}\u{200B}", "CrestAutoEquip", save)
T:choice("Chỉ mặc khi đạt độ hiếm", "CrestEquipName", crestRarityNames, function(v) S.CrestEquipMin = table.find(crestRarityNames, v) or S.CrestEquipMin save() end, nil, nil, viNames(crestRarityNames))
T:button("Dùng đội hiện tại làm mục tiêu Bùa", function()
	S.CrestHeroes = table.concat(D.team or {}, ",") save() notify("Bùa", "Mục tiêu: " .. (S.CrestHeroes ~= "" and S.CrestHeroes or "đội hình"))
end)

T = UI.tab("Pet & Ramen")
T:section("Trứng Pet")
T:toggle("Tự ấp Trứng Pet thường\u{200B}\u{200B}", "Hatch", save)
T:slider("Số Trứng Pet ấp mỗi lần", "HatchBatch", 1, 50, 1, save)
T:slider("Giữ Trứng Pet thường", "EggKeep", 0, 500, 1, save)
T:toggle("Tự ấp Trứng Pet Beast\u{200B}\u{200B}", "Beast", save)
T:section("Pet")
T:toggle("Tự mặc Pet tốt nhất\u{200B}\u{200B}", "EquipPet", save)
T:toggle("Tự ghép Pet thừa\u{200B}\u{200B}", "Fuse", save)
T:toggle("Tự bán Pet thừa\u{200B}\u{200B}", "SellPets", save)
T:slider("Giữ số bản sao mỗi loài", "KeepPets", 1, 10, 1, save)
T:toggle("Bảo vệ Pet Shiny\u{200B}\u{200B}", "KeepShiny", save)
T:section("Món ăn Ramen")
T:choice("Món Ramen", "Meal", mealOptions(), save)
T:toggle("Tự nấu Ramen\u{200B}\u{200B}", "Cook", save)
T:slider("Giữ số phần đã nấu", "MealKeep", 1, 20, 1, save)
T:toggle("Tự ăn Ramen\u{200B}\u{200B}", "Eat", save)

T = UI.tab("Hội")
T:section("Hội")
T:toggle("Tự vào hội\u{200B}\u{200B}", "JoinGuild", save)
T:input("ID hội ưa thích", "ID hội + Enter", function(t, enter) if enter then S.GuildId = t save() end end)
T:toggle("Điểm danh + quyên góp hằng ngày\u{200B}\u{200B}", "GuildDaily", save)
T:choice("Quyên góp Kim cương mỗi ngày", "Donate", {0, 1000, 10000, 100000}, save)
T:toggle("Tự nhận thưởng hội\u{200B}\u{200B}", "GuildClaims", save)
T:section("Shop Hội (Chọn trực tiếp đúng tên game)")
T:toggle("Tự mua shop Hội\u{200B}\u{200B}", "GuildShop", save)
T:slider("Giữ Token Hội", "TokenKeep", 0, 10000, 10, save)
local guildShopPaints = {}
local guildShopItems = shopItemList("guild")
if #guildShopItems == 0 then T:label("Chưa đọc được danh mục Shop Hội từ dữ liệu game; không dùng mã vật phẩm dự đoán.") end
for _, it in ipairs(guildShopItems) do
	local descTxt = it.price and ("Giá: " .. tostring(it.price) .. " Token Hội · mã: " .. tostring(it.id)) or ("Mã vật phẩm: " .. tostring(it.id))
	guildShopPaints[#guildShopPaints + 1] = T:toggle(shopItemExactName(it), it.id, save, descTxt, S.GuildShopSel)
end
T:button("Chọn tất cả vật phẩm Shop Hội", function()
	for _, it in ipairs(shopItemList("guild")) do S.GuildShopSel[it.id] = true end
	for _, p in ipairs(guildShopPaints) do pcall(p) end
	save() notify("Shop Hội", "Đã chọn tất cả vật phẩm", C.clay)
end)
T:button("Bỏ chọn tất cả vật phẩm Shop Hội", function()
	for _, it in ipairs(shopItemList("guild")) do S.GuildShopSel[it.id] = false end
	for _, p in ipairs(guildShopPaints) do pcall(p) end
	save() notify("Shop Hội", "Đã bỏ chọn tất cả vật phẩm", C.clay)
end)
T:button("Mua các vật phẩm đã chọn ở Shop Hội ngay", function()
	local n = buyShopSelected("guild")
	notify("Shop Hội", n > 0 and ("Đã mua " .. n .. " vật phẩm") or "Không mua được (kiểm tra Token Hội hoặc vật phẩm đã chọn)", C.clay)
end)
T:section("Quán rượu")
T:toggle("Tự làm nhiệm vụ quán rượu\u{200B}\u{200B}", "Tavern", save)
T:slider("Nhiệm vụ dài nhất (giờ)", "TavernMax", 1, 48, 1, save)
T:toggle("Giữ đội ở nhà\u{200B}\u{200B}", "ProtectTeam", save)

T = UI.tab("Phần thưởng")
T:section("Nhận thưởng")
T:toggle("Tự nhận thưởng\u{200B}\u{200B}", "Claims", save)
T:button("Quét & nhận mọi phần thưởng ngay", function()
	claimAllRewards()
	notify("Phần thưởng", "Đã gửi lệnh nhận toàn bộ phần thưởng", C.clay)
end)
T:toggle("Tự mở Túi quà Hội & Boss thế giới\u{200B}\u{200B}", "LootBags", save)
T:toggle("Tự nhận quà tặng\u{200B}\u{200B}", "Gifts", save)
T:toggle("Hoàn thành hướng dẫn\u{200B}\u{200B}", "Tutorial", save)
T:input("Mã", "mã1, mã2 + Enter", function(t, enter) if enter then S.Codes = t save() notify("Mã", "Đang nhập…") end end)
T:toggle("Lấy mã từ web\u{200B}\u{200B}", "WebCodes", save)
T:section("Shop Đấu trường (Chọn trực tiếp đúng tên game)")
T:toggle("Tự mua shop Đấu trường\u{200B}\u{200B}", "ArenaShop", save)
local arenaShopPaints = {}
local arenaShopItems = shopItemList("arena")
if #arenaShopItems == 0 then T:label("Chưa đọc được danh mục Shop Đấu trường từ dữ liệu game; không dùng mã vật phẩm dự đoán.") end
for _, it in ipairs(arenaShopItems) do
	local descTxt = it.price and ("Giá: " .. tostring(it.price) .. " Token Đấu trường · mã: " .. tostring(it.id)) or ("Mã vật phẩm: " .. tostring(it.id))
	arenaShopPaints[#arenaShopPaints + 1] = T:toggle(shopItemExactName(it), it.id, save, descTxt, S.ArenaShopSel)
end
T:button("Chọn tất cả vật phẩm Shop Đấu trường", function()
	for _, it in ipairs(shopItemList("arena")) do S.ArenaShopSel[it.id] = true end
	for _, p in ipairs(arenaShopPaints) do pcall(p) end
	save() notify("Shop Đấu trường", "Đã chọn tất cả vật phẩm", C.clay)
end)
T:button("Bỏ chọn tất cả vật phẩm Shop Đấu trường", function()
	for _, it in ipairs(shopItemList("arena")) do S.ArenaShopSel[it.id] = false end
	for _, p in ipairs(arenaShopPaints) do pcall(p) end
	save() notify("Shop Đấu trường", "Đã bỏ chọn tất cả vật phẩm", C.clay)
end)
T:button("Mua các vật phẩm đã chọn ở Shop Đấu trường ngay", function()
	local n = buyShopSelected("arena")
	notify("Shop Đấu trường", n > 0 and ("Đã mua " .. n .. " vật phẩm") or "Không mua được (kiểm tra Token hoặc vật phẩm đã chọn)", C.clay)
end)
T:section("Phiên")
local sesLabel = T:label("…")

T = UI.tab("Khác")
T:section("Chung")
local autoReconnectStop
do
	(function(ctx)
		local Gv = getgenv and getgenv() or _G
		if not ctx.isolated and Gv.StizzyyyAutoReconnect then Gv.StizzyyyAutoReconnect.stop() end
		local GS = game:GetService("GuiService")
		local TP = game:GetService("TeleportService")
		local HS = game:GetService("HttpService")
		local player = game:GetService("Players").LocalPlayer
		local Rr = {alive=true,enabled=true,attempts=0,pending=false,links={},nextAt=0,placeId=game.PlaceId}
		local clock = ctx.clock or os.clock
		local cfg = "StizzyyyAutoReconnect.json"
		local names = {DisconnectConnectionLost=true,DisconnectTimeout=true,DisconnectReceivePacketError=true,
			DisconnectReceivePacketStreamError=true,DisconnectSendPacketError=true,DisconnectRaknetErrors=true,
			DisconnectNoResponse=true,DisconnectTransportIoInternetError=true}
		local codes = {}
		pcall(function() for _,e in ipairs(Enum.ConnectionError:GetEnumItems()) do if names[e.Name] then codes[e.Value]=true end end end)
		function Rr.supported(code)
			if typeof(code)=="EnumItem" then return names[code.Name]==true end
			return codes[tonumber(code)]==true
		end
		local function say(msg) Rr.status=msg if ctx.notice then pcall(ctx.notice,msg) end end
		local function connect(signal,fn) Rr.links[#Rr.links+1]=signal:Connect(fn) end
		function Rr.stop()
			Rr.alive=false Rr.pending=false
			for _,c in ipairs(Rr.links) do c:Disconnect() end table.clear(Rr.links)
			if not ctx.isolated and Gv.StizzyyyAutoReconnect==Rr then Gv.StizzyyyAutoReconnect=nil end
		end
		autoReconnectStop = Rr.stop
		if not ctx.isolated then Gv.StizzyyyAutoReconnect=Rr end
		pcall(function() local t=HS:JSONDecode(readfile(cfg)) if type(t.enabled)=="boolean" then Rr.enabled=t.enabled end end)
		function Rr.setEnabled(v)
			Rr.enabled=v==true Rr.pending=false Rr.attempts=0 Rr.exhausted=false
			if not ctx.isolated then
				local okw=pcall(function() writefile(cfg,HS:JSONEncode({enabled=Rr.enabled})) end)
				if not okw then say("Cài đặt chỉ áp dụng cho phiên này; executor không lưu được.") end
			end
		end
		local function getCode()
			if ctx.getCode then return ctx.getCode() end
			local okc,code=pcall(GS.GetErrorCode,GS)
			if okc and code and (typeof(code)~="EnumItem" or code.Value~=0) and code~=0 then return code end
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
		function Rr.tick()
			if not Rr.alive then return end
			if not ctx.gui.Parent then Rr.stop() return end
			if not Rr.enabled then return end
			local okc,code=pcall(getCode)
			if not okc then Rr.status="Không phát hiện được mất kết nối trên executor này" return end
			if not Rr.supported(code) then Rr.pending=false Rr.attempts=0 Rr.exhausted=false Rr.transferring=false return end
			if Rr.exhausted then return end
			local nowt=clock()
			if not Rr.pending then Rr.pending=true Rr.nextAt=nowt+5 say("Mất kết nối. Thử kết nối lại sau 5 giây.") end
			if Rr.transferring and nowt-(Rr.transferAt or nowt)<45 then return end
			if nowt<Rr.nextAt then return end
			Rr.transferring=false Rr.attempts+=1
			say("Đang kết nối lại ("..Rr.attempts.."/5).")
			Rr.nextAt=nowt+math.min(60,5*2^Rr.attempts)
			local good,err=pcall(function()
				if ctx.teleport then ctx.teleport(Rr.placeId) else TP:Teleport(Rr.placeId,player) end
			end)
			if not good then Rr.lastError=tostring(err) end
			if Rr.attempts>=5 then Rr.exhausted=true say("Đã hết lượt thử kết nối lại.") end
		end
		ctx.addToggle(Rr.enabled,Rr.setEnabled)
		connect(ctx.gui.AncestryChanged,function() if not ctx.gui.Parent then Rr.stop() end end)
		if not ctx.manual then
			pcall(function() connect(TP.TeleportInitFailed,function(p) if p==player and Rr.pending then Rr.transferring=false end end) end)
			pcall(function() connect(player.OnTeleport,function(state)
				if Rr.pending and (state==Enum.TeleportState.Started or state==Enum.TeleportState.InProgress) then Rr.transferring=true Rr.transferAt=clock()
				elseif state==Enum.TeleportState.Failed then Rr.transferring=false end
			end) end)
			task.spawn(function()
				local okm,t=pcall(function() return HS:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games?universeIds="..game.GameId)) end)
				if okm and t.data and t.data[1] and t.data[1].id==game.GameId then
					local root=t.data[1].rootPlace
					if root and type(root.id)=="number" then Rr.placeId=root.id end
				end
			end)
			task.spawn(function() while Rr.alive do pcall(Rr.tick) task.wait(1) end end)
		end
	end)({gui=Gui,addToggle=function(enabled,changed) S.X_AutoReconnect=enabled T:toggle("Tự kết nối lại\u{200B}\u{200B}","X_AutoReconnect",function() changed(S.X_AutoReconnect) end,"Thử lại năm lần sau khi mất kết nối hoặc hết thời gian.") end})
end

T:toggle("Panel trực tiếp\u{200B}\u{200B}", "Panel", save)
T:toggle("Chống AFK\u{200B}\u{200B}", "AntiAFK", save)
T:toggle("Thông báo\u{200B}\u{200B}", "Notify", save)
T:toggle("Tải lại hub sau khi dịch chuyển\u{200B}\u{200B}", "ReloadTP", function() save() if S.ReloadTP then H.queueReload() elseif clear_teleport_queue then pcall(clear_teleport_queue) H.queued = false end end)
T:button("Tắt mọi tính năng tự động", function()
	for k, v in pairs(S) do if type(v) == "boolean" and not ({Panel = true, Notify = true, AntiAFK = true, ReloadTP = true, KeepShiny = true, ProtectTeam = true, StopMythic = true, SecretPower = true, Retry = true, Watchdog = true})[k] then S[k] = false end end
	S.Story = "Off"
	fire("Setting", "storyAuto", false)
	if type(D) == "table" and D.storyAuto then D.storyAuto = false end
	S.SpeedPick = "Off"
	S.WaveReset = 0
	local Gv = getgenv and getgenv() or _G
	if Gv.StizzyyyAutoReconnect and Gv.StizzyyyAutoReconnect.setEnabled then pcall(Gv.StizzyyyAutoReconnect.setEnabled, false) end
	save() notify("Anime Pixel Legends Hub", "Đã tắt mọi tính năng tự động", C.clay)
end)
T:section("Cấu hình")
local cfgBox = T:input("Nội dung cấu hình", "dán cấu hình + Enter để nhập", function(t, enter)
	if enter and #t > 0 then
		local good, n = configImport(t)
		for _, fn in ipairs(UI.refresh) do pcall(fn) end
		refreshQueueOrder()
		notify("Cấu hình", good and ("Đã nhập " .. n .. " cài đặt") or "Cấu hình không hợp lệ", good and C.clay or C.accent2)
	end
end)
T:button("Xuất cấu hình vào ô", function()
	local json = configExport()
	if json and cfgBox then cfgBox.Text = json end
	notify("Cấu hình", json and "Đã xuất · sao chép từ ô" or "Không thể xuất", C.clay)
end)
T:button("Sao chép nội dung ô vào clipboard", function()
	if cfgBox and setclipboard then setclipboard(cfgBox.Text) notify("Cấu hình", "Đã sao chép") end
end)
T:button("Xóa ô cấu hình", function() if cfgBox then cfgBox.Text = "" end end)
T:button("Khôi phục cấu hình mặc định", function()
	for k, v in pairs(DEFAULT_S) do S[k] = type(v) == "table" and table.clone(v) or v end
	table.clear(qNext)
	save()
	for _, fn in ipairs(UI.refresh) do pcall(fn) end
	refreshQueueOrder()
	notify("Cấu hình", "Đã khôi phục mặc định", C.clay)
end)
T:section("Hiệu năng")
T:toggle("Tắt render 3D\u{200B}\u{200B}", "No3D", save, "Màn hình đen và tiết kiệm GPU khi treo máy.")
T:toggle("Giảm lag (FPS Boost)\u{200B}\u{200B}", "FpsBoost", function(v) save() applyFpsBoost(v) end, "Tắt bóng đổ & hiệu ứng hạt để nhẹ máy hơn khi treo AFK.")
T:section("Máy chủ")
T:button("Vào lại (Rejoin)", function() hop("rejoin") end)
T:button("Đổi máy chủ", function() hop("any") end)
T:button("Vào máy chủ nhỏ", function() hop("small") end)
T:button("Vào máy chủ đầy", function() hop("full") end)
T:input("Vào bằng ID máy chủ", "Job ID + Enter", function(t, enter) if enter and #t > 10 then pcall(game:GetService("TeleportService").TeleportToPlaceInstance, game:GetService("TeleportService"), game.PlaceId, t, LP) end end)
T:button("Sao chép ID máy chủ này", function() if setclipboard then setclipboard(game.JobId) notify("Máy chủ", "Đã sao chép") end end)
T:button("Gỡ bỏ", function() H.Unload() end, "Dừng mọi thứ và xóa menu")
T:section("Nhật ký cập nhật")
T:label((function() local t = {} for _, e in ipairs(CHANGELOG) do t[#t + 1] = "<b>" .. e[1] .. "</b>  " .. e[2] end return #t > 0 and table.concat(t, string.char(10)) or "Phiên bản đầu tiên." end)())

----------------------------------------------------------------- extras backend
conn(LP.Idled, function()
	if not S.AntiAFK then return end
	fire("Afk")
	local VU = game:GetService("VirtualUser")
	VU:CaptureController() VU:ClickButton2(Vector2.new())
end)
conn(UIS.InputBegan, function(i, gp)
	if gp then return end
	if i.KeyCode == Enum.KeyCode.RightShift then Win.Visible = not Win.Visible
	elseif i.KeyCode == Enum.KeyCode.F6 then H.paused = not H.paused notify("Anime Pixel Legends Hub", H.paused and "Đã tạm dừng · F6 để tiếp tục" or "Đã tiếp tục", C.clay) end
end)
local RELOAD = 'if not game:IsLoaded() then game.Loaded:Wait() end task.wait(3) pcall(function() loadstring(game:HttpGet("https://pastefy.app/1MvUMidY/raw?t=" .. os.time()))() end)'
local function queueReload() if queue_on_teleport and S.ReloadTP and not H.queued then H.queued = true pcall(queue_on_teleport, RELOAD) end end
queueReload()
if queue_on_teleport then conn(LP.OnTeleport, function(st) if st == Enum.TeleportState.Started then queueReload() end end) end
H.queueReload = queueReload
do local r3d loop(1, function() if S.No3D ~= r3d then r3d = S.No3D set3d(not r3d) end end) end
if S.FpsBoost then task.defer(applyFpsBoost, true) end
function hop(mode)
	local TPS = game:GetService("TeleportService")
	if mode == "rejoin" then notify("Máy chủ", "Đang vào lại…") pcall(TPS.TeleportToPlaceInstance, TPS, game.PlaceId, game.JobId, LP) return end
	local max = Players.MaxPlayers
	local lo = max <= 6 and 1 or 2
	local hi = math.min(5, math.max(lo, math.floor(max / 2)))
	local picks, cursor, reached = {}, nil, false
	for _ = 1, 3 do
		local okH, body = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=" .. (mode == "small" and "Asc" or "Desc") .. "&excludeFullGames=true&limit=100" .. (cursor and ("&cursor=" .. cursor) or ""))
		local ok2, t = pcall(Http.JSONDecode, Http, okH and body or "")
		if not (ok2 and type(t) == "table") then break end
		reached = true
		for _, sv in ipairs(t.data or {}) do
			local free = (sv.maxPlayers or 0) - (sv.playing or 0)
			if sv.id ~= game.JobId and free > 0 and (mode ~= "full" or (free >= lo and free <= hi)) then picks[#picks + 1] = sv end
		end
		cursor = t.nextPageCursor
		if #picks > 0 or not cursor then break end
	end
	if not reached then notify("Máy chủ", "Không tra cứu được máy chủ trên executor này.") if mode ~= "full" then pcall(TPS.Teleport, TPS, game.PlaceId, LP) end return end
	if #picks == 0 then notify("Máy chủ", mode == "full" and "Hiện không có máy chủ nào còn rất ít chỗ." or "Hiện không tìm thấy máy chủ khác.") return end
	if mode == "small" then table.sort(picks, function(x, y) return (x.playing or 0) < (y.playing or 0) end) end
	local pick = mode == "small" and picks[1] or picks[math.random(#picks)]
	notify("Máy chủ", "Đang chuyển máy chủ…")
	if not pcall(TPS.TeleportToPlaceInstance, TPS, game.PlaceId, pick.id, LP) then notify("Máy chủ", "Không vào được máy chủ đó, thử lại.") end
end

----------------------------------------------------------------- live panel
local panel = inst("Frame", {Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Position = UDim2.new(0, 16, 0.5, -60), BackgroundColor3 = C.bg, BackgroundTransparency = 0.15, BorderSizePixel = 0, Active = true}, Gui)
inst("UICorner", {CornerRadius = UDim.new(0, 12)}, panel)
inst("UIStroke", {Color = C.stroke, Transparency = 0.3}, panel)
inst("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, panel)
local pl = inst("TextLabel", {Size = UDim2.fromOffset(275, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, TextColor3 = C.text, RichText = true,
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, FontFace = Font.new("rbxasset://fonts/families/Montserrat.json"), TextSize = 13, LineHeight = 1.15}, panel)
do
	local drag, start, from
	conn(panel.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, start, from = true, i.Position, panel.Position end end)
	conn(UIS.InputChanged, function(i) if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local d = i.Position - start panel.Position = UDim2.new(from.X.Scale, from.X.Offset + d.X, from.Y.Scale, from.Y.Offset + d.Y) end end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
end
local MODE_NAME = {infinite = "Vô hạn", story = "Cốt truyện", raid = "Raid", gboss = "Boss hội", erush = "Elemental rush", duel = "Đấu tay đôi", rush = "Boss rush", dg = "Hầm ngục", arena = "Đấu trường", wb = "Boss thế giới", sb = "Boss bí mật", secret = "Boss bí mật"}
local function fmt(n) n = tonumber(n) or 0 if n >= 1e6 then return string.format("%.1fM", n / 1e6) elseif n >= 1e3 then return string.format("%.1fK", n / 1e3) end return tostring(math.floor(n)) end
local function freeTxt(free) return free <= 0 and "sẵn sàng" or ("còn " .. math.floor(free / 60) .. "p") end
task.spawn(function()
	while H.alive do
		pcall(function()
			if SES.gems0 == nil and D.gems then SES.gems0 = D.gems end
			local hex = "#" .. C.clay:ToHex()
			local st = B.st or {}
			local nested = type(st[B.mode]) == "table" and st[B.mode] or st
			local wave = nested.wave or nested.w or nested.stage
			local free = tonumber(M(GM.Defs, "FreeLeft", D, now())) or 0
			local elapsed = math.max(1, os.clock() - H.startedAt)
			local deltaGems = (D.gems or 0) - (SES.gems0 or 0)
			local gemsPerHour = deltaGems / elapsed * 3600
			local lines = {
				string.format("<b>%s</b>%s · %s", MODE_NAME[B.mode] or B.mode, wave and (" · đợt " .. tostring(wave)) or "", math.floor(os.clock() - B.since) .. "s"),
				"Lực chiến " .. fmt(power()) .. " · đội " .. #(D.team or {}) .. " · tướng " .. #owned(),
				string.format("KC %s (%s%s · %s%s/h)", fmt(D.gems), deltaGems >= 0 and "+" or "-", fmt(math.abs(deltaGems)), gemsPerHour >= 0 and "+" or "-", fmt(math.abs(gemsPerHour))),
				string.format("Quặng %s · Bùa %d · Hồi %d · Kẹt %d", fmt(D.ore), tonumber(D.crestTokens) or 0, SES.revives, SES.stuckAlerts),
				string.format("Trứng %d · Beast %d · Túi %d · Free %s", tonumber(D.petEggs) or 0, tonumber(D.beastEggs) or 0, (tonumber(D.lootBags) or 0) + (tonumber(D.wbBags) or 0), freeTxt(free)),
			}
			if os.clock() < SES.restUntil then lines[#lines + 1] = "Đang nghỉ " .. math.ceil(SES.restUntil - os.clock()) .. "s sau các trận thua" end
			for i = 1, math.min(3, #SES.log) do lines[#lines + 1] = "<font transparency=\"0.35\">" .. SES.log[i] .. "</font>" end
			panel.Visible = S.Panel
			panel.BackgroundColor3, pl.TextColor3 = C.bg, C.text
			pl.Text = string.format("<b><font color=\"%s\">Lamborghini Hub v5</font></b>%s\n", hex, H.paused and "  · <b>tạm dừng</b>" or "") .. table.concat(lines, "\n")
			luckLabel(string.format("Triệu hồi miễn phí: %s · phiên này: %d lượt, đã tiêu %s Kim cương", freeTxt(free), SES.summons, fmt(SES.spent)))
			local q = {} for n, v in pairs(B.last) do q[#q + 1] = "<b>" .. n .. "</b>  " .. tostring(v) end
			sesLabel((#SES.log > 0 and table.concat(SES.log, "\n") or "Chưa làm gì.") .. (#q > 0 and ("\n\n" .. table.concat(q, "\n")) or ""))
			refreshQueueOrder()
		end)
		task.wait(1)
	end
end)

function H.Unload()
	H.alive = false
	if autoReconnectStop then pcall(autoReconnectStop) end
	if H.queued and clear_teleport_queue then pcall(clear_teleport_queue) end
	set3d(true)
	pcall(applyFpsBoost, false)
	for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end
	for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end
	pcall(Gui.Destroy, Gui)
	if G.HAPL == H then G.HAPL = nil end
end
notify("Anime Pixel Legends Hub", "Đã tải v5 Lamborghini Edition · Intro mới · FPS Boost có thể khôi phục · RightShift = mở menu · F6 = tạm dừng", C.clay)
end
HubBody()
