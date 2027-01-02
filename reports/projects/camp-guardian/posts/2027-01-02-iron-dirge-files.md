---
title: 작업 폴더에 남은 파일과 Git 삭제 상태 확인
date: 2027-01-02T21:11:03+09:00
---

# 작업 폴더에 남은 파일과 Git 삭제 상태 확인

## 사용자 요청 사항

현재 프로젝트 폴더가 비어 있는지 확인해 달라는 요청입니다.

## 작업 결과

![남은 파일 두 개와 Git 상태](../assets/2027-01-02-iron-dirge-files.png)

`.git`을 제외하면 작업 지침인 `AGENTS.md`와 아이콘 `assets/icon.png`만 남았습니다. 게임 소스와 실행 설정은 없습니다. 프로젝트 파일을 변경하거나 복원하지 않았습니다.

## 검증

`Get-ChildItem -Force`로 루트를 확인하고 assets 하위 파일을 재귀 조회했습니다. `rust-port` 브랜치의 HEAD는 `722788bd`입니다. `git ls-files`와 `git status --porcelain`을 대조한 결과 추적 파일 4,409개 중 4,408개가 삭제되고 AGENTS.md가 수정된 상태입니다. 삭제는 아직 커밋되지 않았고 아이콘은 미추적 파일입니다. 삭제 경위와 원격 저장소의 최신 상태는 확인하지 않았습니다.

## 첨부

- [파일 목록과 Git 상태 요약](../assets/2027-01-02-iron-dirge-files.png)

#아이언더지 #Iron-Dirge #작업폴더 #Git #파일삭제
