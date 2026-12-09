---
title: 고해상도 횃불 안뜰 생성과 후처리
date: 2026-12-09T15:05:00+09:00
---

# 고해상도 횃불 안뜰 생성과 후처리

## 사용자 요청 사항

횃불 안뜰을 이미지젠으로 고화질로 먼저 제작하고 기존 배경 규격에 맞춰 축소합니다.

## 작업 결과

1672×941 원화를 기본 이미지젠으로 제작하고 928×522 배경으로 축소했습니다. 캐릭터의 접지 공간을 확보하도록 벽과 바닥 경계를 배경 높이의 약 46%에 맞추고, 축소본에 24색 팔레트와 작은 색 면 정리를 적용했습니다.

![카엘과 로웬을 얹은 축소 배경](../assets/2026-12-09-courtyard-painted-preview.png)

## 검증

출력 PNG의 크기와 24색 팔레트를 확인했습니다. 카엘과 로웬의 게임 스프라이트를 원본 격자에 합성해 배경과 함께 확인했습니다. 실제 Godot 전투 화면에서의 검증은 미수행입니다.

## 이미지젠 프롬프트

High-quality, beautifully art-directed original medieval courtyard background art for Camp Guardian, a warm retro tactical RPG. Use the attached battle screen only as a layout reference. Render the empty scene as a polished high-resolution painted 2D game environment with clearly drawn dark warm contours on the major masonry shapes, warm amber lantern fire, slate-plum evening sky, worn sandy-brown paving and rich but deliberately organized materials. A broad low stone battlement across the rear, towers pinned to the outer edges, a central hanging banner, two iron torch sconces, small original details near the margins. The stone wall meets the courtyard floor at exactly 44 percent of image height, leaving the lower 56 percent as traversable battlefield. Wide frontal side-view with enough top-down view of floor to place two character rows. Use restrained lighting at the edges and behind torches, with central ground a readable broad warm tan color and only a few understated paving seams. Use thick sculptural stone shapes, handsome hand-painted details on focal props, and crisp contours that will read when reduced. Full-bleed, wide 16:9. No characters, words, UI, compositing frames, interface panels, watermark or emblem resembling an existing title. This is the high-resolution master for a separate downsampling and palette pass; draw naturally, no digitally enlarged fake chunky pixels or checkerboard texture.

## 첨부

- [고해상도 원화](../assets/2026-12-09-courtyard-painted-master.png)
- [축소 및 후처리 배경](../assets/2026-12-09-courtyard-painted-928x522.png)
- [캐릭터 합성](../assets/2026-12-09-courtyard-painted-preview.png)

#캠프-가디언 #전투 #배경 #이미지젠
