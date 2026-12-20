---
title: 기사단 마법사 디자인 유지와 표시 크기 조정
date: 2026-12-20T17:52:52+09:00
---

# 기사단 마법사 디자인 유지와 표시 크기 조정

## 사용자 요청 사항

직전 디자인을 그대로 두고 마법사 네 명의 키를 조금 줄여 달라는 요청입니다.

## 작업 결과

![검방병과 마법사 비교](../assets/mages-smaller-lineup.png)

직전 고해상도 원본에서 88픽셀 높이로 비율을 유지해 축소한 뒤 96픽셀 캔버스에 배치했습니다. 키 조정 설정을 제작 정보에 기록했습니다.

![원배율](../assets/mages-smaller-actual.png)

네 명의 발끝 좌표를 각각 유지했습니다. 전투 모션은 유지했습니다.

## 검증

![진영색 확인](../assets/mages-smaller-teams.png)

축소 테스트 6개 통과와 재실행 시 중복 처리 방지를 확인했습니다.

## 첨부

- [검방병 비교](../assets/mages-smaller-lineup.png)
- [원배율](../assets/mages-smaller-actual.png)
- [진영색](../assets/mages-smaller-teams.png)
