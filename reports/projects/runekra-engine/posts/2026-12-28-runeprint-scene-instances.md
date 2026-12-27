---
title: 루네프린트에 혼합 계층 저장과 원본 변경 반영
date: 2026-12-28T02:08:38+09:00
---

# 루네프린트에 혼합 계층 저장과 원본 변경 반영

## 사용자 요청 사항

루네프린트 하나에 액터, UI, 3D 오브젝트를 부모와 자식으로 함께 담고, 원본에서 자식을 추가하거나 삭제하면 연결된 인스턴스에도 반영되도록 요청했습니다.

## 혼합 계층 저장과 배치

![Patrol에서 Comet과 Comet3의 3단계 계층을 비교하는 화면](../assets/2026-12-28-runeprint-scene-instances-mixed.png)

기존 루네프린트에는 이미 컴포넌트와 스크립트, 자식 계층 편집 기능이 있었습니다. 이번에는 씬 계층 구조에서 루트를 프로젝트 창으로 끌면 하위 오브젝트를 같은 `.runeprint` 파일의 `sceneComponents`에 기록하도록 연결했습니다. 원본의 각 자식 키와 씬 오브젝트의 대응 관계는 인스턴스별로 보관합니다.

Patrol에서 액터 Comet 아래의 3D 모델 Blade에 UI 오브젝트 Scout01을 붙였습니다. Comet을 프로젝트 창으로 끌어 만든 Comet_2.runeprint를 다시 배치하자 Comet3 아래에 Blade3, 그 아래에 Scout01_1이 생겼습니다.

## 원본에서 자식 추가와 삭제

![루네프린트 편집기에서 3D 오브젝트에 UI 자식을 추가하고 저장한 화면](../assets/2026-12-28-runeprint-scene-instances-studio.png)

인스펙터에서 연결된 원본을 열고 구성 탭에서 Blade에 UI 자식을 추가한 뒤 저장했습니다. 오른쪽 계층 구조의 Blade와 Blade2 아래에 각각 UI 자식이 생겼습니다.

![원본에서 UI 자식을 삭제하고 저장한 뒤 두 인스턴스가 갱신된 화면](../assets/2026-12-28-runeprint-scene-instances-delete.png)

원본에서 같은 자식을 삭제하고 저장하자 두 인스턴스에서 해당 UI만 사라졌습니다. 원본 변경은 저장 시점에 반영합니다. 기존 액터 프리셋, UI 템플릿과 3D 씬 내부의 기존 프리팹은 일괄 변환하지 않았습니다.

## 씬을 다시 연 결과

![저장하고 다시 연 뒤의 혼합 계층과 UI 인스펙터](../assets/2026-12-28-runeprint-scene-instances-reopen.png)

저장 후 편집기를 다시 열어 Comet3 → Blade3 → Scout01_1의 연결과 플레이 모드 진입을 확인했습니다. UI 인스펙터의 부모 칸은 캔버스 내부의 부모만 표시합니다. 그래서 계층 구조에서 Scout01의 부모가 Blade여도 이 칸은 Canvas로 표시됩니다.

## 3D 씬

![Cloudway에서 자식 37개를 가진 Bridge를 두 번 배치한 결과](../assets/2026-12-28-runeprint-scene-instances-world.png)

3D 전용 편집기의 가상 화면에서 Bridge 계층을 루네프린트로 추출한 뒤 다시 배치하고 실행 취소를 확인했습니다. 이 화면은 원본 파일 쓰기를 막기 위해 메모리에서만 작업했습니다. 별도 파일 테스트에서는 3D 씬과 원본을 저장하고 다시 읽어 자식 변경과 인스턴스 속성 보존을 검사했습니다.

## 검증

- Windows 빌드 성공. 엔진 테스트 551개 통과, 30개 기본 제외. rune-game 테스트 375개 통과, 258개 기본 제외. 두 테스트에서 실패는 0개였습니다.
- 별도 실행한 project_prefab_roundtrip과 world_prefab_drag도 통과했습니다. 2D Patrol, 3D Cloudway, UI Title에서 각각 추출, 배치, 저장, 다시 열기와 플레이 모드 진입을 확인했습니다.
- 3D 원본의 자식을 추가한 뒤 삭제하고 씬을 다시 불러왔습니다. 두 인스턴스가 함께 갱신됐고 첫 인스턴스의 X값은 27로 유지되면서 Y와 Z는 원본의 5와 6을 따랐습니다.

- 화면은 내장 MCP `computer_use`의 가상 뷰포트와 예제 프로젝트 복사본으로 확인했습니다. 실제 데스크톱과 외부 게임은 사용하지 않았습니다.
- 혼합 계층의 UI 편집은 통합 씬에서 확인했습니다. 3D 전용 편집기는 UI 노드의 위치와 계층만 반영하며 UI 자체를 렌더링하지 않습니다. 루네프린트 그래프의 모든 실행 동작과 3D 재질 변환, 타 운영체제는 확인하지 않았습니다.

## 첨부

- [혼합 계층 재배치](../assets/2026-12-28-runeprint-scene-instances-mixed.png)
- [원본 자식 추가](../assets/2026-12-28-runeprint-scene-instances-studio.png)
- [원본 자식 삭제](../assets/2026-12-28-runeprint-scene-instances-delete.png)
- [다시 연 혼합 계층](../assets/2026-12-28-runeprint-scene-instances-reopen.png)
- [3D 계층 재배치](../assets/2026-12-28-runeprint-scene-instances-world.png)

#루네크라엔진 #루네프린트 #프리팹 #계층구조 #인스턴스 #UI #3D
