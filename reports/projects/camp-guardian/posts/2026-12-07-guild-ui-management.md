---
title: 길드 픽셀 UI 아틀라스와 9-slice 관리
date: 2026-12-07T21:03:00+09:00
---

# 길드 픽셀 UI 아틀라스와 9-slice 관리

## 사용자 요청 사항

길드 작전실 분위기의 픽셀 아이콘과 UI 요소를 촘촘한 2048×2048 아틀라스 한 장에 담는다. 요소는 개별 PNG로 보관하고 대시보드 제작 메뉴의 UI 관리에서 원본과 9-slice 여백을 편집할 수 있게 한다.

## 작업 결과

ImageGen으로 제작한 아이콘 84종과 프레임·버튼·팝업·토글 등 UI 요소 16종을 분리했다. 기존 12종을 포함해 112개 원본을 `dashboard/art/ui/shared/`에서 관리한다. 하나의 2048×2048 텍스처로 패킹했으며, 스프라이트 경계 상자 기준 면적 점유율은 82.9%다.

![최종 2048×2048 아틀라스](../assets/guild-ui-final-atlas.png)

제작 → UI 관리에서 카드를 검색하거나 분류로 좁혀 볼 수 있다. 카드를 열면 원본 위에서 경계를 끌거나 픽셀 여백으로 입력하고, 가로·세로 늘리기 미리보기로 확인한다. 저장한 값은 UI 카탈로그에 기록되며 다음 빌드에서 Godot용 StyleBoxTexture 리소스로 생성된다.

![UI 리소스 목록](../assets/ui-management-library.png)

![9-slice 편집 모달](../assets/ui-management-slice-editor.png)

## 검증

실제 로컬 브라우저에서 카드 112개, 프레임 필터, 경계 드래그, 파일 저장과 원상복구, 키보드 포커스 복귀, 좁은 창 및 다크 테마를 확인했다. Godot에서 텍스처 크기, 전체 영역의 겹침 여부, 생성한 슬라이스 스타일의 단일 텍스처 참조와 저장 흐름을 확인했다.

## 첨부

- [최종 아틀라스](../assets/guild-ui-final-atlas.png)
- [UI 목록](../assets/ui-management-library.png)
- [9-slice 모달](../assets/ui-management-slice-editor.png)

#ImageGen #Godot #아틀라스 #UI관리 #9슬라이스
