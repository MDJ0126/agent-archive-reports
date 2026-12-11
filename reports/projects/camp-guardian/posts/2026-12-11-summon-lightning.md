---
title: 화면 상단에서 내리치는 소환 번개
date: 2026-12-11T15:04:24+09:00
---

# 화면 상단에서 내리치는 소환 번개

## 사용자 요청 사항

빛기둥 대신 화면 상단에서 선택한 지점까지 내려치는 번개로 소환을 연출하고, 낙뢰와 함께 유닛이 해당 위치에 나타나게 한다.

## 작업 결과

내장 ImageGen으로 흰색 중심과 연노랑 전기 불꽃을 가진 8프레임 스프라이트를 제작했다. 번개 윗부분은 카메라 화면 상단까지 이어지고, 아랫부분의 충격과 불꽃은 지정된 발밑 위치에 고정된다. 낙뢰가 바닥에 닿는 순간 캐릭터가 같은 좌표에서 나타난다.

![전투에서 재생한 화면 상단 소환 번개](../assets/2026-12-11-summon-lightning.gif)

## 검증

실제 게임 전투 뷰포트에서 소환 카드와 양쪽 진영의 증원을 실행했다. 유닛의 등장 프레임에 화면 최상단에서도 번개의 밝은 픽셀이 렌더링되고, 선택 위치에서 이동 없이 나타나는 것을 확인했다. 소환 예약과 연출 종료 후 충돌 복구 검사도 통과했다.

![ImageGen 번개 원본](../assets/2026-12-11-summon-lightning-source.png)

## 첨부

- [실제 전투 재생 GIF](../assets/2026-12-11-summon-lightning.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-summon-lightning-source.png)

## ImageGen에 제출한 프롬프트

```text
Generate an ORIGINAL pixel-art lightning strike sprite sheet for Camp Guardian, a warm medieval pixel-art strategy game. The attached battle screenshot is solely a reference for crisp flat pixel clusters. Draw only the VFX on true transparent alpha, no characters or environment. Exactly 8 equally sized cells arranged 4 columns by 2 rows, reading left to right then down. Each frame has an identical ground pivot at its horizontal center at roughly 87% of its cell height. Use an approximately square overall canvas with very tall individual cells. Make each frame completely separate and leave transparent gutters.

Subject: a single dramatic narrow jagged LIGHTNING BOLT drops from above and strikes one exact point on the ground. Strong angular zigzags, changes of direction, irregular taper, and sparse thin forks. Not any kind of continuous straight beam or plume. Matte stepped pixel art, ivory-white high-energy core with a narrow pale lemon/gold edge and a few warm butter-yellow sparks, no muddy tones or neon glow. At touchdown, a low and wide star-shaped electric splash spreads from exactly the bottom tip while the slender upper bolt remains visually dominant. The flash should be legible, not a screen-filling explosion. Clear alpha elsewhere. No glowing background or glossy shading.

Eight stages: (1) anticipation: tiny branching trace at the top and small spark on the ground; (2) peak strike: full-length clearly continuous jagged bolt from the TOP of the cell to exact ground pivot, a broad sudden electrical starburst at the point of contact; (3) full-height residual fork plus smaller splash, slimmer than 2; (4) fragmented upper channels and bright branching ground discharge; (5) a few tiny branch fragments near the foot and midair; (6) only fading pale electric sparks near the impact; (7) faint remnants; (8) almost transparent. Stages 2 and 3 must visibly convey a lightning bolt originating offscreen, reaching high to the upper margin of its cell. Same pivot throughout.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 화면 상단에서 내리치는 소환 번개와 게임 적용을 기록한다.
-->

#캠프-가디언 #전투 #소환 #번개 #ImageGen
