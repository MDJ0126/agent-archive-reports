---
title: 고블린 족장의 카드 쥔 오른손 수정
date: 2026-12-10T15:10:00+09:00
---

# 고블린 족장의 카드 쥔 오른손 수정

## 사용자 요청 사항

고블린 본인 기준 오른손인 화면 왼쪽의 카드 그립을 수정합니다.

## 작업 결과

엄지와 굽힌 손가락, 손목이 이어지도록 오른팔 도트를 교체했습니다. 같은 가로·세로 배율로 게임 캔버스에 맞추고 카드 기준점을 손가락 뒤로 조정했습니다.

![수정한 고블린 족장의 카드 그립](../assets/2026-12-10-goblin-chief-card-grip.png)

## 검증

실제 전투 화면에서 엄지와 카드의 겹침을 확인했습니다. Godot 전투 테스트에서 팔 애니메이션과 카드 추적을 확인했습니다.

## 이미지 생성

기존 오른팔 도트를 내장 이미지 생성 도구의 편집 원본으로 사용했습니다.

> Edit this isolated goblin RIGHT arm sprite only (character right, displayed on LEFT side). Preserve pose orientation exactly: shoulder upper left, muscular elbow lower left, forearm sweeping up right into raised hand on right, palm facing the camera obliquely. Refine anatomy and show believable card grip: olive-skinned fingers grouped broad natural arcs in front, visible thumb making a pinch at the upper right, index and middle relaxed and layered, wrist taper and knuckles, ages and scarlet paint same as source. The hand grasps an invisible thin stack; leave empty space immediately ABOVE and to LEFT of thumb for removable cards to be attached later. Zero cards, no particles, no image ghosts. Keep shoulder ball rounded but connected to upper arm, no outline, earthy subdued Game Goblin pixel art, chunky irregular pixel clusters and hard value shape boundaries, precise transparency outside arm. Single isolated right arm filling most of square canvas with transparent margin and whole hand, no body text or background. Keep glove-free green hand.

## 첨부

- [카드 그립 수정 후 전투 화면](../assets/2026-12-10-goblin-chief-card-grip.png)

#캠프-가디언 #고블린 #적-지휘관 #카드 #도트-아트
