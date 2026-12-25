---
title: 여러 위젯의 키를 옮긴 뒤 실행 취소와 다시 실행
date: 2026-12-22T10:30:24+09:00
published_at: 2026-12-26T07:30:52+09:00
---

# 여러 위젯의 키를 옮긴 뒤 실행 취소와 다시 실행

## 사용자 요청 사항

키를 여러 개 편집한 뒤 다른 위젯 요소로 옮겨도 이력이 끊기지 않도록 요청했습니다.

## 작업 결과

### 함께 옮길 키 선택

![함께 옮길 키 선택](../assets/view-22-widget-history-119.png)

서로 다른 채널의 키를 선택합니다. 한 번에 옮기면 각 키 사이의 시간 간격이 유지됩니다.

### 선택한 키의 그룹 이동

![선택한 키의 그룹 이동](../assets/view-22-widget-history-115.png)

선택 범위를 옮긴 뒤 여러 채널에서 바뀐 시각을 같은 눈금으로 비교합니다.

### 복사한 키 붙여넣기

![복사한 키 붙여넣기](../assets/view-22-widget-history-117.png)

반복되는 동작을 다른 시점에 배치합니다. 변경 단위에 선택 상태와 재생 위치도 함께 기억합니다.

### 다른 요소에서 이전 편집 취소

![다른 요소에서 이전 편집 취소](../assets/view-22-widget-history-128.png)

이름 요소의 회전 키를 옮기고 체력 요소에 불투명도 키를 더한 뒤 다른 요소를 선택했습니다. 실행 취소하면 실제로 수정한 요소로 돌아갑니다.

### 불투명도 키 다시 실행

![불투명도 키 다시 실행](../assets/view-22-widget-history-126.png)

다시 실행하면 선택과 재생 위치도 복원됩니다. 한 위젯 문서에서 최대 64단계까지 편집 순서를 추적합니다.

## 검증

당시 가상 화면에서 Name, Health, Mana 순으로 대상을 바꾼 뒤 Ctrl+Z와 Ctrl+Y를 사용했습니다. 대상 전환과 키 추가 취소·재실행을 확인했습니다. 이 검증은 같은 문서 안에서 요소를 전환한 경우입니다.

[엔진 커밋 373139d](https://github.com/MDJ0126/runekra-engine/commit/373139d) · `src/widget_tracks.rs` · `src/runewidget.rs`

## 첨부

- [함께 옮길 키 선택](../assets/view-22-widget-history-119.png)
- [선택한 키의 그룹 이동](../assets/view-22-widget-history-115.png)
- [복사한 키 붙여넣기](../assets/view-22-widget-history-117.png)
- [다른 요소에서 이전 편집 취소](../assets/view-22-widget-history-128.png)
- [불투명도 키 다시 실행](../assets/view-22-widget-history-126.png)

#루네크라-엔진 #RuneKra #타임라인 #그룹이동 #실행취소
