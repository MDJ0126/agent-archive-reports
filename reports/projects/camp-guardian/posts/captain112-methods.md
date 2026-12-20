---
title: 왕실 근위대장 112픽셀 축소 알고리즘 6종 비교
date: 2026-12-20T17:01:57+09:00
---

# 왕실 근위대장 112픽셀 축소 알고리즘 6종 비교

## 사용자 요청 사항

고해상도 원본을 112×112로 줄일 때 선을 살리는 방법을 비교합니다.

## 작업 결과

![원배율](../assets/captain112-native.png)

처음 생성한 1254×1254 원본 전체를 사용했습니다. A는 최근접, B는 영역 평균, C는 바이큐빅, D는 Lanczos 3, E는 영역 평균과 밝기 선명화, F는 영역 평균과 국소 명암 강조입니다.

![세 배 확대](../assets/captain112-large.png)

E는 투구 틈과 검날이 선명하고 F는 갑옷의 명암 차이가 더 큽니다.

## 검증

![부위별 확대](../assets/captain112-detail.png)

알파를 반영해 필터링하고 투명도는 50퍼센트에서 나눴습니다. E는 3×3 가우시안 밝기 차이에 1.05를 곱했고 F는 0.55를 적용한 뒤 원본 영역의 밝기 극값을 추가 반영했습니다. 게임용 진영색 변환과 제작대 교체는 하지 않았습니다.

## 첨부

- [원배율](../assets/captain112-native.png)
- [확대](../assets/captain112-large.png)
- [세부](../assets/captain112-detail.png)
- [A 112픽셀](../assets/captain112-A.png)
- [B 112픽셀](../assets/captain112-B.png)
- [C 112픽셀](../assets/captain112-C.png)
- [D 112픽셀](../assets/captain112-D.png)
- [E 112픽셀](../assets/captain112-E.png)
- [F 112픽셀](../assets/captain112-F.png)
