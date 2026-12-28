---
title: 루멜른 Firebase 로그인 설정과 개발용 앱 서명 확인
date: 2026-12-28T15:50:49+09:00
---

# 루멜른 Firebase 로그인 설정과 개발용 앱 서명 확인

## 사용자 요청 사항

루멜른 Android 앱 등록에 이어 Firebase 콘솔에서 게스트와 Google 로그인을 설정해 달라는 요청입니다.

## 작업 결과

![Firebase 콘솔과 Android 앱 구성 파일 검증 요약](../assets/2026-12-28-firebase-auth.png)

Firebase Authentication에서 익명 로그인과 Google 로그인을 활성화했습니다. 익명 계정 자동 정리는 꺼 두었습니다. 개발용 APK에서 확인한 서명 인증서 지문을 개발 앱에 등록하고 최신 Android 설정 파일을 받았습니다.

## 검증

콘솔에서 두 제공업체의 사용 상태를 확인했습니다. 개발 APK에서 추출한 패키지 이름과 서명 인증서 SHA-1이 구성 파일의 Android OAuth 클라이언트와 일치했습니다. 구성 파일과 계정 정보, 인증서 값은 첨부하지 않았습니다.

출시용 앱에는 별도의 앱 서명 인증서가 필요합니다. 이번 작업은 콘솔 설정까지 진행했으며 게임 SDK 연결과 실기기 로그인은 아직 검증하지 않았습니다.

[Android 앱 서명 인증서 안내](https://developers.google.com/android/guides/client-auth?hl=ko)

## 첨부

- [로그인과 앱 서명 확인 결과](../assets/2026-12-28-firebase-auth.png)

#루멜른 #Firebase #Android #로그인
