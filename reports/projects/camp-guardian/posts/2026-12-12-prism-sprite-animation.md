---
title: 프리즘 불꽃 6프레임 스프라이트 애니메이션
date: 2026-12-12T16:20:10+09:00
---

# 프리즘 불꽃 6프레임 스프라이트 애니메이션

## 사용자 요청 사항

프리즘 불꽃을 스프라이트 프레임 애니메이션으로 적용합니다.

## 작업 결과

기존 아이보리 불꽃을 참조해 ImageGen으로 불길 모양이 다른 여섯 장을 제작했습니다. 3열 2행 시트를 Godot SpriteFrames로 등록하고 초당 10프레임으로 반복합니다. 손패와 보상은 AnimatedSprite2D로 재생하고, 드래그는 집은 카드가 재생 중인 프레임을 사용합니다.

![프리즘 불꽃의 스프라이트 재생](../assets/2026-12-12-prism-sprite-animation.gif)

![프리즘 보상 화면](../assets/2026-12-12-prism-sprite-animation-choices.png)

## 검증

C# 빌드 통과. Godot에서 여섯 프레임이 등록됐고 전투를 멈춘 보상 화면에서도 프레임이 넘어가는 것을 확인했습니다.

## 첨부

- [불꽃 스프라이트 재생 GIF](../assets/2026-12-12-prism-sprite-animation.gif)
- [프리즘 보상 화면](../assets/2026-12-12-prism-sprite-animation-choices.png)

#캠프-가디언 #프리즘 #스프라이트 #애니메이션