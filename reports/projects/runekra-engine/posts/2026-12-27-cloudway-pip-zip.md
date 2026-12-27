---
title: 구름길 질주의 Pip과 Zip이 계층 구조에 표시되는 이유
date: 2026-12-27T19:18:20+09:00
---

# 구름길 질주의 Pip과 Zip이 계층 구조에 표시되는 이유

## 사용자 요청 사항

씬 계층 구조에 보이는 Pip과 Zip의 의미와 역할을 확인합니다.

## 확인 결과

![Cloudway의 액터 목록과 Pip을 선택한 인스펙터](../assets/2026-12-27-scene-actor-inspector-cloudway.png)

Pip과 Zip은 내장 예제 rune-game의 3D 게임 **구름길 질주**에 등장하는 두 로봇의 액터 ID입니다. Cloudway 씬에서 처음 조종하는 로봇은 Pip이고 교대할 수 있는 동료는 Zip입니다. 플레이 중 C 키나 화면 상단의 캐릭터 이름 버튼으로 교대합니다.

두 액터 모두 Pilot 프리셋과 Pip.glb 모델을 사용합니다. Zip은 모델 크기 배율이 0.9이며 점프와 돌진 입력이 서로 바뀌도록 설정되어 있습니다. 두 이름은 예제 씬에 저장되어 있으므로 새 프로젝트에서 같은 이름을 만들 필요가 없습니다.

## 검증

예제의 `assets/data/gameplay.runegame`에서 Runner 모드의 시작 폰과 Cloudway의 두 액터 정의를 확인했습니다. `src/session.rs`의 Run 경로에서 기본 폰과 동료의 매핑을 대조하고 `docs/sky-relay.md`에서 교대 조작을 확인했습니다. 이번 확인은 소스와 문서 검토이며 코드를 변경하거나 플레이를 다시 실행하지 않았습니다.

## 첨부

- [씬 액터 편집 검증에서 촬영한 Cloudway 화면](../assets/2026-12-27-scene-actor-inspector-cloudway.png)
- [관련 작업 보고서](2026-12-27-scene-actor-inspector.md)

#루네크라엔진 #rune-game #구름길질주 #Pip #Zip #씬액터