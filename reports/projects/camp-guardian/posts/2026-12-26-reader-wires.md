---
title: 캠프 가디언의 테이블과 데이터 에셋 배선을 받는 노드 순서로 정리
date: 2026-12-26T22:02:09+09:00
---

# 캠프 가디언의 테이블과 데이터 에셋 배선을 받는 노드 순서로 정리

## 사용자 요청 사항

루멜른의 데이터 조회 노드 주변에 배선이 몰리던 문제를 개선하고, 캠프 가디언에도 반영해 실제 편집기에서 정리 전후를 비교합니다.

## 작업 결과

### 용병 기본 컴포넌트

![용병 기본 컴포넌트](../assets/2026-12-26-reader-wires-cbase.png)

게임 실행 파일의 내장 MCP에서 기본 오브젝트와 컴포넌트를 확인했습니다.

### 방어 설정 정리 직전

![방어 설정 정리 직전](../assets/2026-12-26-reader-wires-DefenseSettingsBefore.png)

저장된 원본을 전체 보기로 열었습니다. [기존 자동 정리 화면](../assets/2026-12-26-compact-rows-DefenseSettingsAfter.png)에서는 테이블의 rangedPeriod가 앞에 있어 retryMs 등과 선이 교차했습니다.

### 방어 설정 정리 직후

![방어 설정 정리 직후](../assets/2026-12-26-reader-wires-DefenseSettingsAfter.png)

테이블의 retryMs, rankCycle, rangedStart가 둘째 줄로 이어지고 rangedPeriod가 셋째 줄로 내려갑니다. 데이터 에셋도 먼저 쓰는 lanes가 위로 올라옵니다. 각 카드의 연결 키는 유지합니다.

### 에셋 핀 임시 연결

![에셋 핀 임시 연결](../assets/2026-12-26-reader-wires-lanesDragBefore.png)

lanes 출력을 entryX 변수에 끌어 연결하자 하단 기록과 변수 카드에 formation#lanes가 표시됐습니다.

### 에셋 핀 연결 실행 취소

![에셋 핀 연결 실행 취소](../assets/2026-12-26-reader-wires-lanesDragAfter.png)

Ctrl+Z 한 번으로 entryX 카드가 formation#entryX를 다시 읽습니다. 하단 기록에는 직전 드래그가 남아 있습니다. 파일에 저장하지 않았습니다.

### 증원 계산 정리 직전

![증원 계산 정리 직전](../assets/2026-12-26-reader-wires-ReinforcementBefore.png)

한 개의 계산 결과를 여러 곳에서 쓰는 문서입니다.

### 증원 계산 정리 직후

![증원 계산 정리 직후](../assets/2026-12-26-reader-wires-ReinforcementAfter.png)

분기와 연산을 함께 확인했습니다. 하나의 출력에서 갈라지거나 노드 사이의 공간이 좁을 때는 교차가 남을 수 있습니다.

## 검증

Windows에서 공통 엔진을 연결한 게임 실행 파일을 빌드했습니다. 게임 테스트 141개 통과, 6개 제외, 실패 0개입니다.

내장 MCP의 가상 편집기에서 DefenseSettings, Reinforcement, CardGate, CombatTimers 문서에 전체 보기와 노드 정리를 차례로 실행했습니다. 문서 네 개 모두 편집 상태로 바뀌었고 저장하지 않고 닫은 후 원본 해시가 같았습니다. 게임별 코드나 밸런스 파일을 수정하지 않았습니다. 실제 데스크톱 창과 다른 플랫폼은 검증하지 않았습니다.

[루네크라 엔진 공통 배치 방식과 검증](../../runekra-engine/posts/2026-12-26-reader-wires.md)

## 첨부

- [용병 기본 컴포넌트](../assets/2026-12-26-reader-wires-cbase.png)
- [방어 설정 정리 직전](../assets/2026-12-26-reader-wires-DefenseSettingsBefore.png)
- [방어 설정 정리 직후](../assets/2026-12-26-reader-wires-DefenseSettingsAfter.png)
- [에셋 핀 임시 연결](../assets/2026-12-26-reader-wires-lanesDragBefore.png)
- [에셋 핀 연결 실행 취소](../assets/2026-12-26-reader-wires-lanesDragAfter.png)
- [증원 계산 정리 직전](../assets/2026-12-26-reader-wires-ReinforcementBefore.png)
- [증원 계산 정리 직후](../assets/2026-12-26-reader-wires-ReinforcementAfter.png)

#캠프가디언 #루네프린트 #데이터에셋 #데이터테이블 #자동배선 #루네크라엔진
