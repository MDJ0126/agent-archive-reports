---
title: 증원 계산의 분기 배선을 가로로 분리하고 교차 줄이기
date: 2026-12-26T23:02:01+09:00
---

# 증원 계산의 분기 배선을 가로로 분리하고 교차 줄이기

## 사용자 요청 사항

복잡한 분기 그래프에서 선이 겹치고 교차하는 구간을 줄이고, 실행 흐름을 가로로 펼쳐 캠프 가디언과 루멜른의 실제 편집기에서 정리 전후를 비교합니다.

## 작업 결과

### 기본 컴포넌트

![기본 컴포넌트](../assets/2026-12-26-branch-routing-cbase.png)

캠프 가디언의 루네프린트 오브젝트에서 기본 컴포넌트를 먼저 확인했습니다.

### 증원 계산 정리 전

![증원 계산 정리 전](../assets/2026-12-26-branch-routing-ReinforcementBefore.png)

저장된 문서를 열고 전체 보기를 실행한 화면입니다. 22개 배선에서 서로 교차하는 선이 2쌍입니다.

### 증원 계산 정리 후

![증원 계산 정리 후](../assets/2026-12-26-branch-routing-ReinforcementAfter.png)

노드 정리를 누른 뒤 비교를 위해 전체 보기를 다시 눌렀습니다. 연결 22개를 유지했습니다. 교차가 2쌍에서 0쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

### 작업 배율에서 본 시작 구간

![작업 배율에서 본 시작 구간](../assets/2026-12-26-branch-routing-ReinforcementEditAfter.png)

정리 직후 100% 배율로 표시된 시작 부분입니다. 실행선을 따라 오른쪽으로 이동할 수 있습니다.

### 가로로 이동한 중간 구간

![가로로 이동한 중간 구간](../assets/2026-12-26-branch-routing-ReinforcementMidAfter.png)

같은 출력에서 나가는 선을 서로 다른 방향으로 열고 계산 노드를 받는 핀 순으로 정리합니다.

### 실행 흐름의 끝

![실행 흐름의 끝](../assets/2026-12-26-branch-routing-ReinforcementTailAfter.png)

오른쪽 끝까지 이동해 마지막 입력과 실행선이 연결되는 위치를 확인했습니다.

### 넓은 뷰포트에서 본 전체 경로

![넓은 뷰포트에서 본 전체 경로](../assets/2026-12-26-branch-routing-ReinforcementWideAfter.png)

내장 가상 뷰포트를 2560 × 1120으로 열고 전체 보기로 배선 경로를 확인했습니다.

### 카드 조건 정리 전

![카드 조건 정리 전](../assets/2026-12-26-branch-routing-CardGateBefore.png)

CardGate 원본의 전체 보기입니다.

### 카드 조건 정리 후

![카드 조건 정리 후](../assets/2026-12-26-branch-routing-CardGateAfter.png)

연결 15개를 유지했습니다. 교차는 정리 전후 모두 1쌍입니다. 정리 후 겹침은 0쌍입니다.

### 전투 타이머 정리 전

![전투 타이머 정리 전](../assets/2026-12-26-branch-routing-CombatTimersBefore.png)

CombatTimers 원본의 전체 보기입니다.

### 전투 타이머 정리 후

![전투 타이머 정리 후](../assets/2026-12-26-branch-routing-CombatTimersAfter.png)

연결 23개를 유지했습니다. 교차가 2쌍에서 0쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

### 방어 설정 정리 전

![방어 설정 정리 전](../assets/2026-12-26-branch-routing-DefenseSettingsBefore.png)

DefenseSettings 원본의 전체 보기입니다.

### 방어 설정 정리 후

![방어 설정 정리 후](../assets/2026-12-26-branch-routing-DefenseSettingsAfter.png)

연결 22개를 유지했습니다. 교차가 20쌍에서 0쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

## 검증

내장 MCP의 computer_use로 각 문서를 열고 전체 보기, 정리, 화면 캡처, 닫기를 실행했습니다. 교차는 공통 핀 직후를 제외하고 실제 경로가 가로지르는 배선 쌍을 셉니다. 겹침은 두 선이 2 그래프 단위 미만의 간격으로 평행하게 포개지는 길이가 합계 18 단위 이상인 경우입니다. 짧게 스치는 부분과 다른 그래프의 교차까지 모두 사라졌다는 의미는 아닙니다.

Windows에서 공통 엔진을 연결한 게임 실행 파일을 빌드했습니다. 게임 테스트 141개 통과, 6개 제외, 실패 0개입니다. 네 문서에서 연결 82개를 유지했고 교차는 25쌍에서 1쌍으로 줄었습니다. 카드 조건에서 한 쌍이 교차합니다.

내장 MCP의 가상 편집기에서 DefenseSettings, Reinforcement, CardGate, CombatTimers 문서에 전체 보기와 노드 정리를 차례로 실행했습니다. 문서 네 개 모두 편집 상태로 바뀌었고 저장하지 않고 닫은 후 원본 해시가 같았습니다. 게임별 코드나 밸런스 파일을 수정하지 않았습니다. 실제 데스크톱 창과 다른 플랫폼은 검증하지 않았습니다.

[루네크라 엔진 공통 배치 방식과 검증](../../runekra-engine/posts/2026-12-26-branch-routing.md)

## 첨부

- [기본 컴포넌트](../assets/2026-12-26-branch-routing-cbase.png)
- [증원 계산 정리 전](../assets/2026-12-26-branch-routing-ReinforcementBefore.png)
- [증원 계산 정리 후](../assets/2026-12-26-branch-routing-ReinforcementAfter.png)
- [작업 배율에서 본 시작 구간](../assets/2026-12-26-branch-routing-ReinforcementEditAfter.png)
- [가로로 이동한 중간 구간](../assets/2026-12-26-branch-routing-ReinforcementMidAfter.png)
- [실행 흐름의 끝](../assets/2026-12-26-branch-routing-ReinforcementTailAfter.png)
- [넓은 뷰포트에서 본 전체 경로](../assets/2026-12-26-branch-routing-ReinforcementWideAfter.png)
- [카드 조건 정리 전](../assets/2026-12-26-branch-routing-CardGateBefore.png)
- [카드 조건 정리 후](../assets/2026-12-26-branch-routing-CardGateAfter.png)
- [전투 타이머 정리 전](../assets/2026-12-26-branch-routing-CombatTimersBefore.png)
- [전투 타이머 정리 후](../assets/2026-12-26-branch-routing-CombatTimersAfter.png)
- [방어 설정 정리 전](../assets/2026-12-26-branch-routing-DefenseSettingsBefore.png)
- [방어 설정 정리 후](../assets/2026-12-26-branch-routing-DefenseSettingsAfter.png)

#캠프가디언 #루네프린트 #노드정리 #분기 #배선
