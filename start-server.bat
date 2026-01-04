@echo off
echo ====================================
echo 서버 실행 가이드
echo ====================================
echo.
echo 이 프로젝트는 Netlify Functions를 사용합니다.
echo 개발 환경에서는 Netlify Dev를 실행해야 합니다.
echo.
echo 실행 방법:
echo   1. npm run dev  (권장 - React + Netlify Functions 동시 실행)
echo   2. 또는 별도로:
echo      - 터미널 1: npm start  (React 앱)
echo      - 터미널 2: netlify dev  (Netlify Functions)
echo.
echo ====================================
echo.
echo Netlify Dev를 실행합니다...
echo.

REM Node.js 설치 확인
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다.
    pause
    exit /b 1
)

REM Netlify CLI 설치 확인
where netlify >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [알림] Netlify CLI가 설치되어 있지 않습니다.
    echo 자동으로 설치합니다...
    call npm install -g netlify-cli
    if %ERRORLEVEL% NEQ 0 (
        echo [오류] Netlify CLI 설치 실패
        echo 수동으로 설치하세요: npm install -g netlify-cli
        pause
        exit /b 1
    )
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

REM Netlify Dev 실행
echo React 앱과 Netlify Functions를 시작합니다...
echo 브라우저에서 http://localhost:8888 을 열어주세요.
echo.
echo 종료하려면 Ctrl+C를 누르세요.
echo.
call npm run dev

