---
title: 캠프 가디언 방어 설정을 네 줄로 자동 정리
date: 2026-12-26T20:32:17+09:00
---

# 캠프 가디언 방어 설정을 네 줄로 자동 정리

## 사용자 요청 사항

긴 노드 그래프를 여러 줄로 정리하고 배선이 겹치는 구간을 줄입니다. 캠프 가디언과 루멜른에 반영하고 실제 정리 전후를 비교합니다.

## 작업 결과

### 용병 기본 컴포넌트

![용병 기본 컴포넌트](../assets/2026-12-26-compact-rows-cbase.png)

게임 실행 파일에서 내장 MCP로 연 기본 오브젝트입니다. 캐릭터와 체력 표시, 충돌체 설정은 그대로 두었습니다.

### 방어 설정에서 정리 버튼을 누르기 전

![방어 설정에서 정리 버튼을 누르기 전](../assets/2026-12-26-compact-rows-DefenseSettingsBefore.png)

저장된 원본을 전체 보기로 열었습니다. 1920×990에서 배율은 80%입니다. 기존 버전에서 이 문서의 [자동 정리 결과](../assets/2026-12-26-wire-routing-DefenseSettingsAfter.png)는 한 줄에 35%였습니다.

### 방어 설정을 자동 정리한 후

![방어 설정을 자동 정리한 후](../assets/2026-12-26-compact-rows-DefenseSettingsAfter.png)

같은 창에서 94%로 표시됩니다. 변수 설정 11개를 3개, 3개, 2개, 3개로 나눴습니다. 왼쪽 테이블과 에셋에서 출발하는 선을 실행선과 분리하고, 마지막 줄 아래로 지나가는 선도 화면에 들어오게 했습니다.

### 증원 계산 정리 전

![증원 계산 정리 전](../assets/2026-12-26-compact-rows-ReinforcementBefore.png)

조건 검사와 계산 결과가 여러 입력에 연결된 원본입니다.

### 증원 계산 정리 후

![증원 계산 정리 후](../assets/2026-12-26-compact-rows-ReinforcementAfter.png)

계산 노드와 실행 노드를 두 구간으로 나누고 다음 줄로 돌아가는 선을 서로 다른 높이에 배치했습니다. 공유 핀과 교차점은 남습니다.

## 검증

Windows에서 공통 엔진을 연결한 게임 실행 파일을 빌드했습니다. 게임 테스트 141개 통과, 6개 제외, 실패 0개입니다.

내장 MCP의 가상 편집기에서 DefenseSettings, Reinforcement, CardGate, CombatTimers 문서에 전체 보기와 노드 정리를 차례로 실행했습니다. 문서 네 개 모두 편집 상태로 바뀌었고 저장하지 않고 닫은 후 원본 해시가 같았습니다. 게임별 코드나 밸런스 파일을 수정하지 않았습니다. 실제 데스크톱 창과 다른 플랫폼은 검증하지 않았습니다.

[루네크라 엔진 공통 배치 방식과 검증](../../runekra-engine/posts/2026-12-26-compact-rows.md)

## 첨부

- [용병 기본 컴포넌트](../assets/2026-12-26-compact-rows-cbase.png)
- [방어 설정에서 정리 버튼을 누르기 전](../assets/2026-12-26-compact-rows-DefenseSettingsBefore.png)
- [방어 설정을 자동 정리한 후](../assets/2026-12-26-compact-rows-DefenseSettingsAfter.png)
- [증원 계산 정리 전](../assets/2026-12-26-compact-rows-ReinforcementBefore.png)
- [증원 계산 정리 후](../assets/2026-12-26-compact-rows-ReinforcementAfter.png)

#캠프가디언 #루네프린트 #노드정리 #여러줄배치 #배선 #루네크라엔진
