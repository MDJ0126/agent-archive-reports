---
title: 새 Windows 알림이 오면 표시 중인 카드를 바로 교체하도록 바꿨다
date: 2026-12-01T16:54:05+09:00
project: camp-guardian
---

## 금일 주요 작업

**Windows 트레이에 새 알림이 들어오면 열린 카드를 최신 알림으로 교체하고 표시 시간을 다시 15초로 잡게 했다. 실제 Windows 카드와 알림음 출력은 당시 기록에서 확인되지 않았다.**

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-windows-alert-replacement.md)

## 토르벤·렌 도트 시험

앞뒤 시안과 마네킹으로 토르벤과 렌 도트를 시험했다. 두 결과 모두 기준 자세보다 오른쪽에 배치됐다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-torben-ren-concept-mannequins-8b8b452b.md)

![겹침 비교](../assets/2026-12-01-camp-guardian-cedf61c1e48a.png)

## 루아 장비 편집 시안

Pixen으로 시험한 루아 장비 시안을 도트 라이브러리에 보관했다.

## 오르카·브람 마네킹 비교

채택 마네킹을 오르카와 브람 원본에 겹쳐 기준 비율을 비교했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-selected-mannequins-96b9cbe8.md)

![겹침 비교](../assets/2026-12-01-camp-guardian-87a209baa9ff.png)

## 로언 1인 시작

새 지휘관이 로언 한 명으로 시작하도록 스토리 진행을 바꿨다. 실반·마렌·엘리스는 게임과 캐릭터 아카이브에서 정리하고, 도트는 라이브러리의 삭제된 캐릭터 폴더로 옮겼다. Godot 테스트에서 새 편성으로 아군 한 명이 전투에 들어가고, 기존 세이브의 지역 진행과 남은 영웅이 유지되는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-rowan-solo-start-retired-heroes.md)

## 도트와 원화 라이브러리에서 파일 이동

두 라이브러리에서 같은 선택창을 사용해 파일과 폴더를 드래그로 옮길 수 있게 했다. Chrome에서 원화 폴더를 옮긴 뒤에도 제작 단계와 작업 기록에서 새 경로로 파일이 열리는 것을 확인했다. 설치형 대시보드 동작은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-project-library-shared-move.md)

![도트와 원화 라이브러리에서 파일과 폴더를 끌어 옮기는 화면](../assets/2026-12-01-camp-guardian-library-move.gif)

## 캐릭터 제작 화면의 이미지 메뉴와 스크롤

캐릭터 제작 관계도의 이미지 우클릭 메뉴에 뷰어 열기, 상대 경로 복사, 원본 PNG 복사를 추가했다. 제작 모달에서는 대화가 비어 있거나 대화의 끝에 도달하면 마우스 휠로 본문을 계속 스크롤할 수 있게 했다. 두 변경을 Chrome에서 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-production-image-context-menu.md) · [대화 영역 스크롤 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-chat-transcript-wheel.md)

![제작 관계도 이미지의 우클릭 메뉴](../assets/2026-12-01-camp-guardian-production-image-menu.png)

## 브랜치 분기로 막힌 자동 푸시 복구

자동 푸시가 이력 분기로 거절되면 원격 변경을 가져오고 병합 가능 여부를 계산하도록 했다. 충돌 없는 병합은 읽기 전용 Codex 검토 후 승인될 때 푸시한다. 실제 분기에서 원격과 로컬이 같은 커밋으로 맞춰지는 것을 확인했다. 실행 중인 대시보드 타이머는 당시 별도로 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-01-auto-push-ai-recovery.md)

#캠프-가디언 #개발-일지
