# Hướng Dẫn Upload & Chạy Atlas BSS v4 Custom (Loadstring / Local)

Bản **Atlas BSS v4 Custom** này đã được build sẵn thành 1 file hoàn chỉnh tại `dist/script.luau` kèm **6 file config v4 chuẩn schema** trong thư mục `configs/` (gồm 5 preset 0 → Pro và 1 preset **Check Acc + Tự Làm Hết Beesmas**).

Bạn có **2 cách chạy**: chạy trực tiếp trên máy (nhanh 10 giây, không cần GitHub) hoặc upload lên GitHub miễn phí 1 lần để có link `loadstring` dán máy nào/executor nào cũng chạy.

---

## Cách 1 — Chạy trực tiếp trên máy không cần upload (10 giây)

1. Mở thư mục `workspace` của executor bạn đang dùng (ví dụ: `Delta/Workspace`, `Synapse/workspace`, `Wave/workspace`, `Solara/workspace`, `Potassium/workspace`, ...).
2. Copy file `dist/script.luau` vào thẳng thư mục `workspace/` đó.
3. *(Tùy chọn — nạp sẵn preset config)*: Tạo thư mục `workspace/atlas/` và copy các file `.json` bạn muốn dùng từ `configs/` vào bên trong `workspace/atlas/`.
4. Vào game **Bee Swarm Simulator**, dán dòng sau vào executor và bấm **Execute**:

```lua
loadfile("script.luau")()
```

5. Mở tab **Config** trong UI Atlas → chọn preset (ví dụ `v4_meta_stage1_early_0_to_35bees`) → bấm **Load config** → bấm **Set config for profile** để lần sau tự động nạp!

---

## Cách 2 — Upload 1 lần lên GitHub miễn phí để lấy link `loadstring`

Làm đúng 4 bước này (chỉ mất ~2 phút, miễn phí vĩnh viễn):

### Bước 1: Tạo Repository Public trên GitHub
1. Đăng nhập [github.com](https://github.com) → bấm nút **+** (góc trên phải) → **New repository**.
2. Đặt **Repository name** (ví dụ: `atlasbss-custom`).
3. Chọn **Public** (bắt buộc Public để `game:HttpGet` đọc được link Raw không cần token).
4. Bấm **Create repository**.

### Bước 2: Upload `dist/script.luau` và thư mục `configs/`
Bạn có thể chọn **Upload bằng trình duyệt** (dễ nhất) hoặc **Push bằng Git**:

- **Cách dễ (trên web GitHub):**
  1. Trong repo vừa tạo, bấm **uploading an existing file**.
  2. Kéo thả thư mục `dist/` (chứa `script.luau`) và thư mục `configs/` (chứa 5 file `.json`) vào trang web.
  3. Bấm **Commit changes**.
- **Cách nhanh bằng Git (PowerShell trong thư mục `atlasbss-custom`):**
  ```powershell
  git remote add origin https://github.com/<GITHUB_USER>/<REPO_NAME>.git
  git branch -M main
  git push -u origin main
  ```

### Bước 3: Chạy bằng 1 dòng `loadstring` (`loader.lua`)
Mở file `loader.lua`, thay `<GITHUB_USER>` và `<REPO_NAME>` bằng tên tài khoản và tên repo của bạn rồi dán vào executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/<GITHUB_USER>/<REPO_NAME>/main/dist/script.luau"))()
```

### Bước 4: Tự động tải preset + gắn Autoload + chạy (`loader_with_preset.lua`)
Nếu bạn muốn **1 lần dán là tự tải đúng config stage + tự gắn làm Autoload cho acc đang chơi + tự chạy script**:
1. Mở file `loader_with_preset.lua`.
2. Sửa đúng 3 dòng đầu:
   ```lua
   local GITHUB_USER = "ten-github-cua-ban"
   local REPO_NAME = "atlasbss-custom"
   local PRESET = "v4_meta_stage1_early_0_to_35bees"
   ```
3. Dán toàn bộ nội dung vào executor và bấm **Execute**.
   - Script sẽ tự tạo `workspace/atlas/<PRESET>.json`, ghi nhận vào `workspace/atlas/_autoload.json` theo `UserId` của bạn, rồi chạy `dist/script.luau`!
   - Khi muốn lên stage mới, chỉ cần đổi tên `PRESET` (hoặc bật `OVERWRITE_CONFIG = true` nếu bạn mới cập nhật file JSON trên GitHub) rồi chạy lại.

> **Mẹo kiểm tra link Raw:** Mở thử `https://raw.githubusercontent.com/<GITHUB_USER>/<REPO_NAME>/main/dist/script.luau` trên trình duyệt. Nếu thấy hiện code Lua (không bị lỗi `404: Not Found`) là link đã hoạt động 100%.

---

## Giải thích 6 Preset Config v4 trong `configs/`

Tất cả 6 file đều chuẩn schema Atlas v4 (100% key hợp lệ từ `src/core/config.types.luau`, bật sẵn `auto_rejoin: true` và tận dụng Anti-AFK + Stuck Recovery chạy ngầm):

| # | File Preset | Giai đoạn | Mục tiêu & Đặc điểm chính |
|---|---|---|---|
| 1 | `v4_meta_stage1_early_0_to_35bees.json` | **Wave 1–2 (0 → 35 bees)** | `Meta Blue->Red`, `prog_target_bees: 35`, tự nhập 11 code an toàn, Auto Blender + Auto Field Upgrade. Bật 5 bear cốt truyện (Black, Mother, Panda, Science, Dapper), tắt infinite/Onett/Spirit, claim 11 NPC (gồm Honey Bee). Goo `Passive`, an toàn 100% ở 0 bee (boss/booster/mob/dispenser/planter đều không bị kẹt cổng). |
| 2 | `v4_meta_stage2_mid_blue_ssa_to_1qd.json` | **Wave 3–4A (35 → 50 bees, Blue SSA)** | Farm chính **Pine Tree Forest** (Diamond Mask, Face Balloons/Bubbles, Convert Balloon). `prog_target_bees: 50`, bật full cốt truyện gồm Spirit Bear #1–30, Science #31, Black #75, Onett, Dapper; claim 12/12 NPC; bật Wind Shrine quest. Full Bosses + Vicious + Puffshrooms Lv 1–15 + 9/9 Dispensers + Mega/Night/Extreme MM + Blue Planters 100% + Nectar Condenser. |
| 3 | `v4_quest_blitz_polar_riley.json` | **Wave 4B (Cày Polar 500–1,000+ & 250 Riley)** | Tắt toàn bộ storyline bears, chỉ chạy **Polar Bear + Riley Bee** siêu tốc. Bật cả 6 field mobs + full Bosses + Vicious + 9/9 Dispensers. Tắt `quest_planters`, `quest_windshrine`, `quest_craft`, `quest_share_beans` để tránh bị khựng nhịp quest. |
| 4 | `v4_meta_stage3_endgame_red.json` | **Wave 5 (Endgame Red 50 bees Lv 18–20+)** | Scorch-Saw + Dark Scythe + Demon Mask tại **Pepper Patch**. Tắt `quest_enabled` và toàn bộ bear work, chỉ giữ passive `quest_claim` 4 NPC (`Honey Bee`, `Riley Bee`, `Brown Bear`, `Polar Bear`). Bật Face Fires + Refresh Flames, X-Flame, Precise Mark Stand, Micro Converter, Stingers/Star Saw, Red Boosters, Red Planters thu hoạch mỗi 2h, Puffshrooms Lv 1–20 + Maintain 100x Blessing. |
| 5 | `v4_red_0_to_pro_fixed.json` | **1 file duy nhất: Pure Red 0 → Pro** | `prog_preset: "Pure Red"`, `prog_target_bees: 50`, tự nhập code + Auto Blender + Auto Field Upgrade từ Mushroom Field lên dần tới Pepper Patch. Bật 6 bear hữu hạn (Black, Mother, Panda, Science, Dapper, Spirit), tắt infinite & Onett, claim 12/12 NPC, Goo `Passive`, an toàn tuyệt đối từ 0 bee. |
| 6 | **`v4_beesmas_auto.json`** | **Acc tầm trung — Check Acc & Auto Beesmas** | Bật sẵn `beesmas_auto_on_start: true` + `beesmas_collect_particles: true` + `quest_xmas` / `quest_xmas_prio`. Ngay khi vào game tự quét toàn bộ acc (số ong, level TB, màu hive, Mask, Tool, Planter, Translator, RBC, Ornaments, máy Beesmas), xuất báo cáo ra F9 + `atlas/account_report_<UserId>.txt`, rồi **tự động bật đúng các NPC, máy Beesmas, Snowbear an toàn theo level, Boss/Mob/Planter khớp với acc** và chạy luôn! |

---

## Cách dùng chế độ Check Acc & Tự Làm Hết Beesmas (dành cho acc đã có sẵn đồ)

Bạn có **2 cách siêu nhanh**:

1. **Dán 1 phát tự quét + tự setup + tự chạy (`loader_beesmas.lua`):**
   - Mở `loader_beesmas.lua`, sửa `GITHUB_USER` và `REPO_NAME` rồi dán vào executor.
   - Script tự tải `configs/v4_beesmas_auto.json`, đặt autoload cho acc hiện tại và chạy `dist/script.luau`.
   - Sau 1 giây vào game, hệ thống tự quét tài khoản, lưu báo cáo chi tiết vào `workspace/atlas/account_report_<UserId>.txt` (đồng thời in ra **F9 Console** & hiển thị ngay trên **tab Home**), liệt kê rõ nhiệm vụ Beesmas nào **[AUTO]** tự làm được và nhiệm vụ nào **[MANUAL]** cần hỗ trợ tay (như *Give Presents*, *BBM*, hoặc *Snowbear* cao hơn level ong), lưu cấu hình tối ưu vào `workspace/atlas/beesmas_auto.json` và chạy ngay lập tức!
2. **Bấm tay ngay trên giao diện (`Home > Account & Beesmas`):**
   - **`Check Acc (Scan)`**: Quét acc & in báo cáo chi tiết mà không thay đổi cấu hình đang chạy.
   - **`Auto Setup Beesmas`**: Quét acc và tự cấu hình toàn bộ Beesmas an toàn theo đúng tài khoản (Goo `Passive`, bảo vệ ong Gifted, tắt `quest_windshrine` để tránh hiến nhầm Star Jelly của Beesmas, tự giới hạn Snowbear ở mức `<= AvgLv + 2` để không chết lặp).
   - **`Collect Snowflakes & Lights`**: Tự nhặt **Falling Snowflakes** (`workspace.Particles.Snowflakes`) và kích hoạt nhặt **Falling Beesmas Lights** (`BeesmasLightsFallingStar`).

### Lộ trình chuyển Stage khuyến nghị (Meta Blue → Red)
1. **0 → 35 bees:** Dùng `v4_meta_stage1_early_0_to_35bees`.
2. **35 → 50 bees (lên SSA Blue, làm xong Spirit Bear & cày honey tới ~1Qd):** Chuyển sang `v4_meta_stage2_mid_blue_ssa_to_1qd`.
3. **Cày Polar Power 500–1,000+ & 250 Riley Quests (chuẩn bị Dark Scythe & năng lượng bee):** Chuyển sang `v4_quest_blitz_polar_riley`.
4. **Đã đổi sang hive Red 50 bees Lv 18–20+ (Scorch-Saw + Dark Scythe + Demon Mask):** Chuyển sang `v4_meta_stage3_endgame_red`.
*(Hoặc nếu thích chơi 1 file xuyên suốt theo nhánh Đỏ ngay từ đầu: dùng `v4_red_0_to_pro_fixed`.)*

---

## Toàn bộ tính năng Custom mới trong bản Atlas BSS v4 này

1. **Auto Progression (`Toys > Progression`):**
   - Hỗ trợ 2 lộ trình dựng sẵn: **`Meta Blue->Red`** và **`Pure Red`**, tùy chỉnh **`Target Bees`** (1–50).
   - Tự mua gear, collector, boots, mask, belt, guard, sprinkler, parachute, planter, hive slot và Event Bees theo thứ tự tối ưu.
   - **Auto Redeem Safe Codes:** Tự nhập 11 promo code khởi đầu an toàn (không bao giờ nhập code đốt boost/buff như `15MMembers` hay `ThreeBeeVee`).
   - **Auto Blender Crafting:** Tự chế nguyên liệu Blender còn thiếu cho món đồ tiếp theo trong lộ trình.
   - **Auto Field Upgrade:** Tự nâng cấp bãi farm lên bãi cao nhất đã mở khóa theo đúng lộ trình.
2. **Bosses & Vicious Bee (`Combat`):**
   - Hoàn thiện toàn bộ luồng đánh boss: **Vicious Bee** (lọc level, Daily/Gifted), **King Beetle**, **Tunnel Bear**, **Coconut Crab** (kèm Auto Oil), **Mondo Chick** (kèm Prep & Collect Loot), **Stump Snail**.
   - Hỗ trợ chờ/farm **Baby Love**, tự dùng **Stingers** & **Star Saw** theo whitelist, và kiểm tra bee-gate an toàn (không chạy vào khu chưa mở khóa).
3. **Puffshrooms (`Farming > Sprouts & Puffs`):**
   - Tự quét & ưu tiên Puffshroom theo **Min/Max Level**, **Min Rarity**, **Min Time**, **High Level Priority**, **Priority Fields** và nhiệm vụ đang nhận.
   - Hỗ trợ **Maintain 100x Blessing** cho endgame.
4. **Full Quest Automation — Priority + Field Overlap + Quest Actions (`Quests`):**
   - Tự xếp ưu tiên nhiệm vụ cốt truyện (Science → Spirit → Black → Mother → Panda → Dapper → Onett) trước nhiệm vụ lặp lại, tối ưu **Field Overlap** (ưu tiên bãi trùng nhiều nhiệm vụ) và **Passive Goo** (không đốt Gumdrops oan).
   - **Full Quest Actions (`22.quest_actions`):** Tự động xử lý trọn bộ hành động quest:
     - **Feed & Level Bees:** Tự cho ong ăn Treat/Fruit (tự mua Treat nếu bật `quest_treats`) để hoàn thành nhanh Mother Bear #1–#14 (chặn tuyệt đối Star Treat / Atomic Treat / Gingerbread Bear).
     - **Craft Ingredients:** Tự chế công thức tiết kiệm nhất tại Blender (Gumdrops → Extracts → Enzymes → Oil) cho chuỗi nhiệm vụ Science Bear.
     - **Wind Shrine Donate:** Kiểm tra cổng **35+ bees** & cooldown, chỉ hiến đúng vật phẩm và số lượng nhiệm vụ yêu cầu (Spirit Bear #1–#30).
     - **Share Jelly Beans:** Bảo vệ server riêng tư — chỉ chia Jelly Beans khi server có `> 1` người chơi đang đứng trong field an toàn.
     - **Royal Jelly + Gifted RJ Guard:** Tự dùng RJ cho quest đồng thời bảo vệ tuyệt đối 100% ong **Gifted** (kể cả Gifted Basic Bee) và tôn trọng blacklist `quest_rj_bee_bl`.
     - **Quest Toys / Memory Match / Rage Tokens:** Tự kích hoạt Toy/Dispenser/Portal theo quest (đủ bee-gate), mở Memory Match và tự đi đánh mob farm token Rage.
5. **Auto Boosters (`Toys > Field Boosts`):**
   - Tự kích hoạt **Field Booster**, **Blue Field Booster**, **Red Field Booster** có kiểm tra đầy đủ bee-gate và cổng Red/Blue HQ để không bao giờ kẹt ở early game.
6. **Auto Planters + 36-Day Rewards + Cycles + Quest Planters + Nectar Condenser (`Planters` & `Toys`):**
   - Hỗ trợ đủ 3 chế độ **Nectar / Manual / Cycles (cycle 1–5)**, tự kiểm tra planter đang có trong túi, lọc bãi đã mở khóa, kiểm tra giới hạn 3 planter, nhận diện Smoking/Puffshroom và thu hoạch theo **%** hoặc **thời gian (giờ)**.
   - **Planter 36-Day Guaranteed Rewards:** Tự động trồng & chờ **100%** cho các cặp planter + field rơi chắc chắn **Swirled Wax** (9 planter), **Caustic Wax** (8 planter, loại trừ Pesticide) và **Super Smoothie** (Plastic Planter) kèm lưu mốc hồi chiêu 36 ngày.
   - **Quest Planters Integration:** Tự ưu tiên trồng/thu hoạch planter tái sử dụng theo `quest_allowed_planters` cho nhiệm vụ Dapper Bear / Mother Bear.
   - **Nectar Condenser (`27.condenser`):** Tự kiểm tra cổng **35+ bees**, chỉ nén khi loại Nectar được chọn còn `>= 12 giờ` và túi chưa đầy 10 Vial.
7. **Ant Challenge & Stick Bug Challenge (`Combat`):**
   - **Ant Challenge (`16.ant`):** Kiểm tra cổng **20+ bees** & Ant Pass (chỉ mua Pass bằng 20 Ticket khi bật `ant_buy_pass`), tự vào sân Ant Field, né Ant / Giant Ant / Fire Trail / Lawn Mower theo thời gian thực, thu token và tự xử lý **Ant Amulet**. Hỗ trợ tự động kích hoạt khi có nhiệm vụ Ant.
   - **Stick Bug Challenge (`17.stickbug`):** Tự phát hiện Stick Bug / Stick Nymph / Defense Totem ở các field đã mở khóa, ưu tiên phá **Defense Totem**, né **Spinner / WarningDisk / Splinter Trap**, nhặt loot và xử lý Amulet. Hỗ trợ tự gọi Stick Bug miễn phí 36h (chỉ dùng 50 Ticket khi bật rõ tùy chọn).
8. **Robo Bear Challenge — RBC (`RBC`):**
   - Kiểm tra cổng **30+ bees**, điều kiện sửa xong Robo Bear (`Robo1`) và Robo Pass (tự mua Pass theo cooldown nếu bật).
   - Hỗ trợ chấm điểm thông minh theo preset **`Red` / `Blue` / `White`** cho lựa chọn **Quest**, **Bee** (kèm ưu tiên Precise & giới hạn reroll) và **Upgrade** (kèm ngân sách Cog, Lock & reroll).
   - Tự mua/dùng **Red/Blue/White/Glitched Drive**, tự đổi **Mask/Tool** theo round, giữ **10x Precision**, săn **Cogmower / Golden Cogmower**, kích hoạt **Sticker Stack** & **Boosters** theo round, tự dừng sạch ở round cấu hình và xử lý **Cog Amulet**.
9. **Amulets (`Combat` & `RBC`):**
   - Tự chọn giữ hoặc thay **King Beetle Amulet**, **Shell Amulet**, **Ant Amulet**, **Cog Amulet** (và **Stick Bug Amulet**) theo cấu hình.
10. **Hive Utility — Auto-RJ / Auto-Mutation / Auto-SSA (`Toys > Hive`):**
    - **Auto Royal Jelly:** Roll ong theo loại hoặc độ hiếm kèm bảo vệ bắt buộc ong **Gifted** (kiểm tra cả `GiftedCell` và `bee_data.Traits` trước và sau mỗi lần roll).
    - **Auto Mutation:** Tự dùng **Neonberry** tạo phóng xạ rồi cho ăn **Bitterberry** / RJ theo định lượng tới khi ra mutation mục tiêu.
    - **Auto Star Amulet (SSA / Double Passive):** Tự đến Star Amulet Generator, xử lý xác nhận 500B Double Passive, đọc chỉ số/passive mới và tự dừng khi trúng cấu hình mong muốn.
11. **Hidden Stickers & Sticker Stacker (`Toys > Stickers`):**
    - **Hidden Stickers:** Tự quét và nhặt Hidden Stickers trên bản đồ an toàn.
    - **Sticker Stacker & Discard:** Kiểm tra cổng **15+ bees**, tự kích hoạt Sticker Stack bằng sticker chưa gắn đã chọn (bảo vệ tuyệt đối **Star Sign** / **Cub Skin**) hoặc bằng 25 Tickets khi hết cooldown; hỗ trợ tự bỏ sticker rác chưa gắn theo danh sách chọn.
12. **Opt-in Discord Webhook (`Webhook`):**
    - Hoàn toàn **tắt mặc định** và chỉ gửi tới link webhook Discord do chính bạn cấu hình (`https://discord.com/api/webhooks/...` hoặc `https://discordapp.com/api/webhooks/...` — chặn mọi domain ngoài).
    - Gửi báo cáo định kỳ gồm **Honey hiện tại, Session Honey, Honey/giờ, Active Field, Pollen %, số ong, Polar Power, Active Planters, Uptime** (tùy chọn thêm Balloon, Nectars, Digital Bee Drives, Inventory), nút **Send Test** và cảnh báo **Disconnect** kèm ping Discord ID.
13. **Combat / Field Mobs (`Combat > Monsters`):**
    - Tự săn **Aphid, Ladybug, Rhino Beetle, Spider, Mantis, Scorpion, Werewolf** (kể cả khi cần cho quest), tự kiểm tra field đã mở khóa và di chuyển né sát thương (**Auto Avoid Mobs**).
14. **Anti-AFK (chạy ngầm tự động):**
    - Luôn tự động chống kick AFK 20 phút của Roblox, không cần bật công tắc.
15. **Auto-Rejoin (`Settings > Settings > Auto Rejoin`):**
    - Khi gặp lỗi mất kết nối (`ErrorMessageChanged`), tự động kết nối lại vào game để treo máy xuyên đêm an toàn.
16. **Stuck Recovery (chạy ngầm tự động):**
    - Watchdog theo dõi liên tục: nếu nhân vật đang cố di chuyển mà bị kẹt vị trí quá **2.5 giây**, tự động nhảy và lách ngang để thoát kẹt mà không làm gián đoạn macro.
17. **Account Checker & Smart Auto-Beesmas (`Home > Account & Beesmas` + `32.beesmas`):**
    - Tự quét acc (`Bees`, `Avg/Max/Vicious Lv`, `Hive Color`, `SSA`, `Mask`, `Tool`, `Planters`, `Translators`, `RBC`, `Ornaments`, trạng thái 10 máy Beesmas, và phân loại quest Beesmas `[AUTO]` vs `[MANUAL]`).
    - Tự động xử lý **Snowbear** (giới hạn an toàn `<= AvgLv + 2`, đánh kiting mặt đất tại Spider Field), **Falling Snowflakes** & **Falling Beesmas Lights**, **Gummy Beacon**, **Honey Wreath** (kèm tự đổi Honey Mask nếu có), và tự nhận/trả quest cho cả **Bee Bear, Gummy Bear, Stick Bug, Robo Bear** cùng toàn bộ NPC đã mở khóa.
18. **Smart Watchdog — Tự phát hiện lỗi & tự cứu 24/7 (`Settings > Smart Watchdog`):**
    - Có công tắc tổng **`Enable Smart Watchdog`** và từng nút bật/tắt riêng lẻ ngay trên bảng điều khiển chính (không ảnh hưởng bất kỳ cấu hình cũ nào):
      - **`Auto Recover Zero-Pollen Stall`** + **`Stall Timeout (min)`**: Tự hủy task kẹt, nhảy & lách thoát góc nếu Pollen và Honey đứng yên quá số phút đã đặt (mặc định 4 phút).
      - **`Auto Pause Death-Loop Bosses`**: Nếu chết `>= 3` lần trong 5 phút, tự tạm tắt các boss nguy hiểm (`snowbear`, `crab`, `snail`, `tunnel_bear`, `vicious`) trong 30 phút rồi tự bật lại.
      - **`Auto Skip Stalled Quests`**: Nếu 1 task quest đứng 0% tiến độ quá 15 phút, tự làm mới hàng đợi để không bị treo cứng.
      - **`Log Errors & Telemetry JSONL`**: Tự bắt lỗi đỏ (`LogService.MessageOut`) và lưu snapshot sức khỏe mỗi 60 giây vào `workspace/atlas/telemetry_<UserId>.jsonl` (tự xoay vòng ở 256 KB, có nút **`Clear Telemetry Log`**).
      - **`Discord Watchdog Alerts`**: Tự bắn cảnh báo sự cố về Discord Webhook do chính bạn cấu hình ở tab **Webhook**.
