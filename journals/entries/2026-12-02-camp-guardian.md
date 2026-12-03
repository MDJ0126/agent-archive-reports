---
title: 제작대에서 도트를 나란히 놓고 크기와 방향을 비교할 수 있게 했다
date: 2026-12-02T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**캐릭터 제작대에 도트 비교 모달을 추가했다. 여러 도트를 한 화면에서 확대하고 픽셀 눈금과 기준선으로 비교할 수 있게 했다.**

비교 슬롯은 라이브러리에서 직접 추가하고 여러 줄로 배열할 수 있게 했다. 이미지마다 좌우 반전을 적용하고, 교체할 때는 파일 선택창에서 현재 파일에 초점을 맞췄다. 로컬 Chrome에서 이미지별 반전과 키보드 조작, 확대 미니맵의 방향을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-sprite-comparison-flip.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-sprite-comparison-persist-replace.md)

![두 도트 중 왼쪽 도트만 좌우 반전하는 화면](../assets/2026-12-02-camp-guardian-sprite-comparison-flip.gif)

## 대표 도트의 발 기준선 정렬

활성 캐릭터 대표 도트 8개를 확인하고 하단 투명 여백을 0픽셀로 맞췄다. 원본 그림의 픽셀이 유지되는 것을 확인했다. 별도로 브람의 확대와 루아의 축소 후보도 비교했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-active-character-dot-baseline.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-bram-110-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-lua-height-095.md)

![제작대에서 대표 도트 발 위치를 확인한 화면](../assets/2026-12-02-camp-guardian-active-character-dot-baseline.png)

## 몬스터 시안도와 제작 등록

몬스터 시안도는 한 장에 정면과 측면 전신을 담도록 요청 양식을 변경했다. 제작대에는 고블린 궁수를 등록하고 그라벤트의 정면·측면 시안도를 올렸다. 드룩하르 요청 상세에서 몬스터용 지시가 적용되는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-monster-concept-views.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-goblin-archer-production-927a5e1b.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-gravent-front-side-concept-298a4795.md)

## 지휘관의 전투 마나 회복

지휘관이 기본 공격으로 몬스터를 맞히면 마나를 10, 치명타를 내면 20 회복하게 했다. 전투 중에는 초당 2씩 회복하며 0에서 시작해 최대 100까지 쌓인다. Godot 헤드리스 전투에서 적중, 치명타, 초당 회복, 최대치와 스킬 소비를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-captain-critical-mana-recovery.md)

## 대시보드 파일 로컬 저장

대시보드에서 문서와 제작 자료를 저장할 때 파일만 기록하도록 바꿨다. Git 작업은 수동 버튼으로 실행할 수 있다. 임시 저장소에서 문서 저장과 캐릭터 이름 변경이 반영되고 HEAD와 스테이징이 유지되는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-02-dashboard-local-file-saves.md)

#캠프-가디언 #캐릭터-제작 #도트-비교 #마나-회복 #대시보드 #로컬-저장
