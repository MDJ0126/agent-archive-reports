---
title: Aseprite Lua로 그린 거대 망치병 8방향
date: 2026-12-14T18:03:00+09:00
---

# Aseprite Lua로 그린 거대 망치병 8방향

## 사용자 요청 사항
Aseprite에서 거대 망치병 8방향 정지 자세를 만듭니다.

## 작업 결과
Aseprite 배치 모드에서 Lua로 갑옷, 투구, 천과 팔다리를 그렸습니다. 망치 머리는 게임 대표 도트에서 가져왔습니다. 이전 ImageGen 시트는 사용하지 않았습니다.

![8방향 정지 자세](../assets/hammer-ase-eight.png)

[방향 태그와 4개 레이어가 있는 편집본](../assets/hammer-ase-eight.aseprite)과 [로컬 경로를 쓰는 Lua 코드](../assets/hammer-ase-eight.lua)를 제공합니다.

## 검증
160×144 셀의 테두리에 불투명 픽셀이 없는지 검사하고 측면의 손과 자루 위치를 조정했습니다. 윗줄은 ↓ ↘ → ↗, 아랫줄은 ↑ ↖ ← ↙ 순서입니다. 원본에 비해 갑옷과 천 명암을 단순화했습니다. 게임에는 적용하지 않았습니다.

## 첨부

- [시트](../assets/hammer-ase-eight.png)
- [편집본](../assets/hammer-ase-eight.aseprite)
- [Lua](../assets/hammer-ase-eight.lua)

#거대망치병 #Aseprite #8방향
