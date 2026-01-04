/**
 * 날짜에 따른 도급비용 단가를 반환하는 함수
 * 2026년 1월 1일부터 275원, 그 이전은 270원
 * @param {Date|string} date - 날짜 (Date 객체 또는 날짜 문자열)
 * @returns {number} 도급비용 단가 (원)
 */
export const getPaymentRate = (date) => {
  const targetDate = typeof date === 'string' ? new Date(date) : date;
  const cutoffDate = new Date('2026-01-01');
  
  // 날짜만 비교 (시간 제외)
  const targetYear = targetDate.getFullYear();
  const targetMonth = targetDate.getMonth() + 1;
  const cutoffYear = cutoffDate.getFullYear();
  const cutoffMonth = cutoffDate.getMonth() + 1;
  
  // 2026년 1월 이후면 275원, 그 이전은 270원
  if (targetYear > cutoffYear || (targetYear === cutoffYear && targetMonth >= cutoffMonth)) {
    return 275;
  }
  return 270;
};

