---
title: Android 게임 빌드와 Play 에셋 팩 검증 및 씬 미리보기 수정
date: 2026-12-22T14:26:47+09:00
---

# Android 게임 빌드와 Play 에셋 팩 검증 및 씬 미리보기 수정

## 사용자 요청 사항

Android 호스트와 Play Asset Delivery를 연결해 AAB와 APK를 실제로 빌드하고, Windows 씬 미리보기 오류를 조사해 수정해 달라는 요청입니다.

## 작업 결과

![캠프 가디언의 실제 Development AAB 콘텐츠 기록](../assets/android-packs-preview-1222.png)

캠프 가디언의 WebAssembly 플레이어와 로컬 WebView를 연결했습니다. Development 프로필로 에셋 430개를 묶었습니다. AAB는 기본 224개, 설치 시 전달 157개, Fast-Follow 32개, On-Demand 17개로 나뉩니다. APK에는 기본 파일이 들어가며 나머지는 버전과 앱 ID에 맞춘 main 및 patch OBB에 들어갑니다.

편집기 미리보기가 별도의 오디오 출력을 열던 경로를 제거했습니다. 미리보기는 편집기의 출력 핸들을 공유하며 일시정지 중에는 재생을 막습니다.

## 검증

캠프 가디언 테스트 85개가 통과했고 기본 제외는 2개였습니다. 씬 미리보기 테스트는 단독으로 5회 연속 통과했습니다. 엔진 전체 테스트와 Windows 게임 빌드도 통과했습니다.

디버그 AAB 서명과 bundletool 검사, APK v2 서명 검사, OBB 대조를 통과했습니다. 각 형식에서 430개 파일의 SHA-256을 확인했습니다. Play 로컬 테스트용 분할 APK에서 세 팩을 확인했습니다. 같은 내용이 중복된 파일 29개는 원본 합계 234,613바이트로 기존 경로를 유지했습니다.

연결된 기기가 없어 실제 게임 실행과 Google Play 전송은 미확인입니다. 배포용 서명 및 업로드는 진행하지 않았습니다.

## 첨부

- [Development 빌드 기록](../assets/android-packs-preview-1222.png)

#캠프가디언 #안드로이드 #빌드 #씬미리보기
