---
title: 실제 전투 UI 원본을 공용 UI 폴더에 등록
date: 2026-12-09T23:08:24+09:00
---

# 실제 전투 UI 원본을 공용 UI 폴더에 등록

## 사용자 요청 사항

UI 관리에 실행 캡처 대신 게임이 실제로 사용하는 UI 폴더의 원본을 등록합니다.

## 작업 결과

카드 삽화 4장, 카드 프레임 2개, 지휘관 마나 구슬, 전투 패널, 상태 막대 바탕·체력·마나 채움 등 PNG 11개를 dashboard/art/ui/shared에 넣고 기존 카탈로그에 등록했습니다. UI 관리의 실행 캡처 목록을 제거했습니다. Godot은 같은 11개 PNG에서 생성한 아틀라스 리소스와 9-slice를 실제 전투 HUD에 사용합니다. 카드 픽셀 크기를 보존하기 위해 전투 UI 원본을 1배율로 패킹했습니다. 호버와 드래그 동작, 현재 값에 따른 채움은 게임 로직과 셰이더로 처리합니다.

![UI 관리의 실제 공용 PNG 원본](../assets/2026-12-09-live-ui-source-catalog.png)

## 검증

Chromium에서 공용 UI 경로의 PNG 11개가 로딩되고 9-slice 항목 3개가 필터와 기존 편집기에서 열리는 것을 확인했습니다. Godot C# 빌드, BattleTest, StartFlowTest가 통과했으며 2048×2048 아틀라스의 123개 리소스에 겹침이 없음을 확인했습니다. StartFlowTest 종료 시 리소스 정리 메시지가 출력됐습니다. 전투 캡처와 대시보드를 갱신했습니다.

![공용 UI 아틀라스를 사용하는 Godot 전투 화면](../assets/2026-12-09-live-ui-source-catalog-battle.png)

## 첨부

- [UI 관리 검증 캡처](../assets/2026-12-09-live-ui-source-catalog.png)
- [실제 전투 검증 캡처](../assets/2026-12-09-live-ui-source-catalog-battle.png)

#캠프-가디언 #UI-관리 #전투-HUD #UI-아틀라스 #9슬라이스
