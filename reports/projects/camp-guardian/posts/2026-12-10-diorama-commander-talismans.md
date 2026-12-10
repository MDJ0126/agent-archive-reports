---
title: 이끼 숲 입체 전장과 지휘관 부적
date: 2026-12-10T12:26:34+09:00
---

# 이끼 숲 입체 전장과 지휘관 부적

## 사용자 요청 사항

이끼 숲 시안을 인게임에 적용하고 전술 테이블의 지형물을 각각 분리합니다. 지휘관 몸체와 양팔을 분리해 애니메이션을 넣고, 테이블 양옆에 향후 마을에서 얻을 지휘관 부적을 배치합니다.

## 작업 결과

- 이끼 숲 원경을 어둡게 조정하고 테이블 상판을 별도 에셋으로 넣었습니다. 나무 2종, 이끼 단차, 바위, 그루터기, 천막, 상자, 통, 고사리 총 9종을 개별 투명 PNG와 Sprite2D로 배치했습니다. 바닥에 닿는 지점에 그림자를 추가했습니다.
- 정면 후드 지휘관은 몸체와 양팔을 각각 분리하고 카드 세 장을 손에 연결했습니다. 4.2초 호흡을 반복하며 적이 카드를 쓸 때 0.72초 동안 팔을 들어 올립니다.
- 양쪽 테이블에 아군 잎 문양 부적과 적군 불씨 문양 부적을 배치했습니다. 테스트 장착 상태에서 각 진영의 지휘관 마나 회복량에 초당 0.15가 더해집니다. 마을 획득과 저장 경로는 향후 연결할 범위입니다.

![Godot 교전 화면의 입체 지형과 양측 부적](../assets/2026-12-10-diorama-commander-talismans-combat.png)

## 검증

C# 빌드와 Godot 전투 통합 테스트, 대시보드 빌드가 통과했습니다. 지형물의 개별 리소스, 마나 패시브 실측값, 분리된 팔과 카드 추종, 적 카드 사용에 따른 제스처를 검증했습니다. 황혼 산길로 넘어갈 때 이끼 숲 전용 지형물이 숨겨지는 것도 확인했습니다.

![Godot에서 캡처한 지휘관의 호흡과 카드 사용 모션](../assets/2026-12-10-diorama-commander-motion.gif)

## 첨부

- [Godot 교전 화면](../assets/2026-12-10-diorama-commander-talismans-combat.png)
- [지휘관 모션 GIF](../assets/2026-12-10-diorama-commander-motion.gif)
- [분리 지형물과 부적 PNG 비교](../assets/2026-12-10-diorama-props-and-talismans.png)

## 내장 ImageGen 생성 프롬프트

### 테이블 바닥

Extract and redesign only the empty tabletop base from this approved Camp Guardian diorama concept. Return one isolated full table foreground sprite with real transparency. There must be NO tree, rock, bush, tent, crate, barrel, stump, commander, soldiers, cards or background in this image: they will be composited as separate sprites. Very wide low-elevation frontal/three-quarter view, tabletop a shallow playable trapezoid with near edge slightly wider. Main playable area muddy irregular mossy earth with very subtle muted variation, dim warm dusk light and lots of open ground. A low honest slab of dark worn wood, thin plain front edge and simple dark fascia, no rear frame rail, unornamented shallow edges. Let the top plane occupy at least 84% of object height and retain tight transparent margins, entire object visible. Match the reference's Camp Guardian outline-free pixel art: shapes by adjacent broad flat local color masses, crisp visible pixel steps, no outlines, dark strokes, decorative trim, glow, UI, words, heavy gradients or realistic grain. One table only, wide landscape.

### 개별 지형물

Create a single transparent 3 by 3 evenly spaced asset atlas for the Camp Guardian forest diorama in the approved reference. Exactly one object per CELL, strictly centered with large empty gutters, never touching neighboring cells or their own cell boundary. All nine cells are filled. Row 1 LEFT: tall gnarled ochre-leaved miniature tree with exposed roots, tree ONLY with no rock plinth; CENTER: a separate low broad mossed layered rock ledge with a flat top suitable for placing that tree; RIGHT: a second tall leaning golden-green tree with exposed roots, tree ONLY. Row 2 LEFT: a standalone angular mossy boulder, CENTER: one standalone cut stump with roots, RIGHT: a small canvas wedge tent with ropes contained in its cell. Row 3 LEFT: one stacked pair of wooden crates as one prop; CENTER: one short wood barrel; RIGHT: one little cluster of ferns. Front-facing raised game camera, only asset silhouettes on true transparent alpha, no ground plane, captions, strokes or lines, no common cast shadows, keep separable. Warm highlights only on upper-left planes, darker side planes, muted olive and brown, outline-free Camp Guardian pixel art with large crisp stepped clusters and a few broad matte colors.

### 지휘관 파츠

Create a single transparent exploded paper-doll sprite sheet of the exact large outline-free enemy commander from the Camp Guardian dusk diorama reference, character only. Mature intimidating heavyset officer with very broad shoulders, no cute proportions, charcoal hood, deep recessed narrow dark eyes, rough dull bronze half mask with vertical slots, moss and ash cloth, broad battered iron shoulder plates. Direct front gaze. Use 3 distinct non-touching columns, original likeness, matching scale: LEFT THIRD the screen-left arm only including shoulder plate, elbow and raised EMPTY leather-gloved grasp toward center of sheet left cell, its fingers positioned to support a card fan in a later separate layer; CENTER THIRD armless head and torso down to waist with broad sloping shoulders under the cloak; RIGHT THIRD screen-right arm only with shoulder plate and relaxed hand low as if on the table. Wide gutters and separate true transparent silhouettes. Each part fully contained within its third; no cards, no forest, ground, labels, or framing. Keep mature proportions and large contiguous color patches. Absolutely no visible outline stroke around its shape, no bright outer piping, no aura, no vector linework, no glossy highlights. Original flat shade choices matching the reference, coarse pixel painting.

### 지휘관 부적

One isolated game atlas sheet with TWO independent outline-free pixel-art tabletop amulets placed side by side with ample clear transparent gutter, matching this Camp Guardian reference shot. Left half only: circular weathered bronze camp ward with pale amber oak leaf icon stamped in its face, thick aged rim, a small green cloth loop, mounted upright at a slight lean on a low plain rough stone pedestal. Right half only: a wedge-shaped iron and dark dull red commander charm with a small copper ember sigil and one frayed cloth loop, mounted upright on its matching low plain stone pedestal. Strong simple readable shapes, each set fully visible from raised front camera as a small actual table prop, broad material value planes, no drawn contours, no halos, no floaty magic, no letters, no HUD card frames, no floor, true transparent alpha. Exactly two sets.

#캠프-가디언 #전술-테이블 #입체-지형 #지휘관 #부적
