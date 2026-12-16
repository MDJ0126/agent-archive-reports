---
title: 제작대 히트박스의 깊이와 높이 검토
date: 2026-12-16T20:54:47+09:00
---

# 제작대 히트박스의 깊이와 높이 검토

## 사용자 요청 사항
타격 범위에 맞춰 캐릭터 피격 범위를 입체로 설정할 필요가 있는지 검토했습니다.

## 작업 결과
발밑 원에 높이를 더한 원기둥을 기본으로 제안했습니다. 폭과 깊이가 다른 캐릭터는 타원기둥으로 확장할 수 있습니다.

![현재 판정 구조](../assets/body-volume-review.png)

## 검증
production-board.js의 저장 항목과 CharacterFootprint.cs의 Overlaps, TargetBounds를 확인했습니다. 전투 실행과 구현 변경은 하지 않았습니다.

## 첨부
- [현재 판정 구조](../assets/body-volume-review.png)

#제작대 #히트박스
