---
title: 씬의 액터와 UI를 한 계층에서 편집하고 프리팹·입력·빌드 프로필을 통합했다
date: 2026-12-27T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**씬별 액터·UI를 공통 계층에서 선택하고 부모 변환을 상속하도록 정리했다. 프로젝트 창의 프리팹 생성과 배치, 독립 입력 및 빌드 편집 창을 연결해 2D와 3D의 작업 흐름을 맞췄다.**

## 네 예제로 제작 도구와 런타임을 점검했다

![구름길 질주의 주행과 점프](../assets/2026-12-27-runekra-engine-production-run.gif)

구름길 질주와 혜성 순찰대에서 지원기 조작, 점프·접지·완주 또는 보스 클리어와 재시작을 확인했다. 균열 전선과 야간 탈출은 진형·자원·시야·카메라 등 주요 조작을 확인했으며 전체 완주는 아니다. 이전 2시간 2,084회 실행은 후속 변경 전 검사다.

![2D 월드에만 적용한 흑백 후처리](../assets/2026-12-27-runekra-engine-production-volume.png)

Unity·Unreal 조작을 참고한 캐릭터 컨트롤러, 카메라, 셰이더와 후처리 프로필, 선택·배치·지형 도구를 네 예제에서 점검했다. HUD 포함 여부를 분리하고 3D 깊이 초점과 카메라 이동 블러를 확인했다.

![개별 프리팹 속성 적용과 복원](../assets/2026-12-27-runekra-engine-production-override.png)

개별 속성 적용·되돌리기에서도 인스턴스 위치를 유지했다. MCP 다중 문서 처리와 충돌·중단 복구를 점검했다.

![2D·3D 장면 전환의 캐시 검사](../assets/2026-12-27-runekra-engine-production-cache.png)

3D→2D→타이틀→3D에서 캐시를 대조했다. 2D의 3,784,912바이트는 활성 효과 할당 요청이며 VRAM 측정치가 아니다. 셀 갱신만의 p95는 0.1442ms였다. 여러 실행의 중복을 제거한 엔진 569·예제 605 통과 기록은 아래 후속 검사와 합산하지 않는다. 브라우저·실기기·외부 계정은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-studio24-pause.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-production-tools.md)

## 허브에서 프로젝트 열기와 목록 제거를 분리했다

![공통 확인창의 버튼 반응](../assets/2026-12-27-runekra-engine-hub-dialog-hover.gif)

동명 프로젝트도 전체 경로로 구별하고 선택한 경로만 목록과 자동 검색에서 제외했다. 파일은 삭제하지 않으며 재등록할 수 있다. 확인창은 0.12초 호버 밝기와 손 모양 커서를 사용한다.

![두 프로젝트의 독립 로딩 창](../assets/2026-12-27-runekra-engine-hub-parallel.png)

프로젝트마다 빌드·진행·취소 상태를 분리하고 같은 경로 중복 요청을 막았다. 모의 오류 주입으로 다른 로딩 유지 확인; 실제 두 데스크톱 편집기 동시 실행은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-hub-remove-project.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-hub-dialog-hover.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-hub-parallel-launch.md)

## 씬에서 UI를 직접 편집하고 변형 간격을 조절했다

![번역된 UI와 씬 선택](../assets/2026-12-27-runekra-engine-scene-ui-picking-flight.png)

프로젝트 실행 시 언어 테이블을 초기화하고 코드로 그린 미리보기 UI의 선택과 계층 연동을 추가했다. 조합 이미지 내부의 개별 역할까지 구분하지는 않는다.

![중앙이 정렬된 벡터 추가 버튼](../assets/2026-12-27-runekra-engine-square-icons-20261227-framework.png)

작은 버튼을 18×18 논리 단위 벡터 아이콘으로 통일했다. 글꼴 기준선과 독립적으로 정사각형과 중앙 십자를 유지한다.

![UI 이동·크기·회전과 복원](../assets/2026-12-27-runekra-engine-ui-transform-snap-select.gif)

정지 상태에서 UI 위치·크기·회전을 조작하고 코드 UI는 원래 배치 대비 변경값을 저장한다. 2D·3D 예제 저장 후 재열기, 변경된 위치의 클릭과 실행 취소를 확인했다.

![정렬한 월드 스냅 도구 모음](../assets/2026-12-27-runekra-engine-scene-toolbar-spacing-world.png)

이동·회전·크기를 독립 스냅으로 지정하고 36픽셀 높이 공통 도구 모음에 24픽셀 버튼을 맞췄다. 좁은 공간은 자석 메뉴로 전환한다. 캔버스 최대 26픽셀 여백은 편집 보기만 바꾸고 게임 뷰를 유지한다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-scene-ui-picking.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-square-icon-buttons.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-ui-transform-snap.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-transform-toolbar-icons.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-scene-toolbar-spacing.md)

## 입력 프로필과 빌드 설정을 독립 창으로 열었다

![독립 인풋 시스템의 액션과 바인딩](../assets/2026-12-27-runekra-engine-input-system-window-editor.png)

기존 63개 액션의 시작 구성을 보존하고 assets 아래 .runeinput 파일을 탐색한다. 프로필·액션·바인딩 ID로 사용자 키 변경을 분리한다. Split은 원본과 시작 목록을 바꾸지 않는다. F8 또는 파일 더블클릭으로 같은 창을 재사용하며 프로필을 저장하고 전환 시 미저장 변경을 확인한다.

![프로젝트 설정의 프로필 검색과 시작 목록](../assets/2026-12-27-runekra-engine-input-system-window-settings.png)

설정에는 파일 검색과 시작 활성화 목록만 남겼다. 복사한 2D 공격·3D 점프의 키 변경과 복원, 우선순위를 검사했다. 구형 파일 읽기와 새 ID 필드는 구분하며 물리 입력 장치와 OS 창은 미검증이다.

![독립 빌드 프로필 창](../assets/2026-12-27-runekra-engine-build-player-windows-build.png)

Ctrl+Shift+B로 플랫폼·콘텐츠 프로필·씬·사전 검사·빌드 명령을 열고 명시적 기본값 저장만 시작 설정을 바꾼다.

![제품과 플랫폼별 플레이어 설정](../assets/2026-12-27-runekra-engine-build-player-windows-player.png)

제품명·해상도·플랫폼 설정은 플레이어에 남겼다. X는 창과 탭을 닫고 명시적 복귀만 다시 도킹한다. 가상 창에서 크기·배율·테마를 비교했으며 예제 Android 사전 검사는 SDK/NDK/JDK가 없어 실제 패키지 빌드를 증명하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-project-input-actions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-input-context-profile.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-input-profile-files.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-input-system-profiles.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-input-system-window.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-build-player-windows.md)

## 액터와 UI를 활성 씬에서 함께 편집했다

![Patrol의 액터와 웨이브 UI](../assets/2026-12-27-runekra-engine-scene-scoped-hierarchy-patrol.png)

월드 컴포넌트를 설정에서 씬 계층과 인스펙터로 옮겼다. Cloudway 예제의 Pip·Zip은 예제의 두 로봇이며 신규 프로젝트 필수 캐릭터가 아니다. 액터와 UI를 한 목록으로 합치고 현재 씬과 캔버스가 양방향 전환되도록 했다.

![액터와 UI의 부모 변환 상속](../assets/2026-12-27-runekra-engine-scene-root-and-inherited-transforms-ui.png)

드래그로 교차 유형 부모 변경·분리·순환 방지를 추가했다. 처음에는 위치만 상속했으나 후속으로 회전과 양의 축 크기도 적용했다. UI는 평면 XY 배율과 Z 회전이며 3D 투영·비균일 회전의 전단·음수나 0 배율은 이날 범위 밖이다.

![Title에 속한 메뉴만 보이는 계층](../assets/2026-12-27-runekra-engine-scene-scoped-hierarchy-title.png)

Title 메뉴를 Patrol에서 숨기고 캔버스가 없는 Cloudway의 이전 UI 문서는 저장·실행 취소용으로만 보존한다. Patrol06 웨이브가 재생 전·중·후 동일한 번호를 표시하도록 했다.

![액터의 공통 Tag·Layer·Static 헤더](../assets/2026-12-27-runekra-engine-shared-scene-object-fields-patrol.png)

이름·활성 상태·트랜스폼과 컴포넌트 구성을 정리하고 일반 오브젝트와 프리팹을 회색·파란 아이콘으로 구분했다. 게임 옵션을 탭 메뉴로 옮겼다. 액터/UI 태그·레이어·Static 헤더와 13px 체크박스를 통일했다. Layer는 분류용이며 물리 마스크와 별도, Static은 아직 자동 베이크나 최적화를 하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-world-component-scope.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-scene-actor-inspector.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-cloudway-pip-zip.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-unified-scene-hierarchy.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-drag-hierarchy-parenting.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-scene-root-and-inherited-transforms.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-scene-scoped-hierarchy.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-inspector-and-game-tab-menu.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-shared-scene-object-fields.md)

## 프로젝트 창의 공통 프리팹 작업 방식

![액터 프리팹 배치와 서로 다른 컴포넌트 아이콘](../assets/2026-12-27-runekra-engine-unified-prefab-workflow-patrol.png)

계층에서 프로젝트 창으로 끌면 프리팹을 만들고 큐브 목록에서 씬으로 다시 배치한다. 원본 선택·열기와 속성 적용·복원을 연결하고 19개 컴포넌트 아이콘을 구별했다. 빨간 탭은 스프라이트 재생기다.

![UI 프리팹 인스턴스와 원본 연결](../assets/2026-12-27-runekra-engine-unified-prefab-workflow-ui.png)

액터·UI·3D 원본을 같은 목록에서 찾되 기존 데이터와 각 속성 저장 형식은 유지한다.

![3D Bridge 하위 계층 복제](../assets/2026-12-27-runekra-engine-unified-prefab-workflow-world.png)

Bridge 323개에서 부모 1개와 자식 37개가 추가돼 361개가 됐다. 자식의 로컬 변환·부모 참조를 저장하고 재열기했다. 액터의 3단계 구조도 검사했다. 이 시점에는 혼합 유형 하위 트리 저장과 구조 변경 일괄 전파는 미지원이다. 최종 Windows 엔진 551건 통과·30건 제외, 예제 374건 통과·258건 제외, 실패 0건. 내장 가상 화면과 복사본 검증으로 실제 OS 창과 macOS/Linux는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-27-unified-prefab-workflow.md)

#루네크라엔진 #계층구조 #프리팹 #인스펙터 #인풋시스템 #빌드프로필 #씬편집
