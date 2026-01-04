# 프로젝트 설정 가이드

## 1. Node.js 설치

### Windows에서 Node.js 설치하기

1. **Node.js 공식 웹사이트 방문**
   - https://nodejs.org/ 접속
   - LTS (Long Term Support) 버전 다운로드 (권장: v18.x 이상)

2. **설치 프로그램 실행**
   - 다운로드한 `.msi` 파일 실행
   - 설치 마법사 따라가기 (기본 설정으로 설치 가능)
   - "Add to PATH" 옵션이 체크되어 있는지 확인

3. **설치 확인**
   - PowerShell 또는 명령 프롬프트를 새로 열기
   - 다음 명령어로 확인:
   ```bash
   node --version
   npm --version
   ```

## 2. 프로젝트 의존성 설치

프로젝트 루트 디렉토리에서 다음 명령어를 실행하세요:

```bash
# 프로젝트 루트로 이동
cd park-main

# 메인 프로젝트 의존성 설치
npm install

# functions 폴더의 의존성 설치
cd functions
npm install
cd ..
```

## 3. 환경 변수 설정

프로젝트 루트에 `.env` 파일을 생성하고 필요한 환경 변수를 설정하세요:

```env
MONGODB_URI=your_mongodb_connection_string
REACT_APP_PUBLIC_VAPID_KEY=your_vapid_public_key
```

## 4. 프로젝트 실행

### 개발 모드로 실행

```bash
# 프로젝트 루트에서
npm start
```

이 명령어는 React 개발 서버를 시작합니다 (기본 포트: http://localhost:3000)

### Netlify Functions와 함께 실행 (권장)

```bash
npm run dev
```

이 명령어는 React 앱과 Netlify Functions를 동시에 실행합니다.

## 5. 빌드

프로덕션 빌드를 생성하려면:

```bash
npm run build
```

빌드된 파일은 `build` 폴더에 생성됩니다.

## 문제 해결

### PowerShell 실행 정책 오류

**오류 메시지:**
```
npm : 이 시스템에서 스크립트를 실행할 수 없으므로...
PSSecurityException
```

**해결 방법 1: 실행 정책 변경 (권장)**

PowerShell을 **관리자 권한**으로 실행한 후:

```powershell
# 현재 사용자에게만 적용 (권장)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# 또는 프로젝트 폴더에서 스크립트 실행
.\fix-powershell.ps1
```

**해결 방법 2: CMD 사용 (가장 간단)**

PowerShell 대신 명령 프롬프트(CMD)를 사용:

```bash
# install-cmd.bat 실행
install-cmd.bat
```

**해결 방법 3: 일시적으로 우회**

현재 세션에서만 실행 정책 우회:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
npm install
```

### Node.js가 인식되지 않는 경우

1. PowerShell 또는 명령 프롬프트를 **관리자 권한**으로 다시 열기
2. 시스템 환경 변수 PATH에 Node.js 경로가 추가되었는지 확인
3. 컴퓨터 재시작

### npm install 오류 발생 시

```bash
# 캐시 정리 후 재시도
npm cache clean --force
npm install
```

### 포트가 이미 사용 중인 경우

다른 포트로 실행하려면:

```bash
# Windows PowerShell
$env:PORT=3001; npm start

# 또는 package.json의 scripts 섹션 수정
```


