-- Atlas BSS v4 Custom Loader + Tự động nạp Preset Config & Autoload
-- Chỉ cần sửa 3 dòng bên dưới rồi dán vào executor và chạy!

local GITHUB_USER = "asdkjaskj"
local REPO_NAME = "atlasbss-custom"
local PRESET = "v4_meta_stage1_early_0_to_35bees"
-- Danh sách 5 preset có sẵn trong configs/:
--   "v4_meta_stage1_early_0_to_35bees"     -> Wave 1-2: 0 -> 35 bees (Meta Blue->Red, Auto Progression)
--   "v4_meta_stage2_mid_blue_ssa_to_1qd"   -> Wave 3-4A: 35 -> 50 bees (Blue SSA Pine Tree + Spirit/Storyline)
--   "v4_quest_blitz_polar_riley"           -> Wave 4B: Cày nhanh Polar Power 500-1000+ & 250 Riley Quests
--   "v4_meta_stage3_endgame_red"           -> Wave 5: Endgame Red 50 bees Lv 18-20+ (Scorch-Saw, Pepper Patch)
--   "v4_red_0_to_pro_fixed"                -> 1 file duy nhất đi thẳng Pure Red 0 -> Pro (50 bees)

local OVERWRITE_CONFIG = false -- Đổi thành true nếu muốn ghi đè lại file config đã lưu trên máy
local BRANCH = "main"

local BASE_URL = string.format(
	"https://raw.githubusercontent.com/%s/%s/%s",
	GITHUB_USER,
	REPO_NAME,
	BRANCH
)

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

if isfolder and makefolder and isfile and writefile and readfile then
	if not isfolder("atlas") then
		makefolder("atlas")
	end

	local configPath = "atlas/" .. PRESET .. ".json"
	if OVERWRITE_CONFIG or not isfile(configPath) then
		local okFetch, rawJson = pcall(function()
			return game:HttpGet(BASE_URL .. "/configs/" .. PRESET .. ".json")
		end)

		if okFetch and type(rawJson) == "string" and #rawJson > 2 then
			local okDecode, decoded = pcall(HttpService.JSONDecode, HttpService, rawJson)
			if okDecode and type(decoded) == "table" then
				writefile(configPath, rawJson)
				print("[Atlas Loader] Đã tải preset: " .. configPath)
			else
				warn("[Atlas Loader] Preset JSON không hợp lệ, kiểm tra lại GITHUB_USER / REPO_NAME / PRESET!")
			end
		else
			warn("[Atlas Loader] Không thể tải preset từ GitHub: " .. tostring(rawJson))
		end
	end

	-- Gắn preset làm autoload cho tài khoản hiện tại (atlas/_autoload.json)
	if isfile(configPath) then
		local autoloadPath = "atlas/_autoload.json"
		local autoloadMap = {}

		if isfile(autoloadPath) then
			local okRead, rawMap = pcall(readfile, autoloadPath)
			if okRead and type(rawMap) == "string" then
				local okParse, parsed = pcall(HttpService.JSONDecode, HttpService, rawMap)
				if okParse and type(parsed) == "table" then
					autoloadMap = parsed
				end
			end
		end

		local userId = tostring(LocalPlayer.UserId)
		autoloadMap[userId] = { PRESET, LocalPlayer.Name }
		autoloadMap[LocalPlayer.Name] = nil

		local okSave, errSave = pcall(function()
			writefile(autoloadPath, HttpService:JSONEncode(autoloadMap))
		end)
		if okSave then
			print("[Atlas Loader] Đã đặt autoload cho " .. LocalPlayer.Name .. " -> " .. PRESET)
		else
			warn("[Atlas Loader] Không thể lưu autoload: " .. tostring(errSave))
		end
	end
else
	warn("[Atlas Loader] Executor không hỗ trợ đủ API file (writefile/readfile/isfolder); bỏ qua tự nạp preset.")
end

loadstring(game:HttpGet(BASE_URL .. "/dist/script.luau"))()
