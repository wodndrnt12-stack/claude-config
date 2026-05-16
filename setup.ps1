# GreenMushroom Bot - 원클릭 설치 스크립트
# 선행 조건: Node.js + Claude Code 설치 및 로그인 완료
# 실행: PowerShell에서 .\setup.ps1

param(
    [string]$WorkDir = "D:\00. AI automation\0. Telegram"
)

Write-Host "=== GreenMushroom Bot Setup ===" -ForegroundColor Green

# 1. cc-connect 설치
Write-Host "`n[1/6] cc-connect 설치..." -ForegroundColor Cyan
npm install -g cc-connect

# 2. 작업 디렉토리 생성
Write-Host "`n[2/6] 작업 디렉토리 생성..." -ForegroundColor Cyan
if (-not (Test-Path $WorkDir)) {
    New-Item -ItemType Directory -Force $WorkDir | Out-Null
    Write-Host "  Created: $WorkDir"
} else {
    Write-Host "  Exists: $WorkDir"
}

# 3. CLAUDE.md 배치
Write-Host "`n[3/6] CLAUDE.md 배치..." -ForegroundColor Cyan
Copy-Item "$PSScriptRoot\workspace\CLAUDE.md" "$WorkDir\CLAUDE.md" -Force
Write-Host "  Done: $WorkDir\CLAUDE.md"

# 4. cc-connect config
Write-Host "`n[4/6] cc-connect config..." -ForegroundColor Cyan
$ccDir = "$env:USERPROFILE\.cc-connect"
if (-not (Test-Path $ccDir)) { New-Item -ItemType Directory -Force $ccDir | Out-Null }
Copy-Item "$PSScriptRoot\config\config.toml" "$ccDir\config.toml" -Force
Copy-Item "$PSScriptRoot\config\start-cc-connect.ps1" "$ccDir\start-cc-connect.ps1" -Force
Write-Host "  Done: $ccDir\config.toml"

# 5. Claude Code settings
Write-Host "`n[5/6] Claude Code settings..." -ForegroundColor Cyan
$claudeDir = "$env:USERPROFILE\.claude"
if (-not (Test-Path $claudeDir)) { New-Item -ItemType Directory -Force $claudeDir | Out-Null }
Copy-Item "$PSScriptRoot\config\settings.json" "$claudeDir\settings.json" -Force
Copy-Item "$PSScriptRoot\config\context-essentials.md" "$claudeDir\context-essentials.md" -Force
Write-Host "  Done: $claudeDir\settings.json"

# 6. 자동시작 등록
Write-Host "`n[6/6] 자동시작 등록..." -ForegroundColor Cyan
$startupDir = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
Copy-Item "$PSScriptRoot\config\cc-connect.vbs" "$startupDir\cc-connect.vbs" -Force
Write-Host "  Done: Startup 폴더 등록"

Write-Host "`n=== 설치 완료 ===" -ForegroundColor Green
Write-Host ""
Write-Host "실행 방법:" -ForegroundColor Yellow
Write-Host "  cc-connect" -ForegroundColor White
Write-Host ""
Write-Host "텔레그램에서 @GreenMushroom_bot 에 메시지 보내서 테스트하세요." -ForegroundColor Yellow
