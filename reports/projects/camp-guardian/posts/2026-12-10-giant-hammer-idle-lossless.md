---
title: 거대 망치병 대기모션 무손실 캡처
date: 2026-12-10T16:45:41+09:00
---

# 거대 망치병 대기모션 무손실 캡처

## 사용자 요청 사항

대기모션 GIF에서 보이는 노이즈가 실제 Godot 렌더링에도 있는지 확인합니다.

## 작업 결과

첨부 GIF가 이전에 발행한 GIF와 SHA-256 기준으로 일치합니다. 같은 배경 좌표에서 Godot PNG는 단색이지만 GIF에는 여러 근사색이 섞여 있었습니다. Godot 캡처 프레임으로 무손실 APNG를 다시 만들었습니다.

![Godot에서 캡처한 첫 프레임](../assets/2026-12-10-giant-hammer-idle-still.png)

## 검증

APNG의 프레임 8개를 구성하는 PNG 데이터를 다시 풀어 개별 PNG 프레임의 데이터와 일치하는 것을 확인했습니다. 프레임 간격은 100ms이며 반복 재생하도록 설정했습니다.

## 첨부

- [첫 프레임 PNG](../assets/2026-12-10-giant-hammer-idle-still.png)
- [무손실 대기모션 APNG](../assets/2026-12-10-giant-hammer-idle-lossless.png)

#캠프-가디언 #거대-망치병 #대기모션 #GIF #APNG
