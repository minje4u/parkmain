@echo off
echo ====================================
echo React + Netlify Dev 실행 (CMD 버전)
echo ====================================
echo.
echo PowerShell 실행 정책 문제를 피하기 위해
echo CMD에서 실행합니다.
echo.

REM Node.js 설치 확인
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다.
    pause
    exit /b 1
)

REM 프로젝트 루트로 이동
cd /d "%~dp0"

REM node_modules 확인
if not exist "node_modules" (
    echo [알림] 의존성이 설치되지 않았습니다.
    echo install-cmd.bat를 먼저 실행하세요.
    pause
    exit /b 1
)

echo React 앱과 Netlify Functions를 시작합니다...
echo 브라우저에서 http://localhost:8888 을 열어주세요.
echo.
echo 종료하려면 Ctrl+C를 누르세요.
echo.
call npm run dev

