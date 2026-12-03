---
title: 문서 관계도 새로고침 위치와 AGENTS.md 미리보기 수정
date: 2026-12-03T12:42:34+09:00
---

# 문서 관계도 새로고침 위치와 AGENTS.md 미리보기 수정

## 사용자 요청 사항

새로고침 후 문서 관계도의 가지 위치가 어긋나는 문제와 AGENTS.md 미리보기가 열리지 않는 문제를 확인합니다.

## 작업 결과

대시보드를 표시한 뒤 저장된 가지를 펼치고 좌표를 계산합니다. 프로젝트 디렉터리 분리 이후에도 AGENTS.md 미리보기와 원문 경로가 저장소 루트를 가리키도록 수정했습니다. 관련 Markdown 링크의 대시보드 경로도 맞췄습니다. 관계도는 빌드에서 Markdown을 수집해 index.html에 포함하며 브라우저에는 펼친 가지의 경로가 저장됩니다.

## 검증

로컬 Chrome에서 화면 너비 1440px 및 900px로 새로고침 후 부모 행과 펼친 패널 제목의 중심이 모두 일치했습니다. AGENTS.md 팝업 본문, 원문 URL 응답, 개발 지침으로의 이동을 확인했습니다. 사용자가 실행 중인 대시보드는 재시작하지 않았습니다.

![새로고침 후 개발 지침 가지 정렬](../assets/2026-12-03-document-map-reload.png)

![정상 로드된 AGENTS.md 미리보기](../assets/2026-12-03-agents-markdown-preview.png)

## 첨부

- [새로고침 후 개발 지침 가지 정렬](../assets/2026-12-03-document-map-reload.png)
- [AGENTS.md 미리보기](../assets/2026-12-03-agents-markdown-preview.png)

#문서-관계도 #새로고침 #AGENTS #Markdown #대시보드
