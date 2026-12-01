---
title: 루아 2번 후보 Pixen 키 조정
date: 2026-12-02T02:46:33+09:00
---

# 루아 2번 후보 Pixen 키 조정

## 사용자 요청 사항

루아 2번 후보를 Pixen으로 편집해 키를 줄입니다.

## 작업 결과

후드 꼭대기부터 장화 밑창까지의 높이를 약 8% 줄이도록 단일 편집을 요청했습니다. 반환된 128×128 투명 PNG를 도트 라이브러리와 작업 이력에 저장했습니다.

![2번 후보 원본](../assets/lua-short-original-1f9d4484-2.png)

![Pixen 편집 결과](../assets/lua-short-bc8df3f6.png)

## 검증

지팡이 영역을 제외한 왼쪽 84열에서 알파가 127을 넘는 픽셀의 세로 범위는 두 이미지 모두 8~121행으로 114px입니다. 키 변화는 확인되지 않았습니다. PixelLab 작업 bc8df3f6-cd23-4b9a-ab5e-91f887360ab9에서 1회가 차감됐으며 잔량은 1,108 / 2,000회입니다.

## 첨부

- [원본](../assets/lua-short-original-1f9d4484-2.png)
- [편집 결과](../assets/lua-short-bc8df3f6.png)

#캠프-가디언 #잿불지기-루아 #PixelLab #Pixen #키-조정
