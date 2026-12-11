---
title: ImageGen 사망 연기 교체
date: 2026-12-11T14:28:54+09:00
---

# ImageGen 사망 연기 교체

## 사용자 요청 사항

동글동글한 기존 사망 연기를 ImageGen으로 다시 제작한다.

## 작업 결과

내장 ImageGen으로 투명한 연기 8프레임을 제작했다. 검은 연기가 낮게 확장하고, 가장 큰 프레임 이후 가닥으로 갈라져 위로 흩어진다. 원본을 최근접으로 맞춰 피벗 (36, 44)의 72×52픽셀 프레임으로 정리했다. 최대 연기 폭은 원본 64픽셀이며, 게임에서는 캐릭터 원본 폭보다 32픽셀 크게 표시하는 기존 배율을 적용한다.

![실제 전투에서 재생한 ImageGen 연기](../assets/2026-12-11-death-smoke-imagegen.gif)

## 검증

아군과 적군 고블린이 연기 최대 프레임에 사라지고 연기는 이어서 재생되는 것을 확인했다. 화면 앞쪽 캐릭터가 더 뒤의 연기를 가리는 Y 정렬도 확인했다.

![ImageGen 원본 스프라이트 시트](../assets/2026-12-11-death-smoke-imagegen-source.png)

## 첨부

- [전투 재생 GIF](../assets/2026-12-11-death-smoke-imagegen.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-death-smoke-imagegen-source.png)

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: ImageGen 사망 연기 원본과 게임 적용 및 검증을 기록한다.
-->



## ImageGen에 제출한 프롬프트

```text
Create a new transparent pixel-art combat VFX spritesheet for Camp Guardian. The attached battle screenshot is a style reference for pixel scale, warm muted colors and readable flat color masses only. Draw only the effect on the sheet, with genuine alpha transparency.

Exactly eight sequential frames in a perfectly regular 4 columns by 2 rows grid, row-major reading order. Each cell is the same size, with a consistent ground contact pivot at horizontal center and about 75% of cell height, and clear transparent gutters. Each cell contains only one animation stage of the same soot-black death smoke, from a flattened burst at the ground, through a broad peak in frame 4 hiding a fallen character, to disintegrating wisp fragments in frame 8. Sequence: 1 small low sideways soot burst, 2 spreads along ground, 3 thickening asymmetric plume, 4 widest dark opaque peak almost twice as wide as tall, 5 top pulled upward into hooked ribbons, 6 ragged openings cut through, 7 a few tapered gray-black scraps float diagonally up, 8 tiny nearly gone fragments. The form should move coherently and retain one foot pivot. The peak is a low ragged bank with stepped silhouettes, slanted torn edges, tapered strips, and a few uneven negative-space cuts high up. Flat warm charcoal and ash colors, roughly three discrete tones, no external ink outline, crisp large pixel clusters readable when the cloud itself is 64 pixels wide, no smooth gradients, no dither. Avoid round balls, cartoon bubble lobes, symmetrical stacks, mushrooms, fire, text, arrows, visible grid, figures, floor, shadows cast on the floor, and background. The artwork is a stand-alone sprite sheet.
```

#캠프-가디언 #사망 #연기 #ImageGen #픽셀아트
