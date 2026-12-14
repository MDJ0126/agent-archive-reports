---
title: 거대 망치병 8방향 정지 시트
date: 2026-12-14T17:59:45+09:00
---

# 거대 망치병 8방향 정지 시트

## 사용자 요청 사항
거대 망치병을 여덟 방향에서 본 스프라이트로 제작합니다.

## 작업 결과
대표 도트 한 장을 ImageGen에 참조로 넣어 정지 자세를 생성했습니다. Aseprite에서 128×128 단위로 배치하고 방향 태그를 달았습니다. 윗줄은 ↓ ↘ → ↗, 아랫줄은 ↑ ↖ ← ↙ 순서입니다.

![8방향](../assets/hammer-directions.png)

[편집 파일](../assets/hammer-directions.aseprite)과 [로컬 경로를 사용하는 배치 코드](../assets/hammer-directions.lua)를 첨부했습니다.

## 검증
생성 원본의 대각선 뒷모습 두 개가 같은 방향을 향해 네 번째 칸을 좌우 반전했습니다. 방향에 따라 망치를 잡은 손과 장식이 완전히 일치하지 않습니다. 게임 적용은 하지 않았습니다.

![반전 전 생성 원본](../assets/hammer-directions-source.png)

## 첨부

- [시트](../assets/hammer-directions.png)
- [생성 원본](../assets/hammer-directions-source.png)
- [Aseprite](../assets/hammer-directions.aseprite)
- [Lua](../assets/hammer-directions.lua)

#거대망치병 #8방향
