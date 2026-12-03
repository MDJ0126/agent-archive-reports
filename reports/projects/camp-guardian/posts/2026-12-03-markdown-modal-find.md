---
title: Markdown 모달 전용 검색
date: 2026-12-03T22:18:00+09:00
---

# Markdown 모달 전용 검색

## 사용자 요청 사항

Markdown 문서를 팝업으로 읽을 때 Ctrl+F로 문서 안에서 검색할 수 있게 해 달라고 요청하셨습니다.

## 작업 결과

Markdown 문서 미리보기의 상단에 전용 찾기 창을 추가했습니다. 본문 일치 항목과 현재 결과를 강조하고 현재 번호와 전체 결과 수를 표시합니다. 위아래 버튼 또는 Enter와 Shift+Enter로 결과 사이를 이동하며 Esc는 검색창을 먼저 닫습니다.

![Chrome에서 문서 검색 결과 1 / 6 표시](../assets/2026-12-03-markdown-modal-find.png)

## 검증

Chrome에서 대시보드의 문서 안내 Markdown을 열고 '문서' 검색 결과 6개, Enter와 Shift+Enter 이동, 결과 없음 표시, Esc로 검색창과 문서 모달을 차례로 닫는 동작을 확인했습니다. JavaScript 문법 검사와 변경 파일의 Git 공백 검사를 통과했습니다. 캠프 가디언 main에 06f90bd31을 푸시했습니다. 배포 화면은 미확인입니다.

## 첨부

- [Chrome 검색 결과 화면](../assets/2026-12-03-markdown-modal-find.png)

#캠프-가디언 #대시보드 #Markdown #문서-모달 #문서-검색
