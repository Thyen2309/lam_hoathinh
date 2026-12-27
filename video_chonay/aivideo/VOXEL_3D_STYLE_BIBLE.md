# VOXEL 3D CINEMATIC ACTION — TÀI LIỆU CHUẨN HÓA (`video_mau` MỚI)

> **DÀNH CHO MỌI AI AGENT / NGƯỜI DÙNG ĐỌC FILE NÀY:**
> 1. Nguồn tham chiếu hiện tại: `D:\video _tools\video_chonay\aivideo\video_mau\YTSave.to_YouTube_Media_vj3T_72o6bI_NETHER-VS-OVERWORLD-Alex-Steve-Legends_001_1080p.mp4` (`1920×1080`, `30 fps`, `12:34`).
> 2. Thư mục làm việc gốc (Single Source of Truth): **`D:\video _tools\video_chonay\aivideo\`**
> 3. Thư mục xuất video thành phẩm: **`D:\video _tools\video_chonay\aivideo\san_pham\`**
> 4. **Quy tắc tự động cập nhật (Living Bible):** Mỗi lần đổi phong cách, chỉnh prompt nhân vật, thay đổi quy trình tạo video hay duyệt clip mới → cập nhật trực tiếp vào thân file này + lưu ảnh chuẩn vào `style_references\` + ghi thêm 1 dòng vào `Changelog` trong cùng lượt trả lời.

---

## 1. Đặc trưng Hình ảnh & Chuyển động (`Alex & Steve Legends`)
Khác với tranh 2D kể chuyện tĩnh, phong cách mặc định mới là **3D Blocky / Voxel Cinematic Action** (giống *Black Plasma Studios / Squared Media / Alex & Steve Legends*):
1. **Nhân vật khối hộp có khớp mượt:** Pixel texture sắc nét trên da/tóc/áo, nhưng **đầu–thân–tay–chân cử động linh hoạt**, mắt–mày–miệng biểu cảm theo lời thoại. Hợp nhất với skin **Mini World** (`Kirocute`).
2. **Ánh sáng & Chiều sâu điện ảnh:** Ánh nắng volumetric xiên qua tán cây voxel, phản sáng khối băng/đèn lồng/mắt phát sáng, **độ sâu trường ảnh (bokeh mờ hậu cảnh)** rõ rệt.
3. **Chuyển động thật (`30 fps`, không dùng ảnh tĩnh kéo zoom):**
   - Nhân vật **chạy thật, nhảy qua block, vung rìu/kiếm, bay bằng cánh/phản lực**.
   - **Motion blur** ở các cú vung vũ khí hoặc lao nhanh.
   - Camera 3D tracking bám sát nhân vật, lá cây/bụi/tàn lửa bay trong không gian 3D.

---

## 2. Quy trình Tự động Hoàn Toàn: Gemini Web Pro → Antigravity
1. **Antigravity (Local FFmpeg trên ổ `D:`):** Đọc video gốc (`videochange\`), tách âm thanh chuẩn (`master_audio.m4a`), chia kịch bản thành các shot **6–9 giây** khớp đúng điểm ngắt câu.
2. **Gemini Web Pro (qua Browser Subagent trên trình duyệt tích hợp):**
   - Chế độ: **`Tạo video • Ngang (16:9)`** (tài khoản Google AI Pro đã đăng nhập sẵn).
   - **Lưu ý bảo mật trình duyệt:** Sandbox chặn agent tự upload ảnh từ ổ đĩa lên `gemini.google.com`.
     - *Tự động 100%:* Dùng **text-to-video** với khối `[CHARACTER LOCK]` chi tiết bên dưới (đã kiểm chứng ra đúng `Kirocute` 100% ở Cảnh 1 — `gemini_verified_shot01_kirocute.png`).
     - *Muốn giữ ảnh gốc:* Người dùng kéo thả ảnh `ref_skin_18s.jpg` + `f01_00m10s.jpg` vào ô prompt rồi agent gửi prompt & tải clip về.
   - Thời gian render: **1–3 phút / clip ~8–9 giây** (`~8 MB`, `.mp4`, 16:9).
   - Tải về lưu vào: `D:\video _tools\video_chonay\aivideo\scenes\voxel_30s\shot_XX.mp4`.
3. **Antigravity (Lắp ráp hậu kỳ bằng Python + FFmpeg):** Cắt/nối các clip `shot_01.mp4`, `shot_02.mp4`, ... khớp đúng nhịp âm thanh gốc `master_audio.m4a` → xuất thẳng ra **`D:\video _tools\video_chonay\aivideo\san_pham\`**.

---

## 3. Bộ Master Prompt Đã Kiểm Chứng (Copy-Paste Cho Mọi Cảnh)

### `[STYLE LOCK]` (Luôn đặt ở đầu prompt Gemini Video)
```text
16:9 widescreen cinematic 3D blocky voxel animated action film (Minecraft / Black Plasma Studios / Alex & Steve Legends animation style, crisp 30fps expressive human-like character animation, glossy voxel block textures, deep 3D parallax with distinct foreground/midground/background planes, rich depth of field bokeh, volumetric sunlight, punchy motion blur on fast action).
```

### `[ANIMATION & DEPTH LOCK]` (Bắt buộc để không bị máy móc / phẳng không gian)
```text
Fast, snappy, human-like acting with anticipation, follow-through, natural weight shift, asymmetric poses, breathing shoulders, and lively momentum (NEVER stiff or robotic loops). Detailed expressive eye-line direction: eyes actively track the target object/horizon with sharp brow reactions, quick purposeful glances, and natural blinks (never blank staring straight at the camera). Strict spatial depth & physical contact grounding: keep foreground props, character, and distant landmarks clearly separated in scale and parallax; hands/tools make direct physical contact ONLY with nearby grounded objects with matching cast shadows and impact particles (never interact with distant background objects as if right beside them).
```

### `[CHARACTER LOCK — KIROCUTE]` (Giữ đồng nhất 100% không cần upload ảnh)
```text
Main character "Kirocute": a cute agile blocky voxel tribal adventurer with dark brown pixel-textured hair, a tan leather headband around his forehead, a single upright white feather with a red band and black tip tucked on the side of his head, three tiny vertical red dots painted on his forehead, two short red stripes on each cheek, expressive animated blocky eyes and eyebrows, an open brown buckskin vest over bare blocky torso, a cream waist cloth, dark brown boots, holding a voxel stone survival axe.
```

### Prompt Cảnh 1 (ĐÃ KIỂM CHỨNG THÀNH CÔNG — `Kirocute's Forest Sprint`)
```text
[STYLE LOCK] [CHARACTER LOCK — KIROCUTE] Action: Dynamic low-angle front-3/4 3D tracking camera following Kirocute as he sprints energetically forward down a sunlit grassy blocky forest path, pumping his arms and legs smoothly, leaping agilely over a mossy stone block, his feather bobbing, eyes bright with an excited confident smile. Tall voxel oak trees, swaying grass blades, warm golden morning sunbeams filtering through leaves, drifting particles, subtle cinematic motion blur. No UI, no HUD, no text, no watermarks.
```

---

## 4. Ảnh Mẫu Tham Chiếu (`D:\video _tools\video_chonay\aivideo\style_references\new_mau_nether\`)
| File | Đặc trưng |
|---|---|
| `f01_00m10s.jpg` | Ban ngày tươi sáng, nhân vật khối hộp cầm khối băng, bokeh mờ hậu cảnh |
| `f02_00m30s.jpg` | Cảnh làng đêm sương mù, đèn lồng vàng ấm, tập hợp nhiều nhân vật |
| `f03_01m00s.jpg` | Cảnh hành động vung kiếm với **motion blur** mạnh |
| `f05_02m30s.jpg` | Phản diện Piglin cận cảnh, mắt trắng phát sáng, nắng vàng ấm |
| `f07_05m00s.jpg` | Cận cảnh biểu cảm gương mặt khối hộp (mày, mắt, miệng), ánh sáng ngược ấm |
| `f08_07m00s.jpg` | Toàn cảnh trận chiến trên không, nhân vật bay với cánh + lửa phản lực + hạt khói |
| `gemini_verified_shot01_kirocute.png` | **Ảnh chụp kiểm chứng Cảnh 1** sinh tự động từ Gemini Web Pro (`Kirocute's Forest Sprint`, ~9s, 16:9) |
| `gemini_verified_shot02_map.png` | **Ảnh chụp kiểm chứng Cảnh 2** (`Kirocute's Map Discovery`, cánh đồng hoa loa kèn, bản đồ & đà điểu) |
| `gemini_verified_shot03_desert.png` | **Ảnh chụp kiểm chứng Cảnh 3** (`Voxel Desert Stealth`, đêm sa mạc & đền cổ phát sáng cyan) |
| `gemini_verified_shot04_island.png` | **Ảnh chụp kiểm chứng Cảnh 4** (`Kirocute's Voxel Adventure`, đảo bay, nhà gỗ đèn lồng xanh & chặt gỗ) |

---

## 5. Changelog
| Ngày | Phiên bản | Thay đổi |
|---|---|---|
| `2026-12-28` | `v1.0.0` | Chuyển workspace sang `D:\video _tools\video_chonay\aivideo\`, trích xuất mẫu `NETHER VS OVERWORLD - Alex & Steve Legends` (`30fps` 3D Voxel Cinematic Action) và thiết lập pipeline tạo video chuyển động thật qua Gemini Web Pro. |
| `2026-12-28` | `v1.1.0` | Kiểm chứng thành công Cảnh 1 text-to-video tự động trên Gemini Web Pro (`Kirocute's Forest Sprint`, ~9s, 16:9, 8.1 MB); lưu ảnh kiểm chứng `gemini_verified_shot01_kirocute.png`, khóa khối `[STYLE LOCK]` + `[CHARACTER LOCK — KIROCUTE]` và cập nhật file `SETUP_PIPELINE.md` cùng rule plugin toàn cục. |
| `2026-12-28` | `v1.2.0` | Hoàn thành tự động trọn bộ Cảnh 2–4 trên Gemini Web Pro (`Kirocute's Map Discovery`, `Voxel Desert Stealth`, `Kirocute's Voxel Adventure`) đồng nhất 100% nhân vật Kirocute; lưu đủ 4 ảnh kiểm chứng vào `style_references\new_mau_nether\`. |
| `2026-12-28` | `v1.3.0` | Tiếp nhận phản hồi chất lượng từ người dùng: hình ảnh đã đạt, cần cải thiện animation bớt máy móc (thêm anticipation, follow-through, weight shift kiểu con người), ánh mắt có điểm nhìn cụ thể (eye-line match), tách bạch rõ chiều sâu tiền cảnh/trung cảnh/hậu cảnh để không bị tương tác lệch với vật ở xa, và đẩy nhanh nhịp độ hành động. Đã khóa thêm khối `[ANIMATION & DEPTH LOCK]` bắt buộc cho mọi prompt mới. |
