---
title: ImageGen 공용 픽셀 UI 아틀라스
date: 2026-12-07T20:30:01+09:00
---

# ImageGen 공용 픽셀 UI 아틀라스

## 사용자 요청 사항

ImageGen으로 공용 픽셀 UI 요소를 2048×2048 아틀라스 한 장에 구성한다.

## 작업 결과

패널, 저장 슬롯, 시작 버튼, 보조 버튼, 닫기, 확인, 좌우 화살표, 설정, 잠금, 프로그레스 바 배경과 채움을 단일 투명 PNG에 담았다.

![공용 픽셀 UI 아틀라스](../assets/commanders-draw-ui-atlas.png)

## 검증

시각 검수에서 요소 12개를 확인했다. 1254×1254 생성 원본을 최근접 보간으로 확대했다. 저장 결과가 2048×2048 RGBA이고 캔버스 모서리의 알파가 0임을 확인했다. Godot 테마 연결은 이번 작업 범위에 포함되지 않았다.

## 첨부

- [2048×2048 아틀라스](../assets/commanders-draw-ui-atlas.png)

#ImageGen #픽셀UI #CommandersDraw
