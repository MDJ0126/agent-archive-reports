---
title: 캠프 가디언 공용 UI 디자인 시안 3종
date: 2026-12-09T22:27:09+09:00
---

# 캠프 가디언 공용 UI 디자인 시안 3종

## 사용자 요청 사항

캠프 가디언의 배경과 분위기에 어울리는 팝업, 버튼, HUD와 공용 UI 디자인 시안을 비교합니다.

## 작업 결과

Godot의 현재 마을·전투 캡처를 ImageGen 내장 도구의 참조로 사용했습니다. 각 시안에 종료 팝업, 마을 HUD와 시설 정보, 전투 HUD, 버튼 6개 상태, 드롭다운, 슬라이더, 저장 슬롯, 툴팁과 카드를 배치했습니다.

### 1. 천막 장비

올리브색 천, 나무 단추, 황동 모서리로 마을의 천막과 보급 장비에 맞췄습니다. 어두운 패널과 크림색 글자 조합은 밝은 흙바닥에서도 읽힙니다.

![천막 장비 UI 시안](../assets/2026-12-09-ui-concept-field.png)

### 2. 불씨 철판

숯빛 철판에 구리색 모서리와 호박색 포커스를 얹었습니다. 횃불이 있는 전투 씬에 어울리고, 여러 버튼이 붙는 곳에서 선택 상태가 선명합니다.

![불씨 철판 UI 시안](../assets/2026-12-09-ui-concept-ember.png)

### 3. 야전 지도

밝은 종이, 잉크색 글자와 올리브색 단추를 썼습니다. 저장 슬롯, 설정, 시설 설명처럼 문구를 읽는 화면에 적합하며, 전투에서는 밝은 면적을 줄일 여지가 있습니다.

![야전 지도 UI 시안](../assets/2026-12-09-ui-concept-map.png)

## 검증

세 시안을 시각 검토해 한글 종료 문구, 일반·위험 버튼, 각 화면의 정보 밀도를 비교했습니다. 생성 이미지 속 아이콘과 문구 일부는 스타일 비교용 예시입니다. Godot 입력, 글자 크기, UI 배율은 시안 단계에서 검증하지 않았습니다.

## 첨부

- [천막 장비 원본 PNG](../assets/2026-12-09-ui-concept-field.png)
- [불씨 철판 원본 PNG](../assets/2026-12-09-ui-concept-ember.png)
- [야전 지도 원본 PNG](../assets/2026-12-09-ui-concept-map.png)

## ImageGen에 제출한 프롬프트

### 천막 장비

```text
Create one polished visual design concept board for the PC pixel-art game Camp Guardian, at 1536x1024 landscape. Input 1 is the actual village scene: use its tree line, ochre clearing, red and cream canvas tents, torch glow and campfire as the backdrop for the main example. Input 2 is actual combat art: keep its torchlit masonry and small sprites for a tiny combat HUD preview. Replace the existing UI styling in the references. Board layout: the large left 68% is an in-game village mockup with sparse save-slot chip top left, compact action buttons top right, facility detail small bottom right, and one centered compact exit confirmation dialog with copy exactly “게임을 종료할까요?”, “취소”, “나가기”. Keep the game world legible around the dialog. Right 32% is a clean compact UI component specimen for the same skin: one small battle screenshot crop with restyled turn/HP/card strip, a button system row showing distinct normal, hover, pressed, keyboard focus, disabled, and danger states, and examples of a compact dropdown, volume slider, selected save slot, tooltip and card. Give each board the same density, usability and hierarchy. Wide layout, precise hard pixel edges, coarse pixel illustration but readable 16–22px-equivalent bold Korean game typography and large usable target sizes. Flat local color areas, 1–2 pixel strokes, restrained detailing, no ornamental borders at the outer board, no text-heavy presentation filler, no branding, no watermarks. Minimal Korean text beyond the exact dialog copy; symbols and clearly distinct visual states suffice. This is a visual mockup, no implementation code. Style direction FIELD KIT. Use olive-gray canvas, parchment labels, stitched functional hems only at corners, dark walnut secondary buttons, moss-green action buttons, deep oxblood danger accents. Warm ivory type on deep pine. Small tent and supply icons. A flat, lightweight military field kit, warm and matte. Avoid bright yellows, rolled scrolls, and heavy wood texture.
```

### 불씨 철판

```text
Create one polished visual design concept board for the PC pixel-art game Camp Guardian, at 1536x1024 landscape. Input 1 is the actual village scene: use its tree line, ochre clearing, red and cream canvas tents, torch glow and campfire as the backdrop for the main example. Input 2 is actual combat art: keep its torchlit masonry and small sprites for a tiny combat HUD preview. Replace the existing UI styling in the references. Board layout: the large left 68% is an in-game village mockup with sparse save-slot chip top left, compact action buttons top right, facility detail small bottom right, and one centered compact exit confirmation dialog with copy exactly “게임을 종료할까요?”, “취소”, “나가기”. Keep the game world legible around the dialog. Right 32% is a clean compact UI component specimen for the same skin: one small battle screenshot crop with restyled turn/HP/card strip, a button system row showing distinct normal, hover, pressed, keyboard focus, disabled, and danger states, and examples of a compact dropdown, volume slider, selected save slot, tooltip and card. Give each board the same density, usability and hierarchy. Wide layout, precise hard pixel edges, coarse pixel illustration but readable 16–22px-equivalent bold Korean game typography and large usable target sizes. Flat local color areas, 1–2 pixel strokes, restrained detailing, no ornamental borders at the outer board, no text-heavy presentation filler, no branding, no watermarks. Minimal Korean text beyond the exact dialog copy; symbols and clearly distinct visual states suffice. This is a visual mockup, no implementation code. Style direction EMBER FORGE. Use near-black warm charcoal, muted hammered iron flat faces, angular cut pixel corners, thin ember-copper glints, amber focus, dark brick red danger. Dense dark surfaces with sparse firelight highlights. Battle icons use simple shield and sword silhouettes. Avoid magic glows, generic gold fantasy filigree, and shiny chrome.
```

### 야전 지도

```text
Create one polished visual design concept board for the PC pixel-art game Camp Guardian, at 1536x1024 landscape. Input 1 is the actual village scene: use its tree line, ochre clearing, red and cream canvas tents, torch glow and campfire as the backdrop for the main example. Input 2 is actual combat art: keep its torchlit masonry and small sprites for a tiny combat HUD preview. Replace the existing UI styling in the references. Board layout: the large left 68% is an in-game village mockup with sparse save-slot chip top left, compact action buttons top right, facility detail small bottom right, and one centered compact exit confirmation dialog with copy exactly “게임을 종료할까요?”, “취소”, “나가기”. Keep the game world legible around the dialog. Right 32% is a clean compact UI component specimen for the same skin: one small battle screenshot crop with restyled turn/HP/card strip, a button system row showing distinct normal, hover, pressed, keyboard focus, disabled, and danger states, and examples of a compact dropdown, volume slider, selected save slot, tooltip and card. Give each board the same density, usability and hierarchy. Wide layout, precise hard pixel edges, coarse pixel illustration but readable 16–22px-equivalent bold Korean game typography and large usable target sizes. Flat local color areas, 1–2 pixel strokes, restrained detailing, no ornamental borders at the outer board, no text-heavy presentation filler, no branding, no watermarks. Minimal Korean text beyond the exact dialog copy; symbols and clearly distinct visual states suffice. This is a visual mockup, no implementation code. Style direction SCOUT MAP. Use warm sand parchment, deep ink-brown typography, restrained sage map marks, rust wax-seal accents only for destructive actions, short stitched leather tabs and stepped dark ink strokes. Quiet handmade map and field journal feeling with clean modern controls. Use distinct sage primary fill and cream outline secondary fill. Avoid aged stains, illegible cursive, curlicues and rolled scrolls.
```

#캠프-가디언 #UI #디자인-시안 #픽셀-아트 #팝업 #버튼
