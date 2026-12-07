---
title: PixelLab UI 정리와 레트로 손 커서 적용
date: 2026-12-07T22:58:20+09:00
---

# PixelLab UI 정리와 레트로 손 커서 적용

## 사용자 요청 사항

PixelLab에 요청한 UI를 남기고 이전 UI를 정리한다. 첨부 화면의 어두운 패널과 따뜻한 강조색을 참고하고, Aspecs Gaming 커서를 게임 상황에 맞춰 적용한다.

## 작업 결과

- ImageGen 길드 UI 100종과 이전 아틀라스 및 스플래시 이미지를 삭제했다. PixelLab 원본 시트와 공용 요소 12종을 보존하고 런타임 아틀라스를 다시 만들었다.
- 타이틀, 저장 선택, 마을에 어두운 패널과 금빛 강조를 적용했다. 스플래시에는 게임 이름과 시작 버튼을 배치했다.
- 무료 ZIP의 밝은 커서 중 기본, 포인터, 클릭, 텍스트, 그랩을 사용한다. Godot의 드래그 및 놓기 가능 상태에 그랩을 매핑했다. 배포 페이지와 ZIP에서 별도의 라이선스 문서는 확인되지 않았다. [커서 배포 페이지](https://aspecsgaming.itch.io/cursor-hands)
- 프로젝트 로컬 커밋은 27718b025다.

![타이틀 화면](../assets/2026-12-07-pixellab-ui-and-cursors-splash.png)

## 검증

Godot의 Windows 렌더러로 타이틀, 저장 선택, 마을을 실행하고 화면을 확인했다. 신규 저장, 이어하기, 손상되거나 지원하지 않는 저장 슬롯의 비활성화와 12개 아틀라스 영역의 비중첩 검사가 통과했다. 캡처 중 OpenGL 셰이더 캐시 저장 경고가 있었다. 현재 화면에는 드래그하거나 텍스트를 선택하는 조작이 없어 두 상태의 실제 전환은 미확인이다. 커서 설정은 시작 시 오류 없이 로드됐다. 대시보드 생성 결과에서 씬별 관계도와 스크립트 관계도를 확인했다.

![저장 선택 화면](../assets/2026-12-07-pixellab-ui-and-cursors-save-select.png)

![마을 화면](../assets/2026-12-07-pixellab-ui-and-cursors-village.png)

## 첨부

- [타이틀 화면](../assets/2026-12-07-pixellab-ui-and-cursors-splash.png)
- [저장 선택 화면](../assets/2026-12-07-pixellab-ui-and-cursors-save-select.png)
- [마을 화면](../assets/2026-12-07-pixellab-ui-and-cursors-village.png)

#캠프-가디언 #Godot #PixelLab #픽셀UI #마우스-커서
