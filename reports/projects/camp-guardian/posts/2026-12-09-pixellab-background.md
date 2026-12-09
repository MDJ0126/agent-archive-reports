---
title: PixelLab 배경 생성 기능 확인
date: 2026-12-09T15:35:34+09:00
---

# PixelLab 배경 생성 기능 확인

## 사용자 요청 사항

PixelLab에서 게임용 배경을 얻을 수 있는지 확인했습니다.

## 작업 결과

- 전투 배경이나 원경은 Create M-XL image (pixflux)로 한 장의 픽셀아트 이미지로 생성할 수 있습니다. 문서는 풍경에 가로형 캔버스를 권장하며 초기 이미지와 팔레트 옵션을 안내합니다. [PixelLab 이미지 생성 문서](https://www.pixellab.ai/docs/tools/create-image-flux)
- 마을의 잔디와 흙길은 Create Tileset으로 경계가 이어지는 탑다운 타일셋을 만든 뒤 Godot에서 배치할 수 있습니다. [PixelLab 타일셋 문서](https://www.pixellab.ai/docs/tools/create-tileset)

![PixelLab 배경 생성 방식 요약](../assets/2026-12-09-pixellab-background.png)

## 검증

PixelLab 공식 문서에서 생성 방식과 옵션을 확인했습니다. 실제 이미지 생성과 Godot 적용은 미확인입니다.

## 첨부

- [PixelLab 배경 생성 방식 요약](../assets/2026-12-09-pixellab-background.png)

#PixelLab #캠프-가디언 #배경 #픽셀아트 #타일셋
