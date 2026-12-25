---
title: Steam 테스트 ID 경고와 네 가지 게임 실행 검사
date: 2026-12-24T07:06:17+09:00
published_at: 2026-12-26T07:40:44+09:00
---

# Steam 테스트 ID 경고와 네 가지 게임 실행 검사

## 사용자 요청 사항

테스트 App ID로 Steam 빌드와 인증을 확인하고 출시할 때 교체를 빠뜨리지 않게 해 달라는 요청이었습니다.

## 작업 결과

### 빌드 시작 전 교체 안내

![빌드 시작 전 교체 안내](../assets/view-24-steam-check-1092.png)

테스트 ID 480을 사용하면 빌드 설정에서 교체 필요성을 알립니다. 테스트 빌드는 진행할 수 있고 정식 ID를 지정하면 경고가 사라집니다.

### 테스트 패키지의 시작 화면

![테스트 패키지의 시작 화면](../assets/view-24-steam-check-2095.png)

Windows x64 Release에서 네 가지 내장 게임으로 들어가는 메뉴를 확인했습니다.

### 전략 게임 실행

![전략 게임 실행](../assets/view-24-steam-check-2098.png)

패키지에서 전략 게임의 전장과 유닛 데이터가 로드된 모습입니다.

### 3인칭 게임 실행

![3인칭 게임 실행](../assets/view-24-steam-check-2099.png)

같은 패키지에서 3인칭 게임의 카메라와 전투 UI를 확인했습니다.

## 검증

12월 24일 Steam 테스트 인증과 2D·3D·RTS·TPS 실행, SteamPipe 설정 파일 생성 기록을 확인했습니다. 이 단계의 Steam 검사 2개와 예제 192개가 통과했습니다. 실제 스토어 업로드는 진행하지 않았습니다.

[엔진 커밋 5194336](https://github.com/MDJ0126/runekra-engine/commit/5194336) · `docs/platform-release.md`

## 첨부

- [빌드 시작 전 교체 안내](../assets/view-24-steam-check-1092.png)
- [테스트 패키지의 시작 화면](../assets/view-24-steam-check-2095.png)
- [전략 게임 실행](../assets/view-24-steam-check-2098.png)
- [3인칭 게임 실행](../assets/view-24-steam-check-2099.png)

#루네크라-엔진 #RuneKra #Steam #테스트ID #SteamPipe
