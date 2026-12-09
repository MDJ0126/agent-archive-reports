---
title: Godot 게임을 C#으로 전환하고 야영지와 자동 전투를 연결했다
date: 2026-12-08T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**Godot 게임 스크립트 17개를 C#으로 전환했다. 저장 슬롯에서 밤 야영지에 들어가 건물을 선택하고 전투에 진입할 수 있게 했다.**

C# 빌드와 Godot 검증에서 저장 생성·재개, 마을 입력과 전투 진입을 확인했다. 데모와 정식판 내보내기는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-08-godot-csharp-migration.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-08-night-village.md)
![지휘 천막을 선택한 밤 야영지](../assets/2026-12-08-camp-guardian-night-village.png)

## 기사 둘과 고블린 다섯의 자동 전투

카엘과 로웬을 고블린 전사 다섯 마리와 배치했다. 휘두르기 공격이 전방의 여러 적에게 적중하도록 했고 피해량과 타격 효과를 표시했다. Godot에서 승패 표시, 사거리와 후방 판정, 여러 적에게 적중했을 때 마나가 한 번 증가하는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-08-battle-two-knights-five-goblins.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-08-battle-sweep-feedback.md)
![전방 범위 공격과 타격 표시](../assets/2026-12-08-camp-guardian-battle-sweep-feedback.gif)

## 제작대 모션을 게임 에셋에 적용

제작대에서 현재 등록된 모션을 게임 에셋으로 갱신할 수 있게 했다. 네 캐릭터의 모션 슬롯 28개를 반영하고 전투에서 대기·이동·공격과 피격 반응을 검증했다. 기상 모션은 에셋으로 보관했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-08-workbench-motion-assets.md)

#캠프-가디언 #Godot #CSharp #야영지 #자동-전투 #캐릭터-제작
