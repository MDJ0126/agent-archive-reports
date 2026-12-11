---
title: 외곽선 없는 가는 흰색 소환 번개
date: 2026-12-11T15:12:49+09:00
---

# 외곽선 없는 가는 흰색 소환 번개

## 사용자 요청 사항

소환 번개를 가늘고 외곽선 없는 순수 흰색으로 바꾼다.

## 작업 결과

내장 ImageGen으로 만든 가는 번개를 바탕으로, 게임용 시트에는 밝은 획만 추출해 순백색과 투명 두 값으로 정리했다. 외곽선이나 색 테두리 없이 지그재그와 작은 발밑 불꽃만 그린다. 160×336픽셀 16프레임, 640×1,344픽셀 시트, 0.80초 재생 규격을 사용한다.

![전투 뷰포트의 가는 흰색 소환 번개](../assets/2026-12-11-summon-lightning-white.gif)

## 검증

16개 모든 프레임에 순백색 픽셀이 있음을 확인했다. 실제 전투 뷰포트에서 캐릭터 등장 때 화면 최상단까지 번개가 보이고, 전투 합류 뒤 잔광이 정리되는 것을 확인했다.

![밝은 획을 추출하기 전 ImageGen 원본](../assets/2026-12-11-summon-lightning-white-source.png)

## 첨부

- [실제 전투 재생 GIF](../assets/2026-12-11-summon-lightning-white.gif)
- [ImageGen 원본](../assets/2026-12-11-summon-lightning-white-source.png)

## ImageGen에 제출한 프롬프트

```text
Edit the attached 16-frame lightning animation sheet. Preserve its 4x4 grid arrangement, tall narrow geometry and frame-by-frame white centerline trajectories, shared ground pivot, and small ground sparks. Deliver exactly the existing thin strokes as PURE FLAT WHITE pixels (#FFFFFF) on actual transparent alpha. Color and transparency are absolutely binary: every visible pixel is pure white and every other pixel fully transparent. This is white stencil art. No gray pixels, no colored pixels, no black or shadow around the strokes, no rim, no outlines, no glow, no edge antialias, no halo, no fog, no background, no borders. Keep the thin stepped zigzags and forks of the reference and connect the white stroke from top edge to ground in frames 3, 4 and 5. Keep the same 16 distinct stages and quiet little sparks at the end. Do not draw the shape of any dark border that the reference may contain.
```

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 가는 순백색 소환 번개의 생성, 정리, 전투 적용을 기록한다.
-->

#캠프-가디언 #전투 #소환 #번개 #ImageGen
