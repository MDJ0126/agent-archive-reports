---
title: 최신 RR 스플래시 적용 상태 재확인
date: 2026-12-14T19:05:18.1402305+09:00
---

# 최신 RR 스플래시 적용 상태 재확인

## 사용자 요청 사항
최신 RR 전환 영상으로 게임 스플래시를 교체합니다.

## 작업 결과
GameDisplay에서 PlayStudioIntro를 호출하며 game/assets/ui/runekra-intro.ogv가 최신 Runekra-Snap.ogv와 동일해 기존 파일을 유지했습니다.

![기존 영상 주요 장면](../assets/Runekra-Snap-Frames.png)

## 검증
두 파일의 SHA-256은 2DAFDA7E351E650925CBD64133CD82C63B2B2BD2FB67BC132CE19ADB1E3DDCBD입니다. Godot 헤드리스 시작 흐름 4개 검사를 다시 통과했습니다. 전체 화면과 배포본은 미확인입니다.

## 첨부
- [주요 장면](../assets/Runekra-Snap-Frames.png)

#루네크라 #스플래시
