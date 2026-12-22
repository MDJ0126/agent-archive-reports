---
title: Apple 네이티브 호스트와 Linux·Web 빌드 검증
date: 2026-12-22T15:42:05+09:00
---

# Apple 네이티브 호스트와 Linux·Web 빌드 검증

## 사용자 요청 사항

룬크라 엔진이 여러 프로젝트에서 사용할 수 있는 iOS 네이티브 호스트를 제공하고 macOS와 Linux, Web까지 현재 환경에서 가능한 빌드를 검증합니다.

## 작업 결과

![룬크라 빌드 탭에서 선택한 iOS 호스트와 콘텐츠 그룹](../assets/apple-linux-web-1222.png)

Windows의 빌드 탭에서 iOS 또는 macOS를 선택하면 Prepare Host로 프로필의 콘텐츠와 Apple 앱 설정, 빌드 스크립트를 준비할 수 있습니다. Mac에서는 Rust 게임 실행 파일을 빌드하고 Metal 렌더러를 사용하는 앱 번들에 넣습니다. iOS 디버그는 시뮬레이터, 릴리스는 기기용 서명과 IPA 패키징을 사용합니다.

[Android ARM64 네이티브 플레이어](android-arm64-runtime-1222.md)

## 검증

Linux x86-64용 게임을 Windows에서 교차 컴파일했습니다. 실행 파일의 ELF 헤더와 동적 라이브러리 목록을 확인하고 배포용 압축 파일 안의 27개 파일을 원본과 대조했습니다. 실행 파일의 접근 권한도 확인했습니다.

Web 빌드에서 생성된 JavaScript로 WebAssembly를 초기화했습니다. 씬 10개가 등록된 카탈로그와 내장 리소스 413개, 오디오 17개를 검사했습니다.

iOS 시뮬레이터·기기용과 macOS 호스트에서 앱 속성 목록과 빌드 스크립트 문법을 확인했습니다. Linux, Web, iOS, macOS의 Development 카탈로그 430개 항목은 경로와 SHA-256 값이 모두 일치했습니다.

독립 샘플 프로젝트로 Linux Demo 내보내기도 실행했습니다. iOS와 macOS에서 정식판 전용 파일이 Demo에 포함되지 않았고 원격 리소스가 앱 외부에 분리되는 것을 확인했습니다. 캠프 가디언 테스트는 87개가 통과했고 기존 2개가 제외됐습니다.

이 PC에는 Xcode와 Apple SDK가 없어 Apple 실행 파일을 컴파일하거나 서명하지 못했습니다. Linux 환경에서의 실행, 브라우저 렌더링과 입력, Apple 기기에서의 동작은 확인하지 못했습니다. Apple Background Assets와 Steam Depot는 콘텐츠 생성까지만 지원합니다.

## 첨부

- [iOS 빌드 설정](../assets/apple-linux-web-1222.png)

#캠프가디언 #룬크라 #네이티브 #iOS #macOS #Linux #Web
