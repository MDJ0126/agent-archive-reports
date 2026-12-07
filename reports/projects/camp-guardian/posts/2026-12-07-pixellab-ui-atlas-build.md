---
title: PixelLab 공용 UI 원본 분리와 빌드 아틀라스
date: 2026-12-07T20:36:49+09:00
---

# PixelLab 공용 UI 원본 분리와 빌드 아틀라스

## 사용자 요청 사항

공용 UI를 PixelLab에서 생성하고, 요소를 개별 PNG로 보관한다. 빌드에서 2048×2048 단일 아틀라스로 합치고 Godot 런타임 테마가 해당 텍스처를 참조하도록 한다.

## 작업 결과

PixelLab MCP UI Panel에서 256×256 시트를 작업 ID `6f1c4d81-af12-4f4b-a269-e218cbbc5659`로 생성했다. 10회 차감됐으며 잔량은 666.20 / 2,000회다. 프레임 4개, 아이콘 6개, 바 2개를 나눠 `dashboard/art/ui/shared/`에 보관했다.

![PixelLab 생성 시트](../assets/pixellab-shared-ui-sheet.png)

`node tools/build-game.mjs`가 투명 2048×2048 PNG와 Godot 영역 리소스를 재생성한 뒤 가져온다. 테마의 패널, 버튼, 슬롯 및 상태 바와 공용 아이콘은 같은 텍스처를 참조한다.

![Godot 저장 기록 선택 화면](../assets/pixellab-atlas-save-select.png)

## 검증

두 번 빌드한 아틀라스의 SHA-256이 일치했다. Godot 테스트에서 12개 영역이 겹치지 않고 같은 2048×2048 텍스처 인스턴스를 참조함을 확인했다. 스플래시, 저장 기록 선택, 신규 기록, 이어하기, 타이틀 복귀 포함 20개 검사가 통과했다. 캡처 시 OpenGL 셰이더 캐시 저장 경고가 출력됐다. 저장소에 배포용 Godot 내보내기 프리셋이 없어 EXE 내보내기는 검증하지 않았다.

## 첨부

- [PixelLab 원본 시트](../assets/pixellab-shared-ui-sheet.png)
- [Godot 저장 기록 선택 화면](../assets/pixellab-atlas-save-select.png)

#PixelLab #Godot #UI아틀라스 #CommandersDraw
