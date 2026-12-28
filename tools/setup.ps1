# Setup may video giong may goc. Chay: powershell -ExecutionPolicy Bypass -File tools\setup.ps1
# Chay lai nhieu lan van an toan (idempotent). Doc README.md truoc.
param(
  [string]$ToolsRoot = $(if (Test-Path 'D:\') { 'D:\tools' } else { "$env:USERPROFILE\tools" }),
  [string]$AivideoLink = $(if (Test-Path 'D:\') { 'D:\aivideo' } else { "$env:USERPROFILE\aivideo" }),
  [switch]$SkipWinget, [switch]$SkipSkills
)
$ErrorActionPreference = 'Continue'
$Here    = Split-Path -Parent $MyInvocation.MyCommand.Path      # ...\video_tools\tools
$Repo    = Split-Path -Parent $Here                              # ...\video_tools
$UserH   = $env:USERPROFILE
$Venv    = Join-Path $ToolsRoot 'py312'
$Py      = Join-Path $Venv 'Scripts\python.exe'
function Step($m){ Write-Host "`n=== $m" -ForegroundColor Cyan }
function Have($c){ [bool](Get-Command $c -ErrorAction SilentlyContinue) }

New-Item -ItemType Directory -Force $ToolsRoot | Out-Null

Step '1. Cai phan mem nen (winget): Git, Node LTS, uv, Krita'
if (-not $SkipWinget) {
  if (-not (Have winget)) { Write-Warning 'Khong co winget. Cai thu cong: Git, Node.js LTS, uv, Krita 5.3.x (xem README).' }
  else {
    $pk = @{ git='Git.Git'; node='OpenJS.NodeJS.LTS'; uv='astral-sh.uv' }
    foreach ($k in $pk.Keys) { if (-not (Have $k)) { winget install -e --id $pk[$k] --accept-package-agreements --accept-source-agreements } }
    if (-not (Get-ChildItem "$env:ProgramFiles\Krita*","D:\krita" -ErrorAction SilentlyContinue)) { winget install -e --id KDE.Krita --accept-package-agreements --accept-source-agreements }
  }
}
# nap lai PATH cho phien hien tai
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')

Step '2. Python 3.12 + thu vien (venv rieng)'
if (-not (Test-Path $Py)) { uv python install 3.12; uv venv --python 3.12 $Venv }
uv pip install --python $Py -r (Join-Path $Here 'config\requirements.txt')
uv pip install --python $Py graphifyy==0.9.134

Step '3. OpenCode CLI'
if (Have npm) { npm install -g '@opencode/cli@2.6.7' } else { Write-Warning 'Chua co npm - mo terminal moi roi chay lai setup.' }

Step '4. Plugin Goolee 2D Studio (skill + quy tac Goolee)'
$plug = Join-Path $UserH '.gemini\config\plugins'
New-Item -ItemType Directory -Force $plug | Out-Null
robocopy (Join-Path $Here 'plugins\goolee-2d-studio') (Join-Path $plug 'goolee-2d-studio') /E /NFL /NDL /NJH /NJS | Out-Null

Step '5. Skill tu viet (21 skill: generate2d*, godot-*, video2dsprite...)'
$sk = Join-Path $UserH '.agents\skills'
New-Item -ItemType Directory -Force $sk | Out-Null
robocopy (Join-Path $Here 'skills-custom') $sk /E /NFL /NDL /NJH /NJS | Out-Null

Step '6. Skill cai tu GitHub (theo config\skill-sources.txt)'
if (-not $SkipSkills -and (Have npx)) {
  foreach ($line in Get-Content (Join-Path $Here 'config\skill-sources.txt')) {
    $src,$names = $line -split "`t"
    if (-not $names) { continue }
    Write-Host "  $src"
    foreach ($n in ($names -split ',')) { npx -y skills add $src --skill $n -g -y 2>&1 | Out-Null }
  }
  Copy-Item (Join-Path $Here 'config\skill-lock.json') (Join-Path $UserH '.agents\.skill-lock.json') -Force -ErrorAction SilentlyContinue
} else { Write-Warning 'Bo qua skill GitHub. Xem README muc "Cai skill thu cong".' }

Step '7. Krita MCP (copy ve ToolsRoot, cai plugin vao Krita)'
$km = Join-Path $ToolsRoot 'krita-mcp'
robocopy (Join-Path $Here 'mcp\krita-mcp') $km /E /NFL /NDL /NJH /NJS | Out-Null
Write-Host '  Dong Krita truoc khi cai plugin bridge.'
& $Py (Join-Path $km 'mcp_server.py') install

Step '8. Ghi MCP vao Antigravity (mcp_config.json)'
$mcpF = Join-Path $UserH '.gemini\antigravity\mcp_config.json'
New-Item -ItemType Directory -Force (Split-Path $mcpF) | Out-Null
$cfg = if (Test-Path $mcpF) { Get-Content $mcpF -Raw | ConvertFrom-Json } else { [pscustomobject]@{ mcpServers = [pscustomobject]@{} } }
if (-not $cfg.mcpServers) { $cfg | Add-Member mcpServers ([pscustomobject]@{}) -Force }
$cfg.mcpServers | Add-Member krita ([pscustomobject]@{ command = $Py; args = @((Join-Path $km 'mcp_server.py')) }) -Force
$cfg | ConvertTo-Json -Depth 10 | Set-Content $mcpF -Encoding UTF8

Step '9. Lien ket thu muc du an aivideo (tuong thich duong dan cu D:\aivideo)'
$target = Join-Path $Repo 'video_chonay\aivideo'
if (-not (Test-Path $target)) { $target = Join-Path $Repo 'aivideo' }
if ((Test-Path $target) -and -not (Test-Path $AivideoLink)) { New-Item -ItemType Junction -Path $AivideoLink -Target $target | Out-Null; Write-Host "  $AivideoLink -> $target" }
else { Write-Host "  Bo qua (da co $AivideoLink hoac khong thay $target)" }

Step 'XONG'
Write-Host @"
Con lai (lam tay, xem README muc 'Viec phai lam tay'):
 - Mo Antigravity > Plugins: cai firebase, github, graphify, ponytail (+ n8n-skills, superpowers dang tat)
 - Dang nhap tai khoan Google/GitHub, mo Krita > Settings > Python Plugin Manager > bat 'MCP Bridge'
 - Tu dat API key (neu co) vao bien moi truong - KHONG commit len git
"@ -ForegroundColor Green
