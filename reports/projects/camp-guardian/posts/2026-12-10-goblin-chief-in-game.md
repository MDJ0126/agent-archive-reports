---
title: 고블린 습지 족장 인게임 버전
date: 2026-12-10T14:45:00+09:00
---

# 고블린 습지 족장 인게임 버전

## 사용자 요청 사항

승인된 적 지휘관 기본 디자인 중 고블린 습지 족장을 게임용으로 제작합니다.

## 작업 결과

몸체와 양팔을 game/assets/commanders/goblin-chief-male/에 저장했습니다. 승인 원본의 붉은 볏머리, 긴 귀, 갈대 깃과 목걸이를 살렸습니다. 전투 씬에 적용하고 공용 카드 뒷면 세 장을 손 기준점에 붙였습니다. 별도 팔과 몸체를 기존 호흡과 카드 사용 동작에 연결했습니다. 정지 시안과 달리 화면 왼쪽 팔로 카드를 쥡니다.

![실제 전투의 고블린 습지 족장](../assets/2026-12-10-goblin-chief-in-game.png)

## 검증

Godot 전투 테스트에서 몸체와 양팔의 분리, 카드 위치 추적, 호흡과 적 카드 사용 동작을 확인했습니다. 실제 전투를 캡처해 얼굴과 카드가 겹치는지 확인했습니다.

## 이미지 생성

승인 원본을 내장 이미지 생성 도구에 전달해 파츠를 제작했습니다.

> Create ONE clean separated game animation asset sheet derived faithfully from the supplied approved goblin swamp chief. EXACTLY THREE disconnected silhouettes in a single horizontal row on perfectly transparent background with very wide spacing, no effects, no shadows around pieces, no labels, no cards. Swimlanes within canvas: LEFT third: entire screen-left goblin arm from ROUND complete shoulder to flexed elbow to upraised inward-facing closed grip at chest height (hand on RIGHT side of this piece), fingers arranged to show front of grip for layered playing cards; MIDDLE third: symmetrical front-facing torso WITH whole head, red mohawk, age-white beard, both long drooping ears, woven ochre reed collar and carved brown pendants and orange waist sash, no arms, collar can extend slightly to either side over the shoulder joints; RIGHT third: entire screen-right goblin arm from ROUND complete shoulder to muscular forearm to relaxed hand resting on invisible table (hand on LEFT side of this piece), no torso. Keep natural proportional scale between parts, each piece must touch no other piece, all pixels visibly separated by vertical fully transparent gaps. Same subdued ochre and olive and burnt orange palette, large game pixel clusters like reference, no outlines, no gradients. Keep whole body part pixels within its assigned column. Landscape very wide canvas. Transparent beyond silhouettes.

## 첨부

- [고블린 습지 족장 실제 전투](../assets/2026-12-10-goblin-chief-in-game.png)

#캠프-가디언 #고블린 #적-지휘관 #도트-아트 #전투
