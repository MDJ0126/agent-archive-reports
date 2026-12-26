---
title: 분기 그래프의 가로 배치와 배선 교차 줄이기
date: 2026-12-26T23:06:30+09:00
---

# 분기 그래프의 가로 배치와 배선 교차 줄이기

## 사용자 요청 사항

복잡한 분기 그래프에서 선이 겹치고 교차하는 구간을 줄이고, 실행 흐름을 가로로 펼쳐 캠프 가디언과 루멜른의 실제 편집기에서 정리 전후를 비교합니다.

## 작업 결과

### Charge 정리 전

![Charge 정리 전](../assets/2026-12-26-branch-routing-ChargeBefore.png)

저장된 문서를 열고 전체 보기를 실행한 화면입니다. 11개 배선에서 서로 교차하는 선이 0쌍입니다.

### Charge 정리 후

![Charge 정리 후](../assets/2026-12-26-branch-routing-ChargeAfter.png)

노드 정리를 누른 뒤 비교를 위해 전체 보기를 다시 눌렀습니다. 연결 11개를 유지했습니다. 교차는 정리 전후 모두 0쌍입니다. 정리 후 겹침은 0쌍입니다. 여러 계산이 한 지점에서 갈라질 때에는 핀의 높이와 사용 순서로 카드를 배치합니다. 한 경로가 복잡하면 주변 카드와 다른 배선을 고려해 우회 경로를 찾고, 충돌 비용이 작아진 경우에만 바꿉니다. 256개 이하의 연결에서 최대 12개 후보에 추가 탐색을 적용합니다. 수동 경유점을 유지하며 노드를 끄는 동안은 추가 탐색을 미룹니다.

### 작업 배율에서 본 시작 구간

![작업 배율에서 본 시작 구간](../assets/2026-12-26-branch-routing-ChargeEditAfter.png)

정리 직후 100% 배율로 표시된 시작 부분입니다. 실행선을 따라 오른쪽으로 이동할 수 있습니다. 전체를 표시하려면 90%보다 작게 축소해야 하는 경우 시작 영역을 100%로 보여 줍니다. 아주 긴 그래프와 독립 조회 노드가 여러 갈래를 공급하는 그래프에는 여러 줄 배치도 유지합니다.

### 가로로 이동한 중간 구간

![가로로 이동한 중간 구간](../assets/2026-12-26-branch-routing-ChargeMidAfter.png)

참과 거짓으로 나뉘는 실행선이 서로 다른 경로로 나갑니다.

### 실행 흐름의 끝

![실행 흐름의 끝](../assets/2026-12-26-branch-routing-ChargeTailAfter.png)

오른쪽 끝까지 이동해 마지막 입력과 실행선이 연결되는 위치를 확인했습니다.

### 넓은 뷰포트에서 본 전체 경로

![넓은 뷰포트에서 본 전체 경로](../assets/2026-12-26-branch-routing-ChargeWideAfter.png)

내장 가상 뷰포트를 2560 × 1120으로 열고 전체 보기로 배선 경로를 확인했습니다.

### 2D PilotState

![2D PilotState](../assets/2026-12-26-branch-routing-PilotStateAfter.png)

연결 2개를 유지했습니다. 교차는 정리 전후 모두 0쌍입니다. 정리 후 겹침은 0쌍입니다.

### 3D CourseState

![3D CourseState](../assets/2026-12-26-branch-routing-CourseStateAfter.png)

연결 2개를 유지했습니다. 교차는 정리 전후 모두 0쌍입니다. 정리 후 겹침은 0쌍입니다.

## 검증

내장 MCP의 computer_use로 각 문서를 열고 전체 보기, 정리, 화면 캡처, 닫기를 실행했습니다. 교차는 공통 핀 직후를 제외하고 실제 경로가 가로지르는 배선 쌍을 셉니다. 겹침은 두 선이 2 그래프 단위 미만의 간격으로 평행하게 포개지는 길이가 합계 18 단위 이상인 경우입니다. 짧게 스치는 부분과 다른 그래프의 교차까지 모두 사라졌다는 의미는 아닙니다.

Windows의 격리 작업 폴더에서 엔진 전체 테스트를 다시 실행해 474개 통과, 1개 실패, 30개 제외를 확인했습니다. 그래프 테스트 22개는 모두 통과했습니다. 처음 추가한 분기 테스트의 입력을 바로잡았고, 작업 폴더 재사용으로 생긴 파일 충돌은 새 경로에서 재검증했습니다. 남은 실패는 tests/background_tasks.rs의 finite_workers_use_the_activity_manager입니다. 이번 변경 범위 밖의 src/audio_device.rs에서 직접 스레드를 생성하는 부분을 지적했습니다.

rune-game은 335개 통과, 204개 기본 제외입니다. 2D와 3D 각각에서 핀 연결 유지, 편집, 저장, 다시 열기, 값 추적과 복원을 검사했습니다. 기본 제외된 가상 화면 테스트 한 개를 별도로 실행해 PilotState와 CourseState 모두 정리 두 번과 되돌리기, 연결 개수 유지, 평행 겹침 0쌍을 확인했습니다. 실제 데스크톱 창과 다른 플랫폼은 확인하지 않았습니다.

두 게임의 문서 8개에서 총 169개 연결을 유지했습니다. 교차는 60쌍에서 4쌍으로 줄었습니다. 카드 조건 1쌍과 훈련 계산 3쌍이 남았습니다. 긴 평행 겹침은 정리 전후 모두 0쌍이었고, 겹침이 있는 인위적인 경로는 별도 회귀 테스트로 확인했습니다. 저장된 게임 원본과 밸런스는 바꾸지 않았습니다.

[캠프 가디언 증원과 카드 조건 검증](../../camp-guardian/posts/2026-12-26-branch-routing.md) · [루멜른 훈련과 공격 주기 검증](../../lumern/posts/2026-12-26-branch-routing.md)

## 첨부

- [Charge 정리 전](../assets/2026-12-26-branch-routing-ChargeBefore.png)
- [Charge 정리 후](../assets/2026-12-26-branch-routing-ChargeAfter.png)
- [작업 배율에서 본 시작 구간](../assets/2026-12-26-branch-routing-ChargeEditAfter.png)
- [가로로 이동한 중간 구간](../assets/2026-12-26-branch-routing-ChargeMidAfter.png)
- [실행 흐름의 끝](../assets/2026-12-26-branch-routing-ChargeTailAfter.png)
- [넓은 뷰포트에서 본 전체 경로](../assets/2026-12-26-branch-routing-ChargeWideAfter.png)
- [2D PilotState](../assets/2026-12-26-branch-routing-PilotStateAfter.png)
- [3D CourseState](../assets/2026-12-26-branch-routing-CourseStateAfter.png)

#루네크라엔진 #루네프린트 #노드편집기 #배선 #노드정리
