---
title: Google Play 내부 테스트에서 Google 계정 연동 준비
date: 2026-12-29T16:25:55+09:00
---

# Google Play 내부 테스트에서 Google 계정 연동 준비

## 사용자 요청 사항

첫 번들에서 Firebase 로그인이 빠진 원인을 확인하고 내부 테스트용 Google 로그인 빌드를 별도 파일로 준비했습니다. 기존 Play Console 초안을 유지했습니다.

## 작업 결과

![데스크톱의 가상 게스트 계정에서 연동 화면을 연 모습](../assets/2026-12-29-play-google-login.png)

개발용 APK에서만 Firebase를 포함하던 패키징 설정을 확장했습니다. 내부 테스트용 릴리스에서 출시 패키지에 해당하는 Firebase 설정, Google 계정 선택 기능과 Firestore 저장 기능을 사용합니다. Play의 앱 서명 인증서 두 개를 출시 앱에 등록하고 Google 및 익명 로그인 제공업체의 활성 상태를 확인했습니다.

게임 코드와 콘텐츠는 첫 번들과 동일하게 유지했습니다. 새 AAB의 버전은 0.1.0, 버전 코드는 2이며 크기는 123,982,673바이트입니다. 테스트용 Firestore 저장소는 개발 APK와 공유합니다. 기존 기록이 있는 계정은 연동 시 기록 선택에 주의해야 합니다.

[첫 내부 테스트 번들 빌드](2026-12-29-play-internal-aab.md)

## 검증

- 업로드 인증서와 번들 서명을 대조했습니다. 분할 APK 84개와 ARM64 라이브러리의 16 KB 정렬을 검사했습니다.
- 최종 번들에 들어간 Firebase 앱과 프로젝트, 웹 클라이언트 및 API 키를 출시 설정과 대조했습니다. 계정 선택, 인증, 저장에 필요한 클래스 6개와 초기화 제공업체를 확인했습니다. 일치하지 않는 서명 지문으로는 빌드가 중단됐습니다.
- 데스크톱 엔진의 가상 세션에서 한국어와 영어 계정 화면, 기존 기록 비교, 취소와 연동 관리를 확인했습니다. 실제 기기의 Google 인증 성공, 세션 유지 및 클라우드 동기화는 미확인입니다.
- 새 AAB를 Play Console에 올리거나 배포하지 않았습니다. 서명 파일, 서비스 구성 파일과 AAB는 보고서 및 소스 커밋에서 제외했습니다.

[Google Play 앱 서명 인증서 안내](https://developers.google.com/android/guides/client-auth) · [Firebase Android Google 로그인 안내](https://firebase.google.com/docs/auth/android/google-signin)

## 첨부

- [가상 게스트 계정 연동 화면](../assets/2026-12-29-play-google-login.png)

#루멜른 #Android #Firebase #Google로그인 #내부테스트 #AAB
