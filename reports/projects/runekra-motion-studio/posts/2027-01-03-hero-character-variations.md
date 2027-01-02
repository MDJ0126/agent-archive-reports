---
title: 주인공 원화의 화풍으로 만든 캐릭터 네 명과 외곽선 정리
date: 2027-01-03T02:16:52+09:00
---

# 주인공 원화의 화풍으로 만든 캐릭터 네 명과 외곽선 정리

## 사용자 요청 사항

주인공 원화를 참고해 서로 다른 캐릭터 네 명을 생성하고, 결과에 먼지처럼 보이는 점과 거친 선이 생긴 원인 및 작업 방법을 확인했습니다.

## 작업 결과

![궁수, 마법사, 도끼 전사, 창기사](../assets/2027-01-03-hero-character-variations-preview.png)

왼쪽 위부터 궁수와 마법사, 아래쪽은 도끼 전사와 창기사입니다. 네 장 모두 1254×1254 투명 PNG로 내보냈습니다. 화면에 연결된 구버전의 베리에이션 탭에서 화풍 참조를 켜고 로컬 MiniMax H3 Image를 사용했습니다. 에이전트가 각 직업의 외형과 장비를 영어로 지정하고 잠금 제외 재생성으로 한 명씩 교체했습니다. 새 버전의 빈 설명 기본 생성은 이번 GPU 작업에서 검증하지 않았습니다.

[궁수 PNG](../assets/2027-01-03-hero-character-variations-character-01.png) · [마법사 PNG](../assets/2027-01-03-hero-character-variations-character-02.png) · [도끼 전사 PNG](../assets/2027-01-03-hero-character-variations-character-03.png) · [창기사 PNG](../assets/2027-01-03-hero-character-variations-character-04.png)

### 첫 생성과 비교

![공통 설명과 시드 변경으로 뽑은 첫 네 후보](../assets/2027-01-03-hero-character-variations-first-preview.png)

첫 요청에서는 시드를 달리하고 공통 설명을 사용했습니다. 검을 든 남성 위주로 비슷하게 나와 최종 후보 네 명을 다시 생성했습니다. 전체 생성은 8장이며 최초 4장과 교체한 4장을 모두 첨부했습니다. PixelLab 유료 요청은 없었습니다.

### 선과 배경을 정리한 과정

기존 요청문은 픽셀아트를 명시했고, 결과를 1024px에서 원화 크기로 확대하면서 최근접 보간과 32색 변환을 적용했습니다. 외곽에 닿은 배경만 제거해 팔과 몸 사이, 활 안쪽에 배경색이 남았습니다. 스튜디오에 베리에이션 일괄 내보내기를 추가하고 전체 색상을 보존하는 경로와 틈새 배경 제거, 떨어진 잔점 제거, 반투명 가장자리 처리를 연결했습니다.

새 생성에서는 긴 변이 512px를 넘고 색상이 256개를 넘는 원화를 일러스트로 판단합니다. 이전 작업의 고해상도 출력은 스튜디오에서 기존 변환을 재현했을 때 저장 후보와 모든 픽셀이 일치한 경우에만 사용합니다. 편집기의 기존 저장 기록은 그대로 보존했습니다.

## 검증

원화와 생성 입력의 RGBA 일치를 확인했습니다. 최종 시드 413979176, 4008084719, 2396517580, 2630341940의 고해상도 출력 네 장 모두 저장된 후보와 대조를 통과했습니다. 전용 MCP로 내보낸 네 장의 불투명도 0 초과 영역을 8방향으로 검사한 결과 각각 연결된 덩어리 한 개만 남았습니다. 원본과 다른 캐릭터를 구분할 수 있는지 비교표에서 확인했습니다.

현재 작업 폴더에서 커스터마이징과 내보내기 테스트 21건, 전용 MCP 테스트 8건이 통과했습니다. 별도 작업 브랜치에서는 관련 테스트 18건이 통과했습니다. 구버전 창의 미리보기에는 정리 전의 32색 결과가 표시될 수 있습니다.

## 첨부

- [궁수](../assets/2027-01-03-hero-character-variations-character-01.png)
- [마법사](../assets/2027-01-03-hero-character-variations-character-02.png)
- [도끼 전사](../assets/2027-01-03-hero-character-variations-character-03.png)
- [창기사](../assets/2027-01-03-hero-character-variations-character-04.png)
- [최종 4명 비교](../assets/2027-01-03-hero-character-variations-preview.png)
- [첫 후보 1](../assets/2027-01-03-hero-character-variations-first-character-01.png)
- [첫 후보 2](../assets/2027-01-03-hero-character-variations-first-character-02.png)
- [첫 후보 3](../assets/2027-01-03-hero-character-variations-first-character-03.png)
- [첫 후보 4](../assets/2027-01-03-hero-character-variations-first-character-04.png)
- [첫 생성 비교](../assets/2027-01-03-hero-character-variations-first-preview.png)

#루네크라-픽셀-스튜디오 #베리에이션 #주인공 #캐릭터 #투명PNG #외곽선
