---
title: 그래프 이벤트 실행과 구독 통합
date: 2026-12-18T13:29:34+09:00
---

# 그래프 이벤트 실행과 구독 통합

## 사용자 요청 사항

스킬, 아이템, 카드, 부적에서 이벤트와 디스패처를 같은 방식으로 실행하고 다른 편집기의 그래프까지 연결할 수 있는 구조를 검토했습니다.

## 작업 결과

![카드의 이벤트 정의 및 구독 노드](../assets/card-runtime-events.png)

카드와 부적은 발동 시작에서 구독과 알림을 연결하고, 이벤트 정의의 Then을 효과 실행에 연결합니다. 아이템은 드롭 시작과 수량 추가를 사용합니다. 실행마다 구독 목록을 새로 만들며 중복 구독을 막고 알림 시점의 구독자 목록을 순서대로 실행합니다. 스킬과 같은 eventTree로 컴파일하고 Godot에서는 GraphExecution을 공유합니다.

![아이템 편집기](../assets/item-runtime-events.png)

[언리얼 통신 방식](https://dev.epicgames.com/documentation/unreal-engine/blueprint-communication-usage-in-unreal-engine)에 따라 특정 대상 명령과 옵저버 알림을 분리합니다. [구독과 해제](https://dev.epicgames.com/documentation/unreal-engine/binding-and-unbinding-events-in-unreal-engine) 기준에 맞춰 발행자별로 수신자를 등록하고 해제할 수 있습니다. 편집기 간 대상 지정 메뉴와 외부 호출 인자 편집은 구현 범위에 포함하지 않았습니다.

## 검증

![부적 편집기](../assets/talisman-runtime-events.png)

대시보드 159건이 통과했습니다. 직렬화 후 두 구독자, 중복 등록, 개별 해제, 전체 해제, 직접 호출 순서에서 2, 3, 3, 2가 실행됐습니다. 격리 스튜디오에서 선언 생성 화면을 확인했고 사용자 데이터를 저장하지 않았습니다.

Godot 전용 전투 테스트에서 테스트 코드로 스킬 알림에 카드와 아이템을 구독시켰습니다. 카드 피해, 재사용 제한, 장착 부적 회복 10, 아이템 수량 10 증가, 연출 종료를 확인했습니다. 병렬 실행 중 한 번 비정상 종료된 뒤 단독 실행은 종료 코드 0으로 통과했습니다. 헤드리스 셰이더 오류와 종료 시 리소스 잔류 경고가 남았습니다.

## 첨부

- [스킬 편집기](../assets/skill-runtime-events.png)
- [카드 편집기](../assets/card-runtime-events.png)
- [아이템 편집기](../assets/item-runtime-events.png)
- [부적 편집기](../assets/talisman-runtime-events.png)

#스튜디오 #그래프 #이벤트 #디스패처
