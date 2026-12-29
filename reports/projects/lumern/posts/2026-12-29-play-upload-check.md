---
title: Google Play 첫 내부 테스트 업로드 준비 상태
date: 2026-12-29T15:11:04+09:00
---

# Google Play 첫 내부 테스트 업로드 준비 상태

## 사용자 요청 사항

개발자 등록을 마친 뒤 기존 빌드를 Google Play에 올릴 수 있는지 확인했습니다.

## 작업 결과

![프로젝트의 APK와 AAB 파일 수 및 다음 단계](../assets/2026-12-29-play-upload-check.png)

루멜른 프로젝트 안에서 APK 16개를 찾았고 AAB는 없었습니다. 중복 출력도 포함한 파일 수입니다. 신규 앱의 첫 내부 테스트 버전을 올리려면 업로드 키로 서명한 릴리스 AAB를 준비해야 합니다.

앱을 만든 뒤 ‘테스트 및 출시 → 테스트 → 내부 테스트 → 새 버전 만들기’에서 Play 앱 서명을 설정하고 번들을 업로드합니다. 버튼이 비활성화돼 있으면 대시보드에서 남은 설정을 확인합니다.

## 검증

프로젝트의 숨김 폴더와 빌드 출력 폴더까지 확장자로 검색했습니다. 기존 테스트 패키징 설정에서 릴리스 서명이 꺼져 있음을 확인했습니다. 계정별 콘솔 상태와 프로젝트 밖의 빌드는 확인하지 않았습니다. 앱 생성, 서명, 업로드 및 배포는 진행하지 않았습니다.

2023년 11월 13일 이후 개설한 개인 개발자 계정은 프로덕션 액세스를 신청하기 전에 테스터 12명 이상이 14일 연속으로 비공개 테스트 참여를 유지해야 합니다. 내부 테스트 기간은 이 요건에 포함되지 않습니다.

[Google Play 버전 준비 및 출시](https://support.google.com/googleplay/android-developer/answer/9859348?hl=ko) · [Android 앱 서명](https://developer.android.com/studio/publish/app-signing?hl=ko) · [신규 개인 개발자 계정의 테스트 요건](https://support.google.com/googleplay/android-developer/answer/14151465?hl=ko)

## 첨부

- [빌드 파일 확인 결과](../assets/2026-12-29-play-upload-check.png)

#루멜른 #GooglePlay #AAB #내부테스트 #앱서명
