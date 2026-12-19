---
title: 스킬 액션을 한 카드로 합치고 제작대 사이에서 이벤트를 연결했다
date: 2026-12-18T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**다섯 가지 스킬 액션을 한 카드에서 고르고, 카드와 부적을 포함한 제작대 사이에서 이벤트와 값을 전달할 수 있게 했다. 격리 전투에서는 거대 망치병의 피격 높이와 카메라 진동을 수정해 다시 촬영했다.**

## 액션 카드에서 다섯 실행 방식을 고를 수 있게 했다

![철갑 궁수 액션 카드에 열린 실행 방식과 입력 목록](../assets/2026-12-18-camp-guardian-action-inputs.png)

동작만, 직접 타격, 투사체 발사, 지점 발동, 효과 부여를 한 카드에서 고른다. 공통 모션과 이동 설정은 유지하고, 실행 방식에 전용인 연결은 다시 지정한다. 마지막 점검에서는 입력 30개를 용도별로 나눠 한눈에 보이도록 했다. 별도 제작대에서 다섯 방식의 전환을 확인했고 관련 테스트 100건이 통과했다. 실제 캐릭터 저장과 전투 실행은 하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-unified-action.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-action-inputs.md)

## 카드와 부적에서도 다른 그래프의 이벤트를 부를 수 있게 했다

![호출할 그래프와 이벤트를 고르는 카드 제작대](../assets/2026-12-18-camp-guardian-card-linked-events.png)

카드와 부적을 각각 별도 제작대에서 만들고 발동 조건, 효과량, 연출을 연결하도록 했다. 스킬·아이템·카드·부적 사이에서 대상을 골라 이벤트를 호출하거나 여러 구독자에게 값을 보낼 수 있게 했다. 화면 없이 실행한 별도 Godot 전투에서 카드 피해, 부적 회복, 구독자 두 곳으로 값 전달을 확인했다. 기존 사용자 그래프 저장과 실제 화면의 연출 품질은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-catalog-workbenches.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-catalog-events.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-linked-graph-events.md)

## 망치 공격을 맞기 전에는 화면이 흔들리지 않도록 고쳤다

![첫 적중 전 카메라가 고정된 정상 속도 전투](../assets/2026-12-18-camp-guardian-hammer-contact-only.gif)

왼쪽을 볼 때 높이 계산이 잘못돼 피격 캐릭터가 화면 밖으로 나가던 문제를 수정했다. 격리된 Godot 전투에서 두 공격의 공중 이동과 착지를 다시 촬영했다. 숨긴 보상 화면의 착지 처리에서 나오던 진동도 막았다. 정상 속도 촬영에서는 첫 적중 전 카메라 이동이 없었고, 두 공격 모두 적중한 뒤에 흔들렸다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-hammer-airborne-fix.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-hammer-contact-only.md)

## 슈퍼아머와 무적을 다른 윤곽선으로 구분했다

![일반, 슈퍼아머, 무적의 비교 예시](../assets/2026-12-18-camp-guardian-guard-rim.gif)

슈퍼아머는 피해를 받되 일반 타격으로 밀리거나 끊기지 않고 붉은 윤곽선이 표시된다. 무적은 피해를 막고 흰 윤곽선으로 구분한다. 철갑 궁수의 후방 회피에는 피격 자세 다섯 프레임에 무적을 지정했다. 저장한 리소스에서 180ms 구간을 확인했고, GIF는 비교용 합성으로 실제 전투 판정과 셰이더 실행은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-archer-guard.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-guard-rim.md)

## 두 지휘관 중심으로 제작대 편성을 정리했다

![일반과 영웅을 나눠 볼 수 있는 제작대](../assets/2026-12-18-camp-guardian-hero-filter-list.png)

기사 지휘관과 습지 족장 외 병사 기록과 전용 리소스를 걷어내고, 두 진영에 영웅 시안 여덟 명을 등록했다. 이후 슬롯에 왕관을 추가하고 거대 망치병도 영웅으로 분류했다.

![기사와 고블린 영웅의 진영색 변경 전후](../assets/2026-12-18-camp-guardian-heroes-compare.png)

일반 유닛 대표 도트를 교체하고 영웅의 장비와 진영색을 이어 조정했다. 대표 도트와 제작대 분류를 확인한 작업으로, 실제 전장에서 모션과 팀 구분이 잘 보이는지는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-roster-only.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-register-eight.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-original21.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-goblin-charge-delete.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-hero-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-18-hero-type.md)

#캠프-가디언 #스튜디오 #제작대 #스킬-액션 #그래프-이벤트 #피격 #슈퍼아머 #영웅-분류
