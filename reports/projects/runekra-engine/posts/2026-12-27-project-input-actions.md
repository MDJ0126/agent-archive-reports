---
title: 프로젝트 설정의 입력 탭과 인풋 시스템의 관계
date: 2026-12-27T17:44:29+09:00
---

# 프로젝트 설정의 입력 탭과 인풋 시스템의 관계

## 사용자 요청 사항

루네크라 엔진의 프로젝트 설정에 있는 입력 탭이 인풋 시스템과 어떻게 연결되는지 확인했습니다.

## 작업 결과

![입력 설정에서 Jump 액션을 통해 게임으로 전달되는 흐름](../assets/2026-12-27-project-input-actions.png)

입력 탭은 인풋 시스템의 프로젝트별 액션 편집 화면입니다. 입력 액션 명령과 F8도 같은 탭을 엽니다. 여기서 키와 버튼을 액션에 연결하고 감도와 데드존을 조절합니다. 저장하면 프로젝트의 `assets/data/input.runeinput`에 기록됩니다.

예제 게임에서는 스페이스바, 게임패드 A, 터치 입력 TouchTop을 모두 Jump에 연결합니다. 인풋 시스템은 이 설정을 사용해 액션의 상태를 계산합니다. 게임 코드는 Jump가 방금 눌렸는지 확인합니다.

## 검증

- `src/studio_commands.rs`, `src/viewer.rs`, `src/project_settings.rs`에서 입력 액션 명령과 단축키가 같은 입력 패널을 여는 경로를 추적했습니다.
- `src/input_editor.rs`와 `src/input.rs`에서 설정 편집과 저장, 활성 입력 컨텍스트의 액션 상태 계산을 확인했습니다.
- `examples/rune-game/assets/data/input.runeinput`의 Gameplay.Jump 바인딩 세 개를 읽고 `examples/rune-game/src/session.rs`의 Controls::read와 대조했습니다.
- 소스와 설정 파일을 읽어 확인한 조사입니다. 엔진과 예제는 변경하지 않았으며 편집기 실행, 2D·3D 플레이 및 실물 장치 테스트는 수행하지 않았습니다.

## 첨부

- [Jump 입력 처리 흐름도](../assets/2026-12-27-project-input-actions.png)

#루네크라엔진 #프로젝트설정 #인풋시스템 #입력액션 #rune-game
