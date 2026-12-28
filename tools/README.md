# Video Tools – Setup máy giống hệt máy gốc

Repo này chứa **dự án video (`aivideo/`)** và **bộ công cụ (`tools/`)** để máy nhà tự cài đúng như máy gốc rồi làm tiếp.

## Cấu trúc

```
video_tools/
├─ video_chonay/aivideo/    Dự án: VOXEL_3D_STYLE_BIBLE.md, GOOLEE_2D_STYLE_BIBLE.md, SETUP_PIPELINE.md, nhân vật, scene, video
├─ tools/
│  ├─ setup.ps1             Script cài tự động (chạy 1 lần)
│  ├─ README.md             (file này)
│  ├─ config/
│  │   ├─ requirements.txt  Thư viện Python (đã khóa phiên bản)
│  │   ├─ skill-sources.txt Skill lấy từ GitHub (repo → danh sách skill)
│  │   └─ skill-lock.json   Khóa commit của các skill GitHub
│  ├─ plugins/goolee-2d-studio/   Plugin + quy tắc phong cách Goolee
│  ├─ skills-custom/        21 skill tự có (generate2d*, godot-*, video2dsprite, ...)
│  └─ mcp/krita-mcp/        MCP điều khiển Krita
└─ .gitignore
```

## Phiên bản ở máy gốc (để cài đúng y hệt)

| Thành phần | Phiên bản |
|---|---|
| Windows | 10/11, PowerShell 5.1 |
| Python | 3.12.8 (venv riêng, thư viện trong `config/requirements.txt`) |
| Node.js | 26.x |
| uv | 0.13+ |
| Krita | 5.3.5 |
| OpenCode CLI | `@opencode/cli` 2.6.7 |
| graphify | 0.9.134 (PyPI `graphifyy`) |
| Krita MCP | 1.8.1 (copy trong `tools/mcp/krita-mcp`) |

## Cài trên máy mới (4 bước)

1. **Cài Antigravity** và đăng nhập tài khoản Google.
2. **Clone repo**, ví dụ:
   ```powershell
   git clone <URL-repo> D:\video_tools
   ```
   (Có Git LFS thì chạy `git lfs install` trước khi clone.)
3. **Chạy setup** (PowerShell, không cần quyền admin, trừ khi winget yêu cầu):
   ```powershell
   cd D:\video_tools\tools
   powershell -ExecutionPolicy Bypass -File .\setup.ps1
   ```
   Tùy chọn: `-ToolsRoot E:\tools` (đổi nơi cài Python/MCP), `-SkipWinget`, `-SkipSkills`.
   Script chạy lại nhiều lần vẫn an toàn.
4. **Mở lại Antigravity**, làm các việc thủ công bên dưới.

### Script tự làm gì

1. Cài Git, Node LTS, uv, Krita bằng `winget` (nếu thiếu)
2. Tạo Python 3.12 venv + cài đúng thư viện (kể cả graphify)
3. Cài OpenCode CLI 2.6.7
4. Chép plugin `goolee-2d-studio` → `~\.gemini\config\plugins\`
5. Chép 21 skill tự viết → `~\.agents\skills\`
6. Cài skill GitHub (mattpocock/skills, hyperframes, ...) theo `skill-sources.txt`
7. Chép Krita MCP về `ToolsRoot\krita-mcp` và cài plugin bridge vào Krita
8. Ghi MCP `krita` vào `~\.gemini\antigravity\mcp_config.json` (giữ nguyên MCP khác)
9. Tạo junction `D:\aivideo` → `<repo>\aivideo` (vì quy tắc Goolee trỏ cứng tới `D:\aivideo\`)

## Việc phải làm tay

- **Plugin từ Marketplace**: Antigravity → Plugins → cài `firebase`, `github`, `graphify`, `ponytail`. Ở máy gốc `n8n-skills` và `superpowers` đang **tắt**; `swarm` đang bật.
- **Krita**: Settings → Configure Krita → Python Plugin Manager → bật **MCP Bridge**, rồi khởi động lại Krita. Kiểm tra: Tools → Scripts có *Start/Stop MCP Bridge*.
  - Lưu ý: các thao tác vẽ pixel nâng cao của Krita MCP cần Linux + Krita 6; trên Windows chỉ dùng được phần tài liệu/layer/xuất file.
- **Đăng nhập** GitHub (`gh auth login`), Firebase (`firebase login`) nếu cần.
- **API key** (OpenAI, Gemini, xAI, fal.ai... cho `generate2dmedia`): tự đặt vào biến môi trường hoặc skill config theo hướng dẫn skill. **Không commit key lên git.**
- **Cài skill GitHub thủ công** nếu bước 6 lỗi: `npx skills add <repo> --skill <tên> -g -y` (xem `config/skill-sources.txt`).

## Kiểm tra sau khi cài

```powershell
& D:\tools\py312\Scripts\python.exe --version   # 3.12.x
node --version; uv --version; opencode --version  # 2.6.7
graphify --version                                # 0.9.134
Get-ChildItem ~\.agents\skills | Measure-Object   # ~66 skill
Get-Content ~\.gemini\antigravity\mcp_config.json # có mục "krita"
Test-Path D:\aivideo\GOOLEE_2D_STYLE_BIBLE.md     # True
```

## Video nặng / Git

- `aivideo/videochange/` (~600 MB) và file `.mp4/.mov` bị `.gitignore` chặn (GitHub giới hạn 100 MB/file). Muốn đồng bộ: dùng **Git LFS** (`git lfs track "*.mp4"` rồi bỏ dòng ignore) hoặc để trên Drive và ghi link ở đây: `<điền link>`.
- File `.kra` (Krita) nên track bằng LFS.

## Quy tắc làm việc chung

- Mọi thay đổi phong cách vẽ phải cập nhật `aivideo/GOOLEE_2D_STYLE_BIBLE.md` (quy tắc Living Bible) rồi commit.
- Đường dẫn dự án luôn là `D:\aivideo\...` (nhờ junction ở bước 9), nên máy nào cũng giống nhau.
- Không đưa lên git: Python/venv, cache, token, `.env`.
