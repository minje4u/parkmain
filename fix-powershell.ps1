# PowerShell 실행 정책 수정 스크립트
# 관리자 권한으로 실행해야 할 수 있습니다.

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "PowerShell 실행 정책 수정" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# 현재 실행 정책 확인
$currentPolicy = Get-ExecutionPolicy
Write-Host "현재 실행 정책: $currentPolicy" -ForegroundColor Yellow
Write-Host ""

# 실행 정책을 RemoteSigned로 변경 (권장)
Write-Host "실행 정책을 RemoteSigned로 변경합니다..." -ForegroundColor Green
try {
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Write-Host "✓ 실행 정책이 성공적으로 변경되었습니다!" -ForegroundColor Green
    Write-Host ""
    Write-Host "새로운 실행 정책: $(Get-ExecutionPolicy)" -ForegroundColor Green
} catch {
    Write-Host "✗ 실행 정책 변경 실패: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "관리자 권한으로 PowerShell을 실행한 후 다시 시도하세요." -ForegroundColor Yellow
    Write-Host "또는 다음 명령어를 수동으로 실행하세요:" -ForegroundColor Yellow
    Write-Host "  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor White
}

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "이제 npm install을 실행할 수 있습니다!" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "다음 명령어를 실행하세요:" -ForegroundColor Yellow
Write-Host "  npm install" -ForegroundColor White
Write-Host ""

