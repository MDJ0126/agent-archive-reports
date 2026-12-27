---
title: 월드 컴포넌트의 편집 범위와 설계 배경
date: 2026-12-27T17:40:33+09:00
---

# 월드 컴포넌트의 편집 범위와 설계 배경

## 사용자 요청 사항

프로젝트 설정에서 월드 컴포넌트로 무엇을 편집하는지, 어떤 도구를 참고했는지 조사했습니다.

## 작업 결과

![Pilot 프리셋을 공유하는 Comet과 Pip의 돌진 배율](../assets/2026-12-27-world-component-scope.png)

씬 액터 탭에서 특정 씬의 캐릭터나 사물을 골라 이동, 물리, 충돌, 카메라 등을 구성합니다. 프리셋 탭에서 공통값을 바꾸면 그 값을 상속하는 액터에 반영됩니다. 예제의 Pilot 돌진 배율을 바꾸면 3D의 Pip은 따라가고 2D의 Comet은 개별 값 1.56을 유지합니다.

프로젝트 설정의 게임 프레임워크와 월드 컴포넌트는 같은 gameplay.runegame 문서를 편집합니다. 전자는 시작 씬과 게임 모드 등을 정하고 후자는 씬별 액터와 공용 프리셋을 다룹니다.

도입 기록의 목적은 여러 장르에서 설정을 재사용하는 것이었습니다. 액터에 기능을 붙이는 구조는 [언리얼의 컴포넌트](https://dev.epicgames.com/documentation/en-us/unreal-engine/basic-components-in-unreal-engine)와, 개별 속성을 덮어쓰고 복원하는 방식은 [유니티의 프리팹 인스턴스](https://docs.unity3d.com/6000.0/Documentation/Manual/prefab-instance-inspector-reference.html)와 유사합니다. 이는 기능 비교입니다. 메뉴 이름과 위치를 특정 제품에서 가져왔다는 기록은 확인하지 못했습니다.

[월드 컴포넌트 도입 당시 보고서](./2026-12-23-world.md)

## 검증

메뉴가 등장한 커밋 5194336과 현재 src/project_settings.rs, src/gameplay_editor.rs, src/actor_inspector.rs, src/gameplay.rs 및 docs/gameplay.md를 대조했습니다. examples/rune-game/assets/data/gameplay.runegame에서 두 액터의 프리셋 연결과 개별 배율 유무를 검사했습니다. 코드 변경은 없으며 게임 실행과 화면 조작, 테스트는 진행하지 않았습니다.

## 첨부

- [2D와 3D 액터의 돌진 배율 비교](../assets/2026-12-27-world-component-scope.png)

#루네크라엔진 #월드컴포넌트 #프리셋 #씬액터 #프로젝트설정

