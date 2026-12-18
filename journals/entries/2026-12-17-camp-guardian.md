---
title: 스킬과 아이템을 공통 노드 편집기에서 조립할 수 있게 했다
date: 2026-12-17T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**스킬과 아이템이 편집 도구를 공유하고, 비교·선택과 반복 노드로 골드의 수량별 외형과 철갑 궁수의 연사를 구성할 수 있게 했다. 처치 보상은 연출과 분리했고, 저장된 궁수 스킬은 화면 없이 실행한 Godot 전투에서 열 발과 피해 열 건을 확인했다.**

## 공통 편집기로 골드 외형과 드롭 연출을 구성했다

![50개와 200개를 기준으로 골드 외형을 고르는 그래프](../assets/2026-12-17-camp-guardian-flow-gold.png)

같은 편집기에서 골드가 한 닢, 더미, 주머니 중 무엇으로 보일지 정한다.

![수량 표시는 바닥에 남고 골드 아이콘만 움직이는 제작대 미리보기](../assets/2026-12-17-camp-guardian-fixed-hud.gif)

수량 표시는 바닥에 고정하고, 게임에서는 골드 아이콘이 플레이어의 골드 표시 쪽으로 이동하도록 설정했다.

배치, 선택, 단축키, 실행 취소는 공유하되 스킬의 전투 규칙은 분리했다. 처치 시 골드는 클릭이나 소멸 연출을 기다리지 않고 지급된다. 화면 없이 실행한 검사에서 드롭 다섯 건과 100골드 지급을 확인했다. 수량별 외형은 보상 금액을 바꾸지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-node-flow.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-item-workbench.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-item-vanish.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-gold-animation.md)

## 철갑 궁수는 준비 한 번 뒤 발사만 반복한다

![열 발의 타격 효과가 겹치는 제작대 미리보기](../assets/2026-12-17-camp-guardian-archer-impact-10.gif)

준비 동작과 발사를 나누고 발사만 열 번 반복하도록 구성했다. 같은 날 별도의 Godot 검사에서는 저장된 스킬과 실제 전투 캐릭터로 발사 열 번, 피해 열 건, 밀림 20px를 확인했다. 타격 효과는 최대 다섯 개가 겹쳤다. GIF는 제작대 화면이며 실제 게임 렌더링은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-node-flow.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-archer-game-parity.md)

## 노드 편집을 한 번에 저장하도록 정리했다

![검방병 스킬의 저장과 폐기 선택 창](../assets/2026-12-17-camp-guardian-studio-unsaved.png)

노드를 바꿔도 편집 중인 값이 남고, 그래프에서 한 번에 저장하도록 했다. Esc나 창 닫기는 편집으로 돌아가고, 폐기를 명시적으로 골라야 초안이 사라진다. 별도 제작대에서 확인했으며 저장 성공은 모의 응답으로 검증했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-skill-live-inspector.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-studio-choice-modal.md)

## 전장 프랍을 미리 보며 배치할 수 있게 했다

![이끼 숲에서 무너진 벽의 범위를 고르는 맵 관리 화면](../assets/2026-12-17-camp-guardian-map-editor.png)

기존 전장 10개의 프랍 42개를 초기 배치로 옮겼다. 위치와 가림을 미리 보고 자동 배치를 되돌릴 수 있다. 저장과 다시 읽기는 메모리로 대체해 시험했으며, 전투에서 프랍이 실제 이동을 막는지는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-map-editor.md)

## 점프 시트의 바닥선을 맞추고 검사를 추가했다

![바닥선을 맞춘 검방병의 점프 시트](../assets/2026-12-17-camp-guardian-grounded-jump-3.png)

검방병과 철갑 궁수의 점프 시트 32프레임을 보정했다. 원본과 비교해 바닥선, 가로 위치, 포즈와 픽셀 보존을 확인하고 이상이 있는 프레임을 표시하도록 했다. 실제 전투의 착지 장면은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-grounded-jumps.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-jump-verification.md)

## 제작대에 주인공 후보 네 명을 등록했다

![장도끼 소년과 창병, 가면 순례자, 권갑 격투가 도트](../assets/2026-12-17-camp-guardian-axe-tone-line.png)

네 후보의 대표 도트와 기본 스탯, 한국어 이름을 등록했다. 불러온 96×96 이미지가 원본과 일치하는지 확인했다. 주인공 확정이나 모션 제작까지 진행한 것은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-17-four-heroes.md)

#캠프-가디언 #스킬-제작대 #아이템 #전투-검증 #맵-관리
