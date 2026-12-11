---
title: 흰색과 파란색 소환 번개 16프레임
date: 2026-12-11T15:08:29+09:00
---

# 흰색과 파란색 소환 번개 16프레임

## 사용자 요청 사항

소환 번개에 16프레임을 사용하고 파란색과 흰색으로 제작한다. 프레임의 픽셀 크기를 알려준다.

## 작업 결과

내장 ImageGen으로 흰색 중심과 파란 가장자리를 가진 16프레임을 생성했다. 게임용 프레임은 160×336픽셀이며 4×4 시트는 640×1,344픽셀이다. 낙뢰는 화면 상단에서 선택 좌표까지 이어진다. 캐릭터는 기존처럼 약 0.075초에 나타나며 0.46초에 충돌과 교전에 등록된다. 번개와 잔광의 재생 시간은 0.80초다.

![실제 전투의 파란색과 흰색 소환 번개](../assets/2026-12-11-summon-lightning-blue.gif)

## 검증

실제 게임 전투 뷰포트에서 지정 위치로 소환했다. 등장 시 번개가 화면 최상단까지 그려지고, 캐릭터가 전투에 합류한 뒤에도 지정 좌표에 잔광이 잠시 남았다가 제거되는 것을 확인했다.

![ImageGen 16프레임 원본](../assets/2026-12-11-summon-lightning-blue-source.png)

## 첨부

- [실제 전투 재생 GIF](../assets/2026-12-11-summon-lightning-blue.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-summon-lightning-blue-source.png)

## ImageGen에 제출한 프롬프트

```text
Create a NEW 16-frame transparent pixel-art VFX spritesheet for a blue-and-white summoning lightning strike, using the attached eight-frame lightning sheet only as the reference for the jagged lightning shape, exact ground impact pivot, and pixel style. The new output MUST have exactly FOUR columns and FOUR rows, 16 equal tall rectangular cells, ordered left-to-right then top-to-bottom, perfectly even gutters on true transparency. A portrait overall canvas suits the four rows of tall cells. Align every strike to the same pivot at its cell's horizontal center and 88% of cell height. Draw sprites only, without text, numbers, borders, background, characters, or props.

Color palette is luminous near-white core, light icy blue, sky blue, and a small amount of deeper azure outlining the electricity. Absolutely no yellow, tan, gold, or brown. Crisp blocky pixel silhouette and discrete opaque colors with transparent negative space. No airbrushed glow or background. The lightning is angular with sharp zigzags and tapered branches, jagged not a vertical flame or thick pillar. Full-height strikes begin at the top margin and hit the center of a low branching white-blue starburst on the ground.

Frame sequence (keep all 16 stages distinct): ROW 1: 1 tiny sky spark and separate faint ground point, 2 growing descending thin leader still separated from ground, 3 brightest connected full-height bolt with broad icy white-blue ground burst, 4 second slightly different full-height fork with obvious white core and spreading burst. ROW 2: 5 full-height thinner return stroke, 6 breaking middle channels, 7 lower-third arcs and glowing flat ground star, 8 ground star expanding and splitting. ROW 3: 9 two low lateral arcs, 10 lower branching discharge and fine sparks, 11 broken ground arcs and scattered blue motes, 12 several isolated blue-white motes. ROW 4: 13 faint four small low sparks, 14 three fading sparks, 15 two smaller fading sparks, 16 one almost gone spark. Maintain a single stationary ground impact point in all cells. The first two full-height strike frames must make the top-to-ground connection unmistakable. Do not put any content across cell boundaries.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 파란색과 흰색 소환 번개의 프레임 규격과 전투 재생을 기록한다.
-->

#캠프-가디언 #전투 #소환 #번개 #ImageGen
