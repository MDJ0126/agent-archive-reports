---
title: 제작대 캐릭터 모션별 8진영 비교
date: 2026-12-11T18:41:46+09:00
---

# 제작대 캐릭터 모션별 8진영 비교

## 사용자 요청 사항

인게임 보고서에서 빠진 캐릭터를 포함해 제작대 결과를 따로 비교하고, 철갑 기병의 진영색 잔류를 확인한다.

## 작업 결과

전투 프리팹이 없는 철갑 기병·망치 돌격병·고블린 투석병을 상단에 배치했다. 제작대 캐릭터 8종의 대표 도트와 등록 모션 51개를 스튜디오의 진영색 미리보기 함수로 렌더링했다. 등록 결과가 없는 슬롯은 이미지에 표시했다.

철갑 기병 모션 시트 5개에서 기존 시안 키에 닿은 청록색 주변 픽셀 579개를 같은 밝기의 시안 키로 바꿨다. 원인은 사이트와 게임의 염색 공식 차이가 아니라 생성 시트에서 기준을 벗어난 원본 픽셀이었다. 셰이더와 진영색 표는 그대로 사용했다.

## 검증

| 캐릭터 | 대표 도트 | 대기 | 이동 | 공격 1 | 공격 2 | 피격 | 다운 | 기상 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 철갑 기병 | 있음 | 8프레임 | 8프레임 | 미등록 | 미등록 | 8프레임 | 8프레임 | 8프레임 |
| 망치 돌격병 | 있음 | 8프레임 | 8프레임 | 미등록 | 미등록 | 8프레임 | 8프레임 | 8프레임 |
| 고블린 투석병 | 있음 | 8프레임 | 8프레임 | 8프레임 | 미등록 | 8프레임 | 8프레임 | 8프레임 |
| 검방병 | 있음 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 |
| 장도끼병 | 있음 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 |
| 두건 창방패병 | 있음 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 |
| 거대 망치병 | 있음 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 |
| 고블린 전사 | 있음 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 | 8프레임 |

대표 도트와 등록 모션의 모든 비교 프레임에서 8개 출력이 구분됐다.

## 대표 도트

![제작대 대표 도트 8진영 비교](../assets/2026-12-11-production-roster-team-motions-reference.png)

## 대기

![제작대 대기 8진영 비교](../assets/2026-12-11-production-roster-team-motions-idle.gif)

## 이동

![제작대 이동 8진영 비교](../assets/2026-12-11-production-roster-team-motions-move.gif)

## 공격 1

![제작대 공격 1 8진영 비교](../assets/2026-12-11-production-roster-team-motions-attack-1.gif)

## 공격 2

![제작대 공격 2 8진영 비교](../assets/2026-12-11-production-roster-team-motions-attack-2.gif)

## 피격

![제작대 피격 8진영 비교](../assets/2026-12-11-production-roster-team-motions-hit-ready.gif)

## 다운

![제작대 다운 8진영 비교](../assets/2026-12-11-production-roster-team-motions-death.gif)

## 기상

![제작대 기상 8진영 비교](../assets/2026-12-11-production-roster-team-motions-get-up-ready.gif)

## 첨부

- [대표 도트](../assets/2026-12-11-production-roster-team-motions-reference.png)
- [대기](../assets/2026-12-11-production-roster-team-motions-idle.gif)
- [이동](../assets/2026-12-11-production-roster-team-motions-move.gif)
- [공격 1](../assets/2026-12-11-production-roster-team-motions-attack-1.gif)
- [공격 2](../assets/2026-12-11-production-roster-team-motions-attack-2.gif)
- [피격](../assets/2026-12-11-production-roster-team-motions-hit-ready.gif)
- [다운](../assets/2026-12-11-production-roster-team-motions-death.gif)
- [기상](../assets/2026-12-11-production-roster-team-motions-get-up-ready.gif)

#캠프가디언 #제작대 #진영색 #모션
