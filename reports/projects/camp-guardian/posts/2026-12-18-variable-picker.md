---
title: 블루프린트 변수의 타입과 컨테이너 선택 분리
date: 2026-12-18T11:25:17+09:00
---

# 블루프린트 변수의 타입과 컨테이너 선택 분리

## 사용자 요청 사항

언리얼의 변수 설정과 비교해서 데이터 타입과 컨테이너 선택을 분리하고 각 아이콘을 ImageGen으로 제작합니다.

## 작업 결과

![기본 타입 선택](../assets/variable-base-picker.png)

기본 타입 목록에는 원소 타입 16개가 표시됩니다. 스킬과 아이템의 변수, 초기값 편집, 스킬 이벤트 인자가 공통 선택기를 사용합니다.

![컨테이너 선택](../assets/variable-container-picker.png)

오른쪽 아이콘으로 Single, Array, Set, Map을 전환합니다. 기존 저장 파일과 호환되며 Map 키는 String으로 고정됩니다. 아이콘은 생성한 마스크에 타입 색상을 적용했습니다.

[언리얼 컨테이너 메뉴 비교 화면](https://d3kjluh73b9h9o.cloudfront.net/original/4X/6/5/d/65d9042e4f3bd28ada7fc5b6200a72ef0ff2f6d6.png) · [Epic 공식 가이드](https://dev.epicgames.com/documentation/unreal-engine/working-with-sets?application_version=4.27)

## 검증

별도 스튜디오에서 철갑 궁수 스킬 3의 임시 변수로 Float 선택 및 Array, Set, Map, Single 전환을 확인했습니다. 실제 캐릭터 데이터는 저장하지 않았습니다. 자동 테스트 142개를 통과했습니다. 아이템 편집기 화면은 별도로 촬영하지 않았습니다.

## 첨부

- [타입 선택](../assets/variable-base-picker.png)
- [컨테이너 선택](../assets/variable-container-picker.png)

#스튜디오 #변수 #컨테이너
