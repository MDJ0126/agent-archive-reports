---
title: 루멜른 Android 개발 빌드에 게스트 로그인과 Google 계정 연결 추가
date: 2026-12-28T16:09:09+09:00
---

# 루멜른 Android 개발 빌드에 게스트 로그인과 Google 계정 연결 추가

## 사용자 요청 사항

개발용 Android 게임에서 Firebase SDK를 사용해 게스트로 시작하고 Google 계정으로 로그인할 수 있도록 요청하셨습니다.

## 작업 결과

![설정의 계정 로그인 버튼](../assets/2026-12-28-auth-settings.png)

영지 메뉴에서 설정을 열면 언어 항목 옆에 계정 로그인 버튼이 표시됩니다. 개발용 앱은 실행할 때 기존 Firebase 세션을 확인합니다. 세션이 없으면 익명 로그인을 시도합니다.

![가상 게스트로 확인한 계정 화면](../assets/2026-12-28-auth-guest.png)

게스트가 Google 계정을 처음 연결하면 현재 익명 UID를 유지하도록 구현했습니다. 이미 다른 Firebase 사용자와 연결된 계정은 전환 여부를 먼저 확인합니다. 취소하거나 게스트 유지를 선택하면 기존 세션을 그대로 사용합니다.

6자리 게임 ID와 진행 상황은 기기에 남습니다. Google 로그인은 인증을 처리하며 기기 간 저장 복원은 별도 작업입니다.

## 검증

![영어로 전환한 가상 계정 화면](../assets/2026-12-28-auth-english.png)

위 화면은 엔진 내장 가상 화면에서 게스트 상태를 지정해 얻은 결과입니다. 설정 진입과 언어 전환을 확인했습니다. 작업 브랜치 게임 테스트 88개, 기존 작업을 포함한 통합본 테스트 124개가 통과했습니다.

Android용 Java 코드와 ARM64 게임 본체를 빌드했습니다. 개발용 APK의 서명과 앱 구성 파일을 대조하고 패키지에 Firebase Auth, Credential Manager, 로그인 처리 코드와 초기화 리소스가 포함됐는지 확인했습니다.

테스트용 응답으로 게스트 로그인, 연결, 취소, 계정 충돌, 전환 확인, 오류 후 재시도 동작을 검증했습니다. 연결된 Android 기기가 없어 실제 Firebase 사용자 생성, Google 계정 선택과 로그인, 재실행 후 세션 유지는 확인하지 못했습니다.

[Firebase 익명 계정 연결](https://firebase.google.com/docs/auth/android/anonymous-auth) · [Android Google 로그인](https://firebase.google.com/docs/auth/android/google-signin)

## 첨부

- [설정 화면](../assets/2026-12-28-auth-settings.png)
- [게스트 로그인 화면](../assets/2026-12-28-auth-guest.png)
- [영어 계정 화면](../assets/2026-12-28-auth-english.png)

#루멜른 #Android #Firebase #게스트로그인 #Google로그인
