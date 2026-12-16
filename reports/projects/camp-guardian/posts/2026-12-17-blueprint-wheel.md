---
title: 스킬 그래프의 블루프린트 줌 단계
date: 2026-12-17T02:42:49+09:00
---

# 스킬 그래프의 블루프린트 줌 단계

## 사용자 요청 사항

언리얼과 같은 범위로 휠 확대 단계를 고정하고 그리드에 배율을 표시합니다.

## 작업 결과

[블루프린트 SNodePanel 구현](https://raw.githubusercontent.com/folgerwang/UnrealEngine/release/Engine/Source/Editor/GraphEditor/Private/SNodePanel.cpp)을 참고해 -12부터 +7까지 20단계로 제한했습니다. 1:1에서 확대를 시작하려면 Ctrl이 필요합니다. 단계 표시는 그리드 우측 상단에 직접 표시하고 전체 보기와 1:1 복귀는 도구 모음에 두었습니다.

![그리드의 Zoom +1 표시](../assets/skill-zoom-blueprint.png)

## 검증

전체 단계와 양 끝 제한을 자동 테스트했습니다. 격리 스튜디오에서 일반 휠, Ctrl 휠, 전체 보기, 기본 배율 복귀 시 경유점 3개의 상대 위치가 유지됐습니다.

## 첨부

- [스튜디오 화면](../assets/skill-zoom-blueprint.png)

#스튜디오 #스킬그래프
