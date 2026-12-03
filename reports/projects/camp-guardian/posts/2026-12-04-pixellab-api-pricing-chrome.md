---
title: PixelLab API 차감량과 대시보드 외부 링크
date: 2026-12-04T00:57:07+09:00
---

# PixelLab API 차감량과 대시보드 외부 링크

## 사용자 요청 사항

PixelLab 공식 사이트의 차감량을 가이드에 채우고 외부 주소를 누르면 Chrome 새 창에서 열도록 수정합니다.

## 작업 결과

Pixellab API 가이드의 52개 카드에 공식 Generations 수치와 Credits의 USD 예상가를 추가했습니다. Windows 대시보드는 외부 HTTP·HTTPS 링크를 Chrome 새 창으로 전달합니다.

![PixelLab 공식 요금과 반영 항목 요약](../assets/2026-12-04-pixellab-api-pricing-chrome.png)

## 검증

[PixelLab 공식 API 페이지](https://www.pixellab.ai/pixellab-api)에서 두 요금 표시를 확인했습니다. 가이드의 API 항목과 차감량 항목이 각각 52개인지 확인했습니다. Node 검증에서 내장 창 외부 링크의 메시지 전달, 내부 링크, 다운로드, 일반 브라우저의 링크 처리를 확인했습니다. 수정된 Windows 내장 창은 SDK가 없어 빌드 및 클릭 동작을 확인하지 못했습니다.

## 첨부

- [PixelLab 공식 요금과 반영 항목 요약](../assets/2026-12-04-pixellab-api-pricing-chrome.png)

#캠프-가디언 #PixelLab #API #차감량 #Chrome
