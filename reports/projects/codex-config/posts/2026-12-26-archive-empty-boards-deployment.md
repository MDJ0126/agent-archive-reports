---
title: 빈 게시판 디자인 배포와 공개 사이트 확인
date: 2026-12-26T07:33:34+09:00
---

# 빈 게시판 디자인 배포와 공개 사이트 확인

## 사용자 요청 사항

일지와 보고서가 비었을 때 표시하는 새 화면을 배포하고, 앞으로 사이트를 수정할 때마다 배포까지 진행해 달라는 요청입니다.

## 작업 결과

![공개 사이트에서 확인한 루네크라 엔진 일지](../assets/2026-12-26-archive-empty-boards-deployment.png)

에이전트 아카이브의 main에 디자인 변경과 작업 지침을 함께 반영했습니다. 앞으로 사이트 수정 시 관련 검증, 해당 변경의 커밋과 푸시, GitHub Pages 배포 및 공개 화면 확인까지 진행하도록 AGENTS.md에 기록했습니다.

[디자인 작업 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/codex-config/posts/2026-12-26-archive-empty-boards.md)

## 검증

관련 Node 테스트 17건을 통과했습니다. GitHub Actions에서 빌드, 배포, 공개 페이지 대조 단계가 모두 성공했습니다. Chrome에서 공개 사이트의 app.js와 style.css를 내려받아 커밋에 포함된 파일과 바이트 단위로 일치하는지 확인했습니다.

루네크라 엔진 일지에서 ‘보고서 보기’를 누르면 같은 프로젝트의 보고서 20건이 첫 목록에 표시됐습니다. 검색 결과가 없는 상태에서 ‘검색어 지우기’를 누르면 목록이 복원됐습니다.

[소스 커밋](https://github.com/MDJ0126/agent-archive/commit/012bcba96285035f262dc4812a846b2b29b87e64) · [배포 기록](https://github.com/MDJ0126/agent-archive/actions/runs/51857949752) · [공개 일지](https://mdj0126.github.io/agent-archive/journal/?project=runekra-engine)

## 첨부

- [배포 후 공개 화면](../assets/2026-12-26-archive-empty-boards-deployment.png)

#에이전트-아카이브 #게시판 #배포 #GitHub-Pages
