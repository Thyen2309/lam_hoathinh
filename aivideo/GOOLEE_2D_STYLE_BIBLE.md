# GOOLEE 2D ANIMATION — TÀI LIỆU CHUẨN HÓA NÉT VẼ, HÌNH ẢNH & DIỄN HOẠT (MASTER STYLE BIBLE)

> **DÀNH CHO MỌI AI AGENT / HỌA SĨ ĐỌC FILE NÀY (ĐỌC TRƯỚC KHI VẼ HOẶC SỬA BẤT KỲ THỨ GÌ):**
> 1. Tài liệu này là **Nguồn Sự Thật Duy Nhất (Single Source of Truth)** để tái tạo chính xác 100% phong cách hình ảnh, tạo hình nhân vật và ngôn ngữ chuyển động của `D:\video _tools\aivideo\video_mau` (*Tiểu Sử Anh Hùng Võ Thị Sáu* — **Goolee Animation**, Design & Concept Art: *Huyền Trang*). Một AI mới hoàn toàn chỉ cần đọc file này + xem thư mục `D:\video _tools\aivideo\style_references\` là phải làm ra sản phẩm **giống hệt cùng một xưởng phim** mà không cần người dùng giải thích lại.
> 2. **QUY TẮC BẮT BUỘC TỰ ĐỘNG CẬP NHẬT (LIVING DOCUMENT RULE):**
>    Sau **MỖI LẦN** người dùng yêu cầu chỉnh sửa, góp ý hoặc chốt thay đổi bất kỳ chi tiết nào về cách vẽ (độ dày nét, tỷ lệ đầu/thân, mắt, bảng màu, cọ nền, cấu trúc layer Krita, công thức prompt, hay nhịp chuyển động):
>    - **Bước A:** Sửa trực tiếp thông số/quy tắc tương ứng ngay trong thân file này (ghi đè quy tắc cũ để không bao giờ bị mâu thuẫn).
>    - **Bước B:** Nếu có ảnh mẫu mới đạt chuẩn (hoặc ảnh so sánh trước/sau chỉnh sửa), lưu bản ảnh đó vào `D:\video _tools\aivideo\style_references\` và nhúng đường dẫn Markdown vào mục **Thư viện Ảnh Chuẩn** bên dưới.
>    - **Bước C:** Ghi thêm 1 dòng có ngày giờ vào bảng **Nhật ký Cập nhật (Changelog)** ở cuối file ngay trong **cùng lượt trả lời**.

---

## 1. Tiến trình đã xây dựng & Hệ sinh thái Skill / Công cụ

Để chuẩn hóa phong cách này cho **toàn bộ dự án** trên máy (không tốn dung lượng ổ C, toàn bộ tài nguyên nặng nằm ở ổ `D:`):

1. **Phân tích ngược `video_mau` (`1920×1080`, `24 fps`, H.264, thời lượng `01:40`):**
   - Bóc tách 30 mốc thời gian toàn phim + trích xuất **12 khung hình gốc 1080p** đại diện cho đủ 6 kịch bản ánh sáng/màu sắc vào `D:\video _tools\aivideo\style_references\`.
   - Đo mã màu `#HEX` trực tiếp từ pixel của từng khung hình bằng Python (`Pillow` + `imageio-ffmpeg` cài tại `D:\tools\Python312`).
2. **Tra cứu & tuyển chọn Skill mã nguồn mở uy tín từ `skills.sh` / GitHub:**
   - `illustration-flat` (*MengTo/Skills*, 1.5K+ installs): Kỹ thuật dựng nhân vật bằng mảng màu phẳng **không viền ngoài (0px outer outline)**, phân tách hình khối bằng độ tương phản mảng màu và đường nếp gấp mảnh.
   - `illustration-grainy-gouache` (*MengTo/Skills*, 1.5K+ installs): Kỹ thuật cọ nền hạt nhám (gouache / phấn khô) và chuyển sắc độ sâu khí quyển.
   - `2d-character-rig-animation` (*calesthio/generative-media-skills*, 1.4K+ installs): Chuẩn tách lớp nhân vật 2D Cutout Rig, đặt tâm xoay (pivot), đè khớp (joint overlap) và thay thế biểu cảm mắt/miệng.
3. **Đóng gói thành Plugin Toàn cục Antigravity (`goolee-2d-studio`):**
   - Thư mục plugin toàn cục: `C:\Users\Admin\.gemini\config\plugins\goolee-2d-studio\` (`isGlobal: true`, tự động kích hoạt trên mọi workspace).
   - Gồm 4 skill: **`goolee-2d-animation`** (skill tổng hợp độc quyền cho phong cách `video_mau`), `illustration-flat`, `illustration-grainy-gouache`, `2d-character-rig-animation`.
   - Kèm rule luôn bật `rules\AGENTS.md` khóa quy tắc tự động đồng bộ ngược vào file `D:\video _tools\aivideo\GOOLEE_2D_STYLE_BIBLE.md` sau mỗi lần tinh chỉnh.
4. **Liên kết công cụ sản xuất trên ổ `D:`:**
   - **Thư mục làm việc gốc:** `D:\video _tools\aivideo\` (`characters\`, `scenes\`, `san_pham\` — nơi chứa mọi video thành phẩm cuối cùng, `exports\`, `style_references\`, `video_mau\`, `videochange\`).
   - **Krita 5.3.5 + Krita MCP:** `D:\krita\krita-x64-5.3.5\bin\krita.exe` nối qua `D:\tools\krita-mcp-main\mcp_server.py` để lưu và tái sử dụng file nhân vật nhiều lớp `.kra`.
   - **Python 3.12 + FFmpeg + Pillow:** `D:\tools\Python312\` dùng để cắt ghép frame, đo bảng màu và xử lý hậu kỳ.

---

## 2. Giải phẫu Chi tiết Nét vẽ & Tạo hình Nhân vật (Visual DNA)

Phong cách của `video_mau` thuộc trường phái **2D Lineless Flat-Vector Characters trên nền Painterly Grainy Gouache** (chịu ảnh hưởng mạnh từ *Samurai Jack* của Genndy Tartakovsky và *The Breadwinner* của Cartoon Saloon). Nếu vẽ viền đen dày quanh người hoặc vẽ mắt long lanh kiểu Anime là **SAI PHONG CÁCH**.

### 2.1. Quy tắc Đường nét (Line Art Rules — chuẩn khung `1920×1080`)

| Bộ phận | Độ dày nét | Màu nét | Quy tắc bắt buộc |
|---|---|---|---|
| **Viền bao ngoài cơ thể, mặt, cằm, tai, tóc, quần áo, mũ, đạo cụ** | **`0 px` (KHÔNG VIỀN)** | Không có | 100% mảng màu phẳng cắt cạnh sắc như giấy cắt vector / lasso fill. Hình khối tách nhau bằng chênh lệch màu/sắc độ, tuyệt đối không đi nét mực đen bao quanh silhouette. |
| **Mi mắt trên (Upper Eyelash)** | `4 – 6 px` (vuốt nhọn 2 đầu) | Nâu espresso đậm `#3A1F0D` (ban ngày) hoặc `#120A08` (cảnh tối) | Nét cọ vuốt dày ở đỉnh vòm mắt và thon nhọn sắc ở khóe mắt trong & đuôi mắt ngoài. |
| **Mi mắt dưới & nếp mí** | `1.5 – 2 px` | `#3A1F0D` | Nét mảnh nhẹ đỡ phía dưới lòng trắng + 1 nét cong ngắn tạo nếp mí ở góc trên bên trong. |
| **Lông mày (Eyebrows)** | Mảng vát nhọn `4 – 8 px` | `#3A1F0D` / `#160D08` | Hình lưỡi mác sắc gọn (dày đầu mày, nhọn đuôi mày). **Luôn vẽ đè lên trên lọn tóc mái** để đọc rõ biểu cảm từ xa. |
| **Mũi (Nose)** | `2 px` | `#3A1F0D` (hoặc mảng bóng tam giác `#C9965B`) | **Góc chính diện / cận mặt:** Chỉ vẽ **1 nét móc cong nhỏ `︶` ở chóp mũi** — không vẽ sống mũi, không vẽ hai lỗ mũi. **Góc 3/4:** Gờ mũi tạo bởi chính silhouette mặt hoặc 1 mảng tam giác bóng phẳng không viền. |
| **Miệng (Mouth)** | Mảng môi trên `3 – 5 px` + nét cằm `1.5 px` | `#432510` | Khi ngậm miệng: môi trên là 1 mảng hình thoi dẹt tối màu + 1 nét cong nhỏ `︶` gợi bóng môi dưới. |
| **Nếp áo / Cổ áo / Túi áo cùng màu** | `1 – 1.5 px` (rất mảnh) | Xám than nhạt `#5C5E5A` hoặc nâu nhạt `#6E5A47` | **Chỉ dùng khi 2 mảng cùng màu đè lên nhau** (ví dụ cổ áo trắng đè lên thân áo trắng, nẹp cúc áo, viền dây thừng). Không vẽ nếp nhăn quần áo rườm rà. |

### 2.2. Cấu trúc Đôi mắt Đặc trưng (Cực kỳ quan trọng)
* **Lòng trắng (Sclera):** Trắng ngà ấm `#FAF6EE` (cảnh sáng) hoặc xám nhạt `#DCD8D6` (cảnh tối/đỏ). Hình hạnh nhân hoặc bán nguyệt.
* **Tròng mắt (Iris):** **Một hình tròn màu phẳng duy nhất** bị cắt một phần bởi mi trên — màu nâu hổ phách `#9C5B2E` (cảnh nắng sáng) hoặc nâu đen `#1A1414` (cảnh tối/bi tráng).
* **TUYỆT ĐỐI KHÔNG CÓ:** Không vẽ chấm đồng tử đen tách rời bên trong tròng nâu, **không vẽ chấm trắng phản quang long lanh kiểu Anime/Chibi**, không tô gradient cầu mắt.

### 2.3. Ngôn ngữ Hình khối Nhân vật (Shape Language) & Đổ bóng
* **Không đổ bóng mềm (Zero Soft Gradient / Airbrush trên nhân vật):** Toàn bộ da, tóc, áo trên nhân vật là **mảng màu bệt 100% (flat cel fill)**.
* **Tóc:** Gom thành **1 khối đồ họa lớn nguyên mảng** (`#553318` dưới nắng, `#3B2314` trung tính, `#0D0E12` trong bóng tối) với 2–3 lọn tóc cong sắc nét tách ra bay qua trán/má. Không tỉa từng sợi tóc lẻ tẻ.
* **Phân hóa thiện – ác bằng hình học:**
  * *Nhân vật chính / chính diện:* Khuôn mặt thon gọn có góc cằm thanh, cổ mảnh, vai xuôi tự nhiên, tỷ lệ đầu : thân khoảng `1 : 6` (thiếu niên/thanh niên), gắn **1 đạo cụ nhận diện cố định** (ví dụ: chùm hoa lê-ki-ma trắng ngà `#F6F9CE` nhụy vàng `#E5C138` cài bên tai trái).
  * *Nhân vật phản diện / lính đối phương:* Khối hàm vuông hoặc hình thang nặng, cổ to, lông mày rậm gãy góc, mũi nhọn tam giác, mũ sắt vòm tròn phẳng.
  * *Quần chúng / đám đông phụ:* Vẽ hoàn toàn bằng **mảng bóng đen/xám than nhiều lớp ở tiền cảnh** (`#16171A` lớp gần nhất, `#282B30` lớp thứ hai, hình nón lá/đầu vai tối giản) để khung hình có chiều sâu mà không tốn công vẽ chi tiết mặt người phụ.

### 2.4. Hệ thống Viền Sáng Cắt Cạnh Cứng (Hard Polygonal Rim-Light)
Khi cảnh ở ban đêm, ngược sáng hoặc cao trào hành động, thêm **1 dải màu sáng bệt chạy dọc mép nhân vật phía hứng sáng** (`4 – 10 px`, cạnh sắc như dao cắt, `0%` blur/feather):
* **Ánh trăng / Ngược sáng ban ngày:** Viền trắng tinh `#FFFFFF` dọc bờ vai, vành mũ sắt, nòng súng, sống lưng, vành tai.
* **Ánh lửa nổ:** Viền vàng cam `#F5A623` / `#FFB703`.
* **Cảnh bắt giữ / Đòn đánh bạo lực:** Nhân vật biến thành bóng đen tuyền `#030303` và chỉ giữ lại **viền xanh điện `#1989DB` / `#3A96FF`** bao quanh cơ thể.

---

## 3. Kỹ thuật Vẽ Nền & 6 Bảng Màu Cảm Xúc Đo Từ `video_mau`

**Nguyên tắc đối lập Vàng:** Nhân vật càng phẳng, sạch, sắc cạnh (Flat Vector) thì **hậu cảnh càng phải có chất cọ sơn bột nhám (Dry Gouache / Chalk Brush) và độ mờ xa gần (Atmospheric Depth Blur)**.

### Bảng 6 Kịch bản Màu (Color Scripts A – F)

#### Kịch bản A — Ban ngày Bi tráng / Bình minh (Heroic Daylight)
* **Màu nền đo thực tế:** Trời trắng kem `#F9FBF4` / `#FCFDF7` • Tán cây xa mờ bokeh `#D1DAD2`, `#B7BBA1` • Tán lá gần cọ nhám `#71755C`, `#5F6D4F`.
* **Màu nhân vật:** Da nắng ấm `#E3BA7A` (bóng cằm/mũi `#B88E5A`) • Tóc nâu ấm `#553318` • Áo trắng xám nhẹ `#EFF2F0` • Viền ngược sáng kem ấm nhẹ quanh tóc/vai.
* **Ảnh chuẩn:** [01_hero_daylight_lineless.jpg](file:///D:/video%20_tools/aivideo/style_references/01_hero_daylight_lineless.jpg) • [10_flower_closeup_gouache.jpg](file:///D:/video%20_tools/aivideo/style_references/10_flower_closeup_gouache.jpg) • [11_hero_closeup_face.jpg](file:///D:/video%20_tools/aivideo/style_references/11_hero_closeup_face.jpg)

#### Kịch bản B — Lịch sử / Toàn cảnh Đám đông (Historical Sepia-Olive)
* **Màu nền đo thực tế:** Tông vàng úa tư liệu `#B8A064`, `#979473`, `#77765D`, `#4E4A42`.
* **Bố cục:** Đám đông tiền cảnh là các bóng silhouette phẳng `#16171A` và `#242627`, đẩy nhân vật đang đối thoại ở trung cảnh nổi bật lên nền băng-rôn phẳng.
* **Ảnh chuẩn:** [03_sepia_crowd_silhouette.jpg](file:///D:/video%20_tools/aivideo/style_references/03_sepia_crowd_silhouette.jpg)

#### Kịch bản C — Đêm Rừng / Hành động Bí mật (Night Teal Stealth + White Rim)
* **Màu nền đo thực tế:** Xanh cổ vịt thẫm `#071C1F`, `#0A1F23` • Thân cây cọ sọc khô `#1A3F42`, `#348286` • Mặt trăng & sương `#71B3B2`, `#D6F0EE`.
* **Màu nhân vật:** Da chuyển sang tím xám lạnh `#5B4865` • Quân phục xám lạnh `#8F8D86` • Cắt dải **viền sáng trắng cứng `#FFFFFF`** dọc vành mũ, bờ vai, súng và mũi giày.
* **Ảnh chuẩn:** [04_night_teal_stealth.jpg](file:///D:/video%20_tools/aivideo/style_references/04_night_teal_stealth.jpg) • [05_white_rim_closeup.jpg](file:///D:/video%20_tools/aivideo/style_references/05_white_rim_closeup.jpg)

#### Kịch bản D — Áp bức / Phán quyết / Căng thẳng Tột độ (Crimson Oppression)
* **Màu nền đo thực tế:** Đỏ máu quét cọ gouache nhám xung quanh `#370C0E`, `#901A2B` rực sáng dần vào tâm `#C72D3A`, `#E3262E`.
* **Màu nhân vật:** Nhân vật chính giữ da xám nâu trầm `#7A6A68`, áo trắng sáng `#F5F5F2`. Kẻ thù phía sau biến thành **khối bóng đen đặc `#160708`** (lớp xa mờ dần `#3B0B10`) với **đôi mắt và nét nhăn mặt phát sáng đỏ rực `#F0222C`**.
* **Ảnh chuẩn:** [07_crimson_oppression.jpg](file:///D:/video%20_tools/aivideo/style_references/07_crimson_oppression.jpg)

#### Kịch bản E — Cao trào Bạo lực / Bắt giữ (Blue-Rim Impact Silhouette)
* **Màu nền đo thực tế:** Đen xanh đêm sâu `#030303`, `#05060B`, `#090F24` có vệt cọ khô ngang.
* **Màu nhân vật:** Toàn bộ cơ thể và vũ khí là **mảng đen `#030303`**, định hình hoàn toàn bằng **đường viền xanh dương điện `#1989DB` / `#3A96FF` dày đều `6 – 10 px`**. Vừa cực kỳ điện ảnh, vừa giảm tải việc vẽ chi tiết giải phẫu khi xô xát.
* **Ảnh chuẩn:** [08_blue_rim_silhouette.jpg](file:///D:/video%20_tools/aivideo/style_references/08_blue_rim_silhouette.jpg)

#### Kịch bản F — Hồi tưởng Khung Ảnh Cũ & Bản đồ Phẳng (Archival Montage & Map)
* **Khung ảnh tư liệu:** Trên nền xanh đen nhám `#0F1431`, đặt các khung ảnh viền giấy rách xám `#C8C6BC` nghiêng nhẹ (`3° – 7°`) chiếu cảnh cháy nổ (`#FFB703`, `#FB8500`) hoặc trao mật thư — giúp kể chuỗi hành động nhanh mà không cần diễn hoạt toàn thân phức tạp.
* **Bản đồ địa danh:** Mảng đa giác đỏ phẳng `#C92A2A` không viền trên nền đen nhám `#14171C`, chấm vàng phát sáng `#FFD43B` kèm chữ không chân in hoa đậm (`Montserrat / Be Vietnam Pro ExtraBold`).
* **Ảnh chuẩn:** [06_photo_card_montage.jpg](file:///D:/video%20_tools/aivideo/style_references/06_photo_card_montage.jpg) • [09_flat_map_infographic.jpg](file:///D:/video%20_tools/aivideo/style_references/09_flat_map_infographic.jpg) • [02_action_fire_soldiers.jpg](file:///D:/video%20_tools/aivideo/style_references/02_action_fire_soldiers.jpg) • [12_memorial_light_rays.jpg](file:///D:/video%20_tools/aivideo/style_references/12_memorial_light_rays.jpg)

---

## 4. Ngôn ngữ Diễn hoạt & Dựng phim (Animation & Editing Grammar)

Video mẫu đạt cảm giác phim hoạt hình 2D chuyên nghiệp với chi phí diễn hoạt cực kỳ thông minh nhờ 5 quy tắc sau:

1. **Thông số khung hình:** Xuất file `1920×1080` (16:9) ở **`24 fps`**.
   - Chuyển động máy quay (Pan, Slow Push-in, Pull-back, Parallax giữa các lớp cây/đám đông/nhân vật): chạy mượt ở **`24 fps` (`on 1s`)**.
   - Chuyển động nhân vật (chớp mắt, liếc mắt, quay đầu, nhấc tay, tóc bay): diễn ở **`8 – 12 fps` (`on 2s / 3s`)** đúng chất hoạt hình 2D truyền thống, tránh cảm giác "trôi mượt giả tạo" kiểu 60fps.
2. **Ưu tiên "Tư thế Tĩnh Đắt Giá + Chuyển động Phụ" (Strong Hold + Secondary Motion):**
   - Trong 70% thời lượng, cơ thể nhân vật giữ nguyên tư thế tạo hình mạnh; sự sống đến từ **mảng tóc đung đưa nhẹ theo gió, cánh chim bay xa, khói lửa bập bùng, hạt bụi nắng, chớp mắt và dịch chuyển tròng mắt**.
3. **Kỹ thuật Parallax 3 Lớp Bắt buộc:**
   - `Lớp Tiền cảnh (Foreground)`: Đám đông silhouette tối hoặc cành cây/mảng đá mờ (`xê dịch nhanh nhất`).
   - `Lớp Trung cảnh (Midground)`: Nhân vật chính sắc nét (`tốc độ chuẩn`).
   - `Lớp Hậu cảnh (Background)`: Bầu trời, rừng cây gouache mờ và tia nắng chéo (`xê dịch rất chậm`).
4. **Cắt cảnh Hành động Thông minh (Montage & Cut-to-Black):**
   - Các pha nổ, rượt đuổi, tra tấn dùng **khung ảnh trượt (Photo-card montage)**, **cắt bóng xanh (Blue-rim silhouette)**, hoặc **cắt phụp sang màn đen tuyền (`Cut to Black`) kèm tiếng súng/tiếng động mạnh** (`01:06`, `01:26` trong video mẫu) rồi mở ra cận cảnh biểu tượng (như chùm hoa rơi dưới nắng).
5. **Cấu trúc Layer Chuẩn trong Krita (`.kra` lưu tại `D:\video _tools\aivideo\characters\<TEN>\<TEN>_master.kra`):**
   ```text
   <TEN>_Character_Root
   ├── 07_Rim_Light_Hard        (Mảng viền sáng trắng/xanh/vàng cắt cạnh cứng - bật/tắt theo cảnh)
   ├── 06_Face_Expression_Rig
   │   ├── Brows_Over_Bangs     (Lông mày đè lên tóc mái)
   │   ├── Eyelids_Upper_Taper  (Mi trên 4-6px + trạng thái nhắm mắt)
   │   ├── Iris_Flat_Disc       (Tròng mắt phẳng #9C5B2E - di chuyển được, clip vào Sclera)
   │   ├── Sclera_Mask          (Lòng trắng #FAF6EE)
   │   └── Mouth_Shapes         (3-5 dáng miệng phẳng: ngậm, mỉm cười, hô/hát, nghiến răng)
   ├── 05_Hair_Front_Bangs      (2-3 lọn tóc mái bay rời)
   ├── 04_Signature_Prop        (Đạo cụ gắn liền nhân vật)
   ├── 03_Arm_Near              (Tay gần - có phần đè khớp tròn để xoay không hở)
   ├── 02_Head_And_Neck         (Mảng mặt + cổ không viền)
   ├── 01_Torso_And_Legs        (Thân áo + chân mảng phẳng + nét seam 1px)
   └── 00_Arm_Far_And_Hair_Back (Tay xa + khối tóc lớn phía sau)
   ```

---

## 5. Bộ Master Prompt Chuẩn (Dùng Ngay Cho Mọi AI Tạo Ảnh & Video)

> **Lưu ý:** Khi gọi AI tạo ảnh (Nano Banana / Imagen / Flux / Midjourney), **LUÔN LUÔN** ghép khối `[STYLE LOCK]` bên dưới vào đầu prompt, và đính kèm ảnh tham chiếu từ `D:\video _tools\aivideo\style_references\` (cùng ảnh Character Sheet của nhân vật nếu đã tạo).
> **Quy tắc chuyển thể từ Video Gameplay (Mini World / Minecraft):** Không giữ hình khối vuông/chibi của game; luôn chuyển hóa skin game sang **tỷ lệ thiếu niên/thanh niên 2D Goolee `1:6`** thanh thoát, bảo toàn 100% dấu hiệu nhận diện (vệt sơn đỏ trên trán/má, băng đô, lông vũ, áo gile, vũ khí/cánh nâng cấp). Khi tách nền Character Sheet trên nền kem `#F7F6EE`, dùng thuật toán flood-fill từ 4 cạnh mép ảnh (không xóa theo ngưỡng màu toàn cục để không làm thủng lòng trắng mắt/lông vũ trắng). Khi chèn tiêu đề phẳng tiếng Việt lên video, dùng font `Segoe UI Bold` (`C:\Windows\Fonts\segoeuib.ttf`) để hiển thị đủ 100% dấu tiếng Việt.

### 5.1. Khối Khóa Phong Cách Bắt Buộc (`[STYLE LOCK]`)
```text
2D lineless flat-vector animated short film frame in the exact style of Goolee Animation (inspired by Genndy Tartakovsky's Samurai Jack and Cartoon Saloon's The Breadwinner), 16:9 widescreen 1920x1080. Characters are built from razor-sharp outline-free flat cel color shapes: ZERO black outer outlines around face, jaw, ears, hair, arms, or clothing, and ZERO soft airbrush gradients on characters. Use ultra-clean tapered dark-espresso (#3A1F0D) inner strokes ONLY for upper eyelashes, sharp calligraphic eyebrows drawn visible over front hair bangs, a minimal tiny curved hook at the nose tip, a flat upper-lip wedge, and hairline 1px collar/placket seams where same-color cloth overlaps. Eyes feature flat warm off-white (#FAF6EE) sclera and a single flat solid matte brown (#9C5B2E) iris disc with NO black pupil and NO white anime specular sparkle dots. Hair is rendered as one bold sweeping graphic solid mass.
```

### 5.2. Prompt Tạo Nhân Vật Chuẩn (`Character Sheet`)
```text
[STYLE LOCK]
Character design turnaround sheet on a clean flat warm cream (#F7F6EE) background showing the SAME character in 3 views side-by-side: front view, 3/4 view, and side profile view, plus 3 close-up facial expressions on the right (calm determined gaze, fierce narrowed brow, subtle warm smile).
Character description: [MÔ TẢ NHÂN VẬT CỦA BẠN — ví dụ: tạo hình chuyển thể từ skin Mini World sang thiếu niên/nhân vật 2D, màu áo, kiểu tóc khối mảng lớn, 1 phụ kiện đặc trưng].
Pure flat cel color fills, crisp shape-on-shape silhouettes, no text labels, no watermarks, no comic ink outlines, no 3D shading.
```

### 5.3. Prompt Vẽ Cảnh Keyframe Theo Từng Kịch Bản Màu
* **Cảnh Ban ngày (Kịch bản A):**
  ```text
  [STYLE LOCK]
  Scene: [MÔ TẢ HÀNH ĐỘNG & GÓC MÁY].
  Background & Lighting: High-key warm ivory sky (#F9FBF4) with soft out-of-focus bokeh olive-sage foliage (#71755C, #91A57D, #D1DAD2) painted in broad dry chalky gouache brush strokes with subtle canvas bristle texture, soft warm cream backlight halo separating the crisp flat-vector character from the blurred painterly background. No text, no watermarks.
  ```
* **Cảnh Đêm Rừng Lén Lút (Kịch bản C — Viền Trắng Cứng):**
  ```text
  [STYLE LOCK]
  Scene: [MÔ TẢ HÀNH ĐỘNG & GÓC MÁY].
  Background & Lighting: Deep midnight teal forest (#071C1F, #1A3F42, #348286) painted with streaky dry chalk-gouache tree trunks and pale glowing full moon (#D6F0EE) in mist. Characters are colored in cool desaturated night-shadow flat tones (#5B4865 skin, #8F8D86 clothes) with a razor-sharp hard-edged pure white (#FFFFFF) polygonal rim-light band along moonlit shoulders, headgear, and props (zero blur on the white rim light). No text, no watermarks.
  ```
* **Cảnh Áp Bức / Đối Đầu Kẻ Thù (Kịch bản D — Nền Đỏ & Bóng Đen Mắt Đỏ):**
  ```text
  [STYLE LOCK]
  Scene: Medium shot of [NHÂN VẬT CHÍNH] in the center foreground looking forward defiantly in muted shadow tones (#7A6A68 skin), while menacing antagonists loom behind as solid pitch-black (#160708) flat silhouettes whose glaring eyes and furrowed scowl lines glow in stark crimson red (#F0222C).
  Background: Intense blood-crimson dry gouache vignette (#370C0E dark textured edges glowing toward #C72D3A center) with visible chalky brush grain. No text, no watermarks.
  ```
* **Cảnh Đòn Đánh / Cao Trào Bóng Xanh (Kịch bản E — Blue-Rim Silhouette):**
  ```text
  2D dramatic silhouette impact frame inspired by Samurai Jack and Goolee Animation, 16:9 widescreen. Pitch-dark navy-black (#05060B to #090F24) dry gouache textured background. Characters and props in action are pure solid black (#030303) silhouettes defined exclusively by a bold uniform razor-sharp electric cyan-blue (#1989DB / #3A96FF) inner-edge rim contour highlight, zero gradients, maximum graphic impact. No text, no watermarks.
  ```

### 5.4. Prompt Chuyển Ảnh Thành Chuyển Động (`Image-to-Video` — Kling / Vidu / Seedance / Veo)
```text
2D flat-vector cutout animation at 12fps character motion on a 24fps camera timeline. Strictly preserve the lineless flat color blocks, matte pupil-less eyes, and chalky gouache background with ZERO 3D morphing or realistic shading drift. [HÀNH ĐỘNG ĐƠN GIẢN: e.g., Gentle wind sways the solid dark-brown hair mass and background leaves; character blinks once naturally and narrows eyebrows slightly with quiet resolve; slow 2D multi-plane parallax camera push-in].
```

---

## 6. Checklist Kiểm Duyệt Chất Lượng (8 Điểm Bắt Buộc Trước Khi Xuất)

Mọi AI Agent sau khi sinh ảnh hoặc dựng cảnh **phải tự mở ảnh kiểm tra đủ 8 mục này** (trượt bất kỳ mục nào phải sửa/sinh lại):
- [ ] **1. Không viền đen bao ngoài:** Cằm, má, tai, vai, tóc, quần áo có thật sự `0 px` viền đen không?
- [ ] **2. Mắt đúng chuẩn Goolee:** Tròng mắt có phải 1 đĩa màu phẳng duy nhất, **không chấm sáng trắng anime** và **không đồng tử đen riêng** không?
- [ ] **3. Không đổ bóng 3D/Airbrush trên người:** Da và áo có phẳng bệt 100% (chỉ thêm tối đa 1 mảng viền sáng cắt cạnh cứng nếu ngược sáng) không?
- [ ] **4. Mũi & Miệng tối giản:** Mũi chính diện chỉ là 1 nét móc nhỏ `︶`, không vẽ sống mũi dài hay lỗ mũi tả thực?
- [ ] **5. Tóc nguyên khối:** Tóc gom thành mảng đồ họa lớn sắc cạnh thay vì tỉa sợi rối?
- [ ] **6. Tương phản Nhân vật vs. Nền:** Nhân vật sắc cạnh phẳng đối lập với nền có vệt cọ Gouache nhám / mờ bokeh xa gần?
- [ ] **7. Đúng Kịch bản Màu (A–F):** Màu cảnh có bám sát mã `#HEX` của 1 trong 6 kịch bản cảm xúc không?
- [ ] **8. Đã đồng bộ Bible:** Nếu vừa có tinh chỉnh mới từ người dùng, đã cập nhật file này + ảnh mẫu + Changelog chưa?

---

## 7. Thư viện Ảnh Chuẩn Đã Trích Xuất & Kiểm Chứng (`D:\video _tools\aivideo\style_references\`)

| Mã ảnh | Kỹ thuật đại diện | Đường dẫn file |
|---|---|---|
| `01` | Nhân vật chính ban ngày, lineless 100%, nền cây bokeh sáng | [01_hero_daylight_lineless.jpg](file:///D:/video%20_tools/aivideo/style_references/01_hero_daylight_lineless.jpg) |
| `02` | Cảnh lửa cháy ban đêm, tạo hình lính hình học phẳng | [02_action_fire_soldiers.jpg](file:///D:/video%20_tools/aivideo/style_references/02_action_fire_soldiers.jpg) |
| `03` | Tông vàng úa lịch sử + đám đông tiền cảnh silhouette tối | [03_sepia_crowd_silhouette.jpg](file:///D:/video%20_tools/aivideo/style_references/03_sepia_crowd_silhouette.jpg) |
| `04` | Đêm rừng xanh teal + viền sáng trắng `#FFFFFF` cắt cạnh cứng | [04_night_teal_stealth.jpg](file:///D:/video%20_tools/aivideo/style_references/04_night_teal_stealth.jpg) |
| `05` | Cận cảnh nhân vật phụ góc nghiêng với mảng viền trắng sắc nét | [05_white_rim_closeup.jpg](file:///D:/video%20_tools/aivideo/style_references/05_white_rim_closeup.jpg) |
| `06` | Kỹ thuật kể chuyện bằng khung ảnh tư liệu viền rách trên nền tối | [06_photo_card_montage.jpg](file:///D:/video%20_tools/aivideo/style_references/06_photo_card_montage.jpg) |
| `07` | Nền đỏ gouache áp bức + kẻ thù silhouette đen mắt đỏ `#F0222C` | [07_crimson_oppression.jpg](file:///D:/video%20_tools/aivideo/style_references/07_crimson_oppression.jpg) |
| `08` | Cao trào hành động silhouette đen tuyền viền xanh điện `#1989DB` | [08_blue_rim_silhouette.jpg](file:///D:/video%20_tools/aivideo/style_references/08_blue_rim_silhouette.jpg) |
| `09` | Chuyển cảnh bản đồ đa giác đỏ phẳng + ghim vàng phát sáng | [09_flat_map_infographic.jpg](file:///D:/video%20_tools/aivideo/style_references/09_flat_map_infographic.jpg) |
| `10` | Cận cảnh đạo cụ biểu tượng (hoa) vẽ mảng phẳng + tia nắng xiên | [10_flower_closeup_gouache.jpg](file:///D:/video%20_tools/aivideo/style_references/10_flower_closeup_gouache.jpg) |
| `11` | Đặc tả cận mặt: mi vuốt nhọn, mắt nâu phẳng không pupil, mũi `︶` | [11_hero_closeup_face.jpg](file:///D:/video%20_tools/aivideo/style_references/11_hero_closeup_face.jpg) |
| `12` | Bối cảnh kết phim cọ gouache rừng cây và luồng sáng volumetric | [12_memorial_light_rays.jpg](file:///D:/video%20_tools/aivideo/style_references/12_memorial_light_rays.jpg) |
| `13` | **Ảnh AI sinh thử nghiệm (Verified Benchmark 100% pass 8/8 tiêu chí QA)** từ đúng công thức `[STYLE LOCK]` mục 5.1 | [13_ai_benchmark_verified.jpg](file:///D:/video%20_tools/aivideo/style_references/13_ai_benchmark_verified.jpg) |
| `14` | **Character Sheet chuyển thể từ skin Mini World (`Kirocute`) sang Goolee 2D** (tỷ lệ `1:6`, 0px viền ngoài, nền kem `#F7F6EE` dễ tách nền flood-fill) | [14_kirocute_miniworld_to_goolee_sheet.jpg](file:///D:/video%20_tools/aivideo/style_references/14_kirocute_miniworld_to_goolee_sheet.jpg) |

### Minh họa Trực quan Gốc vs. AI Tái tạo (Nhúng trực tiếp)
* **Ảnh gốc `video_mau` (Cảnh 01 — Ban ngày Lineless + Nền Gouache):**
  ![Original Goolee Frame 01](style_references/01_hero_daylight_lineless.jpg)
* **Ảnh gốc `video_mau` (Cảnh 04 — Đêm Rừng Teal + Viền Trắng Cứng):**
  ![Original Goolee Frame 04](style_references/04_night_teal_stealth.jpg)
* **Ảnh gốc `video_mau` (Cảnh 07 — Nền Đỏ Gouache + Silhouette Mắt Đỏ):**
  ![Original Goolee Frame 07](style_references/07_crimson_oppression.jpg)
* **Ảnh AI Tái tạo Kiểm chứng bằng Master Prompt (`13_ai_benchmark_verified.jpg`):**
  ![Verified AI Benchmark 13](style_references/13_ai_benchmark_verified.jpg)
* **Character Sheet Chuyển thể Gameplay Mini World → Goolee 2D (`14_kirocute_miniworld_to_goolee_sheet.jpg`):**
  ![Kirocute Goolee Character Sheet 14](style_references/14_kirocute_miniworld_to_goolee_sheet.jpg)

---

## 8. Nhật ký Cập nhật Phong cách (Living Changelog)

| Ngày cập nhật | Phiên bản | Nội dung điều chỉnh / Quy tắc mới | Ảnh mẫu cập nhật |
|---|---|---|---|
| `2026-12-27` | `v1.0.0` | Khởi tạo Style Bible từ `video_mau` (*Goolee Animation*): khóa quy tắc Lineless Flat-Vector `0px` viền ngoài, mắt phẳng không đồng tử/không chấm sáng anime, 6 kịch bản màu `#HEX` đo thực tế, cấu trúc 8 lớp Krita `.kra`, bộ Master Prompt A–F và cài đặt plugin toàn cục `goolee-2d-studio`. | `01` → `12` trong `D:\video _tools\aivideo\style_references\` |
| `2026-12-27` | `v1.0.1` | Chạy kiểm chứng thực tế công thức `[STYLE LOCK]` với nhân vật mới (thiếu niên liên lạc): đạt chuẩn 8/8 điểm QA ngay lần đầu (0px viền ngoài, mắt nâu phẳng `#9C5B2E` không pupil/không đốm sáng, mũi `︶`, nền bokeh gouache + halo ngược sáng). Bổ sung ảnh chuẩn `13_ai_benchmark_verified.jpg` vào thư viện. | `13_ai_benchmark_verified.jpg` |
| `2026-12-27` | `v1.0.2` | Đổi thư mục làm việc chuẩn sang `D:\video _tools\aivideo\` (thư mục xuất thành phẩm: `san_pham\`). Bổ sung quy tắc chuyển thể skin vuông Mini World (`Kirocute`) sang tỷ lệ thiếu niên Goolee 2D `1:6`, kỹ thuật tách nền flood-fill từ mép ảnh, quy tắc khớp biên độ âm thanh gốc (`Cut-to-Black` ở nhịp nghỉ) và dùng font `Segoe UI Bold` cho tiêu đề tiếng Việt. | `14_kirocute_miniworld_to_goolee_sheet.jpg` |
