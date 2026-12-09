---
title: 캠프 가디언 외곽선 없는 UI 시안
date: 2026-12-09T23:00:17+09:00
---

# 캠프 가디언 외곽선 없는 UI 시안

## 사용자 요청 사항

마을 배경과 오브젝트의 화풍에 더 가깝고 외곽선 없는 UI 시안을 제작합니다.

## 작업 결과

ImageGen 내장 도구에 실제 마을과 전투 화면을 참조로 전달했습니다. 바랜 남색 천에 종료 팝업을 얹고, 나무색 및 밝은 천·종이 계열을 HUD와 시설 정보 패널에 사용했습니다. 버튼 상태는 색과 작은 표식으로 구별했습니다.

![외곽선 없는 공용 UI 시안](../assets/2026-12-09-ui-concept-outline-free.png)

## 검증

시안에서 패널과 버튼의 둘레 테두리가 사라졌고 한글 종료 문구가 표시됩니다. 전투 예시는 생성 과정에서 숲 배경으로 그려졌습니다. 실제 배율에서의 가독성과 조작은 Godot에서 검증하지 않았습니다.

## 첨부

- [외곽선 없는 시안 원본](../assets/2026-12-09-ui-concept-outline-free.png)

## ImageGen 제출 프롬프트

```text
Create a new 1536x1024 visual concept board for the original PC pixel-art game Camp Guardian. Input 1 is the actual in-game village screenshot. Preserve its warm ochre earth, quiet olive forest, terracotta and cream tents, tabards, rough wood supply crates, torches and campfire as the exact artistic reference. Input 2 is actual in-game combat: match the small sprites, palette, and torchlit stone, not its existing interface. A large village screenshot occupying the left two thirds shows a small centered quit dialog with exact Korean labels “게임을 종료할까요?”, “취소”, “나가기”, small save and action controls at the upper edges, and a small selected facility panel at the lower right. The right third compares the same controls, a very small combat HUD, a card, volume, and tooltip. The new style MUST be truly OUTLINE-FREE like the tent fabric and wooden props in the references: no black or dark rim around any shape, no hairline borders in any color, no bright stroke, no corner brackets, no metallic frame, no corner decorations, no bevel, no drop shadow or glow. Buttons and panels are direct clean material silhouettes defined by adjoining broad color planes. Keep edges crisp and stepped at the coarse pixel-art scale. The popup is a simple piece of worn, desaturated light indigo tent canvas, subtly painted in broad matte tones, with cream text and a tiny cloth tab only if necessary; keep blue muted enough to belong alongside the muted green tent. Cancel is a small olive-gray linen swatch. Exit is an unframed, readable muted brick-red fabric swatch. Use warm cream and wood-brown surfaces for other components as appropriate. Use minimal icon detail and broad warm directional color planes like the nearby crates, fabric and timber. All text is clean, high-contrast Korean pixel lettering. Show states with value or fill changes and focus with a small marker or inset symbol, never a focus perimeter stroke. The final look must feel like it is painted by the same artist as the game props. Avoid generalized fantasy ornament, dark metal, dashboard cards, grids, rounded pills and modern gloss.
```

#캠프-가디언 #UI #디자인-시안 #외곽선-없음 #마을
