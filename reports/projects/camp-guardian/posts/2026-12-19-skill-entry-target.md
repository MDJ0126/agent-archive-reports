---
title: 스킬 시작 이벤트의 대상 전달과 오브젝트 탐색 노드
date: 2026-12-20T01:42:35+09:00
---

# 스킬 시작 이벤트의 대상 전달과 오브젝트 탐색 노드

## 사용자 요청 사항

Get Value as Object를 삭제하고 모든 기존 스킬이 시작 이벤트에서 대상을 받도록 변경하며 클래스, 태그, 진영, 거리 검색을 지원하도록 요청하셨습니다.

## 작업 결과

![시작 이벤트 매개변수와 검색 노드](../assets/2026-12-19-skill-entry-target.png)

스킬 34개의 대상 입력을 Target Actor에 연결하고 게임 실행용 모션에 반영했습니다. 스킬 사용자와 시작 시점의 대상 좌표는 Instigator와 Target Location에서 가져옵니다. 대상이 없으면 유효성 검사나 캐스트에서 실패 경로를 선택합니다.

Get Actor Of Class, Get All Actors With Tag, Actor Has Tag, Filter Hostile Actors, Find Nearest Actor를 추가했습니다. Sphere Overlap Actors (Array)는 중심점 거리를 검사합니다. 기존 충돌 판정과 미리보기는 유지했습니다.

[이전 명중 대상 연결 작업](2026-12-19-explicit-hit-actor-wiring.md)

## 검증

노드 검사 167개와 게임 빌드가 통과했습니다. 격리된 스튜디오에서 궁수의 이벤트 출력 세 개를 확인했고 미리보기와 C# 실행기에서 가까운 적 선정과 대상 없음 분기를 확인했습니다. 실제 전투는 실행하지 않았습니다.

## 첨부

- [대상 전달 도표](../assets/2026-12-19-skill-entry-target.png)

#캠프가디언 #노드 #스킬
