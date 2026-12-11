---
title: 전투 준비 단계에서 아군을 끌어 직접 배치할 수 있게 했다
date: 2026-12-10T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**전투 준비 단계에서 아군을 끌어 진영 안의 빈자리에 놓을 수 있게 했다. 선택 링은 진영에 따라 색이 달라지고, 배치한 자리에서 전투를 시작한다.**

Godot에서 아군 빈자리 배치와 적 진영에 놓았을 때 원위치로 돌아오는 동작을 확인했다. 현재 교전에는 별도 동맹 유닛이 등장하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-10-battle-drag-deployment.md)

![전장에서 직접 배치한 카엘과 선택 링](../assets/2026-12-10-camp-guardian-battle-drag-deployment.png)

## 검방병 도트 한 장으로 진영색 표시

방패와 허리 천에 색을 바꿀 부분을 표시한 모션용 도트를 저장했다. 셰이더가 해당 픽셀의 밝기를 읽어 진영색의 명암을 계산한다. 비교 씬에서 빨강과 파랑이 표시되는 것을 확인했다. 이 방식으로 제작한 모션의 재생은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-10-embedded-team-animation.md)

## 돌다리로 이어지는 마을

수로와 돌다리 두 개가 있는 배경을 적용하고 시설을 양쪽 강변에 배치했다. Godot에서 시설 선택, 입구 안내, 카메라 이동과 확대·축소, 전투 전환을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-10-river-crossing-village.md)

![Godot에서 실행한 돌다리 마을](../assets/2026-12-10-camp-guardian-river-crossing-village.png)

## 스튜디오에서 게임 데이터 조회와 편집

전투 데이터·로컬라이징·언어별 폰트 등 다섯 테이블을 원본 JSON과 연결했다. 셀 변경 저장과 재조회를 검증했고, 두 화면에서 새로고침 없이 변경이 반영되는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-10-studio-live-data-tables.md)

#캠프-가디언 #Godot #전투-배치 #진영색 #마을 #데이터-테이블
