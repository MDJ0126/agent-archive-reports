---
title: 대시보드 로컬 실행 데이터 확인
date: 2026-12-03T13:01:20+09:00
---

# 대시보드 로컬 실행 데이터 확인

## 사용자 요청 사항

탐색기에 보이는 대시보드 파일 세 항목의 용도를 확인합니다.

## 작업 결과

dashboard/tmp의 dashboard-metrics는 현재 프로젝트 용량 및 문서 수 이력을 담고, dashboard-activity.ndjson은 서버 활동 기록, dashboard-alert-history.json은 알림 이력을 담습니다. 로컬 대시보드 서버 실행 시 기록되는 파일이며 Git에서 제외됩니다.

## 검증

저장 경로를 구현 및 실제 폴더와 대조하고 git check-ignore로 세 항목을 확인했습니다.

#대시보드 #실행-데이터 #활동-기록 #알림-이력
