# lam_hoathinh (`D:\video _tools`)

Dự án làm phim hoạt hình AI **3D Blocky / Voxel Cinematic Action (`30 fps`)** & **2D Goolee Flat-Vector**, kèm bộ công cụ cài đặt tự động (`tools/`) và biểu đồ tri thức (`graphify-out/`).

## Cấu trúc thư mục

```text
D:\video _tools\
├── video_chonay\
│   └── aivideo\
│       ├── VOXEL_3D_STYLE_BIBLE.md     # Style Bible MẶC ĐỊNH (3D Voxel 30fps)
│       ├── GOOLEE_2D_STYLE_BIBLE.md    # Style Bible phụ (2D Lineless Flat-Vector)
│       ├── SETUP_PIPELINE.md           # Đường dẫn công cụ & pipeline Gemini Web Pro → FFmpeg
│       ├── image_to_video_prompts.md   # Prompt ảnh/video
│       ├── stitch_voxel_30s.py         # Script ghép clip voxel 30s
│       ├── animatic_20s.html           # Animatic xem trước
│       ├── characters\                 # Character sheet (Kirocute)
│       ├── scenes\                     # Cảnh tập 1 & clip Gemini (shot_XX.mp4)
│       ├── style_references\           # Ảnh chuẩn & ảnh kiểm chứng
│       ├── san_pham\                   # Video thành phẩm (.mp4)
│       ├── video_mau\                  # Video mẫu phong cách (303 MB)
│       ├── videochange\                # Video gameplay gốc (595 MB)
│       └── videote\                    # Video tham khảo phụ
├── tools\
│   ├── setup.ps1                       # Script setup tự động 9 bước
│   ├── README.md                       # Hướng dẫn kỹ thuật bộ tool
│   ├── config\                         # requirements.txt, skill-sources.txt, skill-lock.json
│   ├── plugins\goolee-2d-studio\       # Plugin + rule Living Style Bible
│   ├── skills-custom\                  # 21 skill tự có
│   └── mcp\krita-mcp\                  # Krita MCP Server (1.8.1)
├── graphify-out\                       # Biểu đồ tri thức (graph.html, graph.json, GRAPH_REPORT.md)
├── readme.txt                          # Hướng dẫn setup chi tiết cho cả người & AI Agent
└── README.md                           # File này
```

## Setup trên máy mới

```powershell
git clone https://github.com/Thyen2309/lam_hoathinh.git "D:\video _tools"
cd "D:\video _tools\tools"
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

Xem chi tiết phiên bản, việc thủ công (plugins, Krita MCP Bridge, đăng nhập, API key) và lệnh kiểm tra trong [readme.txt](readme.txt) và [tools/README.md](tools/README.md).

## Phiên bản chuẩn

| Thành phần | Phiên bản |
|---|---|
| Python | 3.12.8 (`tools/config/requirements.txt`) |
| graphify | 0.9.134 (`graphifyy==0.9.134`) |
| Krita | 5.3.5 + Krita MCP 1.8.1 |
| OpenCode CLI | `@opencode/cli@2.6.7` |
| uv | 0.13+ |
| Node.js | 26.x / LTS |

## Biểu đồ tri thức (`graphify-out/`)

- [graphify-out/GRAPH_REPORT.md](graphify-out/GRAPH_REPORT.md) — báo cáo tổng quan kiến trúc, cộng đồng & god nodes.
- `graphify-out/graph.html` — bản đồ tương tác mở bằng trình duyệt.
- `graphify-out/graph.json` — dữ liệu đồ thị cho AI Agent truy vấn nhanh.

## Lưu ý về video & Git

- Thư mục có **10 file `.mp4` (~994 MB)**, trong đó 2 file vượt giới hạn **100 MB** của GitHub:
  - `video_chonay/aivideo/videochange/...mp4` (**595.5 MB**)
  - `video_chonay/aivideo/video_mau/...mp4` (**303.2 MB**)
- Để push đầy đủ cả 2 video > 100 MB lên GitHub cần cài **Git LFS** (`git lfs install` và `git lfs track "*.mp4"`). Các video < 100 MB có thể commit trực tiếp (hoặc cùng qua LFS).
