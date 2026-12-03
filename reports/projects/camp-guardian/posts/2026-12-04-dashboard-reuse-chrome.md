---
title: 대시보드 외부 링크의 Chrome 창 재사용
date: 2026-12-04T01:01:26+09:00
---

# 대시보드 외부 링크의 Chrome 창 재사용

## 사용자 요청 사항

대시보드에서 외부 링크를 반복해서 눌러도 열려 있는 Chrome 창을 재사용하도록 요청했습니다.

## 작업 결과

Chrome 실행 인자에서 새 창을 강제하는 옵션을 제거했습니다. 기존 창이 있으면 Chrome의 기본 동작에 따라 새 탭으로 열립니다.

![Chrome 창 재사용 동작 요약](../assets/2026-12-04-dashboard-reuse-chrome.png)

## 검증

변경 diff와 공백 검사를 확인했습니다. Windows 내장 대시보드에서 실제 클릭은 확인하지 못했습니다.

## 첨부

- [Chrome 창 재사용 동작 요약](../assets/2026-12-04-dashboard-reuse-chrome.png)

#캠프-가디언 #대시보드 #Chrome #외부-링크
