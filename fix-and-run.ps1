# PowerShell 실행 정책 수정 및 서버 실행 스크립트

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "PowerShell 실행 정책 수정 및 서버 실행" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# 현재 실행 정책 확인
$currentPolicy = Get-ExecutionPolicy
Write-Host "현재 실행 정책: $currentPolicy" -ForegroundColor Yellow
Write-Host ""

# 실행 정책이 제한적인 경우 변경
if ($currentPolicy -eq "Restricted" -or $currentPolicy -eq "AllSigned") {
    Write-Host "실행 정책을 RemoteSigned로 변경합니다..." -ForegroundColor Green
    try {
        Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
        Write-Host "✓ 실행 정책이 성공적으로 변경되었습니다!" -ForegroundColor Green
        Write-Host ""
    } catch {
        Write-Host "✗ 실행 정책 변경 실패: $_" -ForegroundColor Red
        Write-Host ""
        Write-Host "관리자 권한으로 PowerShell을 실행한 후 다시 시도하세요." -ForegroundColor Yellow
        Write-Host "또는 CMD에서 run-dev.bat를 실행하세요." -ForegroundColor Yellow
        Write-Host ""
        pause
        exit
    }
} else {
    Write-Host "실행 정책이 이미 적절하게 설정되어 있습니다." -ForegroundColor Green
    Write-Host ""
}

# 프로젝트 디렉토리로 이동
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Node.js 확인
try {
    $nodeVersion = node --version
    Write-Host "Node.js 버전: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js가 설치되어 있지 않습니다." -ForegroundColor Red
    Write-Host "Node.js를 먼저 설치해주세요: https://nodejs.org/" -ForegroundColor Yellow
    pause
    exit
}

# node_modules 확인
if (-not (Test-Path "node_modules")) {
    Write-Host "[알림] 의존성이 설치되지 않았습니다. 자동으로 설치합니다..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ 의존성 설치 실패" -ForegroundColor Red
        pause
        exit
    }
}

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "서버를 시작합니다..." -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "브라우저에서 http://localhost:8888 을 열어주세요." -ForegroundColor Green
Write-Host "종료하려면 Ctrl+C를 누르세요." -ForegroundColor Yellow
Write-Host ""

# 서버 실행
npm run dev

