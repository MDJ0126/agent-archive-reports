---
title: 충돌 감지와 투사체가 실제 명중 대상을 직접 넘기도록 했다
date: 2026-12-19T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**스킬을 실행선으로 조립하도록 바꾸고, 충돌 감지와 투사체가 실제 맞은 대상을 피해·밀치기·띄우기 노드로 직접 넘기게 했다. 발사 시점은 모션 이벤트에서, 발사 위치는 좌표에서 따로 정할 수 있다.**

## 명중한 대상에게만 피해와 반응을 연결했다

![충돌 감지와 투사체의 직접 명중 출력](../assets/2026-12-19-camp-guardian-shared-collision-traces.png)

등록된 공격 33개에서 별도 명중 조회를 없애고, 충돌 감지와 투사체 발사가 첫 명중 대상이나 명중 배열을 직접 넘기게 했다. 광역과 연쇄 공격은 실제 맞은 배열을 순회해 피해를 적용한다. 밀치기와 띄우기도 별도 실행선에 연결했다. 근접 범위는 겹침 판정으로, 선·박스·구·캡슐은 단일 또는 다중 트레이스로 설정할 수 있다. 마지막 변경은 격리 제작대와 C# 계산 및 빌드로 확인했고 실제 전투에서 연쇄 피해와 이동이 이어지는 장면은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-hit-array-foreach.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-explicit-impulse-launch.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-shared-collision-traces.md)

## 모션이 실행 시점을 정하고 사출 위치는 좌표를 넘긴다

![궁수 모션의 지정 프레임 출력과 연결선](../assets/2026-12-19-camp-guardian-motion-events.png)

네 제작대에서 실행선이 닿은 동작만 실행하도록 규칙을 통일했다. 모션에서 이벤트 번호를 바꿔도 연결은 남고, 이벤트를 삭제하면 연결도 사라진다. 사출 위치에서 보는 참고 자세는 좌표를 잡는 데만 쓰고 발사 시점을 바꾸지 않는다. 이 단계의 격리 Godot 검사 35건에서 기존 궁수 연사는 10발·10회 명중, 회피는 발사·타격이 없었다. 별도 두 프레임 검사에서는 도달한 2번만 발동했다. 이 결과는 이후 교체한 충돌 노드의 전투 검증과는 별개다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-node-routing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-motion-events.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-launch-node.md)

## 빈 스킬과 대상 없는 실행을 구분했다

![시작 이벤트만 남긴 스킬](../assets/2026-12-19-camp-guardian-empty-skill.png)

새 스킬은 시작 이벤트 하나로 만들고, 의도적으로 비워 저장한 스킬은 발동하지 않는다. 이전 저장본의 액션은 명시적으로 지우지 않으면 유지하며, 공유 액션을 지우면 현재 스킬의 참조만 끊는다.

![반경과 체력 비율로 대상을 고르는 테스트 설정](../assets/2026-12-19-camp-guardian-target-search-node.png)

대상 검색에서 후보를 한 번 골라 결과를 공유하고, 아무도 없으면 별도 경로로 보낸다. 스크린샷은 낮은 체력 비율의 적을 무작위로 고르는 시험 예시다. 변환한 기존 공격은 원래 전투 대상을 쓰며, 다수 전투 대신 C# 실행기로 빈 결과와 여러 대상 실행을 검사했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-empty-skill.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-target-search-node.md)

## 배치를 정리해도 스킬의 연결은 남는다

![그룹 안의 경유점을 선택한 제작대](../assets/2026-12-19-camp-guardian-group-reroute.png)

그룹 경계 안의 노드와 경유점만 함께 움직이고 그룹을 삭제해도 제목과 테두리만 사라진다. 격리 제작대에서 내부 경유점 두 개가 따라오고 삭제 뒤 노드 12개와 경유점 세 개가 남았다. 제작대의 판정 범위 미리보기는 이미지를 고정해 경계를 보기 쉽게 했으며 실제 판정은 바꾸지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-group-reroute.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-19-static-collider.md)

## 빨강과 파랑 진영색을 실제 교전에서 대조했다

![피격 효과가 파란 후드를 잠시 붉게 덮는 교전](../assets/2026-12-19-camp-guardian-team-fight-dec19.png)

격리 전투에서 양쪽 후드 색을 대조했다. 교전 직전에는 빨강과 파랑이 구분됐지만 피격 효과가 파란 후드를 일시적으로 붉게 덮었다. 진영색 검사는 통과했지만 같은 실행의 숲 지형과 시작 직후 아군 전진 검사는 통과하지 못했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/team-visual-dec19.md)

#캠프-가디언 #스킬그래프 #충돌감지 #명중배열 #투사체 #모션이벤트 #제작대 #진영색
