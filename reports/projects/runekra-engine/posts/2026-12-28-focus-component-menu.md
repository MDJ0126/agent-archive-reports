---
title: 선택 점선 애니메이션과 컴포넌트 추가 메뉴 통합
date: 2026-12-28T11:58:26+09:00
---

# 선택 점선 애니메이션과 컴포넌트 추가 메뉴 통합

## 사용자 요청 사항

씬 뷰와 미리보기에서 선택한 오브젝트와 UI의 경계를 움직이는 점선으로 표현하고, 기본 컴포넌트와 루네컴포넌트를 같은 메뉴에서 추가할 수 있도록 개선했습니다. 새 루네컴포넌트는 인스펙터와 프로젝트 뷰 양쪽에서 작성할 수 있도록 했습니다.

## 오브젝트와 UI 선택

![Pip 모델과 Callsign UI의 움직이는 점선](../assets/2026-12-28-focus-component-menu-focus.gif)

3D 편집기에서 모델과 이름표를 차례로 선택했습니다. 내장 가상 뷰포트가 그린 두 선택 상태에서 각각 한 주기씩 캡처한 뒤, 같은 화면 영역을 잘라 각 주기를 네 번씩 재생했습니다. 점선의 속도와 간격은 화면 좌표를 기준으로 합니다. 확대하거나 회전하는 동안에도 점선이 윤곽을 따라 흐릅니다.

![루네프린트 원본에서 선택한 이름표](../assets/2026-12-28-focus-component-menu-preview.png)

루네프린트 원본과 3D 씬의 UI는 같은 방식으로 경계를 그립니다. 오브젝트의 이동 축, 조절점과 기존 선택 영역은 유지했습니다.

## 컴포넌트 추가

![Patrol의 액터 인스펙터](../assets/2026-12-28-focus-component-menu-actor.png)

오브젝트 그래프 옆의 별도 추가 버튼을 제거했습니다. 붙인 루네컴포넌트는 기존처럼 인스펙터에서 활성화하거나 변수 값을 수정할 수 있습니다.

![기본 컴포넌트와 프로젝트 컴포넌트가 함께 있는 추가 메뉴](../assets/2026-12-28-focus-component-menu-menu.png)

인스펙터 아래의 컴포넌트 추가 버튼에서 내장 항목과 프로젝트의 .runecomponent 파일을 함께 검색합니다. 클릭과 방향키, Enter를 지원합니다.

![이름표 UI의 컴포넌트 추가 메뉴](../assets/2026-12-28-focus-component-menu-ui.png)

UI 오브젝트는 같은 메뉴에서 콜라이더나 프로젝트 컴포넌트를 붙일 수 있습니다. 기존 Counter를 추가한 뒤 실행 취소로 되돌렸습니다.

## 새 루네컴포넌트 작성

![파일 이름과 저장 경로를 표시하는 작성 화면](../assets/2026-12-28-focus-component-menu-create.png)

인스펙터에서 새 루네컴포넌트를 선택해 이름을 입력하고 만들고 추가를 누르면 파일을 생성해 선택한 오브젝트에 붙입니다. 프로젝트에 assets/components 폴더가 있으면 그곳을 사용하며 없으면 assets에 저장합니다. 프로젝트 뷰에서 독립 파일을 만들 때는 빈 공간을 우클릭한 뒤 만들기 → 루네컴포넌트를 선택합니다. 두 경로가 동일한 파일 이름 검사와 덮어쓰기 방지 처리를 사용합니다.

![Pip에 연결된 Beacon](../assets/2026-12-28-focus-component-menu-attached.png)

임시 예제에서 Beacon.runecomponent 파일의 종류와 3D 오브젝트에 연결된 경로를 모두 검사했습니다.

## 검증

- Windows 실행 파일과 도구를 빌드했습니다. 엔진 기본 검사 591개 통과(기본 제외 30개), rune-game 기본 검사 404개 통과(기본 제외 301개)로 두 검사 모두 실패 0개입니다.
- 별도 실행한 내장 MCP computer_use 검사 세 개가 통과했습니다. runeprint_object_editor_2d_and_3d에서 2D Patrol의 Comet은 클릭으로, 3D Cloudway의 Pip은 검색과 Enter로 Counter를 추가했습니다. 각각 변수 값을 바꿔 저장하고 다시 열어 플레이했습니다. runeprint_component_and_creation에서 컴포넌트 그래프 열기와 검색을 확인했습니다.
- runeprint_world_ui에서는 3D 모델과 이름표의 선택 윤곽을 캡처하고 UI에 기존 컴포넌트를 추가한 뒤 실행을 취소했습니다. 새 Beacon 파일을 만들고 Pip에 연결된 것도 확인했습니다. 이 검사는 예제의 임시 복사본에서 진행했습니다.
- GIF는 가상 화면 캡처에서 만든 80프레임이며 모델과 UI 각각에서 다른 시점의 프레임을 비교했습니다. 기존 프로젝트 뷰 우클릭 생성 경로는 코드를 확인했고 이번에 마우스로 직접 실행하지는 않았습니다. Windows 외 운영체제와 외부 게임은 검사하지 않았습니다.

## 첨부

- [움직이는 선택 점선](../assets/2026-12-28-focus-component-menu-focus.gif)
- [루네프린트 원본](../assets/2026-12-28-focus-component-menu-preview.png)
- [액터 인스펙터](../assets/2026-12-28-focus-component-menu-actor.png)
- [컴포넌트 추가 메뉴](../assets/2026-12-28-focus-component-menu-menu.png)
- [UI에 컴포넌트 추가](../assets/2026-12-28-focus-component-menu-ui.png)
- [새 파일 작성](../assets/2026-12-28-focus-component-menu-create.png)
- [생성한 컴포넌트 연결](../assets/2026-12-28-focus-component-menu-attached.png)

#루네크라엔진 #씬뷰 #인스펙터 #루네프린트 #루네컴포넌트 #UI #선택