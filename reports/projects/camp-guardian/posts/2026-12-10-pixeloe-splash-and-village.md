---
title: 스플래시·로고·마을 PixelOE 적용
date: 2026-12-10T20:00:09+09:00
---

# 스플래시·로고·마을 PixelOE 적용

## 사용자 요청 사항

최근 적용한 로고와 배경의 PixelOE 적용 여부를 확인하고 픽셀 격자를 맞춘다.

## 작업 결과

생성 PNG를 최근접 필터로 표시하던 스플래시 배경과 로고, 밤 마을 배경에 프로젝트의 PixelOE contrast 모드를 적용했다. 스플래시 배경은 640×360, 로고는 156×71로 변환하고 같은 표시 배율을 사용했다. 마을은 887×443의 PixelOE 결과를 최근접 2배 확대하고 마지막 한 줄을 채워 월드 크기와 시설 클릭 위치를 유지했다. 공용 버튼 재질과 UI 시안 이미지는 이 변환 대상에 포함하지 않았다.

![PixelOE 스플래시와 로고](../assets/2026-12-10-pixeloe-splash-and-village-splash.png)

![PixelOE 달빛 마을](../assets/2026-12-10-pixeloe-splash-and-village-village.png)

## 검증

1920×1080 Godot 캡처에서 UI 바깥 배경 RGB가 원본의 3배 반복과 일치하고 로고 영역의 수평 색 경계가 같은 3픽셀 위상을 따르는 것을 확인했다. C# 빌드, 한국어 장면 검사와 대시보드 빌드가 통과했다. 마을 가변 확대 배율에서는 출력 픽셀 간격이 달라질 수 있다.

## 첨부

- [스플래시 화면](../assets/2026-12-10-pixeloe-splash-and-village-splash.png)
- [마을 화면](../assets/2026-12-10-pixeloe-splash-and-village-village.png)

#캠프-가디언 #PixelOE #픽셀-격자 #스플래시 #마을
