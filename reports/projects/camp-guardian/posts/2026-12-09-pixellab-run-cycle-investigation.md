---
title: 제작대 반복 이동 모션 조사
date: 2026-12-09T20:30:28+09:00
---

# 제작대 반복 이동 모션 조사

## 사용자 요청 사항

제작대의 반복 이동 모션이 어색한 이유를 조사하고 PixelLab의 권장 제작 방식을 확인한다.

## 작업 결과

최근 카엘, 로웬, mercenary_8의 이동 작업은 시작 이미지 한 장과 텍스트로 PixMiniMax에서 8프레임을 생성했다. 프롬프트에 달리는 중간 자세와 이음새를 지시했지만 종료 이미지나 프레임별 포즈를 전달하지 않았다. 직접 실행 코드는 생성 프레임을 순서대로 100ms씩 저장한다. 보폭의 위상, 접지와 마지막에서 첫 프레임으로 이어지는 동작은 모델 출력에 달려 있다.

PixelLab은 캐릭터 모션 제어를 위해 기준 도트에 방향과 시점을 맞춘 스켈레톤 템플릿을 적용하고 필요한 프레임의 관절을 교정하는 방식을 안내한다. Skeleton v3 API는 프레임별 스켈레톤을 받을 수 있다. PixMiniMax에는 선택적 종료 이미지 입력도 있다. [PixelLab 스켈레톤 안내](https://www.pixellab.ai/docs/tools/animate-with-skeleton) · [PixelLab API](https://www.pixellab.ai/pixellab-api)

![카엘, 로웬, mercenary_8의 입력 이미지와 생성된 여덟 프레임](../assets/2026-12-09-pixellab-run-cycle-investigation.png)

## 검증

호출 기록과 직접 실행 코드를 대조했고 캐릭터별 128×128 시작 이미지와 1024×128 결과 시트를 확인했다. 새 생성과 게임 내 반복 재생은 미검증이다.

## 첨부

- [실제 입력 및 생성 프레임](../assets/2026-12-09-pixellab-run-cycle-investigation.png)

#캠프-가디언 #제작대 #픽셀랩 #이동-모션
