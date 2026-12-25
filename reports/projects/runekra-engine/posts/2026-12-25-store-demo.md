---
title: Steam 테스트 빌드와 STOVE·플랫폼별 데모 정책
date: 2026-12-25T18:00:31+09:00
published_at: 2026-12-26T07:20:45+09:00
---

# Steam 테스트 빌드와 STOVE·플랫폼별 데모 정책

## 사용자 요청 사항

스토어별 빌드 대상을 선택하고 데모에서 정식판의 서비스와 SDK가 활성화되지 않게 해 달라는 요청이었습니다.

## 작업 결과

![빌드 화면에 Steam 테스트 App ID를 바꾸라는 안내가 표시됩니다.](../assets/capture-store-demo-1092.png)

빌드 화면에 Steam 테스트 App ID를 바꾸라는 안내가 표시됩니다.

![Steam 테스트 빌드에서 확인한 네 가지 내장 게임의 선택 화면입니다.](../assets/capture-store-demo-2095.png)

Steam 테스트 빌드에서 확인한 네 가지 내장 게임의 선택 화면입니다.

![테스트 빌드의 2D 슈팅 실행 장면입니다.](../assets/capture-store-demo-2096.png)

테스트 빌드의 2D 슈팅 실행 장면입니다.

![테스트 빌드의 3D 러너 실행 장면입니다.](../assets/capture-store-demo-2097.png)

테스트 빌드의 3D 러너 실행 장면입니다.

![Steam 테스트 빌드와 STOVE·플랫폼별 데모 정책 요약](../assets/2026-12-25-store-demo.png)

**작업 기록 · 2026년 12월 24~25일**  
Steam Windows 빌드는 운영체제별 기본 디포와 추가 콘텐츠 디포를 나눌 수 있습니다. 테스트 ID 480이 남아 있으면 설정과 빌드 화면, 로그에 교체 안내를 표시합니다. SteamPipe용 VDF 생성과 실제 스토어 전송은 구분합니다.

**데모 정책**  
콘텐츠 프로필과 Debug·Release 컴파일 방식은 독립적입니다. Demo에서는 엔진이 관리하는 게임 서비스를 끄고 Steam의 데모 ID와 디포, STOVE의 업로드 폴더를 구분합니다. Android의 Play Games·결제, Apple의 Game Center 등 플랫폼 연동도 데모 정책에 따릅니다.

## 검증

24일에는 테스트 App ID로 Windows x64 Release를 빌드하고 Steam 인증과 네 게임 실행을 확인했습니다. 25일의 별도 데모 정책 검증에서는 엔진 테스트 316개와 예제 검사가 통과했습니다. Steam 데모, STOVE 데모·정식의 Windows Debug 3종에서 2D·3D 콘텐츠와 SDK DLL 제외를 확인했습니다. 이 세 조합의 Release는 사전 검사까지 진행했습니다. 게임이 자체 추가한 SDK, 실제 업로드·심사와 다른 기기 실행은 별도 확인이 필요합니다.

[커밋 3303730](https://github.com/MDJ0126/runekra-engine/commit/3303730) · `docs/build-profiles.md` · `docs/platform-release.md`

## 첨부

- [빌드 화면에 Steam 테스트 App ID를 바꾸라는 안내가 표시됩니다.](../assets/capture-store-demo-1092.png)
- [Steam 테스트 빌드에서 확인한 네 가지 내장 게임의 선택 화면입니다.](../assets/capture-store-demo-2095.png)
- [테스트 빌드의 2D 슈팅 실행 장면입니다.](../assets/capture-store-demo-2096.png)
- [테스트 빌드의 3D 러너 실행 장면입니다.](../assets/capture-store-demo-2097.png)
- [작업 요약 도표](../assets/2026-12-25-store-demo.png)

#루네크라-엔진 #RuneKra #Steam #STOVE #데모 #빌드프로필 #SDK
