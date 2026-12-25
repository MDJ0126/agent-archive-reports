---
title: 데이터 표와 커스텀 인스펙터, 저장 데이터 관리
date: 2026-12-21T23:30:30+09:00
published_at: 2026-12-26T07:14:46+09:00
---

# 데이터 표와 커스텀 인스펙터, 저장 데이터 관리

## 사용자 요청 사항

프로젝트가 자체 데이터와 편집 창을 정의하고, 플레이어 저장값과 편집기 설정을 구분해 관리하도록 요청했습니다.

## 작업 결과

![데이터 표에서 헤더와 ID 열을 고정하고 여러 열의 값을 비교합니다.](../assets/capture-editor-data-2259.png)

데이터 표에서 헤더와 ID 열을 고정하고 여러 열의 값을 비교합니다.

![이미지와 음원, 글꼴, 이펙트의 미리보기를 같은 인스펙터에서 비교했습니다.](../assets/capture-editor-data-2268.png)

이미지와 음원, 글꼴, 이펙트의 미리보기를 같은 인스펙터에서 비교했습니다.

![플레이어 저장 데이터를 관리하는 창입니다.](../assets/capture-editor-data-66.png)

플레이어 저장 데이터를 관리하는 창입니다.

![데이터 표와 커스텀 인스펙터, 저장 데이터 관리 요약](../assets/2026-12-21-editor-data.png)

**작업 기록 · 2026년 12월 21~22일**  
표에서 헤더와 ID 열을 고정하고 F2 편집, 키보드 이동, 범위 복사와 붙여넣기, 행 복제, 정렬과 되돌리기를 지원했습니다. 그래프와 표 탭을 분리하고 검색·테마를 공통화했습니다.

**프로젝트 확장**  
DataAsset과 커스텀 인스펙터에 프로젝트별 필드를 연결합니다. 미리보기와 활성화, 컴포넌트 추가를 공통 인스펙터에 두고 EditorWindow로 제작 도구를 등록합니다. 창은 메뉴 경로와 도킹·팝업·모달 방식을 지정할 수 있습니다.

**저장 범위**  
PlayerPrefs는 게임별로, EditorPrefs는 편집기 공용으로, SessionState는 실행 중에만 사용합니다. 중첩 구조체와 배열을 저장하고 관리 창에서 검색·수정·삭제할 수 있습니다. editor_window_guide와 save_data_guide로 사용법을 조회합니다.

## 검증

당시 표 10개의 전환 전후 데이터 일치와 29개 파일의 인스펙터 확인 기록을 대조했습니다. 저장 관리 창 단계에서 105개 테스트와 수정·저장·삭제 입력 검증이 통과했습니다. 이후 MCP 안내 도구 두 개의 응답과 테스트 109개 통과도 기록됐습니다. 서로 다른 시점의 실행입니다.

[커밋 70db303](https://github.com/MDJ0126/runekra-engine/commit/70db303) · `src/data_asset.rs` · `src/prefs.rs` · `src/editor_window.rs`

[관련 보고서 · 표편집](../../camp-guardian/posts/xlsx-data-grid-1221.md) · [관련 보고서 · 검색](../../camp-guardian/posts/search-control-1221.md)

## 첨부

- [데이터 표에서 헤더와 ID 열을 고정하고 여러 열의 값을 비교합니다.](../assets/capture-editor-data-2259.png)
- [이미지와 음원, 글꼴, 이펙트의 미리보기를 같은 인스펙터에서 비교했습니다.](../assets/capture-editor-data-2268.png)
- [플레이어 저장 데이터를 관리하는 창입니다.](../assets/capture-editor-data-66.png)
- [작업 요약 도표](../assets/2026-12-21-editor-data.png)

#루네크라-엔진 #RuneKra #저장 #데이터테이블 #인스펙터 #EditorWindow
