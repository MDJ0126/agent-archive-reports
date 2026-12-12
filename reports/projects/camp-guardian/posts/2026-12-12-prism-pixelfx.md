---
title: 프리즘 카드 외곽에 PixelFX 흰 불꽃 적용
date: 2026-12-12T16:00:09+09:00
---

# 프리즘 카드 외곽에 PixelFX 흰 불꽃 적용

## 사용자 요청 사항

프리즘 카드 외곽 불꽃을 PixelFX로 다시 만듭니다.

## 작업 결과

PixelFX의 불꽃 함수로 흰색과 옅은 청회색 팔레트의 24프레임 시트를 출력했습니다. 위쪽과 양옆에서 재생 시점을 다르게 두고 카드가 회전해도 불꽃은 화면 위를 향하도록 맞췄습니다. 손패와 드래그 미리보기가 같은 시트를 사용합니다. [PixelFX 불꽃 원본 및 MIT 표기](https://github.com/patch-gg/pixelfx/blob/5294518ce7c72e48b6100a744596e0acf57f2826/src/fx/fire/_lib.js)

![PixelFX로 교체한 프리즘 외곽](../assets/2026-12-12-prism-pixelfx.gif)

## 검증

Godot 빌드와 호버, 카드 집기, 복귀 검사를 통과했습니다. 실제 전투 화면을 GIF로 기록했습니다.

## 첨부

- [프리즘 PixelFX GIF](../assets/2026-12-12-prism-pixelfx.gif)

#캠프-가디언 #프리즘 #카드 #PixelFX