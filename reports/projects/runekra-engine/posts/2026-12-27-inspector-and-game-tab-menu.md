---
title: 씬 인스펙터 정리와 게임 탭 메뉴 통합
date: 2026-12-27T22:34:58+09:00
---

# 씬 인스펙터 정리와 게임 탭 메뉴 통합

## 사용자 요청 사항

Unity 6의 씬과 게임을 위아래로 배치한 화면을 참고해 게임 뷰의 중복 메뉴를 없애고 인스펙터에서 선택한 오브젝트의 속성을 바로 편집할 수 있도록 요청받았습니다. 계층 구조에서는 일반 오브젝트와 프리팹 인스턴스를 색으로 구분해야 합니다.

## 작업 결과

![Patrol의 액터 트랜스폼과 컴포넌트](../assets/2026-12-27-inspector-and-game-tab-menu-patrol.png)

액터 인스펙터 상단에서 저장 도구와 큰 미리보기를 옮겼습니다. 이름과 연결된 프리셋 다음에 트랜스폼을 두고, 접기와 활성화, 도움말과 메뉴를 공통 컴포넌트 헤더에 배치했습니다. 이름을 바꿀 때는 표시 이름만 편집해 액터 ID를 사용하는 참조를 유지합니다. 미리보기는 하단에서 펼칠 수 있습니다.

![Cloudway의 Pip과 Zip](../assets/2026-12-27-inspector-and-game-tab-menu-cloudway.png)

계층 구조의 액터, 캔버스 UI와 미리보기 UI가 같은 윤곽선 큐브를 사용합니다. 일반 항목은 회색입니다. 액터는 프리셋이 존재하고 UI는 템플릿에서 원본 노드를 찾을 수 있을 때 파란색으로 표시합니다. 선택한 행은 파란 배경에 흰 글씨로 표시합니다. Cloudway에서 Pip의 트랜스폼은 세 축을 보여 주고 2D Patrol에서는 위치와 크기 두 축, 회전 한 축을 표시합니다.

![Title의 UI 오브젝트와 Rect Transform](../assets/2026-12-27-inspector-and-game-tab-menu-title.png)

UI 오브젝트는 기존 활성화, Static, Tag, Layer 및 Rect Transform 편집을 유지합니다. 액터에는 저장 모델에서 제공하는 이름과 프리셋을 표시합니다. 두 종류의 오브젝트 모두 같은 인스펙터에서 편집합니다.

![계층 빈 곳을 클릭해 선택을 해제한 화면](../assets/2026-12-27-inspector-and-game-tab-menu-empty.png)

빈 행을 클릭하면 선택 강조가 사라지고 인스펙터가 비워집니다. 같은 공간으로 자식을 드래그하면 기존과 같이 부모 연결을 해제합니다.

![게임 탭 오른쪽의 세로 점 메뉴](../assets/2026-12-27-inspector-and-game-tab-menu-menu.png)

공통 더보기 버튼을 테두리 없는 세로 점 세 개로 바꿨습니다. 게임 도구 모음에서 중복 버튼을 제거하고 기존 게임 옵션을 탭 메뉴로 옮겼습니다. 씬과 게임 뷰는 각각 독립된 탭으로 유지했습니다.

![별도 3D 씬 편집기의 프리팹과 일반 오브젝트](../assets/2026-12-27-inspector-and-game-tab-menu-prefabs.png)

별도 3D 씬 편집기에서도 같은 큐브를 사용합니다. Cloudway의 Bridge와 Sky islands는 일반 오브젝트이고 Finish와 Hurdle은 프리팹 인스턴스입니다.

## 검증

- Windows에서 엔진과 도구를 빌드했습니다. 엔진 기본 테스트는 548건 통과, 30건 제외였습니다. rune-game은 372건 통과, 255건 제외입니다.
- 기본 실행에서 제외된 내장 computer_use 시나리오 중 13종을 별도로 실행해 모두 통과했습니다. 선택 해제, 표시 이름 편집과 실행 취소, 트랜스폼 접기와 펼치기, 렌더러 활성화 변경과 복원, 통합한 게임 메뉴의 입력 잠금 항목 표시를 회귀 검사에 추가했습니다.
- 2D Patrol과 3D Cloudway에서 액터와 UI 선택을 전환하고 부모 지정, 회전과 크기 상속, 저장과 다시 열기, 재생과 정지를 확인했습니다. 별도 3D 씬 편집기에서는 계층에서 선택한 대상으로 이동하고 프리팹 속성을 수정, 복원, 적용하는 동작을 확인했습니다.
- 화면은 엔진 내장 가상 뷰포트로 확인했습니다. 실제 Windows 바탕 화면의 편집기 창과 macOS 및 Linux는 검증하지 않았습니다.

## 첨부

- [2D 액터](../assets/2026-12-27-inspector-and-game-tab-menu-patrol.png)
- [3D 액터](../assets/2026-12-27-inspector-and-game-tab-menu-cloudway.png)
- [UI 오브젝트](../assets/2026-12-27-inspector-and-game-tab-menu-title.png)
- [선택 해제](../assets/2026-12-27-inspector-and-game-tab-menu-empty.png)
- [게임 탭 메뉴](../assets/2026-12-27-inspector-and-game-tab-menu-menu.png)
- [3D 씬 프리팹](../assets/2026-12-27-inspector-and-game-tab-menu-prefabs.png)

#루네크라엔진 #인스펙터 #계층구조 #프리팹 #게임뷰 #rune-game