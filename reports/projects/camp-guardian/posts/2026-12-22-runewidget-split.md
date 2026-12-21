---
title: 루네프린트와 루네위젯 분리
date: 2026-12-22T01:45:40+09:00
---

# 루네프린트와 루네위젯 분리

## 사용자 요청 사항

게임 오브젝트와 UI를 각각 전용 편집기에서 다룰 수 있도록 분리하고 기존 화면과 재사용 UI를 모두 루네위젯으로 이전합니다. 공통 편집 기능은 공유하고 내장 computer_use로 결과를 촬영합니다.

## 작업 결과

![중갑 망치병 루네프린트](../assets/2026-12-22-runewidget-split-object.png)

캐릭터와 게임 오브젝트는 루네프린트에 유지했습니다. 컴포넌트 계층에서 위젯을 참조하고 편집 화면에서 배치를 확인할 수 있습니다.

![타이틀 루네위젯](../assets/2026-12-22-runewidget-split-widget.png)

화면 15개와 재사용 템플릿 4개를 `assets/ui/runewidgets`로 옮겼습니다. 씬의 UI를 하이어라키에서 프로젝트로 끌거나 우클릭으로 분리하면 자식까지 포함한 루네위젯이 생성되고 원본이 연결됩니다.

![시작 버튼 속성](../assets/2026-12-22-runewidget-split-play.png)

디자이너에서 시작 버튼을 선택하면 오른쪽에 해당 요소의 속성이 표시됩니다.

![입력 이벤트 그래프](../assets/2026-12-22-runewidget-split-controls.png)

루네프린트의 입력 이벤트와 루네위젯의 이벤트는 같은 그래프 편집기를 사용합니다. 파일 읽기와 저장, 참조 검사, 계층 표시도 공통 코드를 사용합니다.

## 검증

![타이틀 위젯 그래프](../assets/2026-12-22-runewidget-split-graph.png)

Windows에서 엔진 테스트 126개와 게임 테스트 76개가 통과했습니다. 기존 오디오 미리보기 테스트 한 건은 제외 상태입니다. 게임 DLL의 내장 computer_use로 편집 화면을 촬영했습니다. 실제 전투 중 위젯 렌더링과 다른 운영체제는 검증하지 않았습니다.

## 첨부

- [중갑 망치병 루네프린트](../assets/2026-12-22-runewidget-split-object.png)
- [입력 이벤트 그래프](../assets/2026-12-22-runewidget-split-controls.png)
- [타이틀 루네위젯](../assets/2026-12-22-runewidget-split-widget.png)
- [시작 버튼 속성](../assets/2026-12-22-runewidget-split-play.png)
- [타이틀 위젯 그래프](../assets/2026-12-22-runewidget-split-graph.png)

#캠프가디언 #루네프린트 #루네위젯
