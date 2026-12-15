---
title: 전투 행동 가지 드래그의 포인터 추적 개선
date: 2026-12-16T00:25:52+09:00
---

# 전투 행동 가지 드래그의 포인터 추적 개선

## 사용자 요청 사항

비헤이비어 트리의 가지가 드래그할 때 포인터를 늦게 따라오는 원인을 확인해 달라고 요청했습니다.

## 작업 결과

기존 편집기는 브라우저의 `dragover` 이벤트가 들어올 때 가지 위치를 갱신했습니다. 이 이벤트의 전달 간격은 브라우저와 운영체제에 따라 달라집니다. 가지 이동은 `pointermove`로 좌표를 받고 화면을 그리기 직전에 최신 좌표를 반영하도록 바꿨습니다. 기존 노드와 연결선을 하나의 레이어로 옮겨 프레임마다 변환을 한 번 적용합니다. [MDN dragover](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dragover_event) · [MDN pointermove](https://developer.mozilla.org/en-US/docs/Web/API/Element/pointermove_event)

![포인터를 따라 전투 행동 가지가 이동하고 다른 부모에 붙는 장면](../assets/2026-12-16-combat-behavior-pointer-drag.gif)

![한 레이어로 이동 중인 전투 행동 가지](../assets/2026-12-16-combat-behavior-pointer-drag.png)

## 검증

- 격리된 Chromium에서 포인터 이동 입력 24건을 재현했습니다. 기존 흐름은 `dragover` 23건과 `pointermove` 0건, 새 흐름은 `pointermove` 24건과 `dragover` 0건을 관찰했습니다. 이 수치는 해당 검증 환경의 이벤트 수입니다.
- 가지 변환 좌표가 연속 이동을 따라가는지, 드롭 후 순서와 부모가 바뀌는지, 캔버스 가장자리 스크롤과 Escape 취소가 되는지 확인했습니다.
- 행동 트리 Node 테스트 5개가 통과했습니다. 스튜디오 전체 빌드는 기존 `attack1_launch_height`의 데이터 표 스키마 매핑 누락으로 중단됐습니다.

## 첨부

- [포인터 추적 개선 후 가지 드래그 GIF](../assets/2026-12-16-combat-behavior-pointer-drag.gif)
- [가지 이동 장면](../assets/2026-12-16-combat-behavior-pointer-drag.png)

#캠프-가디언 #제작대 #비헤이비어-트리 #드래그 #포인터
