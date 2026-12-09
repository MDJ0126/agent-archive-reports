---
title: PixelOE로 횃불 안뜰 배경 크기 맞춤
date: 2026-12-09T15:07:20+09:00
---

# PixelOE로 횃불 안뜰 배경 크기 맞춤

## 사용자 요청 사항

기존 횃불 안뜰 원화의 배경 크기를 PixelOE로 맞춥니다.

## 작업 결과

1672×941 원화에서 벽 경계 배치를 유지하고 PixelOE 1.0.0 contrast 모드로 928×522에 직접 변환했습니다. 외곽선 확장은 작은 패치에서 오류가 발생해 끄고 원화의 외곽선을 사용했습니다. 변환 뒤 24색 팔레트를 디더링 없이 적용했습니다.

![PixelOE 배경에 실제 캐릭터 도트를 올린 비교](../assets/2026-12-09-courtyard-pixeloe-preview.png)

## 검증

PixelOE가 928×522를 직접 출력했고 결과는 24색입니다. 카엘과 로웬을 원본 크기 그대로 1:1 합성해 확인했습니다. Godot 전투 화면은 미검증입니다.

## 첨부

- [PixelOE 배경 PNG](../assets/2026-12-09-courtyard-pixeloe.png)
- [캐릭터 합성 PNG](../assets/2026-12-09-courtyard-pixeloe-preview.png)

#캠프-가디언 #전투 #배경 #PixelOE
