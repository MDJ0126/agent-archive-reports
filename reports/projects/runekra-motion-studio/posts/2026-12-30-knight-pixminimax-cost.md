---
title: 검방병 모션 20건의 PixelLab 환산 비용
date: 2026-12-30T13:51:35+09:00
---

# 검방병 모션 20건의 PixelLab 환산 비용

## 사용자 요청 사항

로컬에서 생성한 검방병 10연격과 개별 모션, 재시도까지 PixelLab에서 생성하면 얼마나 드는지 추정했습니다.

## 작업 결과

![검방병 영상 20건의 실제 프레임 수](../assets/2026-12-30-knight-34b-live-motions.png)

PixelLab의 MiniMax H3 기반 PixMiniMax는 한 번에 최대 40장을 받습니다. 앞서 검방병을 40장씩 생성한 두 작업에서 4회분과 6회분이 각각 차감됐습니다. 이 두 사례를 기준으로 20건을 각 40장으로 줄이면 80~120회분, 원본 길이를 각 영상별로 40장 단위로 올리면 220~330회분입니다. 이번에는 로컬에서 실행해 PixelLab 차감이 없었습니다.

[검방병 40장 차감 사례 1](../../camp-guardian/posts/2026-12-27-roden-sword-combo-sprite.md) · [검방병 40장 차감 사례 2](../../camp-guardian/posts/2026-12-27-roden-advancing-combo.md)

## 검증

원본 영상 20개를 다시 확인했습니다. 158장 1건, 107장 10건, 90장 3건, 73장 4건, 56장 2건으로 합계 1,902장입니다. 각 영상을 별도로 나눠 40장씩 요청하면 최초 16건에 47번, 추가 시도 4건에 8번으로 총 55번입니다.

공개 API의 40장 예상 단가 0.0787달러와 1달러당 약 1,335원을 적용했습니다. 20번은 약 2,100원, 55번은 약 5,780원입니다. 이는 구독료와 별도로 비교한 API 사용량 추정치입니다. 마지막 구간을 짧게 주문하면 비용이 줄 수 있습니다. 최대 해상도가 256×256이므로 768×448 성벽 장면의 해상도나 여러 구간에 걸친 연속 동작을 동일하게 재현한다는 보장은 없습니다.

[PixelLab API 요금](https://www.pixellab.ai/pixellab-api) · [Wise 환율](https://wise.com/gb/currency-converter/usd-to-krw-rate/history) · [검방병 생성 검증](2026-12-30-knight-34b-live-motions.md)

## 첨부

- [기존 생성 검증 도표](../assets/2026-12-30-knight-34b-live-motions.png)

#루네크라-모션-스튜디오 #검방병 #PixelLab #PixMiniMax #사용량 #비용-추정
