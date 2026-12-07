---
title: Commander's Draw 이름을 FactorRef로 통합
date: 2026-12-07T17:18:47+09:00
---

# Commander's Draw 이름을 FactorRef로 통합

## 사용자 요청 사항

게임 이름을 Commander's Draw로 정하고, 게임과 대시보드가 FactorRef의 같은 이름 값을 쓰도록 연결합니다.

## 작업 결과

`game/data/factor_ref.json`의 `game_name.values[0]`에 이름을 등록했습니다. Godot 창과 스플래시는 게임 실행 시 값을 읽습니다. 대시보드 생성 시 홈과 사이드바, 브라우저 탭, 페이지별 진입 문서 및 FactorRef 표를 갱신합니다. 모바일 알림 화면과 설치 이름도 같은 항목에서 읽습니다. 기존 저장 파일이 위치한 Godot 사용자 데이터 경로는 고정했습니다.

![Commander's Draw 스플래시](../assets/commanders-draw-splash.png)

## 검증

Godot 4.7.2로 실행해 창과 스플래시 이름을 FactorRef 값과 비교했습니다. 새 게임, 이어하기, 지원하지 않는 슬롯의 선택 차단과 파일 보존도 확인했습니다. 대시보드 빌드 출력에서 이름, FactorRef 표, 코드 다이어그램을 확인했습니다. 모바일 알림 화면과 설치 이름은 실제 기기에서 실행 검증하지 않았습니다.

## 첨부

- [스플래시 검증 화면](../assets/commanders-draw-splash.png)

#Commanders-Draw #FactorRef #게임-이름 #대시보드 #Godot
