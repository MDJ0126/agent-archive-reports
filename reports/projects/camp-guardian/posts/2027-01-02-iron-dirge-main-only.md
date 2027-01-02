---
title: 로컬과 GitHub에 main만 남기고 게임 아이콘 확인
date: 2027-01-02T21:23:32+09:00
---

# 로컬과 GitHub에 main만 남기고 게임 아이콘 확인

## 사용자 요청 사항

현재 상태를 main에 반영하고 양쪽 rust-port 브랜치를 삭제합니다. AGENTS.md와 assets/icon.png 두 파일을 유지하고 아이콘의 용도를 확인합니다.

## 작업 결과

![브랜치와 워크트리, 보존 파일 및 아이콘 비교 결과](../assets/2027-01-02-iron-dirge-main-only.png)

main을 e1e747d8에서 b6b3680b로 전진시켰습니다. GitHub에서 두 브랜치가 같은 커밋을 가리키는 것을 확인한 뒤 원격과 로컬의 rust-port를 삭제했습니다. 기존 커밋 이력과 두 파일은 유지했습니다.

assets/icon.png는 이전 게임에서 사용한 기사 지휘관 아이콘입니다. 12월 30일에 아이언 더지의 프로젝트 아이콘으로 복구한 기록이 있습니다.

[게임 아이콘 적용 기록](2026-12-15-knight-application-icon.md) · [프로젝트 아이콘 복구 기록](2026-12-30-iron-dirge-commander-icon.md)

## 검증

git ls-remote와 git branch로 원격과 로컬에 main만 남았음을 확인했습니다. git worktree list에는 작업 폴더 한 곳만 표시됐으며 미커밋 변경은 없습니다. 12월 15일 보관된 게임 아이콘과 현재 PNG는 모두 1,254×1,254이고 디코딩한 32비트 픽셀 데이터의 SHA-256이 일치했습니다. 현재 빌드 설정이 없어 실행 파일의 아이콘은 확인하지 않았습니다.

## 첨부

- [브랜치 정리 및 게임 아이콘 검증 결과](../assets/2027-01-02-iron-dirge-main-only.png)

#아이언더지 #main #브랜치정리 #게임아이콘 #기사지휘관
