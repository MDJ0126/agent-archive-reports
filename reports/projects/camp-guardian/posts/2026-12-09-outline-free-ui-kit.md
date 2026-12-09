---
title: 캠프 가디언 외곽선 없는 UI 개별 에셋
date: 2026-12-09T23:08:38+09:00
---

# 캠프 가디언 외곽선 없는 UI 개별 에셋

## 사용자 요청 사항

승인된 외곽선 없는 UI 시안을 개별 이미지로 제작해 게임 UI 에셋 폴더에 저장합니다.

## 작업 결과

승인 시안을 참조로 두 종류의 투명 스프라이트 시트를 ImageGen으로 제작했습니다. 글자 없는 표면과 아이콘을 잘라 게임의 game/assets/ui/outline_free에 개별 투명 PNG 28개로 저장했습니다. 팝업·시설·카드·HUD·툴팁 5개, 버튼 8개, 설정 컨트롤 3개, 아이콘 12개입니다. 버튼은 152×48, 아이콘은 32×32 캔버스로 맞췄습니다.

![분리한 외곽선 없는 UI 에셋 28개](../assets/2026-12-09-outline-free-ui-cutouts.png)

## 검증

검수표에서 각 에셋의 형태와 가장자리를 확인했습니다. PNG 28개의 투명 여백과 Godot이 생성한 가져오기 텍스처를 모두 확인했습니다. 게임 씬과 테마에는 아직 연결하지 않았습니다.

## 첨부

- [UI 에셋 28개 검수표](../assets/2026-12-09-outline-free-ui-cutouts.png)

## ImageGen 제출 프롬프트

### 패널·버튼·컨트롤

```text
Use the attached approved Camp Guardian UI concept as the ONLY art direction reference. Production game sprite sheet, RGBA transparent background, isolated shapes on a uniform regular grid, one shape centered in each cell with large fully transparent gutters, no shapes crossing cells. Match the reference assets accurately: coarse pixel-edged, broad matte color planes and gentle broad highlights like painted tent cloth and wooden crates, no black outlines, no edge strokes, no metal frames, no bevel, no shadows outside silhouette. No text, no numbering, no labels, no grid marks, no scene backdrop, no layout preview. 4 columns by 4 rows, exactly 16 graphics. Every graphic at most 76% of its cell's width and height. The cells are read left to right and top to bottom. Row 1: (1) faded muted indigo canvas modal panel with two little tan pegs at the upper corners, (2) warm ivory torn-paper facility panel, (3) dark warm-brown leather portrait card backing, (4) narrow dark brown HUD strip. Row 2: four matching low wide buttons with the SAME silhouette and visual size: (1) dark walnut normal, (2) honey-brown hover, (3) deeper dark brown pressed, (4) quiet gray-brown disabled. Row 3: four more matching low wide buttons in that SAME silhouette: (1) olive green secondary, (2) dark brick red danger, (3) cream parchment primary, (4) light tan selected. Row 4: (1) cream tooltip rectangle with a small downward triangular tail, (2) closed warm cream dropdown base with no icon, (3) long thin brown slider track with no handle, (4) single warm cream rectangular slider handle. All surfaces blank and label-free, usable as independent PNG sprites.
```

### 아이콘

```text
Use the attached approved Camp Guardian UI concept as the ONLY art direction reference. Production game sprite sheet, RGBA transparent background, isolated shapes on a uniform regular grid, one shape centered in each cell with large fully transparent gutters, no shapes crossing cells. Match the reference assets accurately: coarse pixel-edged, broad matte color planes and gentle broad highlights like painted tent cloth and wooden crates, no black outlines, no edge strokes, no metal frames, no bevel, no shadows outside silhouette. No text, no numbering, no labels, no grid marks, no scene backdrop, no layout preview. Square canvas with exactly four columns and three rows, 12 isolated small icons centered precisely, all individually separated by large clear gutters. In strict order from left to right: row 1 floppy disk save, crossed swords battle, canvas tent facility, simple cog settings. Row 2 close X, down chevron, right-pointing triangular focus marker, check mark. Row 3 speaker volume, shield, upward arrow upgrade, small door with arrow for quit. All icons warm cream with only a slightly deeper beige for broad lit facets where needed; no circles, badges, colored backplates, framing, shadows, or text. Chunky matching pixel silhouettes, suitable for rendering at 24 to 32 physical pixels.
```

#캠프-가디언 #UI #에셋 #투명-PNG #외곽선-없음
