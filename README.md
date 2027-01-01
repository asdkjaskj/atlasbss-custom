# Atlas BSS v4 Custom

Bản build sạch **Atlas BSS v4 Custom** (không `Tween`, không spoof `WalkSpeed`, không backdoor) tích hợp đầy đủ:
- **Auto Progression (0 → Pro):** 2 preset không deadlock (`Meta Blue->Red` skip Tide Popper & `Pure Red`), 11 code an toàn, Auto Blender, Auto Field Upgrade.
- **Account Checker & Smart Auto-Beesmas (`Home > Account & Beesmas`):** Tự quét acc (số ong, level, màu hive, SSA, Mask/Tool/Planter, Translator, RBC, Ornaments, máy Beesmas), xuất báo cáo `atlas/account_report_<UserId>.txt`, tự chỉnh toàn bộ config Beesmas an toàn theo acc (gồm Snowbear an toàn theo level, Falling Snowflakes & Lights, Gummy Beacon, Honey Wreath).
- **Smart Watchdog (`Settings > Smart Watchdog`):** Nút bật/tắt tự cứu kẹt 0 Pollen/Honey, tự tạm khóa boss khi death-loop, tự reset quest kẹt, ghi log `atlas/telemetry_<UserId>.jsonl` và cảnh báo Discord Webhook.
- **Full Farm/Combat/Quests/Planters/RBC:** Ưu tiên gấu cốt truyện + gom bãi trùng, bảo vệ ong Gifted, Planter 36-day Rewards + Cycles + Nectar Condenser, Bosses & Vicious, Puffshrooms, Ant Challenge, Stick Bug, RBC, Hive Auto-RJ/Mutation/SSA, Stickers, Discord Webhook, tối ưu né quái + nhặt cánh hoa + gom cụm token mượt.

---

## Chạy nhanh (Copy & Paste vào Executor)

### 1. Chạy script trực tiếp (1 dòng)
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/asdkjaskj/atlasbss-custom/main/dist/script.luau"))()
```

### 2. Acc tầm trung — Tự Check Acc & Tự Làm Hết Beesmas (1 dòng)
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/asdkjaskj/atlasbss-custom/main/loader_beesmas.lua"))()
```

### 3. Acc mới 0 → Pro — Tự nạp Preset Stage + Autoload (1 dòng)
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/asdkjaskj/atlasbss-custom/main/loader_with_preset.lua"))()
```

Xem hướng dẫn chi tiết các preset `configs/v4_*.json` tại [`HUONG_DAN_UPLOAD_VA_CHAY_LOADSTRING.md`](HUONG_DAN_UPLOAD_VA_CHAY_LOADSTRING.md).
