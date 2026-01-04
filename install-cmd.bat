@echo off
echo ====================================
echo 프로젝트 의존성 설치 (CMD 버전)
echo ====================================
echo.
echo PowerShell 실행 정책 문제가 있는 경우
echo 이 배치 파일을 사용하세요.
echo.

REM Node.js 설치 확인
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다.
    echo.
    echo Node.js를 설치하려면:
    echo 1. https://nodejs.org/ 접속
    echo 2. LTS 버전 다운로드 및 설치
    echo 3. 설치 후 이 스크립트를 다시 실행하세요.
    echo.
    pause
    exit /b 1
)

echo [확인] Node.js 버전:
node --version
echo [확인] npm 버전:
npm --version
echo.

REM 프로젝트 루트로 이동
cd /d "%~dp0"

echo [1/2] 메인 프로젝트 의존성 설치 중...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [오류] 메인 프로젝트 의존성 설치 실패
    pause
    exit /b 1
)
echo [완료] 메인 프로젝트 의존성 설치 완료
echo.

echo [2/2] Functions 폴더 의존성 설치 중...
cd functions
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [오류] Functions 의존성 설치 실패
    cd ..
    pause
    exit /b 1
)
cd ..
echo [완료] Functions 의존성 설치 완료
echo.

echo ====================================
echo 모든 의존성 설치가 완료되었습니다!
echo ====================================
echo.
echo 프로젝트를 실행하려면:
echo   npm start
echo.
echo 또는 Netlify Functions와 함께 실행:
echo   npm run dev
echo.
pause

