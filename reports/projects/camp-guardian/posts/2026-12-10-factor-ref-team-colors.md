---
title: FactorRef 팀 색상 8개 등록
date: 2026-12-10T18:07:56+09:00
---

# FactorRef 팀 색상 8개 등록

## 사용자 요청 사항

스타크래프트처럼 1~8팀의 기본 색을 지정해 팩터로 관리합니다.

## 작업 결과

FactorRef의 team_colors에 빨강, 파랑, 청록, 보라, 주황, 갈색, 흰색, 노랑 순서로 기존에 검수한 캠프 가디언 색상을 등록했습니다. 대시보드의 FactorRef 표와 Godot의 정지·대기모션 미리보기가 같은 값을 읽습니다.

![FactorRef 색을 적용한 Godot 8팀 예제](../assets/2026-12-10-factor-ref-team-colors.png)

## 검증

대시보드 데이터 로더가 여덟 값을 순서대로 읽는 것을 확인했습니다. Godot 8팀 렌더링 캡처의 색상표 픽셀은 FactorRef RGB와 모두 일치했습니다. 관련 정지·대기모션 씬도 로드했습니다. 팀 슬롯을 실제 전투에 연결하는 작업은 미적용입니다.

## 첨부

- [FactorRef를 적용한 Godot 8팀 예제](../assets/2026-12-10-factor-ref-team-colors.png)

#캠프-가디언 #팩터 #FactorRef #진영색 #팀-색상
