---
title: 스킬과 아이템 편집기의 Map 키와 값 분리
date: 2026-12-18T11:40:12+09:00
---

# 스킬과 아이템 편집기의 Map 키와 값 분리

## 사용자 요청 사항

Map 키와 값 타입을 독립적으로 바꾸고 연산과 실행을 두 편집기에서 확인합니다.

## 작업 결과

![스킬 변수](../assets/skill-map-selector.png)

키를 Byte로, 값을 Float로 설정한 모습입니다. 기존 String 키 데이터는 그대로 읽습니다.

![아이템 변수](../assets/item-map-selector.png)

좁은 아이템 패널에서도 두 타입이 보입니다. Map 변수 선언에 맞춰 Add, Find, Contains, Remove, Clear, Length, Keys, Values가 표시됩니다.

## 검증

격리한 스튜디오에서 두 편집기의 선택기를 조작했습니다. 실제 프로젝트 데이터는 저장하지 않았습니다. 143개 테스트가 통과했고 게임 빌드 경고와 오류는 0개입니다. 정수 키와 실수 값으로 Add와 Find를 연결해 미리보기와 C# 스킬 및 드롭 실행기 결과를 비교했습니다. 실제 전투 장면은 플레이하지 않았습니다.

## 첨부

- [스킬 편집기](../assets/skill-map-selector.png)
- [아이템 편집기](../assets/item-map-selector.png)

#스튜디오 #Map #변수
