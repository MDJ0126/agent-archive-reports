---
title: 화면 위에서 내려오는 흰 빛줄기 소환
date: 2026-12-11T15:21:44+09:00
---

# 화면 위에서 내려오는 흰 빛줄기 소환

## 사용자 요청 사항

소환 연출을 화면 위에서 내려오는 빛줄기로 바꿔 본다.

## 작업 결과

내장 ImageGen으로 수직 흰 빛줄기, 낮은 발밑 섬광과 위로 사라지는 입자를 16프레임으로 만들었다. 프레임 크기는 160×336픽셀이고 연출은 0.8초다. 지정한 발밑 좌표에서 빛이 바닥에 닿을 때 캐릭터가 나타나며, 게임의 전투 등록 시간과 Y 정렬을 유지했다.

![실제 전투의 흰 빛줄기 소환](../assets/2026-12-11-summon-ray-white.gif)

## 검증

실제 게임 전투 뷰포트에서 소환 카드와 양쪽 진영의 증원을 재생했다. 화면 상단의 빛과 캐릭터 출현 타이밍을 확인하고, 연출이 진행되는 동안 지정 좌표를 유지하며 전투 합류 뒤 빛이 사라지는 것을 확인했다.

![ImageGen 원본](../assets/2026-12-11-summon-ray-white-source.png)

## 첨부

- [실제 전투 재생 GIF](../assets/2026-12-11-summon-ray-white.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-summon-ray-white-source.png)

## ImageGen에 제출한 프롬프트

```text
Generate a NEW transparent 16-frame pixel-art animation sprite sheet for a fantasy unit materializing in a STRAIGHT WHITE SHAFT OF LIGHT from the top of the screen to the ground. The attached Camp Guardian screenshot is the style reference for crisp pixels and low visual clutter only, never a background to reproduce. True transparent alpha, only a warm-neutral white light effect on the export. No figures, terrain, stars with outlines, letters, grid markings, ceiling opening, clouds, lightning, branches, forks, zigzag or arc-shaped strokes.

Exactly 16 distinct cells arranged as an evenly spaced 4 columns by 4 rows grid (portrait overall canvas, each individual cell tall). All frames have the same horizontal center and the same ground pivot at about 91% of cell height, with visibly transparent gutters. Emphasize a simple, quiet vertical shape. At peak a single narrow pillar of luminous white straight light enters from the top boundary of its cell, narrows slightly toward its central ground pivot, and creates a clean low white oval foot flash. The whole visible pillar width should be only about a quarter of its tall cell's width, with the foot flash a little wider. Use two or three crisp flat white-opacity bands and small square white motes drifting directly upward, no brown, yellow, gold, blue or colored glow. Do not simulate gradients; use clean hard stepped pixels. Main beam must enter the top boundary in full-length frames, not have a point or cap at the top.

Row 1: (1) tiny focused seed on the ground, (2) shaft extends downward with a small ground glint, (3) luminous full-height peak shaft + bright low oval splash, (4) full-height shaft slightly narrower, foot flash expands. Row 2: (5–8) shaft rapidly narrows to one thread of light, foot flash thins, and small rectangular motes begin to rise. Row 3: (9–12) broken vertical bars lift and individually disappear above a fading small footprint; no broad column remains. Row 4: (13–16) sparse tiny residual white motes fading out at the same position. Preserve a single exact foot pivot, one clearly separate effect in every cell, and matching character-scale pixel density throughout.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 흰 빛줄기 소환의 ImageGen 제작과 전투 검증을 기록한다.
-->

#캠프-가디언 #전투 #소환 #빛줄기 #ImageGen
