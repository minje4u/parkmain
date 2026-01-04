@echo off
echo ====================================
echo React 프로젝트 실행
echo ====================================
echo.

REM Node.js 설치 확인
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다.
    echo Node.js를 먼저 설치해주세요.
    pause
    exit /b 1
)

REM 프로젝트 루트로 이동
cd /d "%~dp0"

REM node_modules 확인
if not exist "node_modules" (
    echo [알림] 의존성이 설치되지 않았습니다. 자동으로 설치합니다...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [오류] 의존성 설치 실패
        pause
        exit /b 1
    )
)

REM React 앱 실행
echo React 개발 서버를 시작합니다...
echo 브라우저에서 http://localhost:3000 을 열어주세요.
echo.
echo 종료하려면 Ctrl+C를 누르세요.
echo.
call npm start


