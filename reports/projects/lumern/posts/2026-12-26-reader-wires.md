---
title: 루멜른 비용 설정에서 테이블 출력 15개를 줄별로 정렬
date: 2026-12-26T21:59:58+09:00
---

# 루멜른 비용 설정에서 테이블 출력 15개를 줄별로 정렬

## 사용자 요청 사항

루멜른의 데이터 조회 노드 주변에 배선이 몰리던 문제를 개선하고, 캠프 가디언에도 반영해 실제 편집기에서 정리 전후를 비교합니다.

## 작업 결과

### 비용 설정 정리 직전

![비용 설정 정리 직전](../assets/2026-12-26-reader-wires-ExpenseSettingsBefore.png)

저장된 문서를 열고 전체 보기로 맞춘 화면입니다. [기존 여러 줄 자동 정리 결과](../assets/2026-12-26-compact-rows-ExpenseSettingsAfter.png)에서는 bridge 출력이 맨 위에 있어 마지막 줄까지 가는 선이 다른 연결을 가로질렀습니다.

### 비용 설정 정리 직후

![비용 설정 정리 직후](../assets/2026-12-26-reader-wires-ExpenseSettingsAfter.png)

1920×990 내장 편집기에서 전체 보기 배율은 84%입니다. 테이블 출력 15개가 위에서부터 사용 순서대로 이어집니다. 각 줄에서 가장 가까운 노드는 바로 연결하고 나머지 선은 카드 아래에서 각각 다른 높이로 보냅니다. 이 화면에서 테이블 옆의 교차가 사라진 것을 확인했습니다.

### 정렬된 핀으로 임시 연결

![정렬된 핀으로 임시 연결](../assets/2026-12-26-reader-wires-bridgeDragBefore.png)

맨 아래 bridge 출력을 마지막 줄 첫 번째 변수의 입력으로 끌었습니다. 하단에 write12:a ← read#bridge가 표시됐습니다. 이 검증용 변경은 저장하지 않았습니다.

### 임시 연결 실행 취소

![임시 연결 실행 취소](../assets/2026-12-26-reader-wires-bridgeDragAfter.png)

Ctrl+Z 한 번으로 west 입력과 bridge 입력이 원래대로 돌아왔습니다.

### 훈련 계산 정리 직전

![훈련 계산 정리 직전](../assets/2026-12-26-reader-wires-TrainingBefore.png)

여러 조건과 연산이 섞인 계산식에서도 버튼 동작을 확인했습니다.

### 훈련 계산 정리 직후

![훈련 계산 정리 직후](../assets/2026-12-26-reader-wires-TrainingAfter.png)

한 출력에서 여러 갈래로 나뉘는 선이나 방향이 다른 선은 교차점이 남을 수 있습니다.

## 검증

Windows에서 공통 엔진을 연결한 게임 실행 파일을 빌드했습니다. 게임 테스트 97개 통과, 실패 0개입니다.

내장 MCP의 가상 편집기에서 ExpenseSettings, Training, SpellImpact, SwingTick 문서에 전체 보기와 노드 정리를 차례로 실행했습니다. 문서 네 개 모두 편집 상태로 바뀌었고 저장하지 않고 닫은 후 원본 해시가 같았습니다. 게임별 코드나 밸런스 파일을 수정하지 않았습니다. 실제 데스크톱 창과 다른 플랫폼은 검증하지 않았습니다.

[루네크라 엔진 공통 배치 방식과 검증](../../runekra-engine/posts/2026-12-26-reader-wires.md)

## 첨부

- [비용 설정 정리 직전](../assets/2026-12-26-reader-wires-ExpenseSettingsBefore.png)
- [비용 설정 정리 직후](../assets/2026-12-26-reader-wires-ExpenseSettingsAfter.png)
- [정렬된 핀으로 임시 연결](../assets/2026-12-26-reader-wires-bridgeDragBefore.png)
- [임시 연결 실행 취소](../assets/2026-12-26-reader-wires-bridgeDragAfter.png)
- [훈련 계산 정리 직전](../assets/2026-12-26-reader-wires-TrainingBefore.png)
- [훈련 계산 정리 직후](../assets/2026-12-26-reader-wires-TrainingAfter.png)

#루멜른 #루네프린트 #데이터테이블 #자동배선 #핀정렬 #루네크라엔진
