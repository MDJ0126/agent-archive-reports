---
title: 브람 공격 모션을 다듬고 출시 일정 표의 선택 동작을 개선했다
date: 2026-12-04T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**브람의 256×256 전방 찌르기 시안에서 검 주변 잔광과 잡픽셀을 정리했다. 프레임 비교로 수정한 두 장과 그대로 유지된 여섯 장을 확인했다.**

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-04-bram-forward-thrust-dust-cleanup.md)

![브람 찌르기 시안 정리 전후](../assets/2026-12-04-camp-guardian-thrust-comparison.gif)

## 브람과 하르덴 도트의 투명 배경 복원

브람 원본 28개를 기존 Git 버전으로 복원하고 대표 도트에도 같은 원본을 적용했다. 이후 제작한 브람과 하르덴 시험 이미지 6개의 배경도 투명하게 처리하고 PNG 알파 채널을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-04-restore-transparent-sprites.md)

## 출시 일정 선택 시 표 안에서 이동

캘린더나 로드맵에서 일정을 선택하면 페이지 위치를 유지하면서 통합 표가 해당 행으로 스크롤되게 했다. Chromium에서 두 경로의 클릭 동작을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-04-release-table-internal-scroll.md)

![로드맵 선택으로 출시 일정 표 안에서 이동하는 동작](../assets/2026-12-04-camp-guardian-table-scroll.gif)

#캠프-가디언 #브람 #도트 #출시-일정
