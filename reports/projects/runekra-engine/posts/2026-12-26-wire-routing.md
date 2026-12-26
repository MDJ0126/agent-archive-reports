---
title: 루네크라 엔진 노드 정리 시 배선 겹침 완화
date: 2026-12-26T20:03:36+09:00
---

# 루네크라 엔진 노드 정리 시 배선 겹침 완화

## 사용자 요청 사항

노드 정리 후 배선이 같은 구간에 겹치는 현상을 줄입니다. 루네크라 엔진과 캠프 가디언, 루멜른에 적용하고 실제 정리 전후 화면을 비교합니다.

## 작업 결과

### Charge 정리 전

![Charge 정리 전](../assets/2026-12-26-wire-routing-ChargeBefore.png)

에디터에서 원본을 열고 전체 보기로 맞췄습니다. 아래쪽에 따로 떨어진 이벤트와 거짓 분기의 연결을 비교할 수 있습니다.

### Charge 정리 후

![Charge 정리 후](../assets/2026-12-26-wire-routing-ChargeAfter.png)

같은 가상 창에서 노드 정리 버튼을 눌렀습니다. 짧은 연결을 먼저 놓고 이미 지나간 선과 카드 위치를 고려해 긴 연결을 우회시킵니다. 노드나 배선의 위치가 바뀌지 않으면 계산한 경로를 재사용합니다.

### 수동 경유점을 둔 선택 정리 전

![수동 경유점을 둔 선택 정리 전](../assets/2026-12-26-wire-routing-partialBefore.png)

빨간 비교선에 경유점을 둔 뒤 변수 더하기와 곱셈을 선택했습니다.

### 선택 정리 후

![선택 정리 후](../assets/2026-12-26-wire-routing-partialAfter.png)

이전 [동일 선택 배치](../assets/2026-12-26-graph-persistence-finalMulti.png)에서는 초록 선이 빨간 경유점을 지났습니다. 새 배치에서는 초록 선이 경유점 아래로 지나갑니다. 선이 교차하는 곳은 배경색 테두리로 구분합니다. 자동 경로는 게임 문서에 저장하지 않습니다.

### 2D PilotState

![2D PilotState](../assets/2026-12-26-wire-routing-PilotStateAfter.png)

Patrol의 플레이어 상태를 읽는 노드를 정리했습니다.

### 3D CourseState

![3D CourseState](../assets/2026-12-26-wire-routing-CourseStateAfter.png)

Cloudway의 게임 상태를 읽는 노드를 같은 방법으로 정리했습니다.

## 검증

엔진에서 439개 통과, 29개 기본 제외, 실패 0개입니다. 같은 장애물을 피하는 배선 분리, 연결 순서 독립성, 연결 해제 후 최단 경로 복원, 수동 경유점과 되돌아가는 선 보존을 검증했습니다. 행동 트리는 형제 노드로 가는 선의 시작점을 분산합니다.

rune-game에서 315개 통과, 179개 기본 제외, 실패 0개입니다. 제외 항목 중 이번에 추가한 가상 화면 테스트를 별도로 실행해 통과했습니다. 2D PilotState와 3D CourseState에서 각각 정리 두 번과 실행 취소 한 번을 거쳐 문서의 수정 표시가 사라지고 원본이 유지되는지 확인했습니다. 2D Patrol과 3D Cloudway 플레이, 두 문서의 저장 및 다시 열기 테스트도 통과했습니다.

두 화면은 새 편집기에서 같은 문서를 열고 전체 보기 후 노드 정리 버튼을 누르기 전후로 촬영했습니다. 전체가 보이도록 화면 배율이 자동으로 바뀝니다. 핀을 공유하거나 공간이 좁으면 선이 만나는 부분과 교차점은 남을 수 있습니다. 내장 MCP의 Windows 가상 화면을 사용했고 실제 데스크톱 창과 모바일 기기는 확인하지 않았습니다.

[캠프 가디언 적용](../../camp-guardian/posts/2026-12-26-wire-routing.md) · [루멜른 적용](../../lumern/posts/2026-12-26-wire-routing.md)

## 첨부

- [Charge 정리 전](../assets/2026-12-26-wire-routing-ChargeBefore.png)
- [Charge 정리 후](../assets/2026-12-26-wire-routing-ChargeAfter.png)
- [수동 경유점을 둔 선택 정리 전](../assets/2026-12-26-wire-routing-partialBefore.png)
- [선택 정리 후](../assets/2026-12-26-wire-routing-partialAfter.png)
- [2D PilotState](../assets/2026-12-26-wire-routing-PilotStateAfter.png)
- [3D CourseState](../assets/2026-12-26-wire-routing-CourseStateAfter.png)

#루네크라엔진 #루네프린트 #노드정리 #배선 #행동트리
