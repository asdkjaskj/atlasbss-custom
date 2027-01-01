-- Atlas BSS v4 Custom — Check Acc & Auto Beesmas Loader (1 dán là chạy!)
-- Chỉ cần sửa GITHUB_USER và REPO_NAME bên dưới rồi dán vào executor.
-- Khi vào game, script sẽ TỰ ĐỘNG:
--   1. Quét toàn bộ tài khoản (số ong, level TB/max, màu hive, SSA, Mask, Tool, Planter, Translator, RBC, Ornaments, máy Beesmas)
--   2. Xuất báo cáo ra F9 Console + lưu file atlas/account_report_<UserId>.txt
--   3. Tự cấu hình toàn bộ nhiệm vụ Beesmas, máy Beesmas, Snowbear an toàn theo level, Boss/Mob/Planter khớp đúng acc rồi chạy ngay!

local GITHUB_USER = "asdkjaskj"
local REPO_NAME = "atlasbss-custom"
local PRESET = "v4_beesmas_auto"
local OVERWRITE_CONFIG = true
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
				print("[Atlas Beesmas Loader] Đã tải preset: " .. configPath)
			else
				warn("[Atlas Beesmas Loader] Preset JSON không hợp lệ, kiểm tra lại GITHUB_USER / REPO_NAME!")
			end
		else
			warn("[Atlas Beesmas Loader] Không thể tải preset từ GitHub: " .. tostring(rawJson))
		end
	end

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
			print("[Atlas Beesmas Loader] Đã đặt autoload cho " .. LocalPlayer.Name .. " -> " .. PRESET)
		else
			warn("[Atlas Beesmas Loader] Không thể lưu autoload: " .. tostring(errSave))
		end
	end
else
	warn("[Atlas Beesmas Loader] Executor không hỗ trợ đủ API file (writefile/readfile/isfolder); bỏ qua tự nạp preset.")
end

loadstring(game:HttpGet(BASE_URL .. "/dist/script.luau"))()