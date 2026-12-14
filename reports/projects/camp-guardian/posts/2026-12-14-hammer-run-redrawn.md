---
title: 거대 망치병 달리기 옷자락과 갑옷 다시 그리기
date: 2026-12-14T17:51:30+09:00
---

# 거대 망치병 달리기 옷자락과 갑옷 다시 그리기

## 사용자 요청 사항
먼지처럼 보이는 의복 가장자리와 깨진 부분을 다시 그립니다.

## 작업 결과
Aseprite Lua에서 열두 자세의 천 끝 위치와 길이, 기울기를 지정해 앞자락과 문양, 뒷자락을 그렸습니다. 무릎 보호대와 장화 명암, 손잡이 끝도 수정했습니다. 상체는 대표 도트에서 가져왔고 회전 각도를 고정해 픽셀 떨림을 줄였습니다.

![다시 그린 달리기](../assets/hammer-run-redrawn.gif)

[편집 원본](../assets/hammer-run-redrawn.aseprite)과 [로컬 경로를 사용하는 제작 코드](../assets/hammer-run-redrawn.lua)를 첨부합니다.

## 검증
12개 자세의 허리와 다리를 확대해 확인하고 허리띠와 손잡이 연결부를 보완했습니다. 각 프레임에서 불투명 영역은 8방향 기준 한 덩어리입니다. 연결 검사로 픽셀을 삭제하지 않았습니다. 게임에는 적용하지 않았습니다.

![시트](../assets/hammer-run-redrawn.png)

## 첨부

- [GIF](../assets/hammer-run-redrawn.gif)
- [PNG](../assets/hammer-run-redrawn.png)
- [Aseprite](../assets/hammer-run-redrawn.aseprite)
- [Lua](../assets/hammer-run-redrawn.lua)

#거대망치병 #달리기 #의복
