---
title: 바닥용과 앞쪽용 다운 먼지 연결 수정
date: 2026-12-11T13:32:55+09:00
---

# 바닥용과 앞쪽용 다운 먼지 연결 수정

## 사용자 요청 사항

비교 영상의 왼쪽에 있던 덩어리진 먼지는 앞쪽용, 오른쪽에 있던 납작한 먼지는 바닥용으로 적용한다.

## 작업 결과

납작하게 퍼지는 먼지를 뒤쪽 바닥에 연결하고, 덩어리진 먼지를 캐릭터 앞에 연결했다. 두 효과를 같은 접지 좌표에서 재생한다.

![왼쪽 앞쪽용, 오른쪽 바닥용](../assets/2026-12-11-ground-dust-corrected-layers.gif)

![실제 전투 적용](../assets/2026-12-11-ground-dust-corrected-application.gif)

## 검증

.NET 빌드, 공용 다운 먼지 검증과 실제 전투 검증이 통과했다. 같은 프레임을 비교한 결과 앞쪽 먼지가 고블린을, 고블린이 바닥 먼지를 가리는 것을 확인했다.

![캐릭터를 숨긴 전경과 바닥 먼지](../assets/2026-12-11-ground-dust-corrected-layers-frames.png)

![전투 가림 비교 프레임](../assets/2026-12-11-ground-dust-corrected-application-frames.png)

## 첨부

- [앞쪽용과 바닥용 단독 GIF](../assets/2026-12-11-ground-dust-corrected-layers.gif)
- [실제 전투 GIF](../assets/2026-12-11-ground-dust-corrected-application.gif)
- [단독 비교 프레임](../assets/2026-12-11-ground-dust-corrected-layers-frames.png)
- [전투 비교 프레임](../assets/2026-12-11-ground-dust-corrected-application-frames.png)

<!-- 문서 관계도
상위 문서: ../../../../docs/보고서-양식.md
문서 역할: 바닥용과 앞쪽용 먼지의 역할 수정과 전투 검증을 기록한다.
-->

#캠프-가디언 #전투 #다운 #먼지 #뎁스
