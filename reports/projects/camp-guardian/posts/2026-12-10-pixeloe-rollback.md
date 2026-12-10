---
title: PixelOE 스플래시와 마을 보정 되돌리기
date: 2026-12-10T20:06:29+09:00
---

# PixelOE 스플래시와 마을 보정 되돌리기

## 사용자 요청 사항

PixelOE 변환 직전 상태로 복원하고 최근접 필터가 유지되는지 확인한다.

## 작업 결과

스플래시 배경·로고·달빛 마을 배경의 원본 PNG를 다시 연결하고 로고 표시 크기를 복원했다. 변환본과 이번 변환을 위해 추가한 제작 가이드 절을 제거했다. Godot의 최근접 필터는 유지했다.

![복원된 실제 스플래시 화면](../assets/2026-12-10-pixeloe-rollback-splash.png)

![복원된 실제 마을 화면](../assets/2026-12-10-pixeloe-rollback-village.png)

## 검증

씬의 텍스처 경로와 최근접 필터 설정을 확인했다. C# 빌드, Godot 한국어 장면 검증과 대시보드 빌드가 통과했다.

## 첨부

- [스플래시 화면](../assets/2026-12-10-pixeloe-rollback-splash.png)
- [마을 화면](../assets/2026-12-10-pixeloe-rollback-village.png)

#캠프-가디언 #PixelOE #최근접-필터 #스플래시 #마을
