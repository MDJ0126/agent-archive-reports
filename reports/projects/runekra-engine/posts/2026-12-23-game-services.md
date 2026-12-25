---
title: 공용 게임 서비스에서 2D와 3D의 업적·순위표 확인
date: 2026-12-23T17:19:13+09:00
published_at: 2026-12-26T07:42:33+09:00
---

# 공용 게임 서비스에서 2D와 3D의 업적·순위표 확인

## 사용자 요청 사항

플랫폼별 ID와 게임 코드를 분리하고 로그인과 업적, 점수 제출을 같은 API에서 호출하도록 요청했습니다.

## 작업 결과

### 2D 슈팅의 업적 목록

![2D 슈팅의 업적 목록](../assets/view-23-game-services-1768.png)

플랫폼 식별자와 무관하게 게임에서는 등록한 업적 키로 호출합니다. 로그인과 처리 결과는 비동기 이벤트로 받습니다.

### 2D 점수 표시

![2D 점수 표시](../assets/view-23-game-services-1767.png)

코스의 순위표를 선택하고 점수를 확인하는 예제입니다. 플랫폼별 실제 식별자는 게임 서비스 설정에 연결합니다.

### 3D 러너의 게임 서비스 화면

![3D 러너의 게임 서비스 화면](../assets/view-23-game-services-1764.png)

3D 코스도 같은 인터페이스로 결과를 확인합니다. 플랫폼 사이에 계정이나 점수가 자동으로 통합되지는 않습니다.

## 검증

당시 WASM 실행과 웹 서버 연동 검사 및 내장 예제의 화면을 확인했습니다. 이 캡처는 예제 서비스 UI입니다. 스토어 실계정으로 업적이나 점수가 실제 반영됐다는 증거로 사용하지 않습니다.

[엔진 커밋 5194336](https://github.com/MDJ0126/runekra-engine/commit/5194336) · `docs/game-services.md` · `examples/rune-game/tests/game_services.rs`

## 첨부

- [2D 슈팅의 업적 목록](../assets/view-23-game-services-1768.png)
- [2D 점수 표시](../assets/view-23-game-services-1767.png)
- [3D 러너의 게임 서비스 화면](../assets/view-23-game-services-1764.png)

#루네크라-엔진 #RuneKra #업적 #순위표 #게임서비스
