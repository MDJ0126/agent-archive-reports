---
title: 프로젝트 파일 작업 공통화와 실제 UI 폴더명 표시
date: 2026-12-09T23:51:28+09:00
---

# 프로젝트 파일 작업 공통화와 실제 UI 폴더명 표시

## 사용자 요청 사항

UI 관리에서 폴더 별칭을 제거하고, 페이지와 모달의 파일 탐색·작업 기능을 재사용 가능한 컴포넌트로 공통화합니다.

## 작업 결과

공용 createProjectFileBrowser가 폴더 이동, 선택, 드래그, 파일 작업, 상태 표시줄과 공용 스타일을 제공하도록 분리했습니다. mountProjectFileBrowser는 페이지에 배치하고 openProjectFilePicker는 모달 프레임과 첨부 결과 전달을 담당합니다. 파일 작업 권한은 라이브러리 설정에서 판정합니다. UI 관리에선 shared, battle, existing, guild, illustrations, outline_free 등 실제 폴더 이름을 사용합니다.

![공용 탐색기를 적용한 UI 관리의 실제 폴더명과 다중 선택](../assets/2026-12-09-project-file-browser-component.png)

## 검증

Chromium에서 UI 관리의 트리 이름과 shared/guild 경로 표시를 확인했습니다. 페이지와 파일 선택 모달에서 카드 이미지 네 장을 각각 드래그 선택하고 모달이 선택한 네 파일을 반환하는 것을 확인했습니다. Ctrl·Shift 다중 선택, 복사, 이름 변경 입력, 삭제 확인과 폴더 이동 요청도 검증했습니다. 대시보드 빌드가 성공했습니다.

## 첨부

- [공용 파일 탐색기 검증 화면](../assets/2026-12-09-project-file-browser-component.png)

#캠프-가디언 #UI-관리 #공통-컴포넌트 #프로젝트-파일-탐색기 #폴더명
