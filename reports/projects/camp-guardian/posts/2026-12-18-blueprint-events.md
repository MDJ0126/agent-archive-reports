---
title: 블루프린트 실행 핀과 그래프 도구
date: 2026-12-18T02:44:31+09:00
---

# 블루프린트 실행 핀과 그래프 도구

## 사용자 요청 사항

기본 문법 노드와 실행 선을 언리얼 예제에 맞추고 이벤트 구독과 호출을 추가합니다. 두 편집기의 도구와 핀 버튼 디자인을 통일합니다.

## 공용 핀 버튼

![공용 핀 버튼](../assets/bp-local-makearray.png)

핀 추가와 마지막 핀 제거를 원형 기호와 글자로 구분합니다. 평소 배경을 없애고 포커스와 호버 때 강조합니다.

## Sequence 실행 출력

![Sequence 실행 출력](../assets/bp-sequence.png)

Sequence 및 Switch on Int에서 핀을 늘렸다 제거하고 출력 수 복원을 확인했습니다.

## 철갑 궁수의 ForLoop

![철갑 궁수의 ForLoop](../assets/bp-for.png)

첫 인덱스 0부터 마지막 9까지 반복합니다. Godot 전투에서 철갑 궁수의 준비 뒤 발사 10회와 적중 10회를 기록했습니다.

## 액션 실행 핀

![액션 실행 핀](../assets/bp-action.png)

액션의 실행 입력과 Then으로 후속 동작을 잇습니다. 판정과 이미지 등 값만 공급하는 노드는 데이터 핀을 유지합니다.

## 커스텀 이벤트

![커스텀 이벤트](../assets/bp-custom.png)

이름으로 호출하고 디스패처에 등록하거나 해제할 수 있습니다. 구독 범위는 스킬 실행 한 번이며 이벤트 인자는 지원하지 않습니다.

## 그래프 도구

![그래프 도구](../assets/bp-panel-skill.png)

인스펙터 아래에 별도로 스크롤되는 그래프 도구를 배치합니다. 변수와 상수는 공용이고 스킬에서 이벤트와 디스패처를 제공합니다.

## 검증 범위

스튜디오에서 배선을 숨기고 개별 노드를 촬영했습니다. [Epic 실행 흐름](https://dev.epicgames.com/documentation/en-us/unreal-engine/flow-control-in-unreal-engine)과 [이벤트 디스패처](https://dev.epicgames.com/documentation/en-us/unreal-engine/event-dispatchers-in-unreal-engine)를 참고했습니다.

테스트 136건 통과. 기존 미리보기 기록과 Godot 79개 실행 사례의 80개 슬롯을 대조해 실행 순서와 타격 수 또는 버프 여부가 일치했습니다. 종료 시 더미 렌더러 텍스처 RID 4개 누수 경고가 남습니다.

## 첨부

- [공용 핀 버튼](../assets/bp-local-makearray.png)
- [Sequence 실행 출력](../assets/bp-sequence.png)
- [철갑 궁수의 ForLoop](../assets/bp-for.png)
- [액션 실행 핀](../assets/bp-action.png)
- [커스텀 이벤트](../assets/bp-custom.png)
- [그래프 도구](../assets/bp-panel-skill.png)

#스튜디오 #블루프린트 #스킬
