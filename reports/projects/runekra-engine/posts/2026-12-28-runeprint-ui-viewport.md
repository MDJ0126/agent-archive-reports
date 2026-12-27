---
title: 혼합 계층의 UI 부모와 루네프린트·3D 편집기 미리보기
date: 2026-12-28T03:58:49+09:00
---

# 혼합 계층의 UI 부모와 루네프린트·3D 편집기 미리보기

## 사용자 요청 사항

UI 인스펙터가 씬 계층 구조와 같은 부모를 표시하고, 3D 편집기와 루네프린트 원본에서 UI를 직접 볼 수 있도록 요청했습니다.

## UI 인스펙터

![Patrol 씬에서 Scout01의 실제 부모 Blade를 표시한 인스펙터](../assets/2026-12-28-runeprint-ui-viewport-parent.png)

Patrol을 저장하고 다시 연 뒤 Scout01을 선택했습니다. 계층 구조의 Comet → Blade → Scout01과 인스펙터의 부모 표시가 일치합니다. 캔버스 내부의 부모와 씬에서 연결한 부모가 다르면 계층 구조에 표시하는 씬 연결을 우선합니다.

![같은 씬의 다른 부모를 선택하는 목록](../assets/2026-12-28-runeprint-ui-viewport-menu.png)

부모 선택과 계층 구조의 드래그가 같은 변경 명령을 사용합니다. 씬 루트, 액터와 UI를 선택할 수 있고 자기 자신이나 자손은 목록에서 제외합니다.

![인스펙터에서 부모를 Comet으로 바꾼 결과](../assets/2026-12-28-runeprint-ui-viewport-after.png)

Scout01의 부모를 Blade에서 Comet으로 바꿨습니다. Ctrl+Z를 누르자 계층 구조와 인스펙터가 모두 Blade로 돌아갔습니다.

## 루네프린트 원본

![원본의 모델과 UI 전체 구성](../assets/2026-12-28-runeprint-ui-viewport-overview.png)

파일을 열고 뷰포트 탭을 선택하면 3D 모델과 UI가 같은 공간에 표시됩니다. 두 편집기의 최종 화면은 같은 Pilot.runeprint 파일을 사용했습니다.

![루네프린트 뷰포트에서 Pip과 이름표를 표시한 화면](../assets/2026-12-28-runeprint-ui-viewport-source.png)

예제 게임의 Pip 모델과 이미지를 사용해 가상 테스트용 에셋을 만들었습니다. 액터 아래 3D 모델에 패널을 붙이고, 패널에 아이콘과 호출명, 게이지를 배치했습니다. 뷰포트에서 문구를 클릭하면 해당 UI 자식이 선택됩니다.

## 3D 편집기

![3D 씬에서 같은 루네프린트의 UI를 선택한 화면](../assets/2026-12-28-runeprint-ui-viewport-placed.png)

같은 파일을 3D 씬에서 불러왔습니다. 오브젝트의 3D 위치와 UI 사각형의 픽셀 좌표를 분리했습니다. 모델에 붙은 UI는 카메라로 투영한 위치를 기준으로 그리며 두 편집기가 캔버스의 레이아웃과 렌더러를 함께 사용합니다.

![원본의 아이콘과 문구, 게이지를 변경한 결과](../assets/2026-12-28-runeprint-ui-viewport-synced.png)

원본 파일의 문구와 이미지, 게이지 길이를 바꿔 저장했습니다. 3D 편집기를 다시 열지 않아도 Pip이 Nova로 바뀌고 아이콘과 게이지가 갱신됐습니다. 상위 패널을 숨긴 뒤 하위 문구가 화면과 선택 대상에서 함께 사라졌습니다.

## 검증

- Windows에서 실행 파일과 도구를 다시 빌드했습니다. 고정한 소스 복사본에서 엔진 검사 560개가 통과했습니다(기본 제외 30개, 실패 0개).
- rune-game 기본 검사 결과는 385개 통과, 5개 실패, 기본 제외 263개입니다. native_graphs에서 소스 노드 제거, 스크립트 연결, 네이티브 씬 실행이 실패했습니다. rune_source는 네이티브 스크립트 교체를 거부했고 player는 패키지의 오디오 경로에서 기대한 값을 찾지 못했습니다. 이 다섯 건은 미해결입니다. 이번 편집기 검증으로 패키지와 네이티브 플레이어의 정상 동작까지 확인할 수는 없습니다.
- 검사 중 작업 폴더에서 루네프린트 확장자와 위젯 파일이 변경돼, 이전 바이너리가 새 HUD의 bindings 항목을 인식하지 못했습니다. 예제와 엔진을 함께 복사해 이 영향을 분리하고, 저장된 허브 테스트의 모듈 참조 및 메모리 할당기 중복 수정도 포함해 다시 검사했습니다.
- 중간에 빌드를 막던 키 설정 초기화의 슬롯 이름 추출, 공통 인스펙터 헤더의 접근 범위, 상속 테스트 데이터에서 누락된 괄호도 보완했습니다.
- 기본 제외 항목 중 hierarchy_drag_parenting, project_prefab_roundtrip, world_prefab_drag, runeprint_world_ui를 별도로 실행해 네 개 모두 통과했습니다. 내장 MCP computer_use로 예제 복사본에서 화면을 확인하고 가상 뷰포트를 닫았습니다.
- 2D Patrol과 3D Cloudway에서 부모 변경과 실행 취소, 저장 후 재열기와 플레이를 확인했습니다. 혼합 에셋을 두 번 배치한 뒤 원본 자식의 추가와 삭제가 반영되는지도 확인했습니다.
- 3D 장면의 mixed_runeprint_ui_roundtrips_with_native_parent_and_overrides 검사에서 인스턴스 두 개를 배치했습니다. 원본의 부모와 위치 변경을 반영하면서 한 인스턴스의 별도 문구를 유지하는지 확인하고 다시 연 씬을 재생했습니다.
- 3D UI는 화면에 투영해 표시합니다. 메시 깊이에 따른 가림, 외부 프로젝트, 다른 운영체제는 검증하지 않았습니다.

## 첨부

- [UI 인스펙터의 실제 부모](../assets/2026-12-28-runeprint-ui-viewport-parent.png)
- [부모 선택 목록](../assets/2026-12-28-runeprint-ui-viewport-menu.png)
- [부모 변경 결과](../assets/2026-12-28-runeprint-ui-viewport-after.png)
- [원본 전체 구성](../assets/2026-12-28-runeprint-ui-viewport-overview.png)
- [루네프린트 원본 뷰포트](../assets/2026-12-28-runeprint-ui-viewport-source.png)
- [3D 편집기 UI 선택](../assets/2026-12-28-runeprint-ui-viewport-placed.png)
- [원본 변경 반영](../assets/2026-12-28-runeprint-ui-viewport-synced.png)

#루네크라엔진 #루네프린트 #프리팹 #계층구조 #인스펙터 #UI #3D
