---
title: SDK 설치 단계별 진행과 재검사 화면
date: 2026-12-25T19:39:33+09:00
published_at: 2026-12-26T07:43:21+09:00
---

# SDK 설치 단계별 진행과 재검사 화면

## 사용자 요청 사항

SDK 관리자가 실제 설치 단계와 진행 상태를 표시하고 기존 설치를 재사용할 수 있도록 요청했습니다.

## 작업 결과

### 다운로드 시작

![다운로드 시작](../assets/view-25-sdk-progress-1803.png)

설치할 도구의 요구 버전과 현재 버전을 확인합니다. 진행 중인 도구의 상태는 좌하단 작업 목록에서도 볼 수 있습니다.

### 받은 파일 검사

![받은 파일 검사](../assets/view-25-sdk-progress-1804.png)

다운로드가 끝난 파일의 무결성을 확인한 뒤 설치 단계로 넘어갑니다.

### 압축 해제

![압축 해제](../assets/view-25-sdk-progress-1805.png)

준비 중인 도구를 설치 영역에 풉니다. 다운로드 완료와 설치 완료를 구분해 표시합니다.

### 설치된 버전 재검사

![설치된 버전 재검사](../assets/view-25-sdk-progress-1809.png)

설치 후 감지한 버전과 요구 버전을 다시 비교합니다. Android 외에 Web과 Linux용 도구도 대상별로 관리합니다.

## 검증

12월 25일 임시 환경에서 SDK 설치를 검증했고 컴파일과 동시 작업의 표시 상태는 내장 가상 화면에서 재현했습니다. macOS·Linux 호스트에서의 신규 설치까지 확인한 자료는 없습니다.

[엔진 커밋 3303730](https://github.com/MDJ0126/runekra-engine/commit/3303730) · `src/sdk_install.rs` · `docs/sdk-manager.md`

## 첨부

- [다운로드 시작](../assets/view-25-sdk-progress-1803.png)
- [받은 파일 검사](../assets/view-25-sdk-progress-1804.png)
- [압축 해제](../assets/view-25-sdk-progress-1805.png)
- [설치된 버전 재검사](../assets/view-25-sdk-progress-1809.png)

#루네크라-엔진 #RuneKra #SDK #설치 #진행률 #Android
