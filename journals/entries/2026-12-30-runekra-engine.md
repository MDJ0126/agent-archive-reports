---
title: 전체 Studio에서 게임 코드에 맞게 API를 선택하고 씬 파일 이동을 복구했다
date: 2026-12-30T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**씬·액터·에셋·RunePrint·UI를 분리하고 실제 게임의 네이티브 Studio 의존성을 25개에서 19개로 줄였다. 계층 구조에서도 현재 씬의 연결 파일을 선택할 수 있게 했다.**

## 게임이 쓰는 API만 자동으로 연결한다

![기능 변경에 따른 재빌드 범위](../assets/2026-12-30-runekra-engine-native-module-selection.png)

구현 라이브러리 22개와 API 26개로 분리했다. 자체 진입점에서는 5개 API를 직접 연결할 수 있고, 구현만 변경하면 해당 구현과 호스트가 갱신된다.

![활성 게임 코드별 자동 API 선택 결과](../assets/2026-12-30-runekra-engine-studio-auto-dependencies.png)

전체 Studio를 유지한 채 Rust 컴파일 오류를 바탕으로 필요한 기능을 켜고, 입력이 같으면 선택 기록을 재사용한다. 탐색 기능의 추가·제거 등을 포함해 1개 → 2개 → 1개 → 6개 의존성 전환에서 Cargo 파일을 유지했다. 일반 빌드와 플레이어 내보내기 방식은 유지했다.

![게임과 Studio의 상태 분리 및 재빌드 검사](../assets/2026-12-30-runekra-engine-studio-live-state.png)

씬 문서·시뮬레이션·RunePrint 상태 교환을 분리해 원본 게임 25개에서 6개를 제외했다. Studio 전용 기능 수정 시 게임 및 DLL 해시·수정 시각이 그대로였다. 공유 SceneRuntime의 전이 의존성 18개와 네트워크를 사용하는 원본 19개는 남아 있으며 공유 타입 변경은 재빌드를 일으킬 수 있다. Windows 통합 검사 엔진 628개, 예제 429개 통과. 외부 게임·다른 플랫폼·실행 중 교체·빌드 시간 개선율은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-30-native-module-selection.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-30-studio-auto-dependencies.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-30-studio-live-state.md)

## 계층 구조에서 씬의 원본 파일 찾기

![씬 이름의 우클릭 메뉴](../assets/2026-12-30-runekra-engine-hierarchy-scene-file-menu.png)

씬 이름의 우클릭과 더보기에서 씬 파일로 이동을 제공한다. 프리팹 편집 중 숨긴다.

![2D Patrol 연결 화면 파일 선택](../assets/2026-12-30-runekra-engine-hierarchy-scene-file-2d.png)

2D는 현재 화면의 runewidget, 3D는 활성 캔버스가 없으면 gameplay.runegame을 선택한다. 저장·재열기 없이 선택만 한다. Windows 엔진 628개·예제 429개 및 별도 MCP 경로 검사를 통과했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-30-hierarchy-scene-file.md)

#루네크라엔진 #Studio #Rust #게임-API #증분빌드 #씬 #계층구조
