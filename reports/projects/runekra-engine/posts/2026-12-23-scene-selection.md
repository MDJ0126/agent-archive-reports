---
title: 씬 클릭 선택과 다중 정렬, 3D 변형 핸들
date: 2026-12-24T01:09:43+09:00
published_at: 2026-12-26T07:38:44+09:00
---

# 씬 클릭 선택과 다중 정렬, 3D 변형 핸들

## 사용자 요청 사항

씬을 클릭했는데 대상이 선택되지 않던 문제를 고치고 여러 오브젝트를 한 번에 정리하도록 요청했습니다.

## 작업 결과

### 화면에서 직접 대상 선택

![화면에서 직접 대상 선택](../assets/view-23-scene-selection-1485.gif)

짧은 클릭과 카메라 드래그를 구분합니다. 스프라이트의 표시 영역을 기준으로 선택해 이미지 가장자리에서도 대상을 잡을 수 있게 했습니다.

### 여러 항목을 함께 선택

![여러 항목을 함께 선택](../assets/view-23-scene-selection-1556.png)

Ctrl로 항목을 추가하거나 Shift로 범위를 선택합니다. 부모와 자식이 함께 선택돼도 자식이 두 번 이동하지 않도록 했습니다.

### 형제 항목의 간격 맞춤

![형제 항목의 간격 맞춤](../assets/view-23-scene-selection-796.png)

같은 부모 아래 세 개 이상을 고르면 간격을 맞출 수 있습니다. 축별 정렬과 분배 결과를 씬에서 비교합니다.

### 3D 이동·회전·크기 핸들

![3D 이동·회전·크기 핸들](../assets/view-23-scene-selection-1296.gif)

3D 장면에서는 작업 축과 변형 핸들을 바꿔 사용합니다. 핸들을 잡는 입력과 카메라 회전 입력을 구분했습니다.

## 검증

12월 23~24일 편집 화면과 동작 GIF를 복원했습니다. 당시 2D·원근·직교 보기와 계층·인스펙터의 선택 동기화가 점검됐습니다. 별도 기기에서의 터치 선택은 이 자료로 확인할 수 없습니다.

[엔진 커밋 3d44b28](https://github.com/MDJ0126/runekra-engine/commit/3d44b28) · [엔진 커밋 5194336](https://github.com/MDJ0126/runekra-engine/commit/5194336) · `examples/rune-game/tests/scene_arrange.rs`

## 첨부

- [화면에서 직접 대상 선택](../assets/view-23-scene-selection-1485.gif)
- [여러 항목을 함께 선택](../assets/view-23-scene-selection-1556.png)
- [형제 항목의 간격 맞춤](../assets/view-23-scene-selection-796.png)
- [3D 이동·회전·크기 핸들](../assets/view-23-scene-selection-1296.gif)

#루네크라-엔진 #RuneKra #씬뷰 #다중선택 #정렬 #핸들
