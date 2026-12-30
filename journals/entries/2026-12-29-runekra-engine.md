---
title: 편집기와 런타임 구현을 분리하고 재질·Android 내보내기를 확장했다
date: 2026-12-29T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**게임을 다시 컴파일하지 않는 네이티브 편집 경계를 정리하고 기능별 API 21개와 구현 17개를 분리했다. 3D 기본 셰이더 70종·2D 표현 22종, UI Context 분리와 Android 릴리스 복구도 적용했다.**

## 3D 표면과 스프라이트 재질 확장

![기본 3D 셰이더 32종 비교](../assets/2026-12-29-runekra-engine-surface-library-32-gallery.png)

기본 4종에서 32종으로 늘려 장르·분류를 검색하고 원본은 읽기 전용으로 유지했다. 이후 구현에서 70종으로 확대했다.

![유리 재질 상속과 반투명 미리보기](../assets/2026-12-29-runekra-engine-material-shaders-glass.png)

반투명·마스크·가산·사전 곱셈·곱하기 등을 제공하고 재질 상속을 16단계까지 허용했다. 텍스처와 인스턴스별 재정의를 연결한다. 시간·월드 위치·씬 색과 깊이, 정점 오프셋을 그래프에 추가했다.

![3D 씬의 투영 데칼과 재질](../assets/2026-12-29-runekra-engine-material-shaders-materials.png)

투영 데칼, 클리어 코트, 산란 근사와 굴절을 지원한다. 반투명 메시 단위 정렬은 서로 관통하는 면의 순서를 보장하지 않는다.

![Patrol 2D 스프라이트에 적용한 네온](../assets/2026-12-29-runekra-engine-material-shaders-patrol.png)

스프라이트 표현 22종과 게임별 프리셋을 제공한다. 예제의 가상 화면에서 결과를 비교했으며 실제 GPU 성능과 다른 플랫폼은 별도 검증 대상이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-builtin-shaders.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-surface-library-32.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-surface-feature-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-material-shaders.md)

## 제작 매뉴얼을 MCP에서 읽는다

![허브 프로젝트 생성부터 엔진 MCP 매뉴얼 조회까지](../assets/2026-12-29-runekra-engine-hub-no-agent-file.png)

새 게임에 지침이나 매뉴얼 사본을 만들던 초기 방식을 제거했다. 최종적으로 MCP 초기화 안내가 읽기 전용 game_production_guide를 제공한다. 기존 파일은 유지하며 외부 에이전트가 실제 안내를 따르는지는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-game-production-guide.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-mcp-only-game-guide.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-hub-no-agent-file.md)

## 게임 미리보기와 Studio UI 상태를 분리한다

![2D 비행 게임이 전용 글꼴과 위젯 간격을 적용한 상태에서 에디터가 고유 UI를 유지하는 화면](../assets/2026-12-29-runekra-engine-studio-game-context-isolation-flight.png)

공유 egui Context의 최우선 글꼴 등록으로 메뉴까지 주아가 적용되던 원인을 확인했다. 임시 글꼴 복구 뒤 최종적으로 에디터·게임·디버그 뷰의 Context와 텍스처를 분리했다. 정지 중에도 글자 좌표를 갱신하며 게임 창 닫기·클립보드 등의 운영체제 요청을 전달하지 않는다.

![루멜른의 게임 안내와 에디터의 계층 구조, 프로젝트 목록, grove-props 텍스처 인스펙터](../assets/2026-12-29-runekra-engine-lumern-studio-context-check-inspector.png)

실제 루멜른 진입점을 가상 뷰포트로 연결해 편집·재생·확대·정지에서 게임의 주아와 에디터의 프리텐다드가 각각 유지되는 것을 확인했다. 다른 위젯 상태와 포커스도 독립했다. 같은 프로세스이므로 네이티브 전역 변수나 파일 접근 격리는 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-editor-preview-fonts.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-editor-font-scope-analysis.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-studio-game-context-isolation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-lumern-studio-context-check.md)

## 게임과 편집 모듈 재빌드 경계

![시작 전 재사용과 핫 리로드 판정 실험](../assets/2026-12-29-runekra-engine-module-rebuild-diagnosis.png)

공용 라이브러리에서 편집기 소스까지 참조하던 의존성과 재사용 기록·컴파일 옵션의 차이를 조사했다. 이후 Studio와 도킹·인스펙터·셰이더 편집을 독립 라이브러리로 분리했다.

![Windows의 rune-game에서 모듈별 편집 전후에 해시와 수정 시각이 바뀐 산출물](../assets/2026-12-29-runekra-engine-studio-build-boundaries.png)

Windows 예제의 격리 복사본에서 각 편집 모듈만 수정했을 때 게임 DLL과 게임 라이브러리를 유지했다. 캐시 누락 시 해당 모듈과 사용처를 복구했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-module-rebuild-diagnosis.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-studio-module-split.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-studio-build-boundaries.md)

## 런타임 기능별 API 21개와 구현 17개

![네이티브 에디터에서 구현, API, 게임을 변경한 뒤 관찰한 재빌드 범위](../assets/2026-12-29-runekra-engine-runtime-api-dependencies.png)

2D·3D 길찾기, 충돌, 스프라이트, 진동, 오디오, TCP, 예측, 압축, WGSL 등에 값 연산과 이력 등을 더해 17개 구현을 분리했다. 네이티브 에디터에서 21개 API 크레이트를 사용하고 기존 980개 API 키와 게임 경로를 유지했다.

17개 구현을 각각 수정할 때 해당 구현과 호스트만 갱신됐다. 반면 공개 API 또는 통합 엔진 변경은 사용 게임과 편집 모듈도 재컴파일할 수 있다. 한 번씩 측정한 열기 시간은 변경 없음 5.21초, 2D 길찾기 구현 12.85초, 네트워크 API 54.74초였다. 동시 빌드 부하가 있었으므로 속도 향상률로 해석하지 않는다. 분리된 복사본에서 엔진 625건·예제 428건 통과(각각 34·309 제외)를 보고했다. 저장 UI와 다른 운영체제·외부 프로젝트·핫 리로드는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-runtime-feature-linking.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-runtime-api-dependencies.md)

## Android 릴리스와 시스템 뒤로가기

![릴리스 번들 크기와 모듈별 검증 수, Android 버튼 및 제스처 모의 시험 결과](../assets/2026-12-29-runekra-engine-android-export.png)

그래픽 의존성 및 추가 Java·리소스 내보내기를 복구했다. 잘못된 경로나 중복 클래스는 오류 처리하며 프로젝트가 시스템 뒤로가기 콜백을 켤 수 있게 했다. ARM64 Full 검증 번들의 511개 항목과 서명, 모의 Android 버튼·제스처 검사 및 루멜른 가상 화면을 확인했다. 실기기와 스토어 제출은 하지 않았다. 엔진 통합 검사 실패 항목은 수정 후 단독 통과했으며 전체 통합 명령은 다시 실행하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-android-export.md)

## 누적 엔진 변경을 원격에 반영

![변경 파일의 구성과 자동 커밋·푸시 순서](../assets/2026-12-29-runekra-engine-engine-autopush.png)

기존 네이티브 그래프, Rig2D, 게임 필링과 렌더링 등 누적 변경 436개 파일을 반영했다. 작업 검증과 정리 후 해당 변경만 커밋·푸시하고 원격 해시를 대조하도록 지침을 정리했다. 이후 기능별 빌드와 검증은 별도 변경으로 진행했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-29-engine-autopush.md)

#루네크라-엔진 #Rust #빌드 #Context #MCP #셰이더 #머티리얼 #Android #재컴파일 #Rig2D
