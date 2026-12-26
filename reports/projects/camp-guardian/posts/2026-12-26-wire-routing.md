---
title: 캠프 가디언 방어 설정과 전투 트리 배선 정리
date: 2026-12-26T19:55:38+09:00
---

# 캠프 가디언 방어 설정과 전투 트리 배선 정리

## 사용자 요청 사항

노드 정리 후 배선이 같은 구간에 겹치는 현상을 줄입니다. 루네크라 엔진과 캠프 가디언, 루멜른에 적용하고 실제 정리 전후 화면을 비교합니다.

## 작업 결과

### 기본 오브젝트 편집기

![기본 오브젝트 편집기](../assets/2026-12-26-wire-routing-cbase.png)

캠프 가디언 실행 파일에서 직접 연 컴포넌트 화면입니다. 프로젝트 설정과 분리된 영어 세션에서 확인했습니다.

### 방어 설정 정리 전

![방어 설정 정리 전](../assets/2026-12-26-wire-routing-DefenseSettingsBefore.png)

데이터 테이블과 데이터 에셋 출력이 세 줄로 나뉜 변수 설정 카드로 연결됩니다. 흰 실행선이 되돌아오는 구간에 초록 데이터선이 교차합니다.

### 방어 설정 정리 후

![방어 설정 정리 후](../assets/2026-12-26-wire-routing-DefenseSettingsAfter.png)

같은 창에서 Arrange nodes를 눌렀습니다. 실행선이 위로 정렬되고 테이블과 에셋의 데이터선은 아래에서 각 핀으로 올라갑니다.

### 방어 설정 100% 확대

![방어 설정 100% 확대](../assets/2026-12-26-wire-routing-DefenseDetail.png)

전체 보기는 35%까지 축소됩니다. 에디터의 1:1 도구로 데이터 테이블을 확대해 겹치기 쉬운 긴 선의 간격을 확인했습니다.

### 증원 수식 정리 전

![증원 수식 정리 전](../assets/2026-12-26-wire-routing-ReinforcementBefore.png)

원본 수식을 열고 전체 보기 범위를 확인했습니다.

### 증원 수식 정리 후

![증원 수식 정리 후](../assets/2026-12-26-wire-routing-ReinforcementAfter.png)

여러 곳에서 재사용되는 산술 결과와 조건선이 카드 사이를 통과합니다. 한 핀에서 갈라지는 선과 실제 교차점이 남은 곳도 있습니다.

### 전투 행동 트리 정리 후

![전투 행동 트리 정리 후](../assets/2026-12-26-wire-routing-CombatBTAfter.png)

Sequence에서 나오는 다섯 선의 시작 지점을 분산했습니다. 자식 순서와 대기 시간은 유지했습니다.

## 검증

Windows에서 게임 실행 파일을 빌드하고 전체 테스트 141개가 통과했습니다. 실패 0개, 기본 제외 6개입니다. 공통 엔진을 참조하는 캠프 가디언 실행 파일에서 방어 설정, 증원, 카드 효과, 전투 타이머, 카드 조건, 전투 트리의 정리 버튼을 눌렀습니다. 가상 편집은 저장하지 않고 닫았습니다. 게임 소스와 밸런스 데이터는 변경하지 않았습니다.

두 화면은 새 편집기에서 같은 문서를 열고 전체 보기 후 노드 정리 버튼을 누르기 전후로 촬영했습니다. 전체가 보이도록 화면 배율이 자동으로 바뀝니다. 핀을 공유하거나 공간이 좁으면 선이 만나는 부분과 교차점은 남을 수 있습니다. 내장 MCP의 Windows 가상 화면을 사용했고 실제 데스크톱 창과 모바일 기기는 확인하지 않았습니다.

[루네크라 엔진 공통 배선 처리](../../runekra-engine/posts/2026-12-26-wire-routing.md)

## 첨부

- [기본 오브젝트 편집기](../assets/2026-12-26-wire-routing-cbase.png)
- [방어 설정 정리 전](../assets/2026-12-26-wire-routing-DefenseSettingsBefore.png)
- [방어 설정 정리 후](../assets/2026-12-26-wire-routing-DefenseSettingsAfter.png)
- [방어 설정 100% 확대](../assets/2026-12-26-wire-routing-DefenseDetail.png)
- [증원 수식 정리 전](../assets/2026-12-26-wire-routing-ReinforcementBefore.png)
- [증원 수식 정리 후](../assets/2026-12-26-wire-routing-ReinforcementAfter.png)
- [전투 행동 트리 정리 후](../assets/2026-12-26-wire-routing-CombatBTAfter.png)

#캠프가디언 #루네프린트 #배선 #행동트리 #노드정리
