---
title: 전투 중 아군을 드래그로 선택하고 이동과 집중 공격을 명령할 수 있게 했다
date: 2026-12-13T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**드래그 상자로 아군을 선택하고 지면 우클릭으로 대형 이동, 적 우클릭으로 집중 공격을 지시할 수 있게 했다. Godot에서 여러 아군이 각 목적지로 움직이고 집중 공격 대상이 피해를 받는 것을 확인했다.**

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-13-rts-battle-controls.md)

![전투 중 드래그 상자로 아군을 선택하는 장면](../assets/2026-12-13-camp-guardian-rts-battle-selection.png)

## 저장 슬롯별 전투 카드 편성

마을에서 전투 카드 네 장을 편성해 저장 슬롯별로 보관한다. Godot에서 카드 교체와 슬롯 맞바꾸기, 전투의 Q·W·E·R 사용과 카드 사용 후 슬롯 유지를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-13-battle-card-loadout.md)

## 전투 피격과 선택 표시

최대 체력의 10% 이상이 한 번에 줄면 피격 모션과 밀림을 적용하고, 가벼운 적중에도 짧은 점멸과 흔들림을 주도록 했다. 로컬 작업 기록에서 C# 빌드와 Godot 헤드리스 피격 검사 22개 통과를 확인했다. 전체 전투와 실제 화면의 피격 색상은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-13-battle-hit-feedback.md)

선택과 호버 외곽선을 화면 기준 1픽셀로 그리는 계산을 공용 셰이더로 분리했다. 로컬 작업 기록에서 실제 하이라이트 경로로 촬영한 대기 화면을 확인했다.

![캐릭터 선택 하이라이트 검증 화면](../assets/2026-12-13-camp-guardian-screen-pixel-highlight.png)

#캠프-가디언 #Godot #전투 #카드

