---
title: 적 지휘관 카드 뒷면과 손 겹침 수정
date: 2026-12-10T12:30:00+09:00
---

# 적 지휘관 카드 뒷면과 손 겹침 수정

## 사용자 요청 사항

카드 뒷면을 전투 화면 화풍에 맞추고 카드가 지휘관의 손 앞에 떠 보이는 문제를 수정합니다.

## 작업 결과

어두운 가죽과 바랜 청동 문양으로 32×48 픽셀 스프라이트를 제작했습니다. 카드 세 장을 손 마커에 붙이고 손가락이 카드에 겹치도록 씬의 렌더 순서와 손 위치를 조정했습니다.

![전투 화면의 적 지휘관 카드](../assets/2026-12-10-commander-card-back.png)

## 검증

Godot 전투 테스트에서 카드가 팔과 함께 움직이고 실제 적 카드 사용 시 지휘관 동작이 재생되는 것을 확인했습니다. 전투 캡처에서 손가락과 카드의 겹침을 확인했습니다.

## 이미지 생성

내장 이미지 생성 도구에 기존 카드와 전투 캡처를 입력했습니다.

> Redesign the supplied existing isolated playing card back sprite for the dark, muted moss forest fantasy pixel game in the supplied battle screenshot (palette and art reference only). Deliver one isolated rectangular portrait card back, straight-on flat orthographic, 2:3 ratio, on transparent background. Dark weathered umber leather with subtle coarse pixel clusters, dull oxidized bronze stamped simple three-point ember insignia echoing enemy side talisman, subdued olive staining and a few tiny tan worn edge highlights, readable at 32x48. No text, no hands, no surrounding scene, no blue, no shiny metallic line, no ornamental border and no heavy outlines. Clear straight rectangular edges and barely clipped corners. Pixel art like the commander's armor. Fill the frame vertically.

## 첨부

- [전투 화면의 적 지휘관 카드](../assets/2026-12-10-commander-card-back.png)

#캠프-가디언 #적-지휘관 #카드-뒷면 #픽셀-아트
