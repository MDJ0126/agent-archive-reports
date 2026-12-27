---
title: 활성 씬에 맞춰 계층 구조와 인스펙터 전환
date: 2026-12-27T21:26:26+09:00
---

# 활성 씬에 맞춰 계층 구조와 인스펙터 전환

## 사용자 요청 사항

현재 씬에 속한 오브젝트만 표시하고, 열린 Unity 편집기에서 확인한 계층 구조 배치를 먼저 적용한 뒤 루네크라 엔진의 색과 아이콘으로 다듬는 작업입니다.

## 작업 결과

![Patrol의 액터와 웨이브 UI](../assets/2026-12-27-scene-scoped-hierarchy-patrol.png)

기존 계층 구조는 게임플레이 씬에서 액터를 가져오고 별도로 열려 있는 캔버스에서 UI를 읽었습니다. 이 때문에 Patrol을 선택해도 Title의 메뉴가 표시됐습니다. 씬 선택과 캔버스 선택을 양방향으로 연결하고, 전환할 때 이전 선택과 검색을 초기화했습니다. 예제의 웨이브 규칙은 rune-game 안에 두었습니다. Patrol로 처음 전환하면 Patrol01이 표시되며 다른 웨이브를 직접 선택해 편집할 수도 있습니다.

![Unity의 배치를 참고해 적용한 중간 화면](../assets/2026-12-27-scene-scoped-hierarchy-interim.png)

Unity 6의 SampleScene을 열어 둔 상태에서 도구 모음과 씬 행, 선택한 오브젝트의 위치를 확인했습니다. 생성과 검색은 한 줄에 두고, 씬 이름과 접기 화살표, 추가 메뉴를 그 아래에 배치했습니다. 16px 행과 왼쪽 표시·선택 열을 유지하면서 최종 화면에는 루네크라 엔진의 아이콘과 선택 색을 적용했습니다.

![메뉴 오브젝트가 보이는 Title 씬](../assets/2026-12-27-scene-scoped-hierarchy-title.png)

Title로 돌아오면 메뉴가 다시 표시됩니다. 이 화면에서 Patrol은 게임을 시작하는 버튼입니다. Patrol 씬의 액터와 적 배치는 표시하지 않습니다.

[관련 작업 · 계층 구조와 부모 변환 상속](2026-12-27-scene-root-and-inherited-transforms.md)

## 검증

![Cloudway의 Pip 및 Zip과 3D 인스펙터](../assets/2026-12-27-scene-scoped-hierarchy-cloudway.png)

Cloudway는 편집 가능한 캔버스가 없는 3D 씬입니다. 이전 UI 문서는 저장 및 실행 취소를 위해 유지하되 계층 구조, 씬 뷰와 인스펙터에는 연결하지 않습니다.

![Patrol06 재생 후 정지한 화면](../assets/2026-12-27-scene-scoped-hierarchy-wave.png)

처음 검사에서 정지 중에는 선택한 웨이브보다 하나 작은 번호가 표시됐습니다. 첫 업데이트를 기다리던 적 배치를 미리보기에서 즉시 생성하도록 수정했습니다. Patrol06은 재생 전과 재생 도중, 정지 후 모두 6으로 확인했습니다.

- Windows에서 엔진과 도구 빌드에 성공했습니다. 엔진 기본 테스트는 548건 통과, 30건 제외였습니다. rune-game은 웨이브 수정 후 관리 작업 폴더에서 전체 테스트를 재실행해 372건 통과, 254건 제외를 확인했습니다.
- 기본 테스트에서 제외된 내장 computer_use 편집기 시나리오 12건을 별도로 실행해 모두 통과했습니다. 웨이브 수정 후에는 씬 전환, 캔버스 부모 변경, 표시 및 선택 잠금, 씬 뷰 선택, 게임 화면에서 타이틀 버튼으로 진입하는 5건을 다시 확인했습니다.
- 2D Patrol과 3D Cloudway에서 부모 변경, 순환 차단, 회전 및 크기 상속, 실행 취소와 다시 실행, 저장 및 다시 열기, 재생과 정지를 확인했습니다. 씬 전환 검사에서는 Title과 Mission, Scout01, Comet, Pip 행이 각 소유 씬에만 나타나는지 비교했습니다.
- Unity에서 직접 비교한 범위는 SampleScene 계층 구조와 선택 상태입니다. 최종 디자인에는 루네크라의 탭과 메뉴, 씬 전환 방식과 색상을 사용했습니다. macOS 및 Linux와 실제 운영체제 창에서 루네크라 편집기를 조작하는 경우는 확인하지 않았습니다.

## 첨부

- [Patrol06 정지 후 복원](../assets/2026-12-27-scene-scoped-hierarchy-wave.png)
- [중간 배치](../assets/2026-12-27-scene-scoped-hierarchy-interim.png)
- [Patrol](../assets/2026-12-27-scene-scoped-hierarchy-patrol.png)
- [Cloudway](../assets/2026-12-27-scene-scoped-hierarchy-cloudway.png)
- [Title](../assets/2026-12-27-scene-scoped-hierarchy-title.png)

#루네크라엔진 #계층구조 #씬전환 #인스펙터 #캔버스 #rune-game