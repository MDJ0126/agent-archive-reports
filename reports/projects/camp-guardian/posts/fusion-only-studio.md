---
title: 게임 폰트 통일과 Studio 적용 상태 표시
date: 2026-12-21T00:04:14+09:00
---

# 게임 폰트 통일과 Studio 적용 상태 표시

## 사용자 요청 사항

게임은 Fusion Pixel만 사용하고 기존 폰트는 Studio에서 적용 여부와 함께 확인할 수 있도록 보관합니다.

## 작업 결과

![Studio 폰트 비교](../assets/fusion-only-studio.png)

중국어 간체는 간체판을, 나머지 12개 언어는 대만 번체판을 사용합니다. 갈무리 두 종류와 DotGothic16, Awesome 9는 게임 밖으로 옮겼습니다. Awesome 9는 로컬 전용입니다.

## 검증

Studio에서 전체 폰트 보기와 문구 입력을 확인했습니다. 게임에서 빼기 기호를 하이픈으로 변환하면 13개 언어 번역문에 누락 글자가 없습니다. C# 빌드와 노드 관련 검사 182건이 통과했습니다. 실제 게임의 줄바꿈과 잘림은 미확인입니다.

## 첨부

- [Studio 폰트 비교](../assets/fusion-only-studio.png)

#폰트 #Studio #FusionPixel
