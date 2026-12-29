---
title: 실행 그래프를 Rust로 사전 컴파일하고 Rig2D·렌더 텍스처·게임 필링을 확장했다
date: 2026-12-28T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**게임 전용 디버그·릴리즈에서 원본 그래프 없이 Rust 실행 코드를 사용하도록 전환했다. UI·골격·카메라·셰이더·게임 필링 편집기를 확장하고 중복 테스트 빌드를 줄였다.**

## 혼합 계층과 원본 동기화, 입력 창

![원본 UI 변경이 3D 씬에 반영된 화면](../assets/2026-12-28-runekra-engine-runeprint-ui-viewport-synced.png)

액터·UI·3D 모델의 혼합 하위 계층을 `.runeprint`에 담고 원본의 자식 추가·삭제를 인스턴스에 반영했다. 인스턴스별 재정의를 보존한다. 씬과 UI 인스펙터의 부모를 일치시키고 3D 투영 UI를 원본 뷰포트에서 편집한다. 메시 깊이에 따른 UI 가림은 미검증이다.

![입력 프로필 단일 축 미리보기](../assets/2026-12-28-runekra-engine-editor-title-input-axis.png)

공통 제목줄의 접기 동작을 제거하고 입력 프로필 경로, 2D 벡터·1D 게이지·버튼 상태를 표시했다. 초기 구형 프리팹 변환 검사 실패는 이 보고서에서는 미해결이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-runeprint-scene-instances.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-editor-title-input.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-runeprint-ui-viewport.md)

## 오브젝트와 컴포넌트의 네이티브 실행

![오브젝트 시작 이벤트 그래프](../assets/2026-12-28-runekra-engine-native-object.png)

초기 소스 조사에서 생성 Rust와 런타임 그래프 해석이 혼재하던 경로를 확인했다. 이후 프리팹 생성 전부터 오브젝트의 그래프를 작성하고 공유 `.runecomponent`의 변수·대기·생명주기를 각 인스턴스로 분리했다.

![부모 루네프린트와 재정의](../assets/2026-12-28-runekra-engine-native-overrides.png)

게임 전용 debug/release는 그래프·수식·행동 트리를 Rust로 빌드해 실행하며 지원하지 않는 노드·미등록 동작은 위치를 알려 빌드를 거부한다. 에디터 원본·중단점·미리보기는 유지했다. 예제 20, 캠프 가디언 102, 루멜른 41개 등록 스크립트를 확인했다. Windows 엔진 577/30 제외 및 예제399/279 제외(실패0), 별도 네이티브 검사도 통과했다. 다른 플랫폼 및 성능 향상은 별도 검증이 필요하다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-graph-native-audit.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-native-runeprint.md)

## 루네위젯에서 설정과 HUD를 제작한다

![게임 설정 문서 디자이너](../assets/2026-12-28-runekra-engine-widget-studio-designer.png)

초기 7시간 계획을 넘어 슬라이더·토글·드롭다운·스크롤·텍스트 입력 및 반복 목록/그리드를 편집하고 이벤트를 연결했다. 공용 설정 문서와 HUD를 2D Patrol·3D Cloudway에서 공유한다.

![디자이너에서 설정값 시험](../assets/2026-12-28-runekra-engine-widget-studio-trial.gif)

Alt+P 시험은 게임 스크립트를 실행하거나 기본값을 저장하지 않는다. 실제 설정에서 음량·음소거·품질을 연결하고 복원·저장을 검증했다. 가상 입력 조합과 큰 반복 목록은 성능 벤치마크가 아니며 실제 모바일은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-widget-authoring-plan.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-widget-studio.md)

## 메시 선택과 컴포넌트 추가 메뉴

![3D 메시를 따라 흐르는 선택 윤곽](../assets/2026-12-28-runekra-engine-mesh-silhouette-focus.gif)

초기 상자 점선을 실제 투영 삼각형의 외곽과 구멍 경계로 바꿨다. 캔버스 UI를 우선 검사하고 모델 메시를 광선으로 선택한다. 컴포넌트 추가 메뉴에서 내장 항목·프로젝트 컴포넌트를 검색하고 새 파일을 만들 수 있다. 선택 표시와 물리 충돌은 별개다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-focus-component-menu.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-model-selection-shape.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-mesh-silhouette.md)

## Rig2D 관절과 PNG 파츠를 씬에 적용한다

![골격의 회전 키와 파츠 재생](../assets/2026-12-28-runekra-engine-rig2d-studio.gif)

단일 스프라이트 메시 변형과 별도로 독립 PNG, 관절·피벗·그리기 순서·키프레임을 편집하는 Rig2D를 추가했다. 외부 Spine 호환을 주장하지 않는다.

![선택 액터의 Rig2D 컴포넌트](../assets/2026-12-28-runekra-engine-rig2d-scene.png)

도킹 탭에서 문서와 클립을 선택해 액터에 연결하고 취소·재실행·저장 후 다시 열기를 확인했다. 기본 렌더러는 기존 스프라이트를 대체하되 자체 렌더링 프로젝트에서는 추가 레이어다. 휠 드래그는 회전 편집과 분리하고 단축키의 Windows 문자 변환을 제한했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-sprite-rig-scope.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-rig2d-studio.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-rig2d-dock.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-rig2d-pan.md)

## 카메라 스택과 렌더 텍스처를 확장했다

![베이스와 오버레이 카메라 스택](../assets/2026-12-28-runekra-engine-camera-stack-mesh-stack.png)

일반 3D 메시 콜라이더와 Base/Overlay 역할, 순서·컬링·깊이 지우기, 볼륨 후처리를 추가했다. 여러 Base를 우선순위에 따라 합성하고 화면 분할 및 GPU 렌더 텍스처 출력을 지원한다.

![카메라 출력이 모니터 머티리얼에 표시](../assets/2026-12-28-runekra-engine-multi-base-render-textures-live.png)

독립 `.runerendertexture` 에셋을 카메라와 머티리얼에 연결하고 GPU 출력을 직접 표시했다. HDR 16비트 부동소수점과 2/4/8× MSAA를 지원하며 장치 기능에 따라 낮은 값으로 조정한다.

![렌더 텍스처 상세 설정과 미리보기](../assets/2026-12-28-runekra-engine-render-texture-inspector-unity6-3d.png)

Unity 6.0.83f1 인스펙터를 직접 대조한 전용 아이콘·조건별 옵션과 2D/배열/큐브/3D 차원, 밉맵·랩·깊이·필터·채널 미리보기·동적 해상도를 추가했다. 같은 에셋에 설정을 저장하며 별도 미리보기 파일은 생성하지 않는다. GPU·플랫폼별 전체 지원이나 Unity와 완전 동등함은 검증하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-mesh-collider-camera-stack-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-camera-stack-mesh.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-multi-base-render-textures.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-render-texture-assets.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-render-texture-hdr-msaa.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-render-texture-inspector-unity6.md)

## 그래프 구조가 바뀔 때 자동 배치하고 수식을 공유한다

![MCP에서 좌표 없이 연결하고 다시 연 머티리얼](../assets/2026-12-28-runekra-engine-mcp-auto-layout.png)

초기 조사에서는 자동 배치가 없었으나 이후 구조 변경 범위만 정리하도록 구현했다. 값만 수정하거나 연결을 복구하면 좌표를 보존하고 명시적 배치·고정 카드·메모를 우선한다.

![공유 함수 원본을 호출하는 3D 머티리얼](../assets/2026-12-28-runekra-engine-shader-library.png)

노드가 WGSL을 생성하고 읽기 전용 코드 탭으로 표시한다. 수학 노드를 로컬 서브그래프로 묶거나 `.runeshader` 원본의 프로젝트 공유 함수로 노출한다. 원본 수정 후 호출 파일의 바이트를 바꾸지 않고 결과가 갱신됐고 재귀 및 연결을 깨는 변경은 거부했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-shader-authoring.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-mcp-node-arrange.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-mcp-auto-layout.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-shader-functions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-shader-library.md)

## 게임 필링의 개별 효과와 사용자 프리셋

![동일 캡슐 접촉과 여덟 단독 효과 비교](../assets/2026-12-28-runekra-engine-capsule-compare.gif)

공통 이벤트에 히트스톱·스쿼시/스트레치·흔들림·줌·파티클·충격파·효과음·진동을 적용한다. 600프레임의 열 장면에서 같은 첫 접촉과 각 효과 활성화를 검사했다. 오디오가 포함된 비교 영상은 관련 원문에 기록됐다.

![사용자 이벤트와 공용 효과 프리셋 조작](../assets/2026-12-28-runekra-engine-feel-library-preview.gif)

인스펙터에서 8개 기본 이벤트와 사용자 이벤트를 개별 조절하고 프리셋을 저장해 다른 액터에 복사한다. 현재 화면용 Base에 카메라 연출을 적용하고 미리보기는 독립 공간에서 재생한다. 2D·3D에서 사용자 이벤트와 저장/재열기를 검사했다. 실제 스피커·패드 진동 및 외부 게임은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-game-feel-component.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-game-feel-impact.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-game-feel-events.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-game-feel-library.md)

## 백그라운드 출력과 중복 빌드를 줄였다

![백그라운드 가상 실행의 오디오 검사](../assets/2026-12-28-runekra-engine-offline-audio.png)

가상 프레임 범위에서는 새 오디오 장치와 편집기 효과를 차단하고 메모리 믹싱 및 사용자 설정은 유지했다. 장치 생성 0을 확인했으며 운영체제 전체를 무음으로 하는 기능은 아니다.

![엔진과 예제의 테스트 폴더 재사용](../assets/2026-12-28-runekra-engine-test-all-reuse.png)

백그라운드 논리 CPU 상한을 4개에서 6개로 조정하고 Cargo 작업 3개·테스트 스레드 2개·낮은 우선순위를 유지했다. 엔진과 예제를 test-all에서 같은 임시 폴더로 검사하고 성공·실패 후 정리한다. 별개 요청 사이의 영구 캐시는 추가하지 않았다.

![전후 전체 테스트 CPU 시간 실측](../assets/2026-12-28-runekra-engine-test-cpu-time.png)

동일 입력 Windows 측정에서 4개 CPU 별도 빌드 17분16초·2206.0 CPU초 → 6개 재사용 13분10초·1562.3 CPU초로 경과 23.7%, 누적 29.2% 감소했다. 같은 4개에서 재사용만 비교한 누적 CPU 감소는 25.9%다. 평균 점유율 17.74→16.47%, 최대는 비슷했다. 해당 조건별 1회 측정으로 다른 부하와 캐시 영향은 남는다. 두 단계 총 1,037개 통과·341개 제외, 실패0. 실제 편집기 프레임 시간과 macOS/Linux 실행은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-offline-audio.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-background-cpu.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-cpu-build-benchmark.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-test-all-reuse.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-28-test-cpu-time.md)

#루네크라-엔진 #Rust #루네프린트 #Rig2D #렌더텍스처 #셰이더 #게임필링 #CPU
