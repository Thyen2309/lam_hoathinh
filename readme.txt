======================================================================
HƯỚNG DẪN SETUP NGUYÊN TRẠNG VIDEO_TOOLS (CHO CẢ NGƯỜI & AI AGENT)
======================================================================

Repo này chứa:
- aivideo/  : Dự án video 2D (GOOLEE_2D_STYLE_BIBLE.md, characters, scenes,
              prompts, style_references, san_pham, animatic_20s.html)
- tools/    : Bộ cài tự động + config khóa phiên bản + plugin + skill + MCP
  - setup.ps1                  : Script cài tự động (chạy lại nhiều lần vẫn an toàn)
  - README.md                  : Chi tiết kỹ thuật bổ sung
  - config/requirements.txt    : Danh sách thư viện Python 3.12 (khóa version)
  - config/skill-sources.txt   : Nguồn các skill cài từ GitHub
  - config/skill-lock.json     : Khóa commit các skill GitHub
  - plugins/goolee-2d-studio/  : Plugin + quy tắc Goolee (AGENTS.md)
  - skills-custom/             : 21 skill tự có (generate2d*, godot-*, video2dsprite,
                                 codeart2d, create-game-assets, notebooklm-browser, ...)
  - mcp/krita-mcp/             : MCP điều khiển Krita (1.8.1)

LƯU Ý TÊN THƯ MỤC:
- Trên máy gốc là `D:\video _tools` (có dấu cách). Khi clone ở máy mới có thể đặt
  ở `D:\video_tools` hoặc `D:\video _tools` đều được (không ảnh hưởng script).
- Quy tắc Goolee trỏ cứng tới `D:\aivideo\...` -> script sẽ tự tạo Junction
  `D:\aivideo` trỏ vào `<repo>\aivideo` nên đường dẫn luôn đồng nhất.

----------------------------------------------------------------------
1. PHIÊN BẢN MÔI TRƯỜNG Ở MÁY GỐC (CẦN CÀI ĐÚNG NHƯ VẬY)
----------------------------------------------------------------------
- HĐH            : Windows 10/11 (PowerShell 5.1)
- Python         : 3.12.8 (venv riêng tại D:\tools\py312, cài từ tools\config\requirements.txt)
- Node.js        : 26.x (hoặc Node LTS mới nhất có npm/npx)
- uv             : 0.13.x trở lên
- Krita          : 5.3.5
- OpenCode CLI   : @opencode/cli@2.6.7
- graphify       : 0.9.128 (PyPI package: graphifyy==0.9.128)
- Krita MCP      : 1.8.1 (đã chép sẵn trong tools\mcp\krita-mcp)
- Plugins Antigravity (Marketplace):
  * Đang BẬT     : firebase, github, graphify, ponytail, swarm, goolee-2d-studio (local)
  * Đang TẮT     : n8n-skills, superpowers

----------------------------------------------------------------------
2. CÁCH DÙNG NHANH (CÀI TỰ ĐỘNG)
----------------------------------------------------------------------
Bước 1: Cài Antigravity trên máy mới và đăng nhập tài khoản Google.
Bước 2: Clone repo về máy:
        git clone <URL-repo> D:\video_tools
        (Nếu repo có dùng Git LFS thì chạy `git lfs install` trước.)
Bước 3: Mở PowerShell tại thư mục `tools` và chạy script cài:
        cd D:\video_tools\tools
        powershell -ExecutionPolicy Bypass -File .\setup.ps1

        Tùy chọn khi chạy setup.ps1:
        -ToolsRoot E:\tools   : đổi nơi cài Python venv & Krita MCP (mặc định D:\tools)
        -AivideoLink E:\aivideo : đổi nơi tạo junction aivideo (mặc định D:\aivideo)
        -SkipWinget           : bỏ qua bước cài Git/Node/uv/Krita qua winget
        -SkipSkills           : bỏ qua bước tải skill từ GitHub

Bước 4: Khởi động lại Antigravity, làm các việc thủ công ở Mục 4 bên dưới.

----------------------------------------------------------------------
3. HƯỚNG DẪN DÀNH CHO AI AGENT (ĐỌC & TỰ LÀM TOÀN BỘ SETUP)
----------------------------------------------------------------------
Nếu người dùng yêu cầu: "setup máy này giống máy gốc theo readme.txt", hãy thực hiện
lần lượt đúng các bước sau:

1) Xác định đường dẫn gốc của repo (thư mục chứa file readme.txt này).
   Kiểm tra có tồn tại: `tools\setup.ps1`, `tools\config\requirements.txt`,
   `tools\plugins\goolee-2d-studio`, `tools\skills-custom`, `tools\mcp\krita-mcp`,
   và `aivideo\GOOLEE_2D_STYLE_BIBLE.md`.
2) Đóng Krita (nếu đang chạy) trước khi cài Krita MCP plugin.
3) Chạy lệnh cài tự động:
   powershell -ExecutionPolicy Bypass -File "<REPO>\tools\setup.ps1"
   Script sẽ tự thực hiện 9 bước:
   [1] Cài Git, Node.js LTS, uv, Krita qua winget (nếu chưa có).
   [2] Tạo venv Python 3.12 tại `<ToolsRoot>\py312` + cài `config\requirements.txt`
       + cài `graphifyy==0.9.128`.
   [3] Cài global `@opencode/cli@2.6.7`.
   [4] Copy `tools\plugins\goolee-2d-studio` -> `%USERPROFILE%\.gemini\config\plugins\goolee-2d-studio`.
   [5] Copy 21 skill trong `tools\skills-custom\` -> `%USERPROFILE%\.agents\skills\`.
   [6] Cài các skill GitHub theo `tools\config\skill-sources.txt` bằng `npx -y skills add ... -g -y`
       và copy `tools\config\skill-lock.json` -> `%USERPROFILE%\.agents\.skill-lock.json`.
   [7] Copy `tools\mcp\krita-mcp` -> `<ToolsRoot>\krita-mcp` và chạy `mcp_server.py install`.
   [8] Ghi/cập nhật mục `mcpServers.krita` trong `%USERPROFILE%\.gemini\antigravity\mcp_config.json`
       (giữ nguyên các MCP server khác nếu đã có).
   [9] Tạo Junction `D:\aivideo` -> `<REPO>\aivideo` (nếu máy không có ổ D thì trỏ `%USERPROFILE%\aivideo`).
4) Nếu bước [6] (tải skill GitHub) lỗi mạng hoặc thiếu npx:
   - Chạy lại từng repo từ `tools\config\skill-sources.txt`:
     npx -y skills add <repo> --skill <ten-skill> -g -y
   - Báo lại cho người dùng những skill nào không tải được.
5) Chạy lệnh kiểm tra ở Mục 5 và báo cáo kết quả từng dòng (PASS/FAIL).
6) Đọc `D:\aivideo\GOOLEE_2D_STYLE_BIBLE.md` và
   `%USERPROFILE%\.gemini\config\plugins\goolee-2d-studio\rules\AGENTS.md`
   để nắm nguyên trạng phong cách và quy tắc dự án trước khi làm tiếp.
7) Nhắc người dùng hoàn tất các việc thủ công bắt buộc ở Mục 4.

----------------------------------------------------------------------
4. VIỆC PHẢI LÀM THỦ CÔNG (SCRIPT / AI KHÔNG TỰ LÀM ĐƯỢC)
----------------------------------------------------------------------
1) Plugins từ Antigravity Marketplace:
   Mở Antigravity -> Plugins -> cài và bật:
   - firebase
   - github
   - graphify
   - ponytail
   - swarm (bật nếu dùng)
   (Trên máy gốc: `n8n-skills` và `superpowers` đang TẮT.)
2) Krita MCP Bridge:
   Mở Krita -> Settings -> Configure Krita -> Python Plugin Manager ->
   tick bật "MCP Bridge" -> khởi động lại Krita.
   Kiểm tra: menu Tools -> Scripts có mục "Start/Stop MCP Bridge".
   * Lưu ý: trên Windows, Krita MCP dùng tốt phần tài liệu/layer/xuất file;
     một số tool vẽ pixel nâng cao cần Linux + Krita 6.
3) Đăng nhập tài khoản cá nhân:
   - GitHub  : `gh auth login`
   - Firebase: `firebase login` (nếu dùng)
4) API Key (KHÔNG BAO GIỜ commit lên Git):
   Tự cấu hình biến môi trường hoặc file config riêng nếu dùng `generate2dmedia`
   (OpenAI, Google Gemini, xAI, BytePlus, fal.ai...).

----------------------------------------------------------------------
5. LỆNH KIỂM TRA SAU KHI SETUP (VERIFY)
----------------------------------------------------------------------
Chạy trong PowerShell:

& D:\tools\py312\Scripts\python.exe --version     # Mong đợi: Python 3.12.x
node --version                                    # Mong đợi: v26.x (hoặc LTS)
uv --version                                      # Mong đợi: uv 0.13+
opencode --version                                # Mong đợi: opencode v2.6.7
& D:\tools\py312\Scripts\graphify.exe --version   # Mong đợi: graphify 0.9.128
(Get-ChildItem "$env:USERPROFILE\.agents\skills" -Directory).Count   # ~66 skill
Test-Path "$env:USERPROFILE\.gemini\config\plugins\goolee-2d-studio\rules\AGENTS.md" # True
Get-Content "$env:USERPROFILE\.gemini\antigravity\mcp_config.json"   # Có mục "krita"
Test-Path "D:\aivideo\GOOLEE_2D_STYLE_BIBLE.md"   # True

----------------------------------------------------------------------
6. FILE NẶNG, GIT & QUY TẮC LÀM VIỆC TIẾP TRÊN DỰ ÁN
----------------------------------------------------------------------
- File nặng đang bị chặn trong `.gitignore`:
  * `aivideo/videochange/` (~595 MB)
  * `aivideo/exports/`, `*.mp4`, `*.mov`, `*.webm`, `*.zip`, `*.kra~`, `*.kra.autosave*`
  * Bản cài/cache: `py312/`, `Python312/`, `*-cache/`, `node_modules/`, `__pycache__/`, `tmp/`, `downloads/`, `.env`, `*.key`
- Nếu muốn đồng bộ video nặng / file `.kra`:
  * Dùng Git LFS (`git lfs track "*.mp4" "*.kra"`) hoặc
  * Upload lên Google Drive và dán link tải tại đây: <chưa điền link>
- Thư mục `D:\tools` cũ trên máy gốc là bản cài/cache local (không cần đẩy lên Git).
- Quy tắc Living Style Bible (Goolee):
  Mọi chỉnh sửa về phong cách vẽ, màu sắc, nét, tỉ lệ nhân vật, bố cục layer Krita
  hoặc prompt phải cập nhật đồng bộ vào `D:\aivideo\GOOLEE_2D_STYLE_BIBLE.md`
  (kèm Changelog) rồi commit lên Git để máy kia kéo về là khớp 100%.
