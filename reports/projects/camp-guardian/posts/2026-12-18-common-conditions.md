---
title: 기본 랜덤 노드와 공용 조건 노드
date: 2026-12-18T00:31:53+09:00
---

# 기본 랜덤 노드와 공용 조건 노드

## 사용자 요청 사항

이미지 선택에서 난수 생성을 분리하고 스킬과 아이템에 공용 조건 노드를 적용합니다. 정리 후 노드 관통을 검사합니다.

## 작업 결과

![랜덤 정수](../assets/random-basic.png)

아이템의 Random Integer in Range가 0~2를 출력하고 Select (Index)가 해당 목록의 항목을 고릅니다. 같은 출력의 소비자는 값을 공유합니다. 결과 조합은 아이템당 256개까지 지원합니다.

![조건 비교](../assets/condition-new.png)

스킬과 아이템은 정수 비교 6종과 Boolean, AND, OR, XOR, NOT을 공유합니다. 골드는 50개와 200개 기준으로 목록을 바꿉니다. 제작대 저장 스킬에서는 변환할 Branch 및 WhileLoop 조건이 발견되지 않았습니다.

## 검증

![정리된 골드](../assets/common-random.png)

골드 28개 카드의 연결선을 정리 전후와 1배에서 검사했습니다. 경유점을 배치한 뒤 카드 내부를 통과하는 선이 검출되지 않았습니다. 대시보드 126건과 Godot 헤드리스 49건을 통과했습니다.

## 첨부

- [랜덤](../assets/random-basic.png)
- [조건](../assets/condition-new.png)
- [정리](../assets/common-random.png)

#조건 #랜덤 #노드
