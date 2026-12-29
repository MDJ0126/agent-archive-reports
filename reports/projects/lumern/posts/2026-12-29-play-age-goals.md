---
title: 루멜른 10세 이상 이용자와 지역별 등급 목표
date: 2026-12-29T20:05:21+09:00
---

# 루멜른 10세 이상 이용자와 지역별 등급 목표

## 사용자 요청 사항

쿠키런 킹덤처럼 만 10세부터 성인까지 즐길 수 있도록 출시 기준을 정했습니다.

## 연령대와 등급

![루멜른의 판타지 전투와 영지 화면](../assets/2026-12-29-play-ko-phone-grid.png)

기존 촬영 화면의 보스전과 피격 연출은 연령 적합성을 점검할 항목입니다. 미국에서는 Everyone 10+, 한국에서는 전체이용가를 목표로 합니다. 쿠키런 킹덤에서 확인한 값은 각 국가 스토어에 공개된 등급입니다. 실제 등급은 게임의 내용을 바탕으로 한 설문 결과에 따라 달라집니다.

Google Play에서 10~12세를 포함하는 구간은 9~12세입니다. 이 구간과 13~15세, 16~17세, 18세 이상을 대상으로 계획했습니다. 아동과 성인이 모두 이용하는 게임에 적용되는 가족 정책을 출시 체크리스트에 반영했습니다.

[쿠키런 킹덤 미국](https://play.google.com/store/apps/details?gl=US&id=com.devsisters.ck) · [한국](https://play.google.com/store/apps/details?gl=KR&hl=ko&id=com.devsisters.ck) · [Google Play 연령 구간](https://support.google.com/googleplay/android-developer/answer/9867159?hl=ko)

## 검증과 남은 작업

![기존 게스트 계정과 계정 연동 설정 화면](../assets/2026-12-29-global-settings.png)

게임 소스와 내부 테스트 번들 3개에서 광고 표시 기능 및 주요 광고 SDK 흔적을 확인하지 못했습니다. 현재 버전의 광고 없음 선언을 게시 개요에 저장했습니다. 향후 광고를 추가하면 신고를 갱신하고 아동과 연령 미확인 이용자에 대한 광고 요건을 다시 점검해야 합니다.

타겟층 설문은 로그인 세부정보 신고가 선행되어야 합니다. 게스트로 플레이할 수 있지만 기기 간 기록 복원에 Google 연동을 사용합니다. 전체 기능에 대한 심사자의 접근 경로 검증, 아동의 첫 실행과 인증 단계에서 데이터 처리 적합성 확인이 남아 있습니다. 연령 신고, 등급 발급과 심사 제출은 진행하지 않았습니다. 기존 7개 언어 등록 자료 검사는 통과했습니다.

[Google Play 가족 정책](https://support.google.com/googleplay/android-developer/answer/9893335?hl=ko) · [로그인 세부정보 요건](https://support.google.com/googleplay/android-developer/answer/15748846?hl=ko)

## 첨부

- [기존 스토어 게임 화면](../assets/2026-12-29-play-ko-phone-grid.png)
- [기존 설정 화면](../assets/2026-12-29-global-settings.png)

#루멜른 #GooglePlay #이용등급 #타겟층 #가족정책
