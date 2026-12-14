---
title: 고블린 제작대 애니메이션의 픽셀 행 어긋남 수정
date: 2026-12-14T13:43:23.2671208+09:00
---

# 고블린 제작대 애니메이션의 픽셀 행 어긋남 수정

## 사용자 요청 사항
크기 대응 후에도 고블린 모션이 찢어져 보이는 문제를 수정했습니다.

## 작업 결과
SVG 안에서 캔버스 시작점이 소수점에 놓였습니다. 제작대 카드 배치와 재생 시작 때 화면 픽셀에 맞게 위치를 보정합니다. 원본 PNG는 유지했습니다.

## 검증
별도 헤드리스 Edge 기본 배율에서 로컬 제작 정보를 미리보기 API에 제공했습니다. 전사 대기 3번째 프레임은 불투명 픽셀 1,303개 중 295개가 달랐고 보정 후 같은 프레임에서 차이가 사라졌습니다. 전사(w) 7개와 투석병(s) 6개 96px 슬롯별 한 장씩 원본과 비교해 모두 불일치 0개였습니다. 전사 cast와 attack-3은 이 화면에서 검증하지 못했습니다. 실제 사용자 WebView2 배율은 미확인입니다.

![검증 goblin-slot-after](../assets/goblin-slot-after.png)

![검증 goblin-slot-before](../assets/goblin-slot-before.png)

![검증 goblin-slot-s-attack-1](../assets/goblin-slot-s-attack-1.png)

![검증 goblin-slot-s-death](../assets/goblin-slot-s-death.png)

![검증 goblin-slot-s-get-up-ready](../assets/goblin-slot-s-get-up-ready.png)

![검증 goblin-slot-s-hit-ready](../assets/goblin-slot-s-hit-ready.png)

![검증 goblin-slot-s-idle](../assets/goblin-slot-s-idle.png)

![검증 goblin-slot-s-move](../assets/goblin-slot-s-move.png)

![검증 goblin-slot-w-attack-1](../assets/goblin-slot-w-attack-1.png)

![검증 goblin-slot-w-attack-2](../assets/goblin-slot-w-attack-2.png)

![검증 goblin-slot-w-death](../assets/goblin-slot-w-death.png)

![검증 goblin-slot-w-get-up-ready](../assets/goblin-slot-w-get-up-ready.png)

![검증 goblin-slot-w-hit-ready](../assets/goblin-slot-w-hit-ready.png)

![검증 goblin-slot-w-idle](../assets/goblin-slot-w-idle.png)

![검증 goblin-slot-w-move](../assets/goblin-slot-w-move.png)

## 첨부
- [goblin-slot-after](../assets/goblin-slot-after.png)
- [goblin-slot-before](../assets/goblin-slot-before.png)
- [goblin-slot-s-attack-1](../assets/goblin-slot-s-attack-1.png)
- [goblin-slot-s-death](../assets/goblin-slot-s-death.png)
- [goblin-slot-s-get-up-ready](../assets/goblin-slot-s-get-up-ready.png)
- [goblin-slot-s-hit-ready](../assets/goblin-slot-s-hit-ready.png)
- [goblin-slot-s-idle](../assets/goblin-slot-s-idle.png)
- [goblin-slot-s-move](../assets/goblin-slot-s-move.png)
- [goblin-slot-w-attack-1](../assets/goblin-slot-w-attack-1.png)
- [goblin-slot-w-attack-2](../assets/goblin-slot-w-attack-2.png)
- [goblin-slot-w-death](../assets/goblin-slot-w-death.png)
- [goblin-slot-w-get-up-ready](../assets/goblin-slot-w-get-up-ready.png)
- [goblin-slot-w-hit-ready](../assets/goblin-slot-w-hit-ready.png)
- [goblin-slot-w-idle](../assets/goblin-slot-w-idle.png)
- [goblin-slot-w-move](../assets/goblin-slot-w-move.png)

#제작대 #고블린 #픽셀
