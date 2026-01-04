/**
 * API URL 설정
 * 환경 변수 REACT_APP_API_URL이 설정되어 있으면 사용하고,
 * 없으면 NODE_ENV에 따라 자동으로 결정합니다.
 */
const getApiUrl = () => {
  // 환경 변수가 명시적으로 설정된 경우 사용
  if (process.env.REACT_APP_API_URL) {
    return process.env.REACT_APP_API_URL;
  }
  
  // 프로덕션 환경
  if (process.env.NODE_ENV === 'production') {
    return '/.netlify/functions/api';
  }
  
  // 개발 환경 - Netlify Dev 사용
  return 'http://localhost:8888/.netlify/functions/api';
};

export const API_URL = getApiUrl();

// 프로덕션 API를 직접 사용하려면:
// REACT_APP_API_URL=https://parkpa.netlify.app/.netlify/functions/api

