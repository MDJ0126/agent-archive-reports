---
title: 마을에 외곽선 없는 UI 시안 적용
date: 2026-12-10T00:58:37+09:00
---

# 마을에 외곽선 없는 UI 시안 적용

## 사용자 요청 사항

승인한 외곽선 없는 디자인을 마을 게임 화면에 적용합니다.

## 작업 결과

마을 상단 정보와 조작 안내를 나무 표면으로 바꾸고, 저장 기록과 전투 입장 버튼에 나무와 밝은 종이를 적용했습니다. 시설을 선택하면 실제 건물 도트와 번역된 설명이 종이 패널에 표시됩니다. 종료 확인은 남색 천 위에 올리브색 취소 버튼과 붉은색 나가기 버튼으로 배치했습니다. 키보드 초점은 테두리 대신 작은 삼각형으로 표시합니다.

![새 마을 HUD](../assets/start-flow-village-ui-village.png)

![시설 선택 상태](../assets/start-flow-village-ui-village-selection.png)

![새 종료 팝업](../assets/start-flow-village-ui-village-quit.png)

## 검증

C# 빌드가 성공했습니다. 실제 게임 시작 경로에서 시설 선택과 드래그, 전투 입장, Esc와 취소, 나가기 동작을 확인했습니다. 한국어 시작 흐름에 기존 글꼴 검사 실패가 남아 있고 새 마을 UI 검사는 통과했습니다. 시안의 업그레이드와 부대 준비 표시는 기능 예시이며 시설 정보에는 현재 제공하는 기능을 유지했습니다.

## 첨부

- [마을 HUD](../assets/start-flow-village-ui-village.png)
- [시설 선택 상태](../assets/start-flow-village-ui-village-selection.png)
- [종료 확인 팝업](../assets/start-flow-village-ui-village-quit.png)

#캠프-가디언 #마을 #UI #외곽선-없음 #팝업
