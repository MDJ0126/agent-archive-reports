---
title: 캠프 가디언을 Rust로 통합하고 가상 화면에서 방어전 입력을 검증했다
date: 2026-12-21T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**캠프 가디언을 Rust로 통합하고 Windows·웹 디버그 패키지를 만들었다. 씬과 자산 편집을 나누고, 실제 입력 장치를 건드리지 않는 가상 화면에서 방어전 이동과 점프를 확인했다.**

## Rust로 통합하고 공통 배포 도구를 엔진으로 옮겼다

![엔진 공통 도구의 이관 및 디버그 패키지 검증](../assets/2026-12-21-camp-guardian-engine-shared-tools-1221.png)

레거시 Godot 코드와 Android·iOS 빌드 구성을 걷어내고 공유 엔진은 남겼다. 오전에 검증한 Avalonia 모션 편집 시제품은 정리했다. 내보내기·실행기·MCP 로더는 RuneKra Engine이 맡고, 게임은 배포 대상과 포함 리소스를 정하도록 나눴다. PixelOE와 Pixel Snapper는 게임 전용 도구로 돌려놓고 기존 웹 노드와 프로젝트의 PixelLab 연동은 제거했다. 엔진 도구로 Windows와 웹 디버그 패키지를 만들었지만 브라우저에서 실제 플레이하거나 macOS·Linux에서 실행하지는 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/20261221-rust-only.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/20261221-avalonia-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/engine-shared-tools-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/camp-pixel-tools-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/retire-web-nodes-1221.md)

## 씬과 게임은 같은 화면을 보고, 자산은 루네프린트에서 편집한다

![공통 루네프린트 편집기의 컴포넌트 화면](../assets/2026-12-21-camp-guardian-rp-1221-component.png)

씬과 게임 뷰는 한 번 그린 프레임을 공유하도록 바꿨다. 씬 파일은 `.rune`, 기존 프리팹과 블루프린트는 `.runeprint`로 구분했다. 공통 편집기에서 컴포넌트·생성자·이벤트 그래프·행동 트리를 열 수 있게 했으며 기존 전투 그래프는 프레임 이벤트에 남겼다. 검증용 궁병 파일에서는 메모 그룹을 저장하고 다시 열어 문서가 일치하는 것을 확인했다. 타이틀 로고를 저장하지 않고 끄면 두 뷰에서 사라졌다가 새 창에서 복원됐다. 이는 씬 저장 검증과는 별개다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/studio-scene-shared-frame.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/runeprint-scene-icons.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/inspector-active-preview-collider.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/runeprint-editor-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/rp-memo-review-1221.md)

## 실제 키보드나 클립보드 없이 방어전 입력을 확인했다

![격리된 가상 방어전에서 이동과 점프를 확인한 화면](../assets/2026-12-21-camp-guardian-20261221-virtual-defense.png)

방향키 이동과 C 점프를 입력 액션에 연결하고 Q·W·E·R 카드 선택을 유지했다. Windows 자동 입력에서는 W로 카드를 선택해도 캐릭터는 움직이지 않았고 Esc로 선택을 취소했다. 별도 메모리와 렌더 화면에서 시작 버튼, 방어전 이동·점프를 확인했다. 가상 화면은 실제 키보드·클립보드에 연결하지 않고 설정 저장도 막았다. 행동 트리 디버거에서는 일시정지와 한 틱 진행을 검증했다. 최근 120틱 기록은 조회용이며 게임을 되감지 않는다. 두 유닛 비교와 Q값 시각화는 엔진 예제로 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/20261221-player-controls-runeprint.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/20261221-input-actions-mcp.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/20261221-virtual-computer.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/bt-live-synapse-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-21-mcp-workspace.md)

## 테이블 원본은 XLSX로, 배포 데이터는 JSON으로 나눴다

![Windows Studio의 스탯 표 편집 화면](../assets/2026-12-21-camp-guardian-xlsx-data-grid-1221.png)

테이블 10개를 XLSX 원본으로 관리하고 배포 시 JSON으로 변환하도록 했다. 변환한 10개 파일의 값과 자료형이 기존과 일치했고 Windows 편집기에서 범위 붙여넣기와 셀 확정 입력을 확인했다. 외부 변경은 편집 중인 내용이 없을 때 다시 읽는다. Excel 동시 편집은 확인하지 않았으며, 수식·추가 시트는 지원하지 않고 저장 시 서식을 다시 만든다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/xlsx-data-grid-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/sheet-theme-1221.md)

## 출시 로드맵을 서버 없이 열고 제작대 이동 기록을 복원했다

![Windows Studio 웹 탭에서 확인한 출시 로드맵](../assets/2026-12-21-camp-guardian-studio-web-1221.png)

출시 로드맵은 서버 없이 로컬 HTML로 열도록 바꿨고 Windows Studio 웹 탭에서 로드맵과 달력을 표시했다. 실제 Steam 보고서 가져오기는 확인하지 않았다. 제작대에서는 캐릭터 카드에서 에셋을 열고 첫 방문에 미등록 제작용 에셋을 등록하도록 했다. 탐색 기록과 고블린 전사 모션 문구 9개를 복원했다. 제작대 검사와 빌드는 통과했지만 실제 클릭이나 유료 주문은 하지 않았고, 게임 라이브러리의 MCP 도구 개수 검사 한 건은 실패했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/20261221-offline-release.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/studio-web-build-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/character-gallery-open-1221.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/production-prompt-history-1221.md)

#캠프-가디언 #RuneKra #Rust #루네프린트 #가상-입력 #행동-트리 #XLSX #출시-로드맵
