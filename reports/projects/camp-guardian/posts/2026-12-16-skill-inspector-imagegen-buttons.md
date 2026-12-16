---
title: 스킬 인스펙터 ImageGen 버튼 아이콘
date: 2026-12-16T18:02:38+09:00
---

# 스킬 인스펙터 ImageGen 버튼 아이콘

## 사용자 요청 사항

인스펙터 버튼에 테두리 없는 배경을 넣고 각 버튼에 기존 아이콘과 같은 톤의 ImageGen 아이콘을 추가합니다.

## 작업 결과

인스펙터에 남색 버튼 배경과 기능별 아이콘을 적용했습니다. 기본 제공 ImageGen 도구로 만든 투명 래스터 아틀라스는 `dashboard/site/web/assets/skill-inspector-icon-atlas.png`에 저장했습니다. 확대 등 기존 촬영 화면에서 쓰던 아이콘은 기존 아틀라스를 재사용합니다.

## 검증

별도 스튜디오에서 철갑 궁수의 결과 노드를 선택했습니다. 대기, 이펙트 재생, 모두 완료, 예시 플레이 확대의 아이콘과 기본 배경을 확인했습니다. 이펙트 재생 버튼 위에 마우스를 올렸을 때 배경이 밝아지는 것도 확인했습니다.

![결과 인스펙터 버튼](../assets/skill-inspector-imagegen-buttons.png)

### ImageGen 프롬프트

```text
Create one transparent raster UI-icon atlas, four columns by four rows of equal cells. Strict centered isolated marks with big empty alpha gutters, no dividing lines, background, lettering or buttons. Light ice-blue white monochrome medium-bold rounded strokes, simple and recognizable at 16px for a dark navy game editor. Row 1: clock timer; sparkle burst effects; three converging lines with checkmark for join; sliders for settings. Row 2: file upload arrow; file download arrow; chain link; broken chain. Row 3: eyedropper; overlapping squares; grid of four tiles; right-pointing play triangle. Row 4: magic wand; pencil; circular reset arrow; image thumbnail. Square image. Only those 16 icons, flat.
```

## 첨부

- [결과 인스펙터 버튼](../assets/skill-inspector-imagegen-buttons.png)

#캠프가디언 #스튜디오 #인스펙터 #ImageGen #아이콘

