---
title: 캠프 가디언 연한 남색 UI 시안
date: 2026-12-09T22:55:49+09:00
---

# 캠프 가디언 연한 남색 UI 시안

## 사용자 요청 사항

기존 공용 UI 세 가지 시안에 연한 남색 방향 한 장을 추가합니다.

## 작업 결과

ImageGen 내장 도구에 현재 마을과 전투 장면을 참조로 넣었습니다. 채도를 낮춘 남색 바탕, 크림색 글자, 밝은 청회색 주요 버튼과 황동 모서리를 종료 팝업, 마을 HUD와 시설 정보, 전투 HUD, 버튼 상태, 설정 컨트롤과 카드에 적용했습니다.

![연한 남색 공용 UI 시안](../assets/2026-12-09-ui-concept-pale-navy.png)

## 검증

생성 이미지에서 한국어 종료 문구와 기본·포커스·비활성·위험 버튼의 색 차이를 검토했습니다. 전투 예시는 참조의 성벽 대신 숲 배경으로 생성됐습니다. Godot에 적용하거나 조작을 검증하는 작업은 시안 범위 밖입니다.

## 첨부

- [연한 남색 시안 원본](../assets/2026-12-09-ui-concept-pale-navy.png)

## ImageGen 제출 프롬프트

```text
Create one polished visual design concept board for the PC pixel-art game Camp Guardian, at 1536x1024 landscape. Input 1 is the actual village scene: use its tree line, ochre clearing, red and cream canvas tents, torch glow and campfire as the backdrop for the main example. Input 2 is actual combat art: keep its torchlit masonry and small sprites for a tiny combat HUD preview. Replace the existing UI styling in the references. Board layout: the large left 68% is an in-game village mockup with sparse save-slot chip top left, compact action buttons top right, facility detail small bottom right, and one centered compact exit confirmation dialog with copy exactly “게임을 종료할까요?”, “취소”, “나가기”. Keep the game world legible around the dialog. Right 32% is a clean compact UI component specimen for the same skin: one small battle screenshot crop with restyled turn/HP/card strip, a button system row showing distinct normal, hover, pressed, keyboard focus, disabled, and danger states, and examples of a compact dropdown, volume slider, selected save slot, tooltip and card. Give each board the same density, usability and hierarchy. Wide layout, precise hard pixel edges, coarse pixel illustration but readable 16–22px-equivalent bold Korean game typography and large usable target sizes. Flat local color areas, 1–2 pixel strokes, restrained detailing, no ornamental borders at the outer board, no text-heavy presentation filler, no branding, no watermarks. Minimal Korean text beyond the exact dialog copy; symbols and clearly distinct visual states suffice. This is a visual mockup, no implementation code. Style direction PALE NAVY. Make desaturated light navy (dusty slate-indigo #63789D) the dominant fill for the dialog, facility panel and buttons. Use slightly deeper muted navy #425675 for the frame and compact combat strips, pale powder-indigo #AABBD8 on primary actions and cream #FFF2D3 text on medium and dark surfaces; use deep ink #202D44 text on light buttons. Fine warm brass accents may catch torchlight at only a few corners. Focus uses a pale blue outline, disabled is low saturation gray-blue, danger uses restrained brick red. The result should feel like a dyed-blue field uniform, not black panels with blue trim, neon, glass, or a web dashboard. Ensure the large popup visually reads as light muted navy against warm ochre terrain.
```

#캠프-가디언 #UI #디자인-시안 #남색 #팝업 #버튼
