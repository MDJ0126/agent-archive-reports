---
title: PixelLab 진행률과 Codex 프로젝트 메뉴
date: 2026-12-07T17:51:28+09:00
---

# PixelLab 진행률과 Codex 프로젝트 메뉴

## PixelLab 생성

ImageGen과 같은 점 애니메이션 썸네일을 사용합니다. 접수된 작업의 ID로 기존 PixelLab MCP 조회 방식을 사용하고 서비스가 반환한 진행률을 표시합니다. 조회에서 이미지가 제공되면 채팅에 미리보기로 올립니다.

![PixelLab 서버 진행률을 표시하는 대화](../assets/2026-12-07-codex-pixellab-progress.png)

## 프로젝트 메뉴와 세션 컨텍스트

작성창 너비에 맞춘 스크롤 메뉴에 첨부, PixelLab 양식, 프로젝트 스킬과 도구를 표시합니다. PixelOE와 PixelFX는 작성창에 요청 문구를 넣는 바로가기입니다. 스킬 목록은 App Server가 발견한 프로젝트 내부 스킬을 사용합니다. 세션 제목 옆에는 Codex에서 보고한 컨텍스트 사용량을 표시합니다.

![프로젝트 작업 메뉴](../assets/2026-12-07-codex-project-menu.png)

## 검증

Edge와 모의 App Server로 프로젝트 외부 스킬 제외, 바로가기 선택, 사용량 4,096 / 16,384의 25% 표시를 검증했습니다. 모의 PixelLab MCP 조회로 43.6%의 반올림 표시, PNG 미리보기와 중복 방지를 확인했습니다. 실제 생성은 호출하지 않았습니다.

## 첨부

- [PixelLab 진행률](../assets/2026-12-07-codex-pixellab-progress.png)
- [프로젝트 작업 메뉴](../assets/2026-12-07-codex-project-menu.png)

#캠프-가디언 #대시보드 #Codex #PixelLab #컨텍스트
