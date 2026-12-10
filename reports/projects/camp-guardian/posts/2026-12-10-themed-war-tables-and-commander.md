---
title: 테마별 전술 테이블 5종과 적 지휘관 호흡
date: 2026-12-10T12:01:37+09:00
---

# 테마별 전술 테이블 5종과 적 지휘관 호흡

## 사용자 요청 사항

전장마다 기존 윗부분을 살린 별도 원경과 테마에 어울리는 전술 테이블을 제작합니다. 정면을 보는 후드 지휘관을 테이블 뒤에 세우고 숨 쉬는 움직임을 넣습니다.

## 작업 결과

- 이끼 숲, 황혼 산길, 붉은 협곡, 설원 관문, 해안 폐허의 원경과 전술 테이블을 각각 928×522 PNG로 제작했습니다. 기존 분리에서 윗부분으로 남긴 픽셀을 그대로 쓰고, 그 아래를 새 원경으로 이어 붙였습니다.
- 이끼 숲으로 첫 교전을 시작하고 다음 교전부터 테마 순서대로 원경과 테이블을 한 쌍으로 바꿉니다. 다섯 번째 이후 순서가 반복됩니다.
- 후드와 청동 반가면을 쓴 새 적 지휘관은 정면을 바라봅니다. 몸체와 양팔을 분리했고, 독립 카드 뒷면을 복제해 화면 왼쪽 손에 세 장을 붙였습니다. 4.2초 호흡에서 몸체가 오르내리고 두 팔이 어깨를 축으로 미세하게 회전합니다.

![이끼 숲 전술 테이블의 실제 교전 화면](../assets/2026-12-10-thorn-warden-in-game.png)

![원경과 전술 테이블 5종 비교](../assets/2026-12-10-themed-war-tables.png)

## 검증

새 원경 다섯 장에서 이전 윗부분의 픽셀을 대조해 모두 일치함을 확인했습니다. Godot C# 빌드, 전투 통합 테스트, 대시보드 생성이 통과했습니다. 실제 Godot에서 이끼 숲 교전, 두 번째 교전의 황혼 산길 원경·테이블 전환, 카드의 팔 추종을 확인했습니다. 나머지 세 테마의 조합은 에셋 비교 이미지로 확인했습니다.

![Godot에서 캡처한 지휘관의 호흡 한 주기](../assets/2026-12-10-thorn-warden-breathing.gif)

## 첨부

- [실제 교전 화면](../assets/2026-12-10-thorn-warden-in-game.png)
- [전술 테이블 5종 비교](../assets/2026-12-10-themed-war-tables.png)
- [지휘관 호흡 GIF](../assets/2026-12-10-thorn-warden-breathing.gif)

## 내장 ImageGen 생성 프롬프트

### mossy-forest 테이블

Original pixel-art game asset for Camp Guardian. One large tactical war-gaming TABLE as an isolated transparent game sprite, dark oiled oak frame, olive moss felt tabletop, tiny ochre leaf and brass corner inlays. Strict mounting geometry: landscape image wide ratio about 3:1; seen from a low elevated frontal game camera with a broad usable flat horizontal trapezoidal top; the far edge straight and centered, near edge about 12% wider, shallow visible front fascia in the last 10% of object height. Flat playable interior occupies 80% of width AND 78% of height, empty, medium subdued value and low contrast, an uninterrupted surface suitable for pixel characters; all decorative details on the narrow rim only. No grid, candles, props, figures, text, legs, floor, hard cast shadow or scenery. Whole table visible, tight transparent margins. Strong original design and crafted pixel clusters, no painterly noise or photorealism; restrained dark fantasy, crisp pixel-art edges. Alpha background around the object.

### twilight-pass 테이블

Original pixel-art game asset for Camp Guardian. One large tactical war-gaming TABLE as an isolated transparent game sprite, weathered walnut expedition-map table with a faded burnt-orange leather inset, copper rivets, carved pass-marker corners. Strict mounting geometry: landscape image wide ratio about 3:1; seen from a low elevated frontal game camera with a broad usable flat horizontal trapezoidal top; the far edge straight and centered, near edge about 12% wider, shallow visible front fascia in the last 10% of object height. Flat playable interior occupies 80% of width AND 78% of height, empty, medium subdued value and low contrast, an uninterrupted surface suitable for pixel characters; all decorative details on the narrow rim only. No grid, candles, props, figures, text, legs, floor, hard cast shadow or scenery. Whole table visible, tight transparent margins. Strong original design and crafted pixel clusters, no painterly noise or photorealism; restrained dark fantasy, crisp pixel-art edges. Alpha background around the object.

### red-canyon 테이블

Original pixel-art game asset for Camp Guardian. One large tactical war-gaming TABLE as an isolated transparent game sprite, reddish carved sandstone frame with chipped corners, bronze studs and a warm ochre sand-colored flat inset. Strict mounting geometry: landscape image wide ratio about 3:1; seen from a low elevated frontal game camera with a broad usable flat horizontal trapezoidal top; the far edge straight and centered, near edge about 12% wider, shallow visible front fascia in the last 10% of object height. Flat playable interior occupies 80% of width AND 78% of height, empty, medium subdued value and low contrast, an uninterrupted surface suitable for pixel characters; all decorative details on the narrow rim only. No grid, candles, props, figures, text, legs, floor, hard cast shadow or scenery. Whole table visible, tight transparent margins. Strong original design and crafted pixel clusters, no painterly noise or photorealism; restrained dark fantasy, crisp pixel-art edges. Alpha background around the object.

### snow-gate 테이블

Original pixel-art game asset for Camp Guardian. One large tactical war-gaming TABLE as an isolated transparent game sprite, dark charcoal-stained wood with blue slate edging, frosted stone corners and a flat cool blue-gray felt inset. Strict mounting geometry: landscape image wide ratio about 3:1; seen from a low elevated frontal game camera with a broad usable flat horizontal trapezoidal top; the far edge straight and centered, near edge about 12% wider, shallow visible front fascia in the last 10% of object height. Flat playable interior occupies 80% of width AND 78% of height, empty, medium subdued value and low contrast, an uninterrupted surface suitable for pixel characters; all decorative details on the narrow rim only. No grid, candles, props, figures, text, legs, floor, hard cast shadow or scenery. Whole table visible, tight transparent margins. Strong original design and crafted pixel clusters, no painterly noise or photorealism; restrained dark fantasy, crisp pixel-art edges. Alpha background around the object.

### coastal-ruins 테이블

Original pixel-art game asset for Camp Guardian. One large tactical war-gaming TABLE as an isolated transparent game sprite, weathered driftwood with salt-worn gray-green stone trim, simple wave carvings, muted pale sand-tan felt inset. Strict mounting geometry: landscape image wide ratio about 3:1; seen from a low elevated frontal game camera with a broad usable flat horizontal trapezoidal top; the far edge straight and centered, near edge about 12% wider, shallow visible front fascia in the last 10% of object height. Flat playable interior occupies 80% of width AND 78% of height, empty, medium subdued value and low contrast, an uninterrupted surface suitable for pixel characters; all decorative details on the narrow rim only. No grid, candles, props, figures, text, legs, floor, hard cast shadow or scenery. Whole table visible, tight transparent margins. Strong original design and crafted pixel clusters, no painterly noise or photorealism; restrained dark fantasy, crisp pixel-art edges. Alpha background around the object.

### 적 지휘관

Create an original Camp Guardian enemy commander paper-doll in wide landscape (around 2:1). View directly from the front, eyes looking into camera. Mysterious intimidating broad-shouldered hooded sentinel called the Thorn Warden, a heavy smoky charcoal wool cowl with turned-back moss-green lining, angular dark bronze half-mask with three discrete vertical vents, two narrow pale amber eyes visible under fabric, and bronze leaf clasps over layered dark olive armor. Distinctive angular cowl profile with an offset bronze clasp and no gold luminous outline. Intended to loom behind a tactical table, partly hidden from the waist down. Three separate matching transparent sprites in the SAME exploded rig sheet. Viewer-left third empty gloved hand raised to chest height in card-gripping pose, complete arm and rounded layered pauldron from shoulder to hand; center third head and armless chest down to waist; viewer-right third other arm with layered pauldron, bent elbow and glove resting low. Use generous clear transparent gutters between columns, no marks, no overlap. Keep the three parts at a consistent scale and attachment height. Absolutely no cards in this asset, no tabletop, no legs, no text, no UI, no surroundings or halo. Crisp stylized blocky low-resolution pixel shading, restrained warm rim light only on objects.

### mossy-forest 원경

Edit the input background for Camp Guardian, a wide 16:9 pixel-art game environment. Preserve the upper 48 percent of the input faithfully, especially its composition, exact horizon, existing landmarks, silhouettes, lighting, colors and coarse pixel-art construction. Continue the scene's ambient environment naturally into the bottom half with moss-dark roots and forest leaf litter with atmospheric umber-green shadows. A separate tactical table will cover the center of the bottom half, so keep this new ground subdued and simple. Keep edge areas usable as scenery around the table. No table, frame, UI, props in center, symbols, figures, text or transparency. Full opaque rectangular scenery layer, straight horizon matches input, preserve overall framing. This asset is only environmental scenery behind a separately composited foreground stage.

### twilight-pass 원경

Edit the input background for Camp Guardian, a wide 16:9 pixel-art game environment. Preserve the upper 48 percent of the input faithfully, especially its composition, exact horizon, existing landmarks, silhouettes, lighting, colors and coarse pixel-art construction. Continue the scene's ambient environment naturally into the bottom half with quiet shaded earth and low gravel along the mountain outpost, warm umber with slate undertones. A separate tactical table will cover the center of the bottom half, so keep this new ground subdued and simple. Keep edge areas usable as scenery around the table. No table, frame, UI, props in center, symbols, figures, text or transparency. Full opaque rectangular scenery layer, straight horizon matches input, preserve overall framing. This asset is only environmental scenery behind a separately composited foreground stage.

### red-canyon 원경

Edit the input background for Camp Guardian, a wide 16:9 pixel-art game environment. Preserve the upper 48 percent of the input faithfully, especially its composition, exact horizon, existing landmarks, silhouettes, lighting, colors and coarse pixel-art construction. Continue the scene's ambient environment naturally into the bottom half with subdued red clay, dusty sandstone fragments and warm muted terracotta. A separate tactical table will cover the center of the bottom half, so keep this new ground subdued and simple. Keep edge areas usable as scenery around the table. No table, frame, UI, props in center, symbols, figures, text or transparency. Full opaque rectangular scenery layer, straight horizon matches input, preserve overall framing. This asset is only environmental scenery behind a separately composited foreground stage.

### snow-gate 원경

Edit the input background for Camp Guardian, a wide 16:9 pixel-art game environment. Preserve the upper 48 percent of the input faithfully, especially its composition, exact horizon, existing landmarks, silhouettes, lighting, colors and coarse pixel-art construction. Continue the scene's ambient environment naturally into the bottom half with dusk blue snowground, subtle drifts and twilight-blue shadows. A separate tactical table will cover the center of the bottom half, so keep this new ground subdued and simple. Keep edge areas usable as scenery around the table. No table, frame, UI, props in center, symbols, figures, text or transparency. Full opaque rectangular scenery layer, straight horizon matches input, preserve overall framing. This asset is only environmental scenery behind a separately composited foreground stage.

### coastal-ruins 원경

Edit the input background for Camp Guardian, a wide 16:9 pixel-art game environment. Preserve the upper 48 percent of the input faithfully, especially its composition, exact horizon, existing landmarks, silhouettes, lighting, colors and coarse pixel-art construction. Continue the scene's ambient environment naturally into the bottom half with darkened coastal sand, sparse beach stones and muted warm gray stone tones. A separate tactical table will cover the center of the bottom half, so keep this new ground subdued and simple. Keep edge areas usable as scenery around the table. No table, frame, UI, props in center, symbols, figures, text or transparency. Full opaque rectangular scenery layer, straight horizon matches input, preserve overall framing. This asset is only environmental scenery behind a separately composited foreground stage.

#캠프-가디언 #전투맵 #전술-테이블 #적-지휘관 #호흡-애니메이션
