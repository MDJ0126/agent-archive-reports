---
title: Branch 조건과 실행 출력 분리
date: 2026-12-18T00:12:14+09:00
---

# Branch 조건과 실행 출력 분리

## 사용자 요청 사항

Branch에 Boolean 조건을 입력하고 True와 False에서 각각 실행선을 연결합니다.

## 작업 결과

![Branch](../assets/bool-branch.png)

Condition에 직접 체크하거나 비교 결과를 연결합니다. 분기 결과 핀은 기존 결과 노드와 연결할 때 씁니다.

![정수 비교](../assets/bool-compare.png)

정수 비교에서 Boolean을 출력합니다.

## 검증

![분기 경로 연결과 정리](../assets/bool-connected.png)

별도 스튜디오에서 철갑 궁수 액션 두 개를 각각 연결하고 분기 결과를 연결해 정리했습니다. 핀 연결 이벤트로 확인했으며 저장 요청은 없었습니다. 대시보드 121건과 Godot 헤드리스 검사 48건이 통과했습니다. 직접 입력과 비교 결과에 따라 한쪽만 실행되는지 검사했습니다.

## 첨부

- [Branch](../assets/bool-branch.png)
- [정수 비교](../assets/bool-compare.png)
- [전체 연결](../assets/bool-connected.png)

#분기 #스킬
