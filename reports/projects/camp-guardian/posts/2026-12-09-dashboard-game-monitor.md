---
title: 대시보드와 같은 모니터에서 게임 실행 가능 여부
date: 2026-12-09T12:28:34.5099340+09:00
---

# 대시보드와 같은 모니터에서 게임 실행 가능 여부

## 사용자 요청 사항

대시보드에서 게임을 실행할 때 대시보드가 열린 모니터에서 게임을 시작할 수 있는지 확인합니다.

## 작업 결과

Windows 대시보드 창이 있는 모니터를 클릭 시점에 확인해 Godot의 실행 인수로 전달할 수 있습니다. 대시보드의 WinForms 호스트와 로컬 실행 API를 연결하고, Windows 모니터와 Godot 화면 인덱스의 대응을 검증해야 합니다.

![대시보드에서 Godot까지의 실행 경로](../assets/2026-12-09-dashboard-game-monitor.png)

## 검증

대시보드의 WinForms WebView2 호스트, 로컬 실행 API, 디버그 및 배포판 실행 함수를 읽었습니다. 현재 배포판은 실행 인수를 비워 두며 디버그 실행도 모니터를 지정하지 않습니다. Godot 공식 문서에서 [화면 지정 실행 인수](https://docs.godotengine.org/en/stable/tutorials/editor/command_line_tutorial.html)를 확인했습니다. 소스 변경과 실제 다중 모니터 실행 검증은 미수행입니다.

## 첨부

- [실행 경로](../assets/2026-12-09-dashboard-game-monitor.png)

#캠프-가디언 #대시보드 #게임-실행 #다중-모니터 #Godot
