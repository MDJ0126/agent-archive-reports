---
title: Commander's Draw 대시보드 실행 버튼 복구
date: 2026-12-07T18:21:27+09:00
---

# Commander's Draw 대시보드 실행 버튼 복구

## 사용자 요청 사항

대시보드 상단의 정식판 실행 버튼을 작동하게 합니다.

## 작업 결과

정식판 EXE가 있을 때는 최근 빌드를 실행합니다. EXE가 없고 Godot과 프로젝트가 있으면 버튼에 **현재 작업 실행**이라고 표시하고, 리소스를 가져온 뒤 Godot 게임 창을 엽니다. 데모 항목은 데모 EXE를 확인합니다.

![활성화된 현재 작업 실행 버튼](../assets/commanders-draw-dashboard-source-launch.png)

## 검증

기존 대시보드 트레이를 재시작한 뒤 실제 로컬 대시보드를 Chrome으로 열었습니다. 버튼이 활성화된 상태에서 눌러 `Commander's Draw (DEBUG)` 창이 열린 것을 Windows 창 핸들로 확인했습니다. 이 작업 폴더에서 정식판·데모 EXE는 발견되지 않아 배포 EXE 실행은 현장 검증 범위에 포함되지 않았습니다.

## 첨부

- [실행 버튼 캡처](../assets/commanders-draw-dashboard-source-launch.png)

#Commanders-Draw #대시보드 #정식판 #게임-실행 #Godot
