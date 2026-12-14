---
title: 게임 최초 실행에 루네크라 레드 인트로 적용
date: 2026-12-14T16:32:22.4643037+09:00
---

# 게임 최초 실행에 루네크라 레드 인트로 적용

## 사용자 요청 사항
레드·크림 버전으로 게임 시작 연출을 적용합니다.

## 작업 결과
GameDisplay가 첫 Splash를 연 직후에만 runekra-intro.ogv를 재생합니다. Godot 시작 배경은 크림색으로 맞추고 영상 종료 또는 건너뛰기 후 메뉴 포커스를 복원합니다. 게임용 영상은 1920×1080, 약 3.82초입니다.

![게임용 OGV에서 추출한 두 장면](../assets/runekra-boot-red.png)

## 검증
dotnet build game --no-restore와 Godot 4.7.2 .NET 헤드리스 StartFlowTest.cs의 --studio-intro 검사를 통과했습니다. 자동 종료, 최초 재생, 메뉴 재진입, Enter 건너뛰기를 확인했습니다. 기존 BattleTest의 타이틀 캡처 전에 인트로를 건너뛰도록 수정했습니다. 실제 전체 화면과 전체 전투 테스트는 미확인입니다.

## 첨부
- [영상 장면 비교](../assets/runekra-boot-red.png)

#루네크라 #스플래시 #Godot
