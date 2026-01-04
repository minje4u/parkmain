# 배포 가이드

이 프로젝트는 **Netlify**를 사용하여 배포됩니다.

## 배포 전 확인사항

1. **환경 변수 설정 확인**
   - Netlify 대시보드에서 환경 변수가 올바르게 설정되어 있는지 확인
   - 필요한 환경 변수:
     - `MONGODB_URI`: MongoDB 연결 문자열
     - `REACT_APP_PUBLIC_VAPID_KEY`: VAPID 공개 키
     - 기타 필요한 환경 변수들

2. **빌드 테스트**
   ```bash
   npm run build
   ```
   - 빌드가 성공적으로 완료되는지 확인
   - 오류가 있으면 먼저 수정

## 배포 방법

### 방법 1: Git 연동 자동 배포 (권장)

가장 간단하고 안전한 방법입니다. Git 저장소에 푸시하면 자동으로 배포됩니다.

#### 1단계: Git 저장소 확인
```bash
# 현재 Git 상태 확인
git status

# 변경사항 커밋
git add .
git commit -m "도급비용 계산 로직 수정"
```

#### 2단계: Netlify와 Git 연동
1. [Netlify 대시보드](https://app.netlify.com) 접속
2. **Sites** → **Add new site** → **Import an existing project**
3. Git 제공자(GitHub, GitLab, Bitbucket) 선택
4. 저장소 선택
5. 빌드 설정 확인:
   - **Build command**: `npm run build`
   - **Publish directory**: `build`
   - **Functions directory**: `functions`
6. 환경 변수 설정 (Site settings → Environment variables)
7. **Deploy site** 클릭

#### 3단계: 배포
```bash
# Git에 푸시하면 자동으로 배포됩니다
git push origin main
```

### 방법 2: Netlify CLI를 사용한 배포

#### 1단계: Netlify CLI 설치 및 로그인
```bash
# Netlify CLI 설치 (아직 설치하지 않은 경우)
npm install -g netlify-cli

# Netlify에 로그인
netlify login
```

#### 2단계: 사이트 초기화 (최초 1회만)
```bash
# 프로젝트 루트에서 실행
cd park-main
netlify init
```

이 명령어는 다음을 수행합니다:
- Netlify 사이트 생성 또는 기존 사이트 연결
- `netlify.toml` 설정 확인
- 배포 설정 확인

#### 3단계: 배포
```bash
# 프로덕션 배포
netlify deploy --prod

# 또는 미리보기 배포 (프로덕션에 영향 없음)
netlify deploy
```

### 방법 3: Netlify 대시보드를 통한 수동 배포

#### 1단계: 빌드 생성
```bash
# 프로젝트 루트에서
cd park-main
npm run build
```

#### 2단계: Netlify 대시보드에서 배포
1. [Netlify 대시보드](https://app.netlify.com) 접속
2. 사이트 선택
3. **Deploys** 탭 클릭
4. **Deploy manually** 드래그 앤 드롭 영역에 `build` 폴더를 드래그
5. 배포 완료 대기

## 배포 후 확인사항

1. **사이트 접속 확인**
   - 배포된 URL로 접속하여 정상 작동 확인
   - 현재 사이트: https://parkpa.netlify.app

2. **기능 테스트**
   - 로그인 기능
   - 작업 등록 기능
   - 도급비용 계산 (2026년 1월 1일 이전/이후 날짜로 테스트)
   - 엑셀 내보내기 기능

3. **환경 변수 확인**
   - Netlify 대시보드 → Site settings → Environment variables
   - 모든 필요한 환경 변수가 설정되어 있는지 확인

## 문제 해결

### 빌드 실패
```bash
# 로컬에서 빌드 테스트
npm run build

# 오류 메시지 확인 후 수정
```

### 환경 변수 오류
- Netlify 대시보드에서 환경 변수 확인
- `.env` 파일의 변수들이 Netlify에도 설정되어 있는지 확인

### Functions 오류
- `functions` 폴더의 코드 확인
- Netlify Functions 로그 확인 (Deploys → Function logs)

### 배포는 되지만 기능이 작동하지 않음
- 브라우저 개발자 도구(F12) → Console 탭에서 오류 확인
- Network 탭에서 API 요청 상태 확인
- MongoDB 연결 상태 확인

## 빠른 배포 체크리스트

- [ ] 코드 변경사항 커밋 완료
- [ ] 로컬에서 `npm run build` 성공
- [ ] Netlify 환경 변수 설정 확인
- [ ] Git에 푸시 또는 `netlify deploy --prod` 실행
- [ ] 배포 완료 후 사이트 테스트

## 참고사항

- **자동 배포**: Git의 `main` 브랜치에 푸시하면 자동으로 배포됩니다
- **미리보기 배포**: Pull Request를 생성하면 미리보기 URL이 생성됩니다
- **롤백**: Netlify 대시보드에서 이전 배포로 롤백 가능합니다
- **빌드 시간**: 보통 2-5분 정도 소요됩니다


