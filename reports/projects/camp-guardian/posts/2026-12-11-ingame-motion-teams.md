---
title: 캐릭터 전투 모션과 진영색 8종 점검
date: 2026-12-11T18:29:49+09:00
---

# 캐릭터 전투 모션과 진영색 8종 점검

## 사용자 요청 사항

모든 캐릭터의 인게임 모션을 슬롯별 GIF로 기록하고, 각 GIF에서 진영색 8종을 차례로 확인한다.

## 검증 방법

별도 Godot 인스턴스에서 실제 전투 캐릭터 프리팹을 인스턴스화했다. 게임의 CharacterMotion이 선택한 프레임, 발밑 정렬, 프리팹 배율과 FactorRef 셰이더 출력을 렌더링했다. 같은 방향과 위치에서 진영색만 바꿔 비교했고, 전투 AI 이동과 이펙트는 캡처하지 않았다. 피격은 전투 코드가 사용하는 앞 5프레임이다. GIF는 프레임별 팔레트 변화를 줄이기 위해 모션당 공통 팔레트를 썼다.

진영 순서 | 1P 빨강 (#805054) · 2P 파랑 (#45526A) · 3P 청록 (#4F756C) · 4P 보라 (#705978) · 5P 주황 (#986D49) · 6P 갈색 (#705746) · 7P 흰색 (#A7A9A0) · 8P 노랑 (#9A8A52)

## 점검 결과

전투 프리팹 5종의 6모션씩 총 30개 GIF를 기록했다. 각 프레임에서 동일 위치 8개 렌더링의 픽셀을 비교했다. 30개 모션의 225개 원본 재생 프레임 전체에서 8진영이 서로 구분됐다. 이동 5개도 같은 결과였다.

| 캐릭터 | 모션 | 런타임 프레임 | 구분되는 진영색 최솟값 | 빨강 출력에 남은 시안 계열 최대 픽셀 |
| --- | --- | ---: | ---: | ---: |
| 거대 망치병 | 대기 | 8 | 8/8 | 0 |
| 거대 망치병 | 이동 | 8 | 8/8 | 0 |
| 거대 망치병 | 공격 1 | 8 | 8/8 | 0 |
| 거대 망치병 | 공격 2 | 8 | 8/8 | 0 |
| 거대 망치병 | 피격 | 5 | 8/8 | 0 |
| 거대 망치병 | 다운 | 8 | 8/8 | 0 |
| 고블린 전사 | 대기 | 8 | 8/8 | 0 |
| 고블린 전사 | 이동 | 8 | 8/8 | 0 |
| 고블린 전사 | 공격 1 | 8 | 8/8 | 0 |
| 고블린 전사 | 공격 2 | 8 | 8/8 | 0 |
| 고블린 전사 | 피격 | 5 | 8/8 | 0 |
| 고블린 전사 | 다운 | 8 | 8/8 | 0 |
| 장도끼병 | 대기 | 8 | 8/8 | 0 |
| 장도끼병 | 이동 | 8 | 8/8 | 0 |
| 장도끼병 | 공격 1 | 8 | 8/8 | 0 |
| 장도끼병 | 공격 2 | 8 | 8/8 | 0 |
| 장도끼병 | 피격 | 5 | 8/8 | 0 |
| 장도끼병 | 다운 | 8 | 8/8 | 0 |
| 두건 창방패병 | 대기 | 8 | 8/8 | 0 |
| 두건 창방패병 | 이동 | 8 | 8/8 | 0 |
| 두건 창방패병 | 공격 1 | 8 | 8/8 | 0 |
| 두건 창방패병 | 공격 2 | 8 | 8/8 | 0 |
| 두건 창방패병 | 피격 | 5 | 8/8 | 0 |
| 두건 창방패병 | 다운 | 8 | 8/8 | 0 |
| 검방병 | 대기 | 8 | 8/8 | 0 |
| 검방병 | 이동 | 8 | 8/8 | 0 |
| 검방병 | 공격 1 | 8 | 8/8 | 0 |
| 검방병 | 공격 2 | 8 | 8/8 | 0 |
| 검방병 | 피격 | 5 | 8/8 | 0 |
| 검방병 | 다운 | 8 | 8/8 | 0 |

1P 빨강 출력에서는 시안 판정 조건(R ≤ 24, G·B ≥ 65, G와 B의 차이 ≤ 28)에 해당하는 픽셀이 검출되지 않았다. 이 조건은 시안 잔류를 확인하는 보조 검사다.

## 전투 연결 범위

- 전투 모션에서 읽지 않는 리소스는 거대 망치병 get-up-ready, 고블린 전사 attack-3, 고블린 전사 get-up-ready, 장도끼병 get-up-ready, 두건 창방패병 get-up-ready, 검방병 get-up-ready이다.
- 철갑 기병, 망치 돌격병, 고블린 투석병은 현재 전투 캐릭터 프리팹이 없어 GIF를 찍을 수 없다.

## 검방병

![검방병 대기](../assets/2026-12-11-ingame-motion-teams-roden-idle.gif)

![검방병 이동](../assets/2026-12-11-ingame-motion-teams-roden-move.gif)

![검방병 공격 1](../assets/2026-12-11-ingame-motion-teams-roden-attack-1.gif)

![검방병 공격 2](../assets/2026-12-11-ingame-motion-teams-roden-attack-2.gif)

![검방병 피격](../assets/2026-12-11-ingame-motion-teams-roden-hit-ready.gif)

![검방병 다운](../assets/2026-12-11-ingame-motion-teams-roden-death.gif)

## 장도끼병

![장도끼병 대기](../assets/2026-12-11-ingame-motion-teams-kael-idle.gif)

![장도끼병 이동](../assets/2026-12-11-ingame-motion-teams-kael-move.gif)

![장도끼병 공격 1](../assets/2026-12-11-ingame-motion-teams-kael-attack-1.gif)

![장도끼병 공격 2](../assets/2026-12-11-ingame-motion-teams-kael-attack-2.gif)

![장도끼병 피격](../assets/2026-12-11-ingame-motion-teams-kael-hit-ready.gif)

![장도끼병 다운](../assets/2026-12-11-ingame-motion-teams-kael-death.gif)

## 두건 창방패병

![두건 창방패병 대기](../assets/2026-12-11-ingame-motion-teams-roban-idle.gif)

![두건 창방패병 이동](../assets/2026-12-11-ingame-motion-teams-roban-move.gif)

![두건 창방패병 공격 1](../assets/2026-12-11-ingame-motion-teams-roban-attack-1.gif)

![두건 창방패병 공격 2](../assets/2026-12-11-ingame-motion-teams-roban-attack-2.gif)

![두건 창방패병 피격](../assets/2026-12-11-ingame-motion-teams-roban-hit-ready.gif)

![두건 창방패병 다운](../assets/2026-12-11-ingame-motion-teams-roban-death.gif)

## 거대 망치병

![거대 망치병 대기](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-idle.gif)

![거대 망치병 이동](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-move.gif)

![거대 망치병 공격 1](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-attack-1.gif)

![거대 망치병 공격 2](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-attack-2.gif)

![거대 망치병 피격](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-hit-ready.gif)

![거대 망치병 다운](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-death.gif)

## 고블린 전사

![고블린 전사 대기](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-idle.gif)

![고블린 전사 이동](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-move.gif)

![고블린 전사 공격 1](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-attack-1.gif)

![고블린 전사 공격 2](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-attack-2.gif)

![고블린 전사 피격](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-hit-ready.gif)

![고블린 전사 다운](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-death.gif)

## 첨부

- 검방병 · [대기](../assets/2026-12-11-ingame-motion-teams-roden-idle.gif) / [이동](../assets/2026-12-11-ingame-motion-teams-roden-move.gif) / [공격 1](../assets/2026-12-11-ingame-motion-teams-roden-attack-1.gif) / [공격 2](../assets/2026-12-11-ingame-motion-teams-roden-attack-2.gif) / [피격](../assets/2026-12-11-ingame-motion-teams-roden-hit-ready.gif) / [다운](../assets/2026-12-11-ingame-motion-teams-roden-death.gif)
- 장도끼병 · [대기](../assets/2026-12-11-ingame-motion-teams-kael-idle.gif) / [이동](../assets/2026-12-11-ingame-motion-teams-kael-move.gif) / [공격 1](../assets/2026-12-11-ingame-motion-teams-kael-attack-1.gif) / [공격 2](../assets/2026-12-11-ingame-motion-teams-kael-attack-2.gif) / [피격](../assets/2026-12-11-ingame-motion-teams-kael-hit-ready.gif) / [다운](../assets/2026-12-11-ingame-motion-teams-kael-death.gif)
- 두건 창방패병 · [대기](../assets/2026-12-11-ingame-motion-teams-roban-idle.gif) / [이동](../assets/2026-12-11-ingame-motion-teams-roban-move.gif) / [공격 1](../assets/2026-12-11-ingame-motion-teams-roban-attack-1.gif) / [공격 2](../assets/2026-12-11-ingame-motion-teams-roban-attack-2.gif) / [피격](../assets/2026-12-11-ingame-motion-teams-roban-hit-ready.gif) / [다운](../assets/2026-12-11-ingame-motion-teams-roban-death.gif)
- 거대 망치병 · [대기](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-idle.gif) / [이동](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-move.gif) / [공격 1](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-attack-1.gif) / [공격 2](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-attack-2.gif) / [피격](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-hit-ready.gif) / [다운](../assets/2026-12-11-ingame-motion-teams-giant-hammer-infantry-death.gif)
- 고블린 전사 · [대기](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-idle.gif) / [이동](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-move.gif) / [공격 1](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-attack-1.gif) / [공격 2](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-attack-2.gif) / [피격](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-hit-ready.gif) / [다운](../assets/2026-12-11-ingame-motion-teams-goblin-warrior-death.gif)

#캠프가디언 #Godot #진영색 #전투모션 #GIF
