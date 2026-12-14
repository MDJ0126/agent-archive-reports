---
title: 거대 망치병 달리기 의복과 잔여 픽셀 정리
date: 2026-12-14T17:48:45+09:00
---

# 거대 망치병 달리기 의복과 잔여 픽셀 정리

## 사용자 요청 사항
반복 재생할 때 먼지처럼 보이는 잔여 픽셀을 제거합니다.

## 작업 결과
앞자락이 다리를 덮도록 수정한 달리기 시안에서 12프레임에 흩어진 152개 덩어리, 총 327픽셀을 제거했습니다. 게임 원본은 유지했습니다.

![정리한 달리기](../assets/hammer-run-clean.gif)

[편집 원본](../assets/hammer-run-clean.aseprite)과 [로컬 경로가 포함된 제작 코드](../assets/hammer-run-clean.lua)에 반영했습니다.

## 검증
Aseprite에서 대각선을 포함한 8방향 연결을 검사했습니다. 각 프레임에서 본체의 픽셀 위치와 색상이 모두 유지됐고 남은 덩어리는 본체 한 개입니다. 게임 화면은 확인하지 않았습니다.

![정리한 시트](../assets/hammer-run-clean.png)

## 첨부

- [GIF](../assets/hammer-run-clean.gif)
- [PNG](../assets/hammer-run-clean.png)
- [Aseprite](../assets/hammer-run-clean.aseprite)
- [Lua](../assets/hammer-run-clean.lua)

#거대망치병 #달리기 #픽셀정리
