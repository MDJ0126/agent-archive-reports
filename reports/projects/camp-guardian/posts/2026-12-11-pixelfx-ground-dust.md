---
title: PixelFX 공용 다운 먼지 시안
date: 2026-12-11T12:48:50+09:00
---

# PixelFX 공용 다운 먼지 시안

## 사용자 요청 사항

캐릭터가 넘어질 때 바닥에 일어나는 공용 먼지를 PixelFX로 제작한다.

## 작업 결과

[PixelFX Heavy landing](https://pixelfx.io/effects/impacts/heavy-landing/)에 쓰이는 원본 [먼지 렌더러](https://github.com/patch-gg/pixelfx/blob/main/src/fx/impacts/_lib.js)를 사용했다. 바닥 균열과 돌은 포함하지 않고, 베이지색 먼지 두 겹이 바닥 가까이에서 벌어졌다 흩어지도록 조정했다.

![PixelFX 다운 먼지 재생 미리보기](../assets/2026-12-11-pixelfx-ground-dust.gif)

## 검증

투명 PNG의 프레임을 확인하고, JSON의 80×24 픽셀 프레임 12장과 총 재생 시간 400ms를 검사했다. 접지 기준점은 (40, 16)이다. GIF는 확인하기 쉽도록 4배 확대했으며, 마지막에 반복 확인용 정지 시간을 더했다. Godot 적용과 전장 내 검증은 이번 시안 범위에 포함하지 않았다.

![PixelFX 다운 먼지 스프라이트 시트](../assets/2026-12-11-pixelfx-ground-dust.png)

## 첨부

- [재생 미리보기](../assets/2026-12-11-pixelfx-ground-dust.gif)
- [PNG 스프라이트 시트](../assets/2026-12-11-pixelfx-ground-dust.png)
- [JSON 프레임 정보](../assets/2026-12-11-pixelfx-ground-dust.json)
- [PixelFX MIT 라이선스](../assets/2026-12-11-pixelfx-ground-dust-LICENSE.txt)

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: PixelFX로 렌더링한 다운 먼지 시안과 프레임 규격을 기록합니다.
-->

#캠프-가디언 #전투 #다운 #먼지 #이펙트 #PixelFX
