---
title: 저장 데이터 창에서 게임별 값과 공용 설정 구분
date: 2026-12-21T23:08:38+09:00
published_at: 2026-12-26T07:41:11+09:00
---

# 저장 데이터 창에서 게임별 값과 공용 설정 구분

## 사용자 요청 사항

게임 진행 데이터와 편집기 환경설정을 분리해 저장하고 창에서 값을 직접 확인하도록 요청했습니다.

## 작업 결과

### 플레이 모드의 게임 데이터

![플레이 모드의 게임 데이터](../assets/view-21-preferences-66.png)

PlayerPrefs에서 음량, 영웅 레벨, 이름과 인벤토리 예시를 한곳에서 확인합니다. 단순 값과 구조화한 데이터의 타입을 구분하고 키별로 수정하거나 삭제할 수 있습니다.

### 편집기 공용 설정

![편집기 공용 설정](../assets/view-21-preferences-65.png)

EditorPrefs에서는 격자 표시와 씬 확대 배율, 마지막 도구 탭 등 프로젝트 사이에 공유할 설정을 관리합니다. 실행을 끝낼 때 사라져야 하는 값은 별도 SessionState에 둡니다.

## 검증

12월 21일 저장 데이터 창 단계에서 엔진 테스트 105개가 통과했습니다. 당시 클릭을 통한 수정·저장·삭제와 이후 모듈 재빌드 후 남긴 두 탭 화면을 확인했습니다. 독립 실행 게임의 저장소와 에디터 플레이 모드의 저장소는 구분됩니다.

[엔진 커밋 70db303](https://github.com/MDJ0126/runekra-engine/commit/70db303) · `src/prefs.rs` · `src/prefs_window.rs`

## 첨부

- [플레이 모드의 게임 데이터](../assets/view-21-preferences-66.png)
- [편집기 공용 설정](../assets/view-21-preferences-65.png)

#루네크라-엔진 #RuneKra #PlayerPrefs #EditorPrefs #저장
