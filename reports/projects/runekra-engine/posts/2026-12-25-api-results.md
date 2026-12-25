---
title: 내장 도움말에서 API 예제와 결과 이미지를 찾는 방법
date: 2026-12-25T17:56:50+09:00
published_at: 2026-12-26T07:41:57+09:00
---

# 내장 도움말에서 API 예제와 결과 이미지를 찾는 방법

## 사용자 요청 사항

API별 개별 코드와 결과를 한곳에서 비교하고 실제 실행 화면이 있는 예제를 찾도록 요청했습니다.

## 작업 결과

### 결과 화면이 있는 항목 검색

![결과 화면이 있는 항목 검색](../assets/view-25-api-results-1796.png)

필터로 결과 이미지를 제공하는 항목을 모아 봅니다. 코드는 예제 단위로 복사할 수 있고 연결된 항목을 따라가며 다른 사용법도 찾을 수 있습니다.

### 애니메이션 초기화 전후

![애니메이션 초기화 전후](../assets/view-25-api-results-2105.png)

Motion::reset의 호출 전후에 자세가 어떻게 달라지는지 보여 주는 문서 그림입니다.

### 경로 탐색 결과

![경로 탐색 결과](../assets/view-25-api-results-2106.png)

Navigation::path의 출발 위치와 장애물을 피해 도착하는 경로를 함께 확인합니다.

### 정점 변형 결과

![정점 변형 결과](../assets/view-25-api-results-2107.png)

VertexProgram::apply에서 입력한 정점에 계산을 적용한 결과를 원래 모양과 비교합니다.

## 검증

12월 25일 기준 개별 코드 예제 778개와 결과 이미지 133개가 기록됐습니다. 2D 및 3D의 도움말 경로와 당시 엔진 316개, 예제 235개 테스트 통과 기록을 확인했습니다. 이 글에는 당시 문서에 포함한 결과 예시 세 개를 발췌했습니다.

[엔진 커밋 3303730](https://github.com/MDJ0126/runekra-engine/commit/3303730) · `docs/api/README.md` · `examples/rune-game/tests/api_reference.rs`

## 첨부

- [결과 화면이 있는 항목 검색](../assets/view-25-api-results-1796.png)
- [애니메이션 초기화 전후](../assets/view-25-api-results-2105.png)
- [경로 탐색 결과](../assets/view-25-api-results-2106.png)
- [정점 변형 결과](../assets/view-25-api-results-2107.png)

#루네크라-엔진 #RuneKra #API #문서 #실행예제 #내장도움말
