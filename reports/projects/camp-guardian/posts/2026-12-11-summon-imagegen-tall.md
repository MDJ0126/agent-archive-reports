---
title: 전장 톤에 맞춘 두 배 높이 소환 빛기둥
date: 2026-12-11T15:00:01+09:00
---

# 전장 톤에 맞춘 두 배 높이 소환 빛기둥

## 사용자 요청 사항

ImageGen 소환 이펙트의 색감을 전장에 맞추고 세로 높이를 현재의 두 배로 늘린다.

## 작업 결과

기존 시트와 전장 화면을 참조해 내장 ImageGen으로 8프레임을 다시 생성했다. 밝은 금색을 탁한 아이보리와 묵은 황토색 중심으로 바꾸고, 캐릭터를 밝히는 색의 강도도 낮췄다. 프레임을 발밑 피벗 기준으로 정리했다. 최고점의 강한 알파 영역은 이전 174×178픽셀에서 174×356픽셀로 바뀌었다.

![전장에서 재생한 두 배 높이 소환 이펙트](../assets/2026-12-11-summon-imagegen-tall.gif)

## 검증

실제 게임 전투 뷰포트에서 카드와 양 진영의 소환을 재생했다. 지정 좌표에서의 등장과 충돌 복구, Y 정렬을 유지했다. .NET 빌드와 전투 소환 검증이 통과했다.

![ImageGen 원본](../assets/2026-12-11-summon-imagegen-tall-source.png)

## 첨부

- [전투 재생 GIF](../assets/2026-12-11-summon-imagegen-tall.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-summon-imagegen-tall-source.png)

## ImageGen에 제출한 프롬프트

```text
Revise the first reference, an eight-frame summoning sprite sheet, into a new style-matched version for the 2D pixel-art battlefield in the second reference. Use the second reference only as the authority on pixel density and muted earthy color. Keep the same dramatic animation phases, exact four columns and two rows, eight frames in row-major order, a single consistent foot pivot per cell, genuine transparent alpha, and no figures, scenery, borders, or labels. Use a near-square overall sheet so every individual cell is distinctly tall and narrow and every frame is completely contained within its cell, with clean invisible margins.

Change the art substantially: about TWICE AS TALL vertically from the ground pivot as the original, same horizontal footprint, never crop the beam tip. At peak the beam rises as a very tall narrow broken shaft with tapering stepped edges, a few elongated strands and separated rectangular motes, over a thin foreshortened ground seal. The flying sparks and fanned rays must climb with the column. The ground seal sits near the bottom of each cell, at about 88% height. Keep the ground seal's width comparable to the brightest path of the column and keep the same center in all cells. Frames 1-2 begin at the ground and shoot up, 3 is the tall peak, 4 holds with fragments, 5-6 dissolve upwards, 7-8 retain just sparse motes. Keep the beam shape coherent across the sequence.

Match the game's muted warm pixel art: opaque, visibly square pixel clusters organized into 4 or 5 simple flat value bands, analogous to the stone and warm fabrics of the reference game. Palette limited to parchment ivory #e6d9b4, muted old gold #baa275, dusty ochre #9d8055, and light ash-tan #cbbc98. The lightest ivory is a small accent. Avoid pure white, candy yellow, saturated orange and red, metallic reflections, glittery bokeh, smooth gradients, soft glow or bloom, and fake black/checkerboard backgrounds. Use clean transparency around the isolated effect. This is a bitmap VFX sprite sheet, not an illustration.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 소환 이펙트의 색감 변경과 세로 높이 검증을 기록한다.
-->

#캠프-가디언 #전투 #소환 #ImageGen #이펙트
