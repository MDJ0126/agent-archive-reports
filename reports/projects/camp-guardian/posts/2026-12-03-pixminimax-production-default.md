---
title: 제작대 애니메이션 생성 모델 PixMiniMax 통일
date: 2026-12-03T22:26:05.725+09:00
---

# 제작대 애니메이션 생성 모델 PixMiniMax 통일

## 사용자 요청 사항

앞으로 제작대 애니메이션을 PixMiniMax로 생성합니다.

## 작업 결과

새 제작대 애니메이션의 생성 도구를 `animate_image_pixminimax`로 통일했습니다. 대기 4프레임, 이동 12프레임, 기타 애니메이션 8프레임을 요청합니다. 정지 이미지는 기존 경로를 사용합니다.

![PixMiniMax 제출 경로 검증](../assets/2026-12-03-pixminimax-production-default.png)

## 검증

애니메이션 제출 분기 8개와 정지 이미지 분기 1개를 확인했습니다. 모션 프롬프트 테스트 3건과 대시보드 빌드를 통과했습니다. 실제 PixelLab 생성 호출은 실행하지 않았습니다.

## 첨부

- [PixMiniMax 제출 경로 검증](../assets/2026-12-03-pixminimax-production-default.png)

#캐릭터-제작대 #PixelLab #PixMiniMax #애니메이션 #생성-모델
