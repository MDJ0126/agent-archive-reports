---
title: 게시물 모달의 X 버튼 제거
date: 2026-12-01T16:24:48+09:00
---

# 게시물 모달의 X 버튼 제거

## 사용자 요청 사항

바깥 영역을 눌러 게시물 모달을 닫을 수 있으므로 상단 X 버튼을 제거합니다.

## 작업 결과

게시물 모달 상단에는 링크 복사 버튼만 표시합니다. 모달 바깥 클릭과 Esc로 닫을 수 있으며, 열 때는 제목에 초점이 맞춰집니다. [구현 커밋](https://github.com/MDJ0126/agent-archive/commit/ed72961e32c1dee41e5d4f2f553badcde7a8684c)

![X 버튼을 제거한 공개 게시물 모달](../assets/2026-12-01-report-without-close-button.png)

## 검증

공개 게시판을 Edge에서 열어 X 버튼이 사라진 것을 확인했습니다. 바깥 클릭과 Esc로 각각 닫았으며 두 경우 모두 게시물 목록으로 초점이 돌아왔습니다. 공개 셸 빌드와 Git 변경 검사를 통과했습니다.

![공개 게시물 모달 상단의 링크 복사 버튼](../assets/2026-12-01-report-without-close-button.png)

## 첨부

- [공개 모달 스크린샷](../assets/2026-12-01-report-without-close-button.png)
