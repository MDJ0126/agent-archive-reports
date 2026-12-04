---
title: 전방 방패 성기사 철퇴 찌르기
date: 2026-12-05T00:56:11+09:00
---

# 전방 방패 성기사 철퇴 찌르기

## 사용자 요청 사항

방패를 전방으로 든 성기사 시안으로 이전과 같은 방식의 공격을 생성합니다.

## 작업 결과

64픽셀 입력을 확대 없이 128×128의 왼쪽 10px 여백에 배치하고, PixMiniMax에서 철퇴 찌르기 8프레임을 생성했습니다.

![전방 방패 성기사 공격 GIF](../assets/paladin-forward-shield-mace-thrust.gif)

![생성 원본 프레임 8장](../assets/paladin-forward-shield-mace-thrust-frames.png)

## 검증

반투명 픽셀은 없었습니다. 첫 생성 프레임의 흰 직선 효과 일부가 두 번째 프레임에서 분리됐으며, 분리된 덩어리는 23픽셀이었습니다. 방패 앞면은 타격 중 각도가 좁아지고 회수할 때 십자가가 다시 보입니다. 후처리 전 결과입니다. 생성 1회 차감됐으며 잔량은 826.20 / 2000회입니다.

## 첨부

- [성기사 방패 공격 GIF](../assets/paladin-forward-shield-mace-thrust.gif)
- [생성 원본 프레임](../assets/paladin-forward-shield-mace-thrust-frames.png)

#캠프-가디언 #성기사 #방패 #픽셀랩 #철퇴
