---
title: 블루프린트 기준으로 살펴본 실행 순서와 배열
date: 2026-12-18T01:25:37+09:00
---

# 블루프린트 기준으로 살펴본 실행 순서와 배열

## 사용자 요청 사항

스킬과 아이템 편집기에 전용 노드로 제한된 동작이 더 있는지 점검했습니다.

## 배열과 선택

![아이템 편집기의 배열 출력](../assets/array-index.png)

아이템의 Random Array Item은 값과 인덱스를 출력합니다. Select는 스프라이트 배열로 고정됩니다. 스킬 편집기는 이 배열 노드를 제공하지 않습니다.

## 실행 순서

첫 경로에 100ms Delay 뒤 A를 두고 둘째 경로에 B를 연결한 미리보기 실행기 검사에서 Sequence는 A 다음 B를 실행했습니다. Parallel은 B 다음 A로 끝났습니다. [언리얼의 Sequence](https://dev.epicgames.com/documentation/en-us/unreal-engine/flow-control-in-unreal-engine)는 경로를 차례로 호출하고 지연 완료를 기다리지 않습니다.

## 검증

production-board.js와 skill-action-editor.mjs에서 ForLoop의 본문과 완료가 액션 입력이고 인덱스가 변수 선택임을 확인했습니다. SkillExecution.cs와 skill-execution.mjs 양쪽에서 ForLoop 본문의 마나 부족이 완료 경로를 건너뜁니다. 게임은 코드 검토만 수행했습니다.

## 첨부

- [기존 배열 화면](../assets/array-index.png)

#블루프린트 #점검
