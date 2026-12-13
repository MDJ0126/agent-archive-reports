---
title: 마을 카드 보관소와 보관관 에른
date: 2026-12-13T12:58:00+09:00
---

# 마을 카드 보관소와 보관관 에른

## 사용자 요청 사항

전투 카드 편성 UI를 부적 상점과 같은 마을 화면 톤으로 수정하고, 복식과 외형이 부적 상인과 구별되는 카드 보관 담당자를 추가합니다.

## 작업 결과

마을 오른쪽 위 녹색 지붕 집에 카드 보관소를 배치했습니다. 집을 누르면 부적 상점과 같은 공용 종이 팝업에서 에른의 초상화, 장착 슬롯 네 개, 카드 도감을 함께 확인할 수 있습니다. 짧은 곱슬머리에 둥근 안경을 쓰고 청록색 조끼와 황토색 작업 앞치마를 입은 기록관으로 디자인했습니다. 편성을 저장하거나 닫으면 보고 있던 마을 위치로 돌아갑니다.

![마을 카드 보관소 입구](../assets/2026-12-13-card-archive-village.png)

![보관관 에른과 카드 편성 팝업](../assets/2026-12-13-card-archive-popup.png)

## 검증

C# 빌드와 스튜디오 빌드가 성공했습니다. 별도 Godot 창에서 입구 표지, 건물 클릭, 초상화, Esc로 미저장 편성 취소, 저장 후 슬롯 재개, 전투의 Q·W·E·R 조준 및 사용 후 슬롯 유지를 확인했습니다. 기존 부적 상점의 구매, 장착, 새로고침 및 저장 검사도 통과했습니다.

## 초상화 제작

내장 ImageGen에서 부적 상인 초상화를 채색과 화면 내 크기의 참고로 사용했습니다. 적용 파일은 `game/assets/village/card-keeper.png`입니다.

> A distinct new village NPC portrait for Camp Guardian, the card archivist Ern. Use the reference only for warm pastel rendering with big clean tonal shapes and the same waist-up scale; the new character must look unrelated to the reference. Design a broad-shouldered, middle-aged brown-skinned man with a square face, close-cropped black curls, clean-shaven jaw, and small round dark-brass reading glasses. He wears a weathered petrol-teal short work vest with straight seams over a dusty lilac rolled-sleeve shirt, and a muted ochre canvas work apron with one flat ledger pocket. Bare head, exposed neck, no hood, no scarf, no cape, no braids, no burgundy, no ivory garment. Practical scribe/workshop silhouette. He looks attentive, with one hand holding a pair of oversized sand-colored command cards with a single dark teal geometric emblem, the other bracing a deep brown card folio against his hip. Let card shapes read well at 150 pixels. Three-quarter view, square waist-up cutout. Figure wholly contained except for natural waist crop at the bottom. True transparent background. Camp Guardian warm outline-free pastel illustration, silhouette defined by large adjacent color masses, few values per fabric, no outlines, dense texture, dithering, lettering, background, or frame.

## 첨부

- [마을 카드 보관소 입구](../assets/2026-12-13-card-archive-village.png)
- [보관관 에른과 카드 편성 팝업](../assets/2026-12-13-card-archive-popup.png)

#카드-보관소 #카드-편성 #마을 #NPC #에른 #초상화
