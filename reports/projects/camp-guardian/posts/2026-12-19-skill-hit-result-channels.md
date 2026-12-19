---
title: 충돌 결과 구조체와 Break Hit Result 및 채널 응답 추가
date: 2026-12-20T00:59:11+09:00
---

# 충돌 결과 구조체와 Break Hit Result 및 채널 응답 추가

## 사용자 요청 사항

기존 판정 범위와 미리보기를 유지하며 충돌 구조체와 채널, 분해 노드를 추가합니다.

## 작업 결과

![구조체 입력과 충돌 채널 처리 순서](../assets/2026-12-19-skill-hit-result-channels.png)

기존 대상 핀과 함께 Out Hit 및 Out Hits를 출력합니다. Break Hit Result에서 접촉 위치, 법선, 시간, 대상 등 18개 필드를 꺼내고 다중 결과를 순회할 수 있습니다. 채널과 오브젝트 유형을 선택하고 Ignore, Overlap, Block 응답을 설정할 수 있습니다. 전투 판정 대상인 캐릭터 충돌체가 적용 대상이며 물리 재질, 뼈와 메시 면이 없는 경우 빈 참조 또는 인덱스 -1을 사용합니다.

[기존 판정 범위 복원 보고서](2026-12-19-preserve-collision-geometry.md)

## 검증

격리된 스튜디오에서 분해 노드와 궁수의 구조체 출력 및 미리보기를 확인했습니다. 기존 스킬의 채널 변경은 자동 승인 검토로 차단되어 테스트 데이터로 저장과 게임 리소스 내보내기를 검사했습니다. JS와 C# 실행기의 다중 결과 순회 및 피해 적용을 포함해 165개 테스트와 C# 빌드가 통과했습니다. 실제 전투는 확인하지 않았습니다.

## 첨부

- [구조체와 응답 연결 도표](../assets/2026-12-19-skill-hit-result-channels.png)
- [Epic Break Hit Result](https://dev.epicgames.com/documentation/en-us/unreal-engine/BlueprintAPI/Collision/BreakHitResult)
- [Epic Collision Response Reference](https://dev.epicgames.com/documentation/en-us/unreal-engine/collision-response-reference-in-unreal-engine)

#캠프가디언 #충돌채널 #HitResult #스킬
