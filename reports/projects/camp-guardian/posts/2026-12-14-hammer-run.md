---
title: 거대 망치병 달리기 반복 동작
date: 2026-12-14T17:42:12+09:00
---

# 거대 망치병 달리기 반복 동작

## 사용자 요청 사항
양손에 망치를 든 거대 망치병이 반복해서 뛰는 모습을 제작합니다.

## 작업 결과
오른쪽 달리기로 해석했습니다. Aseprite Lua에서 대표 도트 sprite.png 한 장을 읽어 상체와 망치를 함께 기울이고 천 끝을 움직였습니다. 앞차기에 사용한 다리 그리기 코드를 활용해 12개 자세를 구성했습니다. 두 다리는 6프레임 간격으로 같은 보폭을 따릅니다.

![반복 달리기](../assets/hammer-run.gif)

[편집 원본](../assets/hammer-run.aseprite)과 [로컬 경로를 사용하는 제작 코드](../assets/hammer-run.lua)를 첨부합니다.

## 검증
시트에서 양발의 교차와 공중 자세를 확인하고 천 가장자리의 떨어진 픽셀을 정리했습니다. GIF 메타데이터에서 512×384 크기, 12프레임, 총 0.72초와 무한 반복 설정을 확인했습니다. 게임에는 적용하지 않아 이동 속도와 발의 일치 여부는 미확인입니다.

![256×192 셀 12개](../assets/hammer-run.png)

## 첨부

- [GIF](../assets/hammer-run.gif)
- [PNG](../assets/hammer-run.png)
- [Aseprite](../assets/hammer-run.aseprite)
- [Lua](../assets/hammer-run.lua)

#캠프가디언 #거대망치병 #달리기
