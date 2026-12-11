---
title: ImageGen 공용 소환 이펙트
date: 2026-12-11T14:54:00+09:00
---

# ImageGen 공용 소환 이펙트

## 사용자 요청 사항

공용 소환 연출을 ImageGen으로 다시 제작하고, 빛이 더 크고 화려하게 퍼지도록 한다.

## 작업 결과

내장 ImageGen으로 금빛 기둥, 넓게 퍼지는 바닥 고리, 별 불빛이 이어지는 8프레임을 제작했다. 원본 알파를 유지하고 204×216픽셀 프레임의 공통 발밑 피벗으로 정리했다. 빛은 캐릭터 뒤에서 그리며 소환 묶음 전체에 전투의 발밑 Y 정렬을 적용한다. 선택한 위치에서 캐릭터가 나타나고 0.46초 후 전투에 합류한다.

![ImageGen 소환 이펙트의 실제 전투 재생](../assets/2026-12-11-summon-imagegen.gif)

## 검증

실제 전투 뷰포트에서 플레이어의 소환 카드와 아군·적군 증원을 실행했다. 지정한 위치에서 나타나는 것과 연출이 끝난 뒤 충돌이 복구되는 것을 확인했다. .NET 빌드가 통과했다.

![ImageGen 스프라이트 시트 원본](../assets/2026-12-11-summon-imagegen-source.png)

## 첨부

- [전투 재생 GIF](../assets/2026-12-11-summon-imagegen.gif)
- [ImageGen 원본 PNG](../assets/2026-12-11-summon-imagegen-source.png)

## ImageGen에 제출한 프롬프트

```text
Create a new transparent pixel-art spritesheet for a large, spectacular unit materialization effect in Camp Guardian. The provided battle screenshot is only a style and pixel-density reference. Draw the effect alone on true transparent alpha, without any character, scenery, text, backdrop, or borders.

Layout exactly 8 frames in a regular 4 column × 2 row grid, row-major. Identically sized cells, ample transparent separation, and the same ground pivot in each cell at the horizontal center, 83 percent down. All content must fit inside its own cell. An original fantasy summoning effect in warm antique gold, soft white-ivory, apricot and a very small pale teal accent. Crisp stepped pixel clusters and a few broad flat tone bands; clean readable shapes at a practical game size. No outlines, blur, realistic gradients, dithering, symbols, glyphs, lightning logos or creatures.

Animate a dramatic vertical column of light planted exactly at ground level. At the peak use a tall wide fluted ivory-gold shaft, several bright tapered rays fanning up and outward, a large flattened double ellipse of radiant gold at the foot, and a shower of loose four-point stars, sharp fragments and little rising gold pixels around the shaft. Use a light warm palette rather than orange fire. The column should feel well over twice as tall as the bright ground flare is deep. Keep the same perspective, lighting and centered foot pivot throughout.
Frame 1: compact golden pinprick and slight first foot ring. Frame 2: column shoots upward. Frame 3: maximum column and large starburst, richest particle shower. Frame 4: the tall beam begins to split into rays, rings expand. Frame 5: the main column becomes several slim lifting ribbons and sparks, broad dimming ring. Frame 6: rising loose sparks and ribbons, thin grounding ring. Frame 7: only fading lifted star fragments. Frame 8: a few very faint remaining sparks, with transparent negative space.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: ImageGen 소환 이펙트 제작과 전투 적용을 기록한다.
-->

#캠프-가디언 #전투 #소환 #ImageGen #이펙트
