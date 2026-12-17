---
title: 제작대 섹션 재배치와 모션 슬롯 분리
date: 2026-12-17T16:03:56+09:00
---

# 제작대 섹션 재배치와 모션 슬롯 분리

## 사용자 요청 사항

콘셉트, 정보, 모션 제작, 전투 행동 순서로 제작대를 정리하고 생성 상태를 구분합니다.

## 콘셉트와 정보

![콘셉트와 정보](../assets/sections-concept.png)

자료, 설정 문서와 재생성을 콘셉트에 모으고 네 섹션의 제목과 버튼, 테두리를 통일했습니다.

![모의 콘셉트 생성](../assets/sections-active.png)

모의 요청으로 생성 중인 섹션에 초록색 강조와 취소 버튼이 나타나는 것을 확인했습니다.

## 모션 제작과 전투 행동

![모션 제작](../assets/sections-header.png)

기본 모션은 한 줄에 놓고 추가 모션은 별도의 가로 스크롤을 사용합니다.

![추가 모션과 스킬](../assets/sections-motions.png)

삭제 가능한 슬롯과 모션 추가 버튼을 같은 줄에 놓았습니다.

![전투 행동](../assets/sections-behavior.png)

전투 행동을 스킬 아래로 옮겼습니다.

## 검증

사이트 빌드와 별도 스튜디오의 레퍼런스 열기, 생성 상태 표시를 확인했습니다. 실제 생성 및 취소 요청은 보내지 않았습니다. 대시보드를 재시작하고 실행 창의 응답과 수정된 스크립트의 HTTP 200 응답을 확인했습니다.

## 첨부

- [콘셉트와 정보](../assets/sections-concept.png)
- [생성 표시](../assets/sections-active.png)
- [모션 제작](../assets/sections-header.png)
- [추가 모션](../assets/sections-motions.png)
- [전투 행동](../assets/sections-behavior.png)
