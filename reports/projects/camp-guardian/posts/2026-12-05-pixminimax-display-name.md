---
title: 대시보드 PixMiniMax 모델 표시명 통일
date: 2026-12-05T02:49:02+09:00
---

# 대시보드 PixMiniMax 모델 표시명 통일

## 사용자 요청 사항

제작대에 animate_image_pixminimax와 PixMiniMax (MiniMax H3)가 섞여 표시돼 같은 모델이면 이름을 통일해 달라고 요청하셨습니다.

## 작업 결과

같은 모델의 작업 결과, 상세, 툴팁, 이력과 실행 로그 표시를 PixMiniMax (MiniMax H3)로 통일했습니다. 기존 기록은 읽을 때 표시명을 적용하므로 이전 결과에도 반영됩니다. MCP 호출 식별자는 내부에서 그대로 사용합니다.

## 검증

기존 작업 이력과 저장 결과 식별자를 사용해 Chrome에서 모델 표기를 확인했습니다. 제작 테스트 25개가 통과했습니다. 현재 실행 중인 대시보드 화면은 미확인입니다. 커밋 4316a998을 main에 푸시했습니다.

![Chrome에서 확인한 PixMiniMax 표시명](../assets/2026-12-05-pixminimax-display-name.png)

## 첨부

- [Chrome에서 확인한 PixMiniMax 표시명](../assets/2026-12-05-pixminimax-display-name.png)

#캠프-가디언 #제작대 #픽셀랩 #모델명 #애니메이션
