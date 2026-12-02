---
title: 대시보드 파일 저장에서 자동 Git 작업 제거
date: 2026-12-02T14:57:00+09:00
---

# 대시보드 파일 저장에서 자동 Git 작업 제거

## 사용자 요청 사항

대시보드의 자동 커밋·푸시 경로를 조사하고 사용자 저장 및 제작 결과의 자동 Git 작업을 제거합니다.

## 작업 결과

- `tools/serve-docs.mjs`의 메모장, 출시 계획, 에이전트 TOML, Markdown 편집과 캐릭터 등록·첨부·복제·수정·삭제 및 PixelLab 모션 설정 저장을 로컬 쓰기로 전환했습니다.
- `tools/dashboard-save.mjs`의 자동 커밋, 대기열 등록 명령, 자동 푸시용 스냅샷 및 병합 경로와 `tools/dashboard-save-worker.mjs`를 제거했습니다. 수동 Git 버튼은 계속 사용할 수 있습니다.
- `tools/production-requests.mjs`의 제작 종료 처리와 `tools/update-production-status.mjs`의 결과 등록에서 자동 커밋을 제거했습니다.
- `docs/web/notepad.js`와 `docs/web/notifications.js`에 로컬 저장과 변경 없음 상태를 표시합니다.
- 변경 7개 파일을 원격 main의 `32e3620e9`에 반영했습니다.

## 검증

- 임시 Git 저장소의 로컬 HTTP 서버에서 문서 저장 API 4개, 오래된 원본에 대한 충돌 응답, 동일 내용 재저장, 캐릭터 이름 변경 및 제작 요청 취소를 검증했습니다. 파일 내용은 저장됐으며 HEAD와 스테이징 상태는 그대로였고 자동 저장 대기열이 생기지 않았습니다.
- 수정한 JavaScript 파일의 구문 검사와 Git diff 검사를 통과했습니다. 배포된 화면의 직접 조작과 전체 제작 실행은 미확인입니다.

#캠프-가디언 #대시보드 #파일-저장 #자동-커밋 #자동-푸시
