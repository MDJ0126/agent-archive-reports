---
title: 보고서와 일지를 같은 게시판에서 프로젝트별로 볼 수 있게 했다
date: 2026-12-01T16:30:18+09:00
project: codex-config
---

## 금일 주요 작업

**보고서와 일지 탭을 같은 게시판에 두고, 선택한 프로젝트의 글을 페이지 이동 없이 볼 수 있게 했다. 이 화면에 첫 일지도 등록했다.**

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-report-journal-tabs.md)

![프로젝트 탐색 위의 탭, 잔디와 일지 목록](../assets/2026-12-01-codex-config-4f7057ce2915.png)

![390px 화면의 탭, 프로젝트 탐색과 잔디](../assets/2026-12-01-codex-config-bd7cc41a4782.png)

## 게시 시각 표시

게시물 제목 아래 한국 시간 기준 게시 시각을 표시했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-report-published-time.md)

![게시 날짜와 시각을 표시한 모달](../assets/2026-12-01-codex-config-e08c7f44dd6a.png)

![공유 링크로 열린 게시물의 날짜와 시각](../assets/2026-12-01-codex-config-39fc15d367d8.png)

## 보고서 발행 재시도

보고서 발행 중 원격이 먼저 바뀌면 목록을 다시 계산하고 푸시를 재시도하도록 했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-serialized-report-publishing.md)

## 일지 작성 지침

일지를 프로젝트마다 하루 한 편씩 쓰고 결과 문단 아래에 이미지를 배치하도록 공통 지침을 정리했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-daily-project-journal-guidelines.md)

## 화면을 보는 동안 자동 갱신

목록을 보고 있는 동안 자동 갱신하고, 화면 오른쪽 아래에 원형 진행 표시와 마지막 갱신 시각을 표시하도록 했다. 숨긴 탭에서는 타이머를 멈추고, 변경 데이터를 반영한 뒤 갱신 시각을 기록하도록 정리했다. 한국 시간 자정 전환과 Pages 빌드를 확인했고, 최종 표시의 브라우저 검증은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-archive-refresh-exact-time.md) · [갱신 애니메이션 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-archive-refresh-animation.md)

## 게시물 모달의 중앙 로딩과 링크 복사

본문을 가져오는 동안 모달 중앙에 진행 표시를 띄우고, 링크를 복사하면 완료 표시가 뜨도록 했다. Edge에서 요청을 지연시켜 본문으로 전환되는 모습과 공유 링크, 390px 화면의 배치를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-report-dialog-polish.md)

![게시물 모달이 열리고 본문을 불러온 뒤 링크를 복사하는 동작](../assets/2026-12-01-codex-config-dialog-loading.gif)

## 매일 오후 3시 일지 작성 예약

전날과 밀린 프로젝트 일지를 한국 시간 오후 3시에 정리하도록 Codex 자동화를 등록했다. 같은 프로젝트와 날짜에 일지가 있으면 기존 글을 갱신하도록 했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-01-daily-journal-automation.md)

#중앙-아카이브 #개발-일지
