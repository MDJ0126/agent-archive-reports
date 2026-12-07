---
title: 시작 화면 기사에 PixelOE 적용
date: 2026-12-07T23:51:14+09:00
---

# 시작 화면 기사에 PixelOE 적용

## 사용자 요청 사항

시작 화면에 적용한 기사에 PixelOE 필터를 적용합니다.

## 작업 결과

기사와 방패 주변에 PixelOE 1.0.0의 contrast 모드와 2px 격자를 적용했습니다. 캔버스 크기는 576×324이며 선택 영역 바깥 픽셀은 기존과 동일합니다. 게임 로컬 커밋은 1c2f01e35 입니다. [PixelOE 소스](https://github.com/KohakuBlueleaf/PixelOE)

![PixelOE 적용 후 게임 시작 화면](../assets/2026-12-07-splash-knight-pixeloe.png)

## 검증

Godot에서 시작 화면을 캡처했습니다. 시작 흐름 중 제목과 배경 표시 및 저장 화면으로의 이동을 확인했습니다. 테스트 종료 코드는 1 입니다. 기존 아틀라스 개수 검사 실패가 출력됐습니다.

## 첨부

- [게임 시작 화면](../assets/2026-12-07-splash-knight-pixeloe.png)

#캠프-가디언 #시작화면 #기사 #PixelOE
