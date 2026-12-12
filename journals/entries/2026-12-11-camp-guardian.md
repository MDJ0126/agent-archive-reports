---
title: 다운 먼지와 사망 연기를 캐릭터의 발밑 위치에 맞춰 그리도록 했다
date: 2026-12-11T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**다운 먼지와 사망 연기를 캐릭터 발밑에 맞추고, 앞쪽 유닛이 뒤쪽 효과를 가리도록 했다. 실제 전투에서 검은 연기가 다른 유닛 뒤에 그려지는 모습과 연기가 최대 크기에 이르렀을 때 시체가 사라지는 동작을 확인했다.**

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-11-ground-effect-y-sort.md)

![앞쪽 캐릭터가 뒤편 사망 연기를 가리는 전투 장면](../assets/2026-12-11-camp-guardian-ground-effect-y-sort-smoke.gif)

## 소환 실루엣의 색 복원

캐릭터가 검은 실루엣으로 등장한 뒤 원래 색으로 돌아오는 시간을 2초에서 1초로 줄였다. 실제 전투 캡처에서 0.999초를 측정하고 소환 위치와 전투 합류를 검증했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-11-summon-silhouette-one-second.md)

![소환한 캐릭터가 원래 색으로 돌아오는 장면](../assets/2026-12-11-camp-guardian-summon-silhouette-one-second.gif)

## 제작대 진영색과 히트박스 검수

캐릭터 8종의 대표 도트와 등록 모션 51개를 진영색별로 비교했다. 철갑 기병 모션 시트 다섯 장에서 진영색으로 바뀌지 않던 주변 픽셀을 보정했다. 히트박스 편집에서는 위 모서리로 너비와 높이를, 아래 모서리로 너비를 조절하도록 했다. 격리된 스튜디오에서 드래그와 숫자 입력을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-11-production-roster-team-motions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-11-hitbox-corner-drag-modal.md)

#캠프-가디언 #전투-연출 #다운-먼지 #사망-연기 #진영색 #히트박스
