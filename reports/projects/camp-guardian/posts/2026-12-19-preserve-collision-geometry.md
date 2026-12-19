---
title: 기존 충돌 범위를 복원하고 블루프린트 방식으로 판정 입력과 결과 배치
date: 2026-12-20T00:37:34+09:00
---

# 기존 충돌 범위를 복원하고 블루프린트 방식으로 판정 입력과 결과 배치

## 사용자 요청 사항

기존 공격 범위를 그대로 사용하고 언리얼 문서와 노드 예시를 참고해 충돌 노드를 수정합니다.

## 작업 결과

![기존 범위와 판정 연결](../assets/2026-12-19-preserve-collision-geometry.png)

부채꼴 6개와 타원 3개를 복원하고 투사체 4개에서 추가했던 높이를 제거했습니다. 근접 판정 Out과 Return Value를 지원하고 좌표 및 크기를 노드에서 편집할 수 있습니다. 부채꼴과 타원은 게임 전용 확장입니다. 명중 출력은 캐릭터 참조이며 엔진의 전체 Hit Result 구조체와 임의 물리 채널은 제공하지 않습니다.

[이전 교체 작업](2026-12-19-migrate-melee-projectile-collision.md)

## 검증

기존 17개는 저장소 기록, 나머지 1개는 작업 전 수치와 비교했습니다. 격리 스튜디오에서 거대 망치병과 철갑 궁수의 카드 및 하단 예시를 확인했습니다. 자동 테스트 162개와 C# 빌드가 통과했습니다. 게임 실전은 미확인입니다.

## 첨부

- [복원 범위 도표](../assets/2026-12-19-preserve-collision-geometry.png)
- [Epic Box Overlap Actors](https://dev.epicgames.com/documentation/en-us/unreal-engine/BlueprintAPI/Collision/BoxOverlapActors)
- [Epic Box Trace For Objects](https://dev.epicgames.com/documentation/en-us/unreal-engine/BlueprintAPI/Collision/BoxTraceForObjects)

#캠프가디언 #충돌 #블루프린트 #스킬
