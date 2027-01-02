---
title: rust-port 생성 이력과 추가 워크트리 유무 확인
date: 2027-01-02T21:19:45+09:00
---

# rust-port 생성 이력과 추가 워크트리 유무 확인

## 사용자 요청 사항

rust-port 브랜치가 생긴 이유와 별도 워크트리가 있는지 확인해 달라는 요청입니다.

## 작업 결과

![두 브랜치의 파일 수와 등록된 워크트리 한 곳](../assets/2027-01-02-iron-dirge-branches.png)

등록된 워크트리는 현재 작업 폴더 한 곳입니다. 2026년 12월 21일 main에서 rust-port로 전환한 직후 Rust 게임과 루네크라 엔진 연동을 추가하는 커밋이 기록됐습니다. 직전 파일 삭제 커밋은 rust-port에만 반영됐습니다. GitHub 기본 브랜치 main에는 기존 파일 3,412개가 남아 있습니다.

## 검증

`git worktree list --porcelain`에 C:/Projects/iron-dirge 한 곳만 표시됐습니다. `git reflog`와 커밋 제목으로 생성 시점과 사용 목적을 확인했습니다. `git ls-remote --symref`로 확인한 원격 브랜치는 main과 rust-port 두 개이며 양쪽 모두 로컬과 커밋이 같습니다. `git rev-list --left-right --count main...rust-port` 결과는 0과 3입니다. 브랜치를 나누기로 한 당시 의사결정 배경은 확인하지 못했습니다. 프로젝트 파일과 브랜치는 변경하지 않았습니다.

## 첨부

- [브랜치와 워크트리 조회 결과](../assets/2027-01-02-iron-dirge-branches.png)

#아이언더지 #Git #브랜치 #rust-port #워크트리
