---
title: Pixellab API 가이드 입력 항목과 결과 배치 수정
date: 2026-12-01T13:28:34+09:00
---

# Pixellab API 가이드 입력 항목과 결과 배치 수정

- 프로젝트: 캠프 가디언
- 상태: 완료

## 사용자 요청 사항

API가 받는 이미지 입력만 설명하고, 결과 이미지를 섹션 제목 아래로 옮깁니다.

## 작업 결과

공식 OpenAPI 스키마의 필드명을 기준으로 입력을 다시 정리하고 결과 예시를 제목 바로 아래에 배치했습니다. 프로젝트 커밋은 e1fe2ee5 입니다.

![기능별 결과와 입력](../assets/2026-12-01-pixellab-inputs-results-e1fe2ee5.png)

## 검증

대시보드 빌드가 통과했습니다. Chrome에서 11개 결과 이미지 행의 위치와 전체 이미지 21개 로드를 확인했습니다.

![Chrome 가이드 미리보기](../assets/2026-12-01-pixellab-inputs-results-e1fe2ee5.png)

## 첨부

- [가이드 미리보기 스크린샷](../assets/2026-12-01-pixellab-inputs-results-e1fe2ee5.png)
