# 서버 실행 가이드

## 문제: 로그인은 되지만 서버에 접속할 수 없는 경우

이 프로젝트는 **Netlify Functions**를 백엔드로 사용합니다. 개발 환경에서 서버를 실행하려면 Netlify Dev를 실행해야 합니다.

## 해결 방법

### 1. Netlify CLI 설치 확인

```bash
netlify --version
```

설치되어 있지 않다면:

```bash
npm install -g netlify-cli
```

### 2. 환경 변수 설정

프로젝트 루트에 `.env` 파일을 생성하고 다음 내용을 추가하세요:

```env
MONGODB_URI=your_mongodb_connection_string
REACT_APP_PUBLIC_VAPID_KEY=your_vapid_public_key
```

**중요:** MongoDB 연결 문자열이 필요합니다. MongoDB Atlas를 사용하는 경우:
- https://www.mongodb.com/cloud/atlas 접속
- 무료 클러스터 생성
- 연결 문자열 복사하여 `.env`에 추가

### 3. 서버 실행

#### 방법 1: 한 번에 실행 (권장)

```bash
npm run dev
```

이 명령어는 React 앱과 Netlify Functions를 동시에 실행합니다.

#### 방법 2: 별도로 실행

**터미널 1 (React 앱):**
```bash
npm start
```

**터미널 2 (Netlify Functions):**
```bash
netlify dev
```

### 4. 접속

- React 앱: http://localhost:3000
- Netlify Dev 프록시: http://localhost:8888 (권장)

**중요:** Netlify Dev를 사용하면 http://localhost:8888 에서 React 앱과 API를 모두 사용할 수 있습니다.

## 문제 해결

### "netlify: command not found" 오류

```bash
npm install -g netlify-cli
```

### MongoDB 연결 오류

1. `.env` 파일에 `MONGODB_URI`가 올바르게 설정되었는지 확인
2. MongoDB Atlas의 IP 화이트리스트에 현재 IP가 추가되었는지 확인
3. MongoDB 연결 문자열에 비밀번호가 올바르게 포함되었는지 확인

### 포트 충돌

포트 8888이나 3000이 이미 사용 중인 경우:

```bash
# Windows에서 포트 사용 확인
netstat -ano | findstr :8888
netstat -ano | findstr :3000

# 프로세스 종료 (PID는 위 명령어 결과에서 확인)
taskkill /PID [PID번호] /F
```

### API 요청 실패

브라우저 개발자 도구(F12)의 Network 탭에서:
- 요청 URL 확인
- 오류 메시지 확인
- CORS 오류가 있는지 확인

## 빠른 시작 체크리스트

- [ ] Node.js 설치됨 (`node --version`)
- [ ] npm 설치됨 (`npm --version`)
- [ ] Netlify CLI 설치됨 (`netlify --version`)
- [ ] 프로젝트 의존성 설치됨 (`npm install` 완료)
- [ ] `.env` 파일 생성 및 MongoDB URI 설정
- [ ] `npm run dev` 실행 성공
- [ ] http://localhost:8888 접속 가능

