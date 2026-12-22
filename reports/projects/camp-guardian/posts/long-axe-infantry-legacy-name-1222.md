---
title: 장도끼병에 남은 카엘 이름과 전투 참조 확인
date: 2026-12-22T21:20:01+09:00
---

# 장도끼병에 남은 카엘 이름과 전투 참조 확인

## 사용자 요청 사항

스킬 제작 예시에서 옛 이름 카엘이 나온 이유와 현재 프로젝트에서 이 이름을 쓰는 위치를 확인했습니다.

## 작업 결과

![카엘 폴더에 있는 장도끼병 대표 도트](../assets/long-axe-infantry-legacy-name-1222.png)

앞선 예시를 작성하면서 제작대 폴더명 카엘을 캐릭터 이름으로 잘못 사용했습니다. 현재 게임에서 표시하는 이름은 장도끼병입니다.

| 용도 | 값 | 확인 위치 |
| --- | --- | --- |
| 한국어 표시명 | 장도끼병 | assets/data/localization/ko.runelocale |
| 제작대 폴더명 | 카엘 | assets/art/제작대 및 authoring/art/제작대 |
| 캐릭터 ID | kael | character.runeprint와 assets/data/expedition/character.runetable |
| 제작 ID | mercenary_2 | assets/Project-Guide.md와 캐릭터별 RunePrint |
| 능력치 키 | kael-base | assets/data/expedition/status.xlsx |

## 검증

프로젝트 가이드 34행과 RunePrint의 이름, ID, 모션 경로를 대조했습니다. src/game.rs의 기본 순서와 src/sim.rs의 소환 처리에서 kael을 직접 조회합니다. 전투 행동 설정에도 같은 키가 있고 runekra.build.json은 카엘 폴더의 캐릭터와 모션 경로를 사용합니다. 이름을 정리하려면 이 참조를 함께 고려해야 합니다.

소스와 데이터만 조회했습니다. 게임 파일 변경, 빌드, 플레이 및 PixelLab 요청은 진행하지 않았습니다.

## 첨부

- [장도끼병 대표 도트 원본](../assets/long-axe-infantry-legacy-name-1222.png)

#장도끼병 #카엘 #캐릭터ID #제작대 #RunePrint
