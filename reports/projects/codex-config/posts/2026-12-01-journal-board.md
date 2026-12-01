---
title: 일지 게시판 분리와 예제 일지 발행
date: 2026-12-01T16:31:26+09:00
---

# 일지 게시판 분리와 예제 일지 발행

## 사용자 요청 사항

보고서 저장소에 일지 원본을 별도 구조로 보관하고, 공개 일지 게시판과 예제 한 건을 발행합니다.

## 작업 결과

- 상단 메뉴에 일지를 추가하고 공개 목록을 만들었습니다.
- 같은 저장소의 journals/entries/에 Markdown 원본, journals/index.json에 일지 목록을 저장합니다. 첨부가 생기면 journals/assets/를 사용합니다.
- 발행 스크립트의 Journal 인수로 일지를 발행하도록 했습니다.
- [공개 일지 게시판](https://mdj0126.github.io/agent-archive/journal/)
- [첫 일지 · 작업이 끝나기 전의 기록](https://mdj0126.github.io/agent-archive/read/index.html?journal=2026-12-01-first-journal.md)

![예제 일지가 표시된 공개 일지 목록](../assets/2026-12-01-journal-board.png)

## 검증

Edge에서 상단 메뉴를 통해 일지로 이동한 뒤 예제 목록, 모달 본문, 클립보드에 복사한 링크와 공유 화면을 확인했습니다. 예제는 보고서 목록에 포함되지 않았고, 390px 너비에서 메뉴가 화면 안에 들어왔습니다. 공개 사이트 빌드와 관련 테스트 10개가 통과했습니다.

![공개 게시판에서 열린 첫 일지](../assets/2026-12-01-journal-modal.png)

## 첨부

- [일지 목록 스크린샷](../assets/2026-12-01-journal-board.png)
- [일지 본문 스크린샷](../assets/2026-12-01-journal-modal.png)
