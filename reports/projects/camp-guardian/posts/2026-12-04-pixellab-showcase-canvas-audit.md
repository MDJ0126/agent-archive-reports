---
title: PixelLab 공개 애니메이션의 캔버스와 도트 범위 비교
date: 2026-12-04T14:13:37+09:00
---

# PixelLab 공개 애니메이션의 캔버스와 도트 범위 비교

## 사용자 요청 사항

홈페이지의 왕, 판다 전사, 드래곤 GIF를 기준으로 128px 초과 캔버스가 하르덴 테스트와 어떻게 다른지 확인합니다.

## 작업 결과

공개 GIF의 캔버스와 첫 프레임 불투명 영역은 왕 146×119 / 63×98, 판다 256×256 / 92×96, 드래곤 160×160 / 112×112였습니다. 전체 프레임 합집합의 경계는 각각 134×107, 212×131, 149×116이고, 어느 프레임도 바깥 경계에 닿지 않았습니다. 판다의 큰 캔버스는 큰 캐릭터를 의미하지 않습니다. 움직임을 수용하는 여백이 남아 있습니다.

![공개 예제의 캔버스와 실루엣 크기](../assets/2026-12-04-pixellab-showcase-canvas-audit.png)

## 검증

사용자 로컬 경로에서는 파일을 열 수 없어 홈페이지 스크립트가 연결하는 공개 GIF를 메모리에서 분석했습니다. 세 예제는 각각 48, 17, 16프레임이고 모든 프레임 간격이 130ms입니다. 공개 설정과 GIF에는 원래 모델, 입력 크기, 후처리 기록이 없습니다. 왕의 48프레임은 현행 PixMiniMax 단일 호출의 최대 생성 40프레임과 입력 복사본 1장을 넘어, 단일 호출 결과 그대로로 설명되지는 않습니다.

PixMiniMax MCP 도움말은 긴 변이 128px 이하인 구간에서 내부 2배, 그 위에서는 1배인 처리 구간을 설명합니다. 공개 예제의 원래 입력 크기가 확인되지 않아 이 구간을 예제 품질의 원인으로 확정할 수 없습니다. 하르덴에서 크기만 비교하려면 전신이 모두 들어가는 동일 원본에 투명 여백만 바꾸고 동일 프롬프트와 옵션을 사용해야 합니다.

- [PixelLab 홈페이지](https://www.pixellab.ai/)
- [왕 GIF](https://www.pixellab.ai/frontpage-images-v3/animate_char_king.gif)
- [판다 전사 GIF](https://www.pixellab.ai/frontpage-images-v3/animate_char_panda_warrior_pull.gif)
- [드래곤 GIF](https://www.pixellab.ai/frontpage-images-v3/animate_char_dragon_flight.gif)
- [공식 API 사양](https://www.pixellab.ai/pixellab-api)

## 첨부

- [공개 예제의 캔버스와 실루엣 크기](../assets/2026-12-04-pixellab-showcase-canvas-audit.png)

#캠프-가디언 #픽셀랩 #애니메이션 #캔버스 #하르덴