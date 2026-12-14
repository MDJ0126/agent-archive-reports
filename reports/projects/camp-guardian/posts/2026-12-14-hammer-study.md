---
title: 거대 망치병 내려치기 8프레임 시안
date: 2026-12-14T17:33:48+09:00
---

# 거대 망치병 내려치기 8프레임 시안

## 사용자 요청 사항
Aseprite로 망치병 공격 동작을 직접 그려 볼 수 있는지 시험했습니다.

## 작업 결과
MCP 경로가 없어 Aseprite 배치 모드에서 Lua로 작업했습니다. 첫 시안은 외형이 달라 폐기했습니다. 기존 attack-1과 attack-2에서 자세를 가져와 위치와 타이밍을 조정하고 궤적과 불꽃을 별도 레이어로 그렸습니다. 새로 그린 캐릭터 모션은 아닙니다.

![내려치기](../assets/hammer-study.gif)

[편집 원본](../assets/hammer-study.aseprite)과 [제작 코드](../assets/hammer-study.lua)를 함께 보관합니다. 코드는 로컬 출력 경로가 고정되어 있습니다.

## 검증
기존 공격 규격과 같은 256×192 셀 8개를 한 줄에 배치했습니다. 시트를 확인하고 원본 투구와 견갑의 형태를 대조했습니다. GIF에서 8프레임과 총 0.92초의 재생 시간을 확인했습니다. 게임 적용과 전투 화면 검증은 하지 않았습니다.

![공격 시트](../assets/hammer-study.png)

## 첨부

- [재생 GIF](../assets/hammer-study.gif)
- [투명 PNG](../assets/hammer-study.png)
- [편집 원본](../assets/hammer-study.aseprite)
- [제작 코드](../assets/hammer-study.lua)

#캠프가디언 #거대망치병 #Aseprite

