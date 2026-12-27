---
title: 루네프린트를 단일 JSON 노드 편집기로 통일하고 게임 데이터 표와 자동 배선 정리를 개선했다
date: 2026-12-26T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**루네프린트와 행동 트리를 공통 노드 편집기로 통일하고 두 게임의 실제 문서를 연결했다. 데이터 표를 독립 도킹 탭으로 분리해 수식과 시트 편집을 지원하고 자동 줄바꿈·공유 조회·분기 배선 교차를 줄였다.**

## 단일 원본과 네이티브 실행 범위를 확장했다

![최종 단일 노드 편집기](../assets/2026-12-26-runekra-engine-nodeonly-runeprint-studio.png)

초기 텍스트·분할 보기와 Rune 2 문법을 검토했으나 최종 사용자 흐름은 JSON .runeprint 단일 노드 원본으로 통일했다. Rust 플러그인 및 네이티브 코드 생성은 유지한다.

![행동 트리와 블랙보드](../assets/2026-12-26-runekra-engine-nodeonly-behavior-studio.png)

트리와 블랙보드를 동시에 편집하고 문서 경로·그래프·노드 ID로 검색한다. 2D XY와 3D XZ 작업에서 이동·도착·실패 분기와 데이터 전달을 검증했으나 전체 그래프의 네이티브 전환이나 모바일·웹 플레이를 뜻하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-source-design.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-graph-runtime.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-action-runtime.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-routing-runtime.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-flow-runtime.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-ruststyle-runtime.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-nodeonly-runtime.md)

## 팩터와 언어 표, 시트·수식 도구를 독립 편집기로 만들었다

![여러 시트를 관리하는 양방향 Summary](../assets/2026-12-26-runekra-engine-game-data-summary-sheets-summary.png)

팩터·언어를 개별 도킹 탭으로 분리하고 데이터 파일별 초안을 유지한다. 첫 행 이름·둘째 행 타입·세 번째 이후 값, Summary 설명의 양방향 반영과 충돌 방지를 검사했다.

![수식 입력 후 채우기 핸들로 비용 계산](../assets/2026-12-26-runekra-engine-game-data-excel-formulas-formula.png)

IronCalc로 ROUND 수식을 계산하고 상대·절대 참조 이동을 구별한다. XLSX는 식과 계산값, .runetable은 첫 표 계산값, .runesheets는 식 원문·추가 시트·틀 고정 정보를 저장한다.

![C4 기준 1~3행과 A~B열 고정](../assets/2026-12-26-runekra-engine-game-data-excel-formulas-frozen.png)

스크롤하면서 선택 셀 위·왼쪽의 행과 열을 유지한다.

![공통 도구 모음과 셀·행·열 메뉴](../assets/2026-12-26-runekra-engine-table-context-menus-ribbon.png)

넓은 화면에서는 기능별 도구 모음, 좁은 화면은 축약 아이콘과 메뉴를 사용한다. 셀·행·열 메뉴, 채우기와 값 변환을 제공한다. 표 관련 13건 집중 검사 통과, 당시 전체 라이브러리 API 도움말·작업공간 검사 2건 실패. 실제 Excel과 모든 수식·매크로·사용자 서식은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-studio-table-editors.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-game-data-summary-sheets.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-game-data-excel-formulas.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-table-context-menus.md)

## 공통 노드 편집기에서 두 게임의 그래프를 탐색했다

![같은 100% 배율에서 작아진 데이터 핀](../assets/2026-12-26-runekra-engine-node-studio-pinafter.png)

데이터 핀 지름을 10.2→7 논리 픽셀로 줄이고 포인터 판정 21×21은 유지했다. 진입점 확대, 검색·미니맵, 노드 구분과 좁은 창 편집을 지원한다.

![행동 트리 실행 순서 편집](../assets/2026-12-26-runekra-engine-node-studio-patrol.png)

위치 변경과 실행 순서를 분리했다. 순서 변경 모드를 켜야 형제 순서가 달라지고 실행 취소로 복원한다. 버전 없는 트리와 등록 노드, 원본 충돌을 검사하고 캠프 가디언·루멜른의 그래프 이동을 연결했다.

![경유점 저장과 다시 열기](../assets/2026-12-26-runekra-engine-graph-persistence-restoreBend.png)

경유점과 즐겨찾기를 복원하고 함수 추출 후 원래 값·결과를 검증했다. 읽기 전용 가상 편집기와 저장 가능한 격리 문서 API는 분리한다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-node-editor-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-node-studio.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-graph-persistence.md)

## 분기 배선과 긴 실행 흐름을 정리했다

![긴 실행 흐름을 여러 줄로 자동 배치](../assets/2026-12-26-runekra-engine-compact-rows-ChargeAfter.png)

카드 크기, 연결 수를 고려해 줄바꿈하고 수동 경유점과 실행 취소로 원본을 보존한다.

![테이블 조회 핀 15개의 배선 분리](../assets/2026-12-26-runekra-engine-reader-wires-Reader2DAfter.png)

출력 핀을 받는 카드 순서대로 정리해 테스트 그래프 교차 0쌍, 값 114~100의 전달·재열기·실행 취소를 확인했다.

![분기 그래프 정리 전](../assets/2026-12-26-runekra-engine-branch-routing-ChargeBefore.png)

실행 분기가 교차하던 상태다.

![분기 그래프 정리 후](../assets/2026-12-26-runekra-engine-branch-routing-ChargeAfter.png)

두 게임 문서 8개 연결 169개 유지, 교차 60→4쌍. 남은 카드 조건 1쌍과 훈련 3쌍도 기록했다. 최종 엔진 474개 통과·1개 실패·30개 제외, 그래프 22개 통과, rune-game 335개 통과·204개 제외. 실패는 이번 범위 밖 audio_device의 백그라운드 작업 관리자 불변식이며 실제 데스크톱·타 플랫폼은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-wire-routing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-compact-rows.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-reader-wires.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-branch-routing.md)

## 첫 실행 도구와 허브·게임뷰를 정리했다

![허브의 개발 도구 준비 진행률](../assets/2026-12-26-runekra-engine-capture-setup-1944.png)

25~26일 후속 기록에서 Windows 첫 실행 준비와 설치 동의, 실패 후 재감지를 정리했다. Git과 FFmpeg 임시환경 다운로드 확인, 초기화 Windows의 MSVC·Rust 전체 신규 설치는 미검증이다.

![Title 씬 계층과 게임뷰](../assets/2026-12-26-runekra-engine-title-game-view-input.png)

제목 씬 아이콘 및 정지 중 게임뷰 입력 차단을 개선했다. 위젯 클릭·호버와 편집기 입력 복원을 회귀 검사했다.

![네 면 루비와 각진 장식 아이콘](../assets/2026-12-26-runekra-engine-pastel-ruby.png)

투명 루비 아이콘을 10개 크기로 검사하고 새 프로젝트 기본 로고를 확인했다. 운영체제 작업 표시줄 캐시는 미검증이다.

![엔진 프로젝트와 28개 초기 보고서 목차](../assets/2026-12-26-runekra-engine-archive.png)

엔진 프로젝트를 아카이브에 등록하고 21~26일 초기 주제 28건의 목차를 정리했다. 기존 실험의 소급 목차이며 엔진 테스트를 다시 실행한 것은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-setup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-title-game-view-input.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-pastel-ruby.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-26-archive.md)

#루네크라엔진 #RunePrint #행동트리 #데이터편집기 #배선 #SDK
