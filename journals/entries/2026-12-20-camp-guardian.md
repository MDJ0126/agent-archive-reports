---
title: 기존 공격 범위를 되살리고 전투 대기 모션의 시작 자세를 분리했다
date: 2026-12-20T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**스킬 그래프를 재구성하면서 기존 부채꼴과 타원 판정을 되살리고, 스킬 시작 대상과 실제 명중 대상을 분리했다. 제작대에는 전투 준비 대기를 추가하고 시작 자세와 반복 동작을 따로 편집할 수 있게 했다.**

## 기존 범위를 유지하면서 시작 대상과 명중 대상을 나눴다

![제작대에 복원한 기존 공격 범위와 판정 입력](../assets/2026-12-20-camp-guardian-preserve-collision-geometry.png)

박스로 바꾸면서 모서리까지 판정에 들어오던 부채꼴 6개와 타원 3개를 복원했다. 투사체 4개에는 변환 중 추가한 높이를 제거했다.

![단일·광역 명중 결과와 효과 노드의 연결 비교](../assets/2026-12-20-camp-guardian-explicit-hit-actor-wiring.png)

광역 피해 19개는 실제 명중 배열을 순회하고, 단일 피해 14개와 자신에게 쓰는 보호막 1개는 단일 결과를 사용한다. 시작 이벤트는 사용자, 시작 대상, 대상 위치를 직접 넘기고, 대상이 없으면 실패 경로로 보낸다. 등록 슬롯 36개 중 34개의 실행 그래프를 대조했고 노드 검사 167개와 C# 빌드가 통과했다. 변경 뒤 실제 전투에서 판정 경계와 효과 대상을 확인하지는 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-preserve-collision-geometry.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-skill-hit-result-channels.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-explicit-hit-actor-wiring.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-skill-entry-target.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/skill-flow-audit-1220.md)

## 전투 대기의 시작 자세와 반복 동작을 따로 다뤘다

![기사 원본과 첫 자세, 생성된 네 번째 프레임의 방향 비교](../assets/2026-12-20-camp-guardian-combat-guard-facing.png)

전투 준비 대기는 Pixen으로 만든 자세 한 장을 PixMiniMax의 시작과 끝에 넣도록 했다. 전투 대기·걷기·달리기의 자세와 동작 지시를 별도로 저장한다. 같은 자세를 입력하고 재개 시 재사용하는 동작은 모의 호출로 확인했다. 저장된 기사 샘플에서는 5시 방향 지시에도 첫 자세부터 투구가 왼쪽으로 돌아갔고, 방패는 화면 오른쪽에 남았다. 원인을 확인했지만 재생성하거나 게임에서 재생하지는 않았다.

20명의 기본 모션을 모두 다시 만드는 대신 미등록 모션 68개와 시작 자세 44개만 채우면 112회로 추산했다. 전체 재제작 200회와의 비교이며 공격·점프·재시도는 제외했다. 일괄 생성은 요청하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-20-combat-idle-loop.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-20-pose-prompt.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-20-combat-guard-facing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/basic-motion-estimate.md)

## 대표 도트의 크기와 등급 표시를 정리했다

![검방병과 고블린 10종의 대표 도트 높이 비교](../assets/2026-12-20-camp-guardian-goblin-height-3.png)

종족별 고정 크기 대신 캐릭터별 등록 크기와 발 기준선을 유지하도록 바꿨다. 제작대에서 고블린 10종의 표시 높이는 장식 포함 60~71픽셀, 검방병은 86픽셀이었다. 게임 모션이 아니라 제작대 대표 도트를 조정했다. 관련 빌드와 도트 검사 6개가 통과했고, 이때 전체 검사에서는 거대 망치병 모션을 직접 참조하는 항목 1개가 실패했다.

![챔피언의 보라색 별과 보스의 금색 왕관을 정리한 도표](../assets/2026-12-20-camp-guardian-boss-tier-dec20.png)

제작대 필터와 편집 목록에 보스를 추가했다. 챔피언은 보라색 별, 보스는 금색 왕관으로 구분하고 슬롯 테두리는 공통 스타일을 쓴다. 분류 저장과 노드 검사를 통과했지만 실제 제작대 화면은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/character-dot-individual-size.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/goblin-height.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/boss-tier-dec20.md)

#캠프-가디언 #스킬그래프 #충돌판정 #명중결과 #캐릭터제작대 #전투대기 #픽셀아트 #보스
