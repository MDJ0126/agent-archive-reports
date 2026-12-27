---
title: 입력 프로필을 독립 파일로 편집하는 구조 설계
date: 2026-12-27T17:52:44+09:00
---

# 입력 프로필을 독립 파일로 편집하는 구조 설계

## 사용자 요청 사항

프로젝트 창에서 입력 프로필을 파일 단위로 관리할 수 있도록 폴더와 문서 구조를 설계하고 예시를 작성했습니다. 엔진 구현은 이번 범위에서 제외했습니다.

## 작업 결과

![프로젝트 창의 프로필 네 개와 Player 파일 내부를 나타낸 설계도](../assets/2026-12-27-input-profile-files.png)

프로필마다 하나의 .runeinput 파일을 두고, 파일 안에서 그룹별 액션과 장치별 바인딩을 편집하는 방식입니다. 프로젝트 설정은 시작 프로필을 지정합니다. 예시에서는 Player로 시작하고 차량에 타면 Vehicle로 교체합니다. Dialogue와 UI는 일시적으로 하위 입력을 차단합니다. 개인 키 설정은 원본 에셋과 분리합니다.

[Unity Input Action Assets](https://docs.unity3d.com/Packages/com.unity.inputsystem@1.14/manual/ActionAssets.html)의 파일 단위 편집과 [Unreal Engine Enhanced Input](https://dev.epicgames.com/documentation/en-us/unreal-engine/enhanced-input-in-unreal-engine)의 플레이어별 매핑 전환과 우선순위를 참고했습니다.

엔진 작업 폴더의 `docs/input-profiles/`에 설계 문서와 예시를 두었습니다. 제안한 버전 2 문서는 maps에 그룹별 액션을 저장합니다. 프로필 메타 ID, 액션 ID, 바인딩 ID를 조합해 슬롯 순서를 바꿔도 개인 설정을 찾을 수 있도록 했습니다. 기존 파일은 명시적 전환 전까지 보존하는 설계입니다.

[관련 조사 · 입력 컨텍스트와 프로필 지원 범위](2026-12-27-input-context-profile.md)

## 검증

Node.js로 예시 프로필 4개, 액션 10개, 바인딩 29개를 읽고 ID 중복, 시작 경로, 개인 설정 참조와 문서의 로컬 링크를 검사했습니다. 복제한 데이터에서 바인딩 정렬 후 점프 키를 J로 변경해도 원본은 Space로 유지됐습니다. 우선순위 규칙을 별도로 모의 계산해 PadA가 Jump, Advance, Confirm 순으로 전환되고 메뉴와 대화를 닫으면 역순으로 돌아오는 것을 확인했습니다.

현행 엔진은 제안 형식을 지원하지 않습니다. 편집기, 런타임, 기존 프로젝트의 변환과 2D·3D 실행 테스트는 수행하지 않았습니다.

## 첨부

- [프로필 파일과 액션 그룹 구성도](../assets/2026-12-27-input-profile-files.png)

#루네크라엔진 #입력프로필 #파일구성 #입력액션 #설계
