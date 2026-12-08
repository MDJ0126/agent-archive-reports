---
title: 시작 화면에서 저장 기록을 선택해 마을에 들어갈 수 있게 했다
date: 2026-12-07T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**게임 시작 버튼에서 세 개의 저장 슬롯을 선택할 수 있게 했다. 빈 슬롯에서는 기록을 만들고, 기존 슬롯에서는 기록을 유지한 채 마을 진입 화면을 열도록 했다.**

Godot에서 새 기록 생성과 이어하기, 지원하지 않는 기록의 선택 차단, 타이틀 복귀를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-07-start-flow.md)
![세 개의 저장 슬롯](../assets/2026-12-07-camp-guardian-save-select.png)

## 대시보드 Codex 채팅

프로젝트 대화 기록을 열고 응답을 실시간으로 받으며, 권한 요청을 확인하고 이미지를 첨부할 수 있게 했다. 설치된 서버에서 실제 대화 목록을 조회했고, 승인과 스트리밍은 모의 서버로 검증했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-07-codex-chat-harness.md)
![이미지 첨부와 응답 스트리밍 검증](../assets/2026-12-07-camp-guardian-chat.gif)

## 언어별 픽셀 폰트

한국어, 일본어, 중국어 간체·번체에 각각 지정한 픽셀 폰트를 공용 UI 테마에 적용했다. 13개 로케일의 기본 폰트 적용을 테스트했고 일본어와 중국어 전체 번역의 줄바꿈은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-07-apply-locale-fonts-and-remove-unused.md)

## 로웬 공격 후보 비교

가로 196픽셀로 공격 1을 재생성하고 잡티 제거 전후를 비교했다. 두 프레임에서 이펙트나 잔상이 오른쪽 가장자리에 닿아 시안의 문제로 기록했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-07-rowan-196-clean-comparison.md)

#캠프-가디언 #저장-슬롯 #대시보드 #Codex #로컬라이징 #로웬
