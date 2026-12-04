---
title: Pixel Workbench 브람 외곽 잡티 정리 시험
date: 2026-12-04T19:13:14+09:00
---

# Pixel Workbench 브람 외곽 잡티 정리 시험

## 사용자 요청 사항

PixelLab 운영팀이 제안한 MCP Pixel Workbench로 브람 모션의 외곽 잡티를 정리하고 전후를 비교합니다.

## 작업 결과

Pixel Workbench의 repair 명령에서 defringe와 stray를 사용했습니다. 원본 PixMiniMax 작업 ID로는 불러올 수 없어 PixelLab 갤러리의 저장 항목으로 실행했습니다. 작업 결과 ID는 28da7190-9ae4-44b9-8998-ef5be98d04e9입니다. 기존 승인 결과는 보존하고 비교 PNG를 커밋 9d530c9ad로 main에 푸시했습니다.

![브람 찌르기 원본과 Pixel Workbench 정리 비교](../assets/2026-12-04-bram-workbench-cleanup.gif)

## 검증

알파와 RGBA를 프레임마다 비교했습니다. 시작 프레임에서 6px, 생성 프레임 8개에서 총 69px이 투명해졌으며 새 픽셀과 기존 불투명 픽셀의 색 변경은 없었습니다. 5번째 생성 프레임에서는 오른쪽 외곽 폭이 1px 줄어 검 끝에도 영향이 있었습니다. Workbench 점수는 61.0으로 같았습니다. 도구는 구독자 무료 작업으로 안내합니다.

## 첨부

- [정리 전후 비교 GIF](../assets/2026-12-04-bram-workbench-cleanup.gif)

#브람 #PixelLab #Pixel-Workbench #외곽선 #잡티
