---
title: 정면 적 지휘관과 분리형 카드 에셋
date: 2026-12-10T11:41:11+09:00
---

# 정면 적 지휘관과 분리형 카드 에셋

## 사용자 요청 사항

적 지휘관이 플레이어 화면을 바라보도록 하고 몸체와 양팔을 분리합니다. 카드는 별도 에셋으로 디자인합니다.

## 작업 결과

game/assets/battle에 몸체와 화면 기준 왼팔·오른팔을 각각 320×222 투명 PNG로 저장했습니다. 세 장의 원점을 일치시키면 한 캐릭터로 조립됩니다. 카드 뒷면은 잎 문양을 넣은 32×48 투명 PNG로 따로 저장했습니다.

![이끼 숲 전투맵에 합성한 정면 적 지휘관](../assets/2026-12-10-enemy-commander-layered-preview.png)

## 검증

PNG 네 장의 해상도와 투명 모서리를 확인했습니다. 이끼 숲 뒷배경, 지휘관과 카드, 앞배경 순서로 합성한 정지 화면에서 시선과 조립 위치를 확인했습니다. Godot 씬 배치와 팔 회전은 미확인입니다.

## 첨부

- [전투맵 합성 시안](../assets/2026-12-10-enemy-commander-layered-preview.png)

## 내장 ImageGen 생성 프롬프트

### 지휘관 몸체와 양팔

Create ONE exploded three-part pixel art paper-doll sprite sheet of the same Ashwood Marshal character in the reference. Reference is for character identity, palette and painting technique only. Character now faces CAMERA DIRECTLY AND LOOKS STRAIGHT INTO OUR EYES with both eyes symmetrically visible, remap cloak and bandolier naturally. Landscape wide canvas with three isolated, non-touching components separated by large transparent gutters. LEFT third x=0%-29%: viewer-left articulated arm only from shoulder armor through bent elbow up to empty gauntlet, fist relaxed in a grip as if able to hold a removable deck above chest, complete shoulder cap that will overlap torso. MIDDLE third x=35%-65%: one single armless piece joining head, neck and torso all the way to waist, exactly front-facing, stern stare directed into camera; preserve olive half cloak, short grey-streaked hair, brown iron lamellar and rust sash. Torso side edges tucked under where separate pauldrons will attach. RIGHT third x=71%-100%: viewer-right articulated arm only from shoulder cap through bent arm to empty hand, lowered guard near waist. Keep same scale, should assemble as one man; shoulder caps about same size, plausible contiguous seams. Equal outer padding, each object fully visible with transparent margins and no overlap between objects. No cards, no weapons, text, panel rules, shadows, glow, platform, or backdrop. Crisp stepped hand-crafted pixel clusters, muted ochre forest light, polished game asset, genuine transparent alpha.

### 카드 뒷면

Create ONE small standalone portrait-format medieval tactical card BACK for Camp Guardian's Ashwood Marshal. Full card centered and fully visible with transparent margins outside the rectangular card. Looking straight down perpendicular to the flat card, flat rectangular sprite with only small stepped corners, no perspective, hands, writing, number, title, labels, glow, shadows, or table. Muted slate-blue leather, sparse worn bronze border, strong simple central three-lobed oak-leaf heraldic insignia with a small diamond and uncluttered corner marks. Restrained ochre highlights and dark forest-fantasy aesthetic. Authentic crisp chunky pixel art, readable at 32x48 pixels, using a few large clusters. One card only.

#캠프-가디언 #적-지휘관 #도트-아트 #전투맵 #카드
