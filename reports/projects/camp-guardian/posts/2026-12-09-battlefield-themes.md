---
title: 캐릭터 도트에 맞춘 전장 테마 다섯 종
date: 2026-12-09T16:41:31+09:00
---

# 캐릭터 도트에 맞춘 전장 테마 다섯 종

## 사용자 요청 사항

새 캐릭터 도트와 어울리는 전장 배경을 게임 해상도에 맞춰 테마별로 다섯 종 제작합니다.

## 작업 결과

외곽선 없는 세드릭과 그릭의 도트를 채색 기준으로 사용해 기본 이미지젠으로 원화 다섯 장을 그렸습니다. PixelOE 1.0.0 contrast 모드로 배경을 928×522에 직접 변환하고, 28색으로 디더링 없이 정리했습니다.

![테마별 전장 5종과 동일한 캐릭터 배치](../assets/2026-12-09-battlefield-theme-overview.png)

## 검증

다섯 배경의 최종 928×522 규격, 실제 28색을 확인했습니다. 1152×648 비교 화면에서 게임 전투 좌표를 사용해 배경과 96×96 캐릭터 모두에 최근접 1.25배를 적용했습니다. 설원은 은회색 갑옷과 바닥의 대비가 따뜻한 테마보다 낮습니다. 비교는 정적 합성이며 실제 Godot에서 배경을 교체하거나 실행하지 않았습니다.

## 이미지젠 프롬프트

Design one original horizontal 16:9 background-only battlefield for Camp Guardian. Attached sprites are solely visual reference for quiet outline-free color-plane pixel art, small in-game pixel size, muted saturation, and matte broad shapes. Do not reproduce or include any characters, creatures, UI, glyphs, backdrop panels or placeholder figures. This is the high-resolution master for a later PixelOE pass to 928×522. Match their aesthetic by drawing strong clear silhouettes formed by adjacent matte colored shapes, controlled hue shifts, few shades per material, no heavy black contour, low visual clutter. Polished warm stylized 2D environment with carefully composed depth and detail concentrated at the upper half and outer edges only. Fixed staging shared across a roster: frontal side-view battlefield with an elevated enough view to see the floor without tilting the horizon. DESIGN THE BACKDROP-TO-FLOOR CONTACT LINE at 43% of the frame height. Lower 57% is broad quiet flat playable ground, completely clear from x=23% to x=78%; absolute minimum fine pattern, no repeating cobblestone, dither, or large objects on the play surface. Two character rows will stand at x=36% and 64%, feet at y=50% and y=70%. Ensure legibility against steel-gray, crimson, forest-green and charcoal sprites. Full-bleed, edge-to-edge opaque illustration, no outer margins. No framing or lettering. Theme: 

- **황혼 산길 초소** Warm muted copper evening in a mountain pass. A low timber checkpoint and a pair of dim lanterns at the far edges, blue-purplish distant mountains, pine silhouettes and ochre dirt floor. No castle courtyard; this is a rustic foothill outpost.
- **이끼 낀 숲길** Quiet warm late-afternoon woodland clearing, soft olive and moss green, distant tall tree forms and roots framing the sides, fern silhouettes far back, pale warm moss-brown packed-earth floor. Keep forest density out of the play space.
- **붉은 협곡** Warm dry red sandstone canyon, broad stepped rock formations in desaturated clay and ochre, small dry grass at margins, pale caramel sand floor. Original cliff silhouettes; no desert monsters or creatures.
- **설원 관문** Snow pass at early dusk, a low stone gate and frosted pines near the far edge, muted periwinkle mountains, blue-gray soft snow with a subtle amber window on a side building. Keep snow ground soft blue-gray and never near white under characters.
- **해안 폐허** Windy tidal coastal ruin, low broken stone arches at rear and on both sides, dusty slate sea and distant horizon, low sage sea grass on outer edges, warm muted sand-gray floor. The sea stays beyond the rear ledge; the battle floor is dry and continuous.

## 첨부

- [5종 비교 이미지](../assets/2026-12-09-battlefield-theme-overview.png)
- [황혼 산길 초소 배경 PNG](../assets/2026-12-09-battlefield-theme-pass.png) · [1152×648 합성](../assets/2026-12-09-battlefield-theme-pass-preview.png)
- [이끼 낀 숲길 배경 PNG](../assets/2026-12-09-battlefield-theme-forest.png) · [1152×648 합성](../assets/2026-12-09-battlefield-theme-forest-preview.png)
- [붉은 협곡 배경 PNG](../assets/2026-12-09-battlefield-theme-canyon.png) · [1152×648 합성](../assets/2026-12-09-battlefield-theme-canyon-preview.png)
- [설원 관문 배경 PNG](../assets/2026-12-09-battlefield-theme-snow.png) · [1152×648 합성](../assets/2026-12-09-battlefield-theme-snow-preview.png)
- [해안 폐허 배경 PNG](../assets/2026-12-09-battlefield-theme-coast.png) · [1152×648 합성](../assets/2026-12-09-battlefield-theme-coast-preview.png)

#캠프-가디언 #전장 #배경 #이미지젠 #PixelOE
