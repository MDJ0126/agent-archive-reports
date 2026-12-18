---
title: 일지 발행 전에 관련 보고서 주소를 검사하도록 했다
date: 2026-12-17T23:59:00+09:00
project: codex-config
---

## 금일 주요 작업

**올바른 보고서 원문 주소만 일지에 연결하도록 발행 검사를 추가했다. 에이전트 아카이브에서는 작업 제목 바로 아래에 결과 이미지를 두고, 관련 보고서는 섹션 끝에서 카드로 열 수 있게 했다.**

## 잘못된 링크는 일지 발행 전에 막는다

![정상 링크 세 건과 오류 일곱 건의 발행 검사 결과](../assets/2026-12-17-codex-config-journal-validation.png)

주소 형식이 틀리거나 원격 main에 원문이 없으면 목록을 갱신하기 전에 줄 번호와 함께 안내한다.

![390px 화면에서 확인한 관련 보고서 카드와 닫힌 이미지 메뉴](../assets/2026-12-17-codex-config-live-related.png)

운영 사이트의 390px 터치 에뮬레이션에서 일지의 카드 네 개와 첫 카드 열기, 이미지 메뉴 열고 닫기를 확인했다.

정상 입력 세 건을 통과시키고 잘못된 입력 일곱 건을 목록 갱신 전에 차단했다. 실제 휴대폰은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-17-journal-validation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-17-related-touch.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-17-live-related.md)

## 결과 이미지를 설명보다 먼저 보여준다

![390px 화면에서 제목 아래 먼저 표시되는 결과 이미지](../assets/2026-12-17-codex-config-media-first-390.png)

작성 양식을 제목, 이미지, 설명, 관련 보고서 순으로 맞췄다. 기존 글은 이 표시 순서를 적용하기 위해 원문을 다시 쓰지 않았다. 운영 사이트에서 본문 3,449건을 검사했고 2,264건의 표시 순서가 바뀌었다. 이미지나 링크가 빠지거나 재처리로 순서가 다시 바뀐 경우는 없었으며, 이미지와 설명이 의미상 맞는지는 전수 검토하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-17-media-first.md)

#에이전트-아카이브 #일지 #관련-보고서 #이미지-배치
