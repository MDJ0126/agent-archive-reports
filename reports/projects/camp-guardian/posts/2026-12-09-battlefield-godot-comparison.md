---
title: Godot 전투 화면에서 새 도트와 전장 비교
date: 2026-12-09T17:37:52+09:00
---

# Godot 전투 화면에서 새 도트와 전장 비교

## 사용자 요청 사항

실제 게임 화면에 새 대표 도트를 기존 캐릭터 옆에 놓고 전장 배경도 교체해 분위기를 봅니다.

## 작업 결과

게임의 전투 씬을 직접 여는 선택형 검수 스크립트 game/tests/BattleArtPreview.cs를 추가했습니다. 기존 도트와 새 도트를 발 높이가 같도록 1.25배로 배치했습니다. 하단 버튼으로 5종 배경을 전환할 수 있습니다. 기본 게임 에셋은 건드리지 않았습니다.

![실제 Godot에서 원본과 새 도트 비교](../assets/2026-12-09-battlefield-godot-pass.png)

## 검증

C# 빌드를 경고와 오류 없이 통과했습니다. Godot 4.7.2 .NET에서 동일 전투 씬으로 서로 다른 1152×648 프레임 5장을 캡처했습니다. 검수 창은 산길 초소를 표시한 채 유지했고, 캡처는 스크립트에서 배경 전환 동작을 실행해 얻었습니다.

## 첨부

- [황혼 산길 초소 Godot 캡처](../assets/2026-12-09-battlefield-godot-pass.png)
- [이끼 낀 숲길 Godot 캡처](../assets/2026-12-09-battlefield-godot-forest.png)
- [붉은 협곡 Godot 캡처](../assets/2026-12-09-battlefield-godot-canyon.png)
- [설원 관문 Godot 캡처](../assets/2026-12-09-battlefield-godot-snow.png)
- [해안 폐허 Godot 캡처](../assets/2026-12-09-battlefield-godot-coast.png)

#캠프-가디언 #Godot #전장 #대표-도트
