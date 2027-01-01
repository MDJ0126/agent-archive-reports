---
title: 겹판 투구를 유지하고 이전 갑옷 복원
date: 2027-01-02T00:13:57+09:00
---

# 겹판 투구를 유지하고 이전 갑옷 복원

## 사용자 요청 사항

투구를 조합한 뒤 갑옷을 이전 디자인으로 되돌려 달라는 요청을 받았다.

## 작업 결과

![겹판 투구와 두 갑옷 비교](../assets/2027-01-02-hero-armor-restore-result-1.png)

![전신 판금](../assets/2027-01-02-hero-armor-restore-result-2.png)

![짧은 흉갑](../assets/2027-01-02-hero-armor-restore-result-3.png)

### 작업 과정

![기존 원화별 픽셀 차이 범위](../assets/2027-01-02-hero-armor-restore.png)

세로 통풍구가 있는 겹판 투구를 전신 판금 원화에 맞췄다. 이전 갑옷을 가리키는 시점이 모호해 짧은 흉갑에도 같은 투구를 적용하고 두 결과를 함께 배치했다. 라이브러리 원본은 유지했다.

[투구 조합 기록](2027-01-02-hero-surcoat-visor.md) · [전신 판금 기록](2027-01-02-hero-plate-harness.md)

## 검증

두 원화를 각각 기존 갑옷 원화와 비교했다. 전신 판금은 254행부터, 짧은 흉갑은 234행부터 아래로 모든 RGBA 값이 동일했다. 좌표는 0부터 계산했다. 투구와 목이 만나는 부분과 축소한 기사단 모습을 확인했다. 영상은 생성하지 않았다.

## 첨부

- [겹판 투구와 두 갑옷 비교](../assets/2027-01-02-hero-armor-restore-result-1.png)
- [전신 판금](../assets/2027-01-02-hero-armor-restore-result-2.png)
- [짧은 흉갑](../assets/2027-01-02-hero-armor-restore-result-3.png)
- [갑옷 복원 대조 결과](../assets/2027-01-02-hero-armor-restore.png)

#루네크라-모션-스튜디오 #34B #갑옷 #투구
