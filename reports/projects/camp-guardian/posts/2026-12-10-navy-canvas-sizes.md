---
title: 남색 천 팝업 크기 3종
date: 2026-12-10T01:02:26+09:00
---

# 남색 천 팝업 크기 3종

## 사용자 요청 사항

기존 남색 천이 가로로 과하게 늘어나는 부분을 개선하고 같은 디자인을 여러 크기로 제작합니다.

## 작업 결과

ImageGen 내장 도구에 기존 천 이미지를 참조로 전달해 주름과 나무 집게를 폭마다 따로 그렸습니다. 소형 320×179, 중형 440×199, 대형 620×222의 투명 PNG를 게임 UI 폴더와 대시보드 UI 관리에 추가했습니다. 마을 종료 팝업은 중형의 원본 크기를 기준으로 표시하고 글자와 버튼을 가운데 정렬합니다.

![남색 천 세 가지 크기](../assets/2026-12-10-navy-canvas-sizes.png)

![중형 천을 적용한 마을 종료 팝업](../assets/2026-12-10-navy-canvas-village.png)

## 검증

Godot에서 PNG 가져오기, 중형 팝업의 표시와 Esc·취소를 확인했습니다. C#과 대시보드 빌드가 성공했고 대시보드의 각 항목이 게임 PNG와 일치합니다. 한국어 시작 흐름에는 기존 글꼴 검사 실패가 남았습니다.

## 첨부

- [세 가지 크기 검수표](../assets/2026-12-10-navy-canvas-sizes.png)
- [실제 마을 종료 팝업](../assets/2026-12-10-navy-canvas-village.png)

## ImageGen 제출 프롬프트

```text
Use the attached reusable Camp Guardian popup artwork as the exact appearance reference. Create one production RGBA sprite sheet, 1536x1024 landscape, with only THREE independent empty hanging cloth sprites centered in three horizontal bands, fully isolated on a genuinely transparent background. Preserve the original soft desaturated navy-violet cloth, large matte pixel-art color planes, worn irregular outline-free fabric, and exactly two simple rectangular oak pegs above the left and right shoulders of each cloth. Draw each width individually: first row a compact cloth about 310 by 172 pixels (1.8:1); second row a medium cloth about 500 by 230 pixels (2.17:1); third row a wide cloth about 770 by 285 pixels (2.7:1). Center rows at approximately y=150, 470, and 820 respectively, with generous clear gutters. The oak pegs retain their natural nearly-square 28 by 36 pixel proportion across rows, and the subtle folds keep the same natural brush/pixel scale; larger cloth has more space and separately placed folds, never stretched versions of the small cloth. Fill the blank center with a consistent middle-dark slate blue so game labels can sit over it. Preserve the source's art style, color, and high quality. Crisp irregular edges, no outlines, no edge stroke or metallic trim, no glow or shadows outside each silhouette, no text, no numbers, no buttons, no images behind the cloth.
```

#캠프-가디언 #마을 #UI #남색-천 #팝업
