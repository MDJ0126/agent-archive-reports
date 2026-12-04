---
title: PixelLab 웹 통신 직접 제출 방식 확인
date: 2026-12-05T02:35:53+09:00
---

# PixelLab 웹 통신 직접 제출 방식 확인

## 사용자 요청 사항

제작대의 이미지 생성에서 MCP와 서브에이전트가 필수인지, 서버가 웹 통신으로 바로 제출할 수 있는지 문의하셨습니다.

## 작업 결과

공식 PixelLab REST API는 PixMiniMax 생성 제출과 작업 조회를 제공하므로 기술적으로 서브에이전트 없이 HTTP로 호출할 수 있습니다. 캠프 가디언 프로젝트 지침은 생성·편집을 프로젝트 MCP로 제출하도록 정합니다. 해당 규칙을 따르면서 대시보드 서버가 HTTP로 MCP 도구를 직접 호출하면, 새 제작 세션과 서브에이전트 배정 없이 승인된 요청을 제출할 수 있습니다. 제작대에는 이미 HTTP로 MCP를 호출해 진행률을 조회하는 코드가 있습니다.

## 검증

공식 API 문서, 프로젝트 MCP 지침 및 현재 진행률과 생성 실행 코드를 대조했습니다. 아래 도표는 앞선 생성 시작 지연 조사에서 실제 로웬 요청의 시간을 측정한 근거입니다. 직접 생성이나 코드 변경은 수행하지 않았습니다.

[PixelLab 공식 API 명세](https://api.pixellab.ai/v2/docs)

![현행 제작대 요청에서 PixelLab 접수까지 걸린 시간](../assets/2026-12-05-pixellab-before-generation-latency.png)

## 첨부

- [현행 제작대 요청에서 PixelLab 접수까지 걸린 시간](../assets/2026-12-05-pixellab-before-generation-latency.png)

#캠프-가디언 #제작대 #픽셀랩 #MCP #HTTP
