---
title: 대시보드 Codex 대화 연동 검토
date: 2026-12-07T13:27:30+09:00
---

# 대시보드 Codex 대화 연동 검토

## 사용자 요청 사항

화면을 오가지 않고 캠프 가디언 대시보드 안에서 Codex 대화를 이어갈 수 있는지 확인합니다.

## 작업 결과

로컬 Node.js 서버에 Codex를 연결할 수 있습니다. 대시보드에서 시작한 대화의 재개는 SDK로 가능하며, 저장된 대화 목록과 기록 조회에는 App Server가 적합합니다.

![연동 구조와 검증 범위](../assets/2026-12-07-codex-dashboard-session-review.png)

## 검증

기존 serve-docs.mjs가 127.0.0.1에서 수신하는 것을 소스에서 확인했습니다. 새 연동 및 기존 데스크톱 대화의 호환성은 실행 검증 전입니다. [Codex SDK](https://learn.chatgpt.com/docs/codex-sdk) · [Codex App Server](https://learn.chatgpt.com/docs/app-server)

## 첨부

- [연동 구조와 검증 범위](../assets/2026-12-07-codex-dashboard-session-review.png)

#캠프-가디언 #대시보드 #Codex #대화-세션
