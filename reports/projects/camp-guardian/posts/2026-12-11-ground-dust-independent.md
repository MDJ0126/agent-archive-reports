---
title: 다운 먼지 앞뒤 이펙트 독립 제작
date: 2026-12-11T13:12:12+09:00
---

# 다운 먼지 앞뒤 이펙트 독립 제작

## 사용자 요청 사항

앞쪽 먼지와 뒤쪽 먼지를 각각 제작한다.

## 작업 결과

PixelFX로 독립된 80×24픽셀 12프레임 시트 두 장을 렌더링하고 공용 다운 효과에 연결했다. 앞쪽은 따뜻한 베이지색 먼지가 접지점을 중심으로 낮고 넓게 퍼진다. 뒤쪽은 작은 먼지 덩어리 네 개가 각기 다른 높이로 피어오르며 흩어진다.

![왼쪽 앞쪽 먼지, 오른쪽 뒤쪽 먼지](../assets/2026-12-11-ground-dust-independent-layers.gif)

![고블린 다운에 두 층을 함께 적용한 모습](../assets/2026-12-11-ground-dust-independent-combined.gif)

## 검증

.NET 빌드와 Godot 다운 먼지 테스트가 통과했다. 캐릭터를 숨긴 층별 재생과 고블린에 적용한 재생을 별도로 캡처했다. 두 층이 같은 접지에서 생성되고 캐릭터가 사이에 정렬되며 재생 뒤 제거되는 것을 확인했다. 전체 전투 화면은 별도로 실행하지 않았다.

![층별 캡처 프레임](../assets/2026-12-11-ground-dust-independent-layers.png)

![합성 캡처 프레임](../assets/2026-12-11-ground-dust-independent-combined.png)

## 첨부

- [앞뒤 비교 GIF](../assets/2026-12-11-ground-dust-independent-layers.gif)
- [고블린 적용 GIF](../assets/2026-12-11-ground-dust-independent-combined.gif)
- [층별 캡처 프레임](../assets/2026-12-11-ground-dust-independent-layers.png)
- [합성 캡처 프레임](../assets/2026-12-11-ground-dust-independent-combined.png)

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 앞뒤 먼지의 독립 제작 및 Godot 적용 결과를 기록한다.
-->

#캠프-가디언 #다운 #먼지 #뎁스 #PixelFX
