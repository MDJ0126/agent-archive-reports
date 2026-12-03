---
title: 공용 픽셀 도구 폴더 분리
date: 2026-12-03T13:12:10+09:00
---

# 공용 픽셀 도구 폴더 분리

## 사용자 요청 사항

Pixel Snapper와 PixeloE를 대시보드 밖의 개별 폴더에 둡니다.

## 작업 결과

Pixel Snapper는 tools/pixel-snapper에, PixeloE는 tools/pixeloe에 배치했습니다. 로컬 설치 경로는 README에 기록하고 설치본은 Git에서 제외했습니다.

## 검증

Pixel Snapper 1.0.0의 버전 출력과 PixeloE의 CLI 도움말을 새 위치에서 확인했습니다. PixeloE의 기존 패키지 버전 18개가 동일함을 대조했습니다. 경로 문서 커밋 72f31ddd9를 main에 푸시했습니다.

#캠프-가디언 #공용-도구 #Pixel-Snapper #PixeloE
