---
title: 카드를 집으면 전투가 멈추고 대상을 조준할 수 있게 했다
date: 2026-12-09T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**전투에 지휘관 마나 구슬과 카드 손패를 적용했다. 카드를 집으면 전투 타이머와 유닛이 멈추고, 유효한 대상에 카드를 놓으면 마나를 사용한 뒤 전투가 재개된다.**

Godot에서 네 종류 카드의 사용·취소, 대상 강조와 마나 차감을 확인했다. 잘못된 위치에 놓거나 조준을 취소하면 마나가 소모되지 않는다. 출시용 실행 파일은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-09-live-battle-commander-hud.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-09-card-drag-stasis.md)

![아군에게 카드를 드래그해 조준하는 Godot 실행 화면](../assets/2026-12-09-camp-guardian-card-drag-stasis.gif)

## 게임 화면을 640×360으로 렌더링

시작 화면부터 마을과 전투까지 같은 640×360 뷰포트에서 렌더링하고 1080p 전체 화면에서는 최근접 필터로 3배 확대했다. 일반 실행에서 저장 기록 생성, 마을 입장, 전투 시작과 일시 정지·재개를 확인했다. 별도 시작 흐름 검사에서는 한국어 글꼴 문자 범위 항목이 실패했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-09-game-640x360-runtime.md)

## 숲속 야영지 재구성

숲터와 천막·망루를 새 도트로 교체하고, 시설을 선택하면 화면 오른쪽 아래에 정보가 표시되도록 했다. Godot에서 시설 클릭과 카메라 이동 경계, 활성 저장 슬롯 유지를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-09-village-rebuild.md)

![새 숲속 야영지 기본 화면](../assets/2026-12-09-camp-guardian-village-rebuild.png)

#캠프-가디언 #Godot #전투-HUD #카드-조준 #픽셀-렌더링 #야영지
