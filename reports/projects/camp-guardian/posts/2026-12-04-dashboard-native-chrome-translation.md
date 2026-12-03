---
title: 대시보드 Chrome 내장 번역 연결
date: 2026-12-04T01:30:14+09:00
---

# 대시보드 Chrome 내장 번역 연결

## 사용자 요청 사항

실제 제작대의 내장 번역을 확인하고 Python이나 대시보드 로컬 모델 설치 없이 한글 번역을 사용할 수 있도록 수정합니다.

## 작업 결과

브라우저 내장 Translator를 사용합니다. 트레이의 WebView2에서 사용할 수 없을 때 Chrome에서 번역 버튼으로 같은 대시보드 화면을 엽니다. 피격 상세를 비롯한 모션 상세에서 이동하면 같은 캐릭터와 모션을 엽니다. 캠프 가디언 main의 267c4e22에 반영했습니다.

![Chrome 번역 확인과 검증 범위](../assets/2026-12-04-dashboard-native-chrome-translation.png)

## 검증

이 PC의 Chrome에서 실제 브람 피격 상세의 영문을 한글로 번역했습니다. 변경 후 이동 링크로 같은 상세가 열리고 최신 프롬프트가 번역되는 것도 확인했습니다. 대시보드 창 빌드 및 제작 도구 테스트 7개가 통과했습니다. WebView2 분기에서 클릭에만 Chrome 요청을 보내는 동작은 모의 검증했으며, 실제 트레이 버튼에서 Chrome까지의 연결은 확인하지 못했습니다.

## 첨부

- [Chrome 번역 확인과 검증 범위](../assets/2026-12-04-dashboard-native-chrome-translation.png)

#캠프가디언 #제작대 #Chrome #WebView2 #번역
