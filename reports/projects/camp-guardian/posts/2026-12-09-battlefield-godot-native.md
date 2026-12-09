---
title: Godot 전장과 캐릭터 도트를 원본 픽셀 크기로 비교
date: 2026-12-09T17:45:56+09:00
---

# Godot 전장과 캐릭터 도트를 원본 픽셀 크기로 비교

## 사용자 요청 사항

전투 검수 화면의 캐릭터와 배경을 확대 없이 원본 크기로 표시합니다.

## 작업 결과

BattleArtPreview 검수 모드에서 Godot 창과 프레임버퍼를 928×522로 맞췄습니다. 배경과 캐릭터 텍스처는 1:1 스케일로 표시하고, 기존과 새 도트는 발 높이를 맞춰 나란히 배치했습니다.

![Godot 원본 픽셀 크기 검수 화면](../assets/2026-12-09-battlefield-godot-native-pass.png)

## 검증

Godot에서 배경 5개를 렌더링해 각각 928×522 프레임버퍼를 확인했습니다. C# 빌드는 경고와 오류 없이 통과했습니다. 캡처를 마친 검수 창은 산길 초소를 표시합니다.

## 첨부

- [산길 초소](../assets/2026-12-09-battlefield-godot-native-pass.png)
- [숲길](../assets/2026-12-09-battlefield-godot-native-forest.png)
- [협곡](../assets/2026-12-09-battlefield-godot-native-canyon.png)
- [설원](../assets/2026-12-09-battlefield-godot-native-snow.png)
- [해안](../assets/2026-12-09-battlefield-godot-native-coast.png)

#캠프-가디언 #Godot #도트 #해상도
