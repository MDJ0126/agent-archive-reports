---
title: 게임과 기획을 초기화하고 대시보드의 문서 관계도를 현재 원본에 연결했다
date: 2026-12-03T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**기존 게임 씬과 스크립트, 원정 데이터를 초기화했다. 대시보드는 현재 Markdown을 읽어 문서 관계도와 원문 미리보기를 표시하도록 바꿨다.**

이전 게임 기획 하위 페이지와 접근 경로를 정리하고, 원정 시트 두 개의 열 구조를 유지한 채 데이터 행을 비웠다. 대시보드 빌드와 생성 HTML에서 초기화 결과를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-03-game-reset.md)

## 문서 관계도에서 최신 Markdown 확인

로컬 대시보드에서 Markdown을 추가하거나 수정한 뒤 관계도에 다시 들어가면 관계와 제목이 갱신되고, 카드를 누르면 최신 원문이 열리도록 했다. Chrome에서 문서 추가·수정·삭제 결과를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-03-live-document-map.md)

![현재 Markdown 원본을 읽어 구성한 문서 관계도](../assets/2026-12-03-camp-guardian-live-document-map.png)

## 브람 이동 모션 복원

기존에 생성해 둔 브람 이동 프레임 전체를 반복 GIF로 묶어 제작대에 등록했다. 투명 배경의 128×128 GIF에 12프레임이 있고 제작대 데이터에서 결과를 조회할 수 있음을 확인했다. 실제 대시보드 재생은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-03-production-visual-review-removal.md)

![복원한 브람 이동 루프](../assets/2026-12-03-camp-guardian-production-visual-review-removal.gif)

## 이미지 변경 비교와 출시 일정

Git 이미지 비교에서 양쪽 확대와 이동을 동기화했다. 홈 일정과 카운트다운은 출시 계획 원문을 읽거나 저장할 때 함께 갱신하도록 했다. 브라우저에서 계획 날짜를 바꿔 홈에 반영되는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-03-git-image-diff-synchronized-view.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-03-dashboard-release-schedule-sync.md)

#캠프-가디언 #게임-초기화 #문서-관계도 #브람 #대시보드 #출시-계획
