# API 연결 설정 가이드

## 문제: npm start만 실행했을 때 로그인이 안 되는 경우

이 프로젝트는 Netlify Functions를 백엔드로 사용합니다. `npm start`만 실행하면 로컬 Netlify Dev가 없어서 API에 접근할 수 없습니다.

## 해결 방법

### 방법 1: 프로덕션 API 사용 (권장)

로컬에서 프로덕션 API를 사용하려면:

1. 프로젝트 루트에 `.env.local` 파일 생성
2. 다음 내용 추가:

```env
REACT_APP_API_URL=https://parkpa.netlify.app/.netlify/functions/api
```

3. `npm start` 실행

이제 로컬 React 앱이 프로덕션 API를 사용합니다.

### 방법 2: Netlify Dev 사용

로컬에서 Netlify Functions를 실행하려면:

```bash
npm run dev
```

이 명령어는 React 앱과 Netlify Functions를 동시에 실행합니다.

## 환경 변수 우선순위

1. `REACT_APP_API_URL` 환경 변수가 설정되어 있으면 사용
2. 없으면 `NODE_ENV`에 따라 자동 결정:
   - `production`: `/.netlify/functions/api` (상대 경로)
   - `development`: `http://localhost:8888/.netlify/functions/api`

## 파일 구조

- `src/utils/apiConfig.js`: API URL 설정 로직
- 모든 컴포넌트는 이 파일에서 `API_URL`을 import하여 사용

## 빠른 시작

### 프로덕션 API 사용 (가장 간단)

```bash
# .env.local 파일 생성
echo REACT_APP_API_URL=https://parkpa.netlify.app/.netlify/functions/api > .env.local

# React 앱 실행
npm start
```

### 로컬 개발 환경

```bash
# .env.local 파일 삭제 또는 주석 처리
# npm run dev 실행
npm run dev
```

