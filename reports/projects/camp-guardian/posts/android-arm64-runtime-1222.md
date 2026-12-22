---
title: Android ARM64 네이티브 플레이어 전환과 패키지 검증
date: 2026-12-22T15:09:10+09:00
---

# Android ARM64 네이티브 플레이어 전환과 패키지 검증

## 사용자 요청 사항

룬크라 엔진 공통 Android 기능으로 전환하고 Asset Manager, Play Asset Delivery와 OBB를 연결해 실제 AAB와 APK를 검증합니다.

## 작업 결과

![엔진 공통 네이티브 Android 빌드 설정](../assets/android-arm64-runtime-1222.png)

룬크라 엔진이 Gradle 호스트를 생성하고 게임의 Rust 라이브러리를 Android NDK로 빌드합니다. 캠프 가디언은 NativeActivity에서 wgpu 렌더러를 사용합니다. 기존 Android WebView와 WASM 로더를 제거했습니다. 일반 Web 내보내기는 별도 경로로 유지했습니다.

![실제 APK의 그룹별 OBB 구성과 AAB 비교](../assets/android-arm64-obb-1222.png)

기본 콘텐츠와 설치 시 전달되는 에셋은 Android의 기본 에셋 관리자로 읽습니다. 내려받은 팩과 확장 파일은 네이티브 로더가 필요한 구간을 직접 읽고 압축을 해제합니다. 빌드 기록의 75.24 MiB는 패키지 안에 들어가는 게임 리소스 용량입니다.

[기존 Android 빌드와 씬 미리보기 검증](android-packs-preview-1222.md)

## 검증

캠프 가디언의 Development 디버그 AAB는 96.20 MiB, APK는 155.21 MiB입니다. APK에 필요한 두 확장 파일도 생성했습니다. 서명, 네이티브 진입점, 16 KiB 정렬, 카탈로그 430개 항목 및 확장 파일 검사가 통과했습니다. 두 패키지의 게임 라이브러리 해시가 일치했고 브라우저 실행 파일은 없었습니다.

bundletool로 Characters, World, Sound 분할 패키지를 생성했습니다. 별도 호스트가 없는 Island Probe 프로젝트에서도 고유한 앱 ID로 서명된 ARM64 APK 빌드를 확인했습니다.

연결된 Android 기기가 없어 설치 후 렌더링·입력·사운드와 Google Play 서버 전송은 확인하지 못했습니다. 배포용 서명이나 스토어 업로드는 진행하지 않았습니다.

## 첨부

- [네이티브 빌드 설정](../assets/android-arm64-runtime-1222.png)
- [APK와 확장 파일 구성](../assets/android-arm64-obb-1222.png)

#캠프가디언 #룬크라 #안드로이드 #네이티브 #에셋매니저
