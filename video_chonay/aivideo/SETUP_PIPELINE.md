# SETUP & PIPELINE — HỆ THỐNG LÀM PHIM HOẠT HÌNH AI (`D:\video _tools\video_chonay\aivideo`)

Tài liệu tổng hợp toàn bộ đường dẫn, công cụ đã cài và quy trình vận hành để **bất kỳ AI Agent hoặc máy làm việc nào** mở lên cũng chạy tiếp được ngay mà không phải hỏi lại.

---

## 1. Cấu trúc Thư mục Chuẩn (Ổ `D:` — Không tốn ổ `C:`)
```text
D:\video _tools\video_chonay\aivideo\
├── video_mau\                  ← Video khuôn mẫu nhịp chuyển động, góc máy & ánh sáng 30fps (KHÔNG lấy cây/texture Minecraft)
├── videochange\                ← Video gameplay gốc cần chuyển thể (Mini World 2025 — chuẩn đồ họa cây cối, địa hình, nhân vật)
├── san_pham\                   ← Nơi xuất mọi video thành phẩm cuối cùng (.mp4)
├── characters\
│   └── Kirocute\               ← Character Sheet + tài nguyên nhân vật tái sử dụng
├── scenes\
│   ├── miniworld_ep01_30s\     ← Dữ liệu tập 1 (source_36s.mp4, master_audio.m4a, ref_skin_18s.jpg)
│   └── voxel_30s\              ← Nơi lưu các clip chuyển động thật từ Gemini (shot_01.mp4...)
├── style_references\
│   ├── miniworld_world_refs\   ← Ảnh chuẩn CÂY CỐI, ĐỊA HÌNH, KIẾN TRÚC & SKIN MINI WORLD (bắt buộc bám theo)
│   ├── new_mau_nether\         ← Ảnh khuôn mẫu ánh sáng, bokeh & motion blur
│   └── *.jpg                   ← Ảnh chuẩn phong cách 2D Goolee (tùy chọn khi cần)
├── VOXEL_3D_STYLE_BIBLE.md     ← Style Bible MẶC ĐỊNH hiện tại (Đồ họa Mini World 3D + Khuôn mẫu diễn hoạt điện ảnh 30fps)
├── GOOLEE_2D_STYLE_BIBLE.md    ← Style Bible phụ (2D Lineless Flat-Vector Goolee)
└── SETUP_PIPELINE.md           ← File tổng hợp cấu hình & quy trình này
    HUONG_DAN_AI_LAM_TIEP.txt   ← Bản bàn giao đầy đủ dạng .TXT để ném cho bất kỳ AI nào ở máy nhà làm tiếp ngay
    PROMPTS_V3_MINIWORLD.txt    ← Trọn bộ Khối Khóa + 4 Prompt v3 chuẩn Mini World dạng .TXT thuần
    _portable_plugins_backup\   ← Bản sao lưu các plugin toàn cục (goolee-2d-studio, ponytail, graphify) để chép sang máy nhà
```

---

## 1B. Cách Chạy Tiếp Khi Mang Thư Mục Này Về Máy Ở Nhà (Cho AI Mới)
1. **Cài nhanh thư viện Python (nếu máy nhà chưa có):**
   ```powershell
   pip install pillow imageio-ffmpeg numpy pyyaml
   ```
2. **Khôi phục Plugin & Rule toàn cục cho Antigravity trên máy nhà (tùy chọn, 1 lệnh):**
   ```powershell
   Copy-Item ".\_portable_plugins_backup\*" "$env:USERPROFILE\.gemini\config\plugins\" -Recurse -Force
   ```
3. **Ghép hoàn chỉnh Đoạn 1 (`00:00 → 00:32.52`, bản `v3` chuẩn Mini World):**
   - Tải 4 clip `v3` từ 4 link Gemini lưu trong `PROMPTS_V3_MINIWORLD.txt` bỏ vào `scenes\miniworld_30s_v3\`.
   - Chạy `python stitch_miniworld_30s_v3.py` *(script tự nhận diện thư mục hiện tại, không phụ thuộc ổ `D:` hay tên thư mục cha)* → xuất ra `san_pham\miniworld_3d_30s_v3.mp4`.
4. **Làm tiếp Đoạn 2 (`00:32.52 → 01:05+`):**
   - File gameplay gốc nằm tại `videochange\YTSave.to_YouTube_Media_BWwuQ-m9lXk_Tóm-tắt-100-ngày-sinh-tồn-phiên-bản-mới-nhất-Mini-World-2025_001_1080p.mp4` (`26:01`).
   - Điểm dừng hiện tại của Đoạn 1 là **`00:00:32.52`** (ngay sau câu *"…có vùng đất tuyết luôn."*). Đoạn 2 cắt tiếp từ `-ss 32.52 -t 33` để nghe lời thoại, chia 4 cảnh × 8–9s, tạo clip trên Gemini Web bằng đúng 3 khối khóa trong `VOXEL_3D_STYLE_BIBLE.md` / `PROMPTS_V3_MINIWORLD.txt` (nhớ **CẤM dùng chữ `"Minecraft"` / `"pixel-textured"`**!).

---

## 2. Công cụ & Plugin Đã Cài Trên Máy
| Thành phần | Đường dẫn | Ghi chú |
|---|---|---|
| **Python 3.12 + `uv`** | `D:\tools\Python312\` | Đã thêm vào User `PATH`, cài sẵn `pillow`, `imageio-ffmpeg`, `numpy`, `graphifyy` |
| **Krita 5.3.5** | `D:\krita\krita-x64-5.3.5\bin\krita.exe` | Dùng để lưu/sửa nhân vật nhiều lớp `.kra` |
| **Krita MCP Server** | `D:\tools\krita-mcp-main\mcp_server.py` | Cấu hình tại `C:\Users\Admin\.gemini\config\mcp_config.json` (chạy khi Krita đang mở) |
| **Plugin `goolee-2d-studio`** | `C:\Users\Admin\.gemini\config\plugins\goolee-2d-studio\` | Toàn cục (`isGlobal: true`), trỏ về `D:\video _tools\video_chonay\aivideo\` |
| **Plugin `graphify`** | `C:\Users\Admin\.gemini\config\plugins\graphify\` | Toàn cục (`isGlobal: true`), `graphify 0.9.134` |
| **Plugin `ponytail`** | `C:\Users\Admin\.gemini\config\plugins\ponytail\` | Toàn cục (`isGlobal: true`), 7 skill + rule gọn code |
| **Gemini Web Pro** | Trình duyệt tích hợp Antigravity (`https://gemini.google.com/app`) | Tài khoản Pro đã đăng nhập sẵn, có **Tạo hình ảnh** & **Tạo video (`Ngang 16:9`)** |

---

## 3. Quy trình Chuyển Thể Gameplay → Video Chuyển Động Thật (`30 fps`)
1. **Phân tích video gốc & tách âm thanh chuẩn (Local Python/FFmpeg — 0 quota):**
   - Cắt đoạn mục tiêu (vd `32.5s`) từ `videochange\` → xuất `master_audio.m4a` (`192kbps`).
   - Dò điểm nghỉ giọng nói (`RMS`) để chia thành các clip **6–9 giây** khớp từng câu thoại.
2. **Tạo clip chuyển động thật trên Gemini Web Pro (`Browser Subagent`):**
   - Bật **`Tạo video • Ngang (16:9)`** trên tab `https://gemini.google.com/app`.
   - Dùng công thức `[STYLE LOCK]` + `[CHARACTER LOCK — KIROCUTE]` trong [VOXEL_3D_STYLE_BIBLE.md](file:///D:/video%20_tools/video_chonay/aivideo/VOXEL_3D_STYLE_BIBLE.md) để giữ đồng nhất nhân vật bằng text-to-video *(tự động 100%, không cần upload ảnh vì sandbox trình duyệt chặn agent tự tải tệp lên trang xác thực)*.
   - Nếu muốn giữ chính xác pixel ảnh gốc: người dùng kéo thả `ref_skin_18s.jpg` vào ô prompt trước khi agent gửi lệnh.
   - Tải các clip `.mp4` (~8 MB/clip, ~8–9 giây) lưu vào `scenes\voxel_30s\shot_01.mp4`, `shot_02.mp4`, ...
3. **Ghép hậu kỳ & Xuất thành phẩm (Local FFmpeg):**
   - Nối các clip `shot_XX.mp4` đúng thứ tự, scale đồng nhất `1920×1080`, `30 fps`, ghép khớp nguyên luồng âm thanh gốc `master_audio.m4a` → xuất thẳng ra **`D:\video _tools\video_chonay\aivideo\san_pham\`**.

---

## 4. Quy tắc Tự Động Cập Nhật
Mỗi khi thay đổi đường dẫn, cài thêm công cụ/plugin, điều chỉnh phong cách vẽ hoặc duyệt mẫu mới:
- Cập nhật ngay `SETUP_PIPELINE.md` (nếu đổi cấu hình/quy trình/đường dẫn).
- Cập nhật `VOXEL_3D_STYLE_BIBLE.md` (nếu là 3D Voxel mặc định) hoặc `GOOLEE_2D_STYLE_BIBLE.md` (nếu là 2D Goolee).
- Ghi thêm 1 dòng ngày + nội dung vào bảng `Changelog` của file tương ứng.
