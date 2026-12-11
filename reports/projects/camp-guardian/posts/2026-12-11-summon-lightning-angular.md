---
title: 굵은 주 줄기와 갈라지는 가지의 흰색 소환 번개
date: 2026-12-11T15:16:17+09:00
---

# 굵은 주 줄기와 갈라지는 가지의 흰색 소환 번개

## 사용자 요청 사항

가늘고 물줄기처럼 보이는 소환 번개를 역동적인 낙뢰 형태로 바꾼다.

## 작업 결과

내장 ImageGen으로 굵고 각지게 꺾이는 주 줄기, 좌우로 뻗는 가지, 발밑 전기 파편을 가진 16프레임을 새로 만들었다. 첫 낙뢰 뒤에는 번개 경로와 가지가 바뀌고, 이후 끊어진 조각이 사라진다. 게임 시트는 순백색과 투명 픽셀만 사용하며, 프레임 크기 160×336픽셀과 0.80초 재생 시간을 적용한다.

![실제 전투에서 재생한 흰색 낙뢰](../assets/2026-12-11-summon-lightning-angular.gif)

## 검증

게임 전투 뷰포트에서 지정 좌표 소환을 실행해 번개가 화면 상단에 닿는 순간 캐릭터가 나타나고, 전투 합류 뒤 잔광이 사라지는 것을 확인했다.

![ImageGen 원본 16프레임](../assets/2026-12-11-summon-lightning-angular-source.png)

## 첨부

- [실제 전투 재생 GIF](../assets/2026-12-11-summon-lightning-angular.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-summon-lightning-angular-source.png)

## ImageGen에 제출한 프롬프트

```text
Create a NEW 16-frame sprite sheet of a violent-looking fantasy LIGHTNING STRIKE visual effect for a 2D pixel-art game. Draw only pure white (#FFFFFF) opaque pixels on true transparent alpha, with no borders, dark outlines, colored rims, bloom, gradients, soft edges, or background. It should read as lightning instantly: extremely sharp zigzag elbows, short straight diagonal segments, uneven tapered thickness, and multiple angular fork branches shooting far left and right. Think slanted jagged white shards and cut-paper angular cracks. Absolutely no smooth wiggles, flowing streams, ribbon curves, monoline tracing, or vertical light pillars. Make the main channel on impact visibly substantial, not a hairline.

Exactly sixteen distinct cells: FOUR COLUMNS and FOUR ROWS, perfectly regular grid without visible borders, row-major chronological reading. Make the overall canvas portrait: each individual cell is tall and narrow and contains one frame. All cells share the exact same horizontal center and a ground pivot at about 87% of cell height. Wide, angular white ground starburst with chipped white sparks in the hit frames. Upper parts of the full strikes originate at the exact top of their cell and hit the fixed centered foot point; ample transparent gutters on the sides. Use hard, stepped pixel art shapes.

ROW 1: frame 1 tiny upper leader; frame 2 longer diagonal branching leader; frame 3 a very forceful full strike, thick tapered white main zigzag with 3 wide split branches and sharp ground impact; frame 4 a different full-height return strike, offset forks and broad striking ground starburst.
ROW 2: frame 5 another full-height strong crooked channel with a bent alternate route; frame 6 broken midair channels plus a bursting ground fork; frame 7 three angular detached lightning fragments falling away; frame 8 short ground branches and larger outward sparks.
ROW 3: frames 9–12 the same location settles through progressively smaller fragmented sharp arcs and outward jumping sparks, varied geometry in each frame.
ROW 4: frames 13–16 progressively fewer stray small pixel sparks, culminating in one small visible point at the fixed base.
No captions, numbers, scene, silhouettes, characters, or duplicate cells.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 주 줄기와 가지가 바뀌는 새 흰색 소환 번개를 기록한다.
-->

#캠프-가디언 #전투 #소환 #번개 #ImageGen
