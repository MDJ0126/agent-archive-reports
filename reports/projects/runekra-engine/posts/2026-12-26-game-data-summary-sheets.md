---
title: 게임 데이터 표에 타입 행과 여러 시트, 양방향 Summary 적용
date: 2026-12-26T10:33:46+09:00
---

# 게임 데이터 표에 타입 행과 여러 시트, 양방향 Summary 적용

## 사용자 요청 사항

기존 Unity 에셋 DesignDataTable에서 게임 데이터를 입력하던 방향과 시트 정의 방식을 찾아 루네크라 엔진에 적용합니다. 파일마다 데이터 시트를 추가하고 컬럼 설명을 함께 편집할 수 있도록 합니다.

## 입력 방향과 파일 구성

![게임 데이터 시트에서 1행에 이름, 2행에 타입, 3행부터 값을 입력하는 화면](../assets/2026-12-26-game-data-summary-sheets-data.png)

로컬에 보관된 DesignDataTable의 한국어 사용 안내서와 게임 테이블·Summary 예시 화면, 자동 생성 검증 기록을 대조했습니다. 일반 게임 데이터는 A1에 Id, A2에 int를 두고 옆으로 필드를 늘립니다. 각 레코드는 3행부터 아래로 한 행씩 입력합니다. 첫 열과 이름·타입 행은 스크롤할 때 고정합니다. 기존 데이터의 문자열 키는 선행 0과 참조를 보존하기 위해 string으로 둡니다.

파일은 상단 탭으로, 파일 안의 시트는 하단 탭으로 전환합니다. 팩터와 언어 테이블은 전용 편집기와 기존 저장 형식을 유지합니다.

[이전 보고서 · 독립 도킹 탭과 파일 전환](./2026-12-26-studio-table-editors.md)

## Summary와 원본 동기화

![여러 시트의 컬럼 이름, 자료형, 설명을 한곳에서 편집하는 Summary](../assets/2026-12-26-game-data-summary-sheets-summary.png)

파일마다 Summary를 하나 두고 Sheet, Id, Type, Description 순서로 기록합니다. Sheet는 원본 시트 이름이고 Id는 해당 컬럼의 이름입니다. 원본에서 이름이나 타입을 바꾸면 설명을 유지합니다. Summary에 정의를 추가하면 대상 시트에 새 열이 생깁니다. 기존 값을 변환할 수 없는 타입 변경은 반영하지 않습니다.

![시트를 추가하는 편집 화면](../assets/2026-12-26-game-data-summary-sheets-add.png)

아래쪽 + 버튼으로 시트를 추가합니다. 탭의 우클릭 메뉴에서 시트 이름을 바꾸거나 추가 시트를 삭제할 수 있습니다.

![새 시트의 Id 정의가 추가된 Summary](../assets/2026-12-26-game-data-summary-sheets-linked.png)

첫 시트는 기존 레코드 조회 경로와 연결됩니다. XLSX 파일에는 데이터 시트와 Summary를 함께 저장합니다. 기존 .runetable은 첫 시트 데이터를 유지하며 추가 시트와 정의는 같은 이름의 .runesheets에 저장합니다. 두 파일은 이동과 복사 시 함께 관리해야 합니다.

## 검증

![3D 예제의 Summary 설명 수정](../assets/2026-12-26-game-data-summary-sheets-edit.png)

- 엔진 기본 테스트 353건 통과, 28건 기본 제외. rune-game 기본 테스트 257건 통과, 130건 기본 제외. 두 실행에서 실패한 테스트는 없습니다.
- 테이블 라이브러리 2건이 통과했습니다. XLSX를 생성한 뒤 실제 셀 좌표로 이름 행과 타입 행, 데이터 및 Summary의 네 열을 검사했습니다. 엔진의 문서 테스트에서 기존 XLSX와 .runetable에 시트와 설명을 추가해 저장하고 다시 열어 원래 값과 추가 내용을 비교했습니다. 외부 수정 충돌과 변환할 수 없는 타입 변경도 확인했습니다.
- 2D Flight에서는 Items의 값을 바꿔 파일을 전환한 뒤 돌아와 실행 취소하고, Rewards로 이동해 시트를 추가했습니다. Summary에 새 시트의 Id가 생기는 것을 확인했습니다.
- 3D Run에서도 같은 과정을 수행하고 Summary의 D2 설명을 편집한 뒤 실행 취소를 확인했습니다. 두 화면에서 팩터와 언어 표의 독립 도킹, 수정 및 실행 취소도 함께 확인했습니다. 처음에는 관리 작업 폴더의 하위 경로에서 화면 테스트를 시작해 예제 복사본 검사가 거부했습니다. 새 관리 작업 폴더에서 다시 실행해 통과했습니다.
- 기본 실행에서 제외된 엔진의 project_data_capture와 rune-game의 project_sheets_in_both_games를 별도로 실행해 각각 통과했습니다.

화면 검증은 내장 MCP computer_use로 예제 복사본을 열어 수행했습니다. 실제 데스크톱 창, 외부 게임, Excel 및 Unity 실행은 확인하지 않았습니다. 원본 에셋의 전체 기능 중 게임 테이블의 입력 형식과 시트 및 Summary 동작을 적용했습니다. 수식, 차트, 별도 Enums 정의 시트와 사용자 서식 보존, Unity 코드 생성은 이번 범위에 포함되지 않습니다.

## 첨부

- [데이터 입력](../assets/2026-12-26-game-data-summary-sheets-data.png)
- [Summary](../assets/2026-12-26-game-data-summary-sheets-summary.png)
- [시트 추가](../assets/2026-12-26-game-data-summary-sheets-add.png)
- [시트 추가 후 정의](../assets/2026-12-26-game-data-summary-sheets-linked.png)
- [설명 변경](../assets/2026-12-26-game-data-summary-sheets-edit.png)

#루네크라엔진 #RuneKraEngine #DesignDataTable #엑셀 #데이터테이블 #XLSX #Summary #시트
