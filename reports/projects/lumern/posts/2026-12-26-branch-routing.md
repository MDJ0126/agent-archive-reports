---
title: 훈련 계산의 긴 배선을 분리하고 실행 흐름을 가로로 펼치기
date: 2026-12-26T23:02:20+09:00
---

# 훈련 계산의 긴 배선을 분리하고 실행 흐름을 가로로 펼치기

## 사용자 요청 사항

복잡한 분기 그래프에서 선이 겹치고 교차하는 구간을 줄이고, 실행 흐름을 가로로 펼쳐 캠프 가디언과 루멜른의 실제 편집기에서 정리 전후를 비교합니다.

## 작업 결과

### 훈련 계산 정리 전

![훈련 계산 정리 전](../assets/2026-12-26-branch-routing-TrainingBefore.png)

저장된 문서를 열고 전체 보기를 실행한 화면입니다. 27개 배선에서 서로 교차하는 선이 9쌍입니다.

### 훈련 계산 정리 후

![훈련 계산 정리 후](../assets/2026-12-26-branch-routing-TrainingAfter.png)

노드 정리를 누른 뒤 비교를 위해 전체 보기를 다시 눌렀습니다. 연결 27개를 유지했습니다. 교차가 9쌍에서 3쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

### 작업 배율에서 본 시작 구간

![작업 배율에서 본 시작 구간](../assets/2026-12-26-branch-routing-TrainingEditAfter.png)

정리 직후 100% 배율로 표시된 시작 부분입니다. 실행선을 따라 오른쪽으로 이동할 수 있습니다.

### 가로로 이동한 중간 구간

![가로로 이동한 중간 구간](../assets/2026-12-26-branch-routing-TrainingMidAfter.png)

각 단계에 필요한 계산을 실행 순서에 맞춰 펼칩니다. 멀리 떨어진 핀으로 가는 선은 카드 아래의 빈 공간을 이용합니다.

### 여러 값이 합쳐지는 구간

![여러 값이 합쳐지는 구간](../assets/2026-12-26-branch-routing-TrainingEndAfter.png)

연결을 유지한 채 남은 교차점에서는 아래 선에 틈을 표시합니다. 핀이 없는 곳에서 만난 선은 연결되지 않습니다.

### 실행 흐름의 끝

![실행 흐름의 끝](../assets/2026-12-26-branch-routing-TrainingTailAfter.png)

오른쪽 끝까지 이동해 마지막 입력과 실행선이 연결되는 위치를 확인했습니다.

### 넓은 뷰포트에서 본 전체 경로

![넓은 뷰포트에서 본 전체 경로](../assets/2026-12-26-branch-routing-TrainingWideAfter.png)

내장 가상 뷰포트를 2560 × 1120으로 열고 전체 보기로 배선 경로를 확인했습니다.

### 공격 주기 정리 전

![공격 주기 정리 전](../assets/2026-12-26-branch-routing-SwingTickBefore.png)

SwingTick 원본의 전체 보기입니다.

### 공격 주기 정리 후

![공격 주기 정리 후](../assets/2026-12-26-branch-routing-SwingTickAfter.png)

연결 17개를 유지했습니다. 교차가 3쌍에서 0쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

### 스킬 적중 정리 전

![스킬 적중 정리 전](../assets/2026-12-26-branch-routing-SpellImpactBefore.png)

SpellImpact 원본의 전체 보기입니다.

### 스킬 적중 정리 후

![스킬 적중 정리 후](../assets/2026-12-26-branch-routing-SpellImpactAfter.png)

연결 13개를 유지했습니다. 교차가 1쌍에서 0쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

### 비용 설정 정리 전

![비용 설정 정리 전](../assets/2026-12-26-branch-routing-ExpenseSettingsBefore.png)

ExpenseSettings 원본의 전체 보기입니다.

### 비용 설정 정리 후

![비용 설정 정리 후](../assets/2026-12-26-branch-routing-ExpenseSettingsAfter.png)

연결 30개를 유지했습니다. 교차가 22쌍에서 0쌍으로 줄었습니다. 정리 후 겹침은 0쌍입니다.

## 검증

내장 MCP의 computer_use로 각 문서를 열고 전체 보기, 정리, 화면 캡처, 닫기를 실행했습니다. 교차는 공통 핀 직후를 제외하고 실제 경로가 가로지르는 배선 쌍을 셉니다. 겹침은 두 선이 2 그래프 단위 미만의 간격으로 평행하게 포개지는 길이가 합계 18 단위 이상인 경우입니다. 짧게 스치는 부분과 다른 그래프의 교차까지 모두 사라졌다는 의미는 아닙니다.

Windows에서 공통 엔진을 연결한 게임 실행 파일을 빌드했습니다. 게임 테스트 102개 통과, 실패 0개입니다. 네 문서에서 연결 87개를 유지했고 교차는 35쌍에서 3쌍으로 줄었습니다. 훈련 계산에서 세 쌍이 교차합니다. 빌드 중 게임의 migrate_roster 미사용 경고가 있었습니다.

내장 MCP의 가상 편집기에서 ExpenseSettings, Training, SpellImpact, SwingTick 문서에 전체 보기와 노드 정리를 차례로 실행했습니다. 문서 네 개 모두 편집 상태로 바뀌었고 저장하지 않고 닫은 후 원본 해시가 같았습니다. 게임별 코드나 밸런스 파일을 수정하지 않았습니다. 실제 데스크톱 창과 다른 플랫폼은 검증하지 않았습니다.

[루네크라 엔진 공통 배치 방식과 검증](../../runekra-engine/posts/2026-12-26-branch-routing.md)

## 첨부

- [훈련 계산 정리 전](../assets/2026-12-26-branch-routing-TrainingBefore.png)
- [훈련 계산 정리 후](../assets/2026-12-26-branch-routing-TrainingAfter.png)
- [작업 배율에서 본 시작 구간](../assets/2026-12-26-branch-routing-TrainingEditAfter.png)
- [가로로 이동한 중간 구간](../assets/2026-12-26-branch-routing-TrainingMidAfter.png)
- [여러 값이 합쳐지는 구간](../assets/2026-12-26-branch-routing-TrainingEndAfter.png)
- [실행 흐름의 끝](../assets/2026-12-26-branch-routing-TrainingTailAfter.png)
- [넓은 뷰포트에서 본 전체 경로](../assets/2026-12-26-branch-routing-TrainingWideAfter.png)
- [공격 주기 정리 전](../assets/2026-12-26-branch-routing-SwingTickBefore.png)
- [공격 주기 정리 후](../assets/2026-12-26-branch-routing-SwingTickAfter.png)
- [스킬 적중 정리 전](../assets/2026-12-26-branch-routing-SpellImpactBefore.png)
- [스킬 적중 정리 후](../assets/2026-12-26-branch-routing-SpellImpactAfter.png)
- [비용 설정 정리 전](../assets/2026-12-26-branch-routing-ExpenseSettingsBefore.png)
- [비용 설정 정리 후](../assets/2026-12-26-branch-routing-ExpenseSettingsAfter.png)

#루멜른 #루네프린트 #훈련 #배선 #노드정리
