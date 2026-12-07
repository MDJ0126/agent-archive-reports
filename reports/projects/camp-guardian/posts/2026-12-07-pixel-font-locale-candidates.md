---
title: 영문과 숫자 픽셀 폰트 및 13개 로케일 후보
date: 2026-12-07T21:15:35+09:00
---

# 영문과 숫자 픽셀 폰트 및 13개 로케일 후보

## 사용자 요청 사항

영어 상점 제목과 가격 숫자의 폰트를 찾고, 캠프 가디언의 13개 로케일에 맞는 픽셀 폰트를 조사한다.

## 작업 결과

RIP·DEPOT은 Pixelify Sans Bold를, 가격은 Silkscreen Bold와 Jersey 10을 시각 후보로 비교했다. 실제 게임 적용 서체와 두 표기가 서로 다른 폰트인지 여부는 미확인이다.

![영문 제목과 가격 견본](../assets/2026-12-07-pixel-font-locale-specimens.png)

한국어는 물마루와 갈무리11, 일본어는 Fusion Pixel ja와 DotGothic16, 중국어 간체는 Fusion Pixel zh_hans, 대만 번체는 Fusion Pixel zh_tw와 Cubic 11을 비교 후보로 정리했다. 유럽 라틴 문자용으로 Jersey 10과 Pixelify Sans를, 러시아어용으로 Press Start 2P와 프로젝트 갈무리11을 검토했다.

![Fusion Pixel 로케일별 견본](../assets/2026-12-07-pixel-font-cjk-specimens.png)

## 검증

공식 TTF의 cmap을 읽었다. Jersey 10과 Pixelify Sans가 독일어, 프랑스어, 이탈리아어, 스페인어, 브라질 포르투갈어, 폴란드어, 튀르키예어 표본을 통과했다. Pixelify Sans에는 러시아어 대문자 О와 П 및 ₽가 없고, Press Start 2P에는 러시아어 검사 문자와 ₽가 있었다. Fusion Pixel의 ja, zh_hans, zh_tw에서 견본 문구의 문자를 확인했다. 전체 번역문과 실제 게임 렌더링은 미검증이다.

[Google Fonts 공식 배포](https://github.com/google/fonts/tree/main/ofl) · [Fusion Pixel](https://github.com/TakWolf/fusion-pixel-font) · [Cubic 11](https://github.com/ACh-K/Cubic-11)

## 첨부

- [영문 제목과 가격 견본](../assets/2026-12-07-pixel-font-locale-specimens.png)
- [Fusion Pixel 로케일별 견본](../assets/2026-12-07-pixel-font-cjk-specimens.png)

#픽셀폰트 #영문폰트 #숫자폰트 #로컬라이징 #Fusion-Pixel
