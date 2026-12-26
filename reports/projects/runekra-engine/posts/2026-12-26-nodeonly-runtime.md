---
title: 루네프린트와 행동 트리를 노드 전용 편집기로 통일
date: 2026-12-26T13:42:21+09:00
---

# 루네프린트와 행동 트리를 노드 전용 편집기로 통일

## 사용자 요청 사항

별도 텍스트 문법과 코드 보기 없이 노드를 편집하고 같은 원본에서 연결과 참조를 검색할 수 있도록 변경합니다.

## 작업 결과

### 루네프린트 노드 편집기

![루네프린트 노드 편집기](../assets/2026-12-26-nodeonly-runeprint-studio.png)

코드 보기와 분할 보기, 해당 단축키를 제거했습니다. Balance에서 분기와 두 실행 경로를 노드로 확인할 수 있습니다. 입력 핀, 연결선, 노드 ID와 위치는 .runeprint 파일 하나에 JSON으로 저장합니다. Rust 플러그인과 네이티브 코드 생성 경로는 유지했습니다.

### 행동 트리와 블랙보드

![행동 트리와 블랙보드](../assets/2026-12-26-nodeonly-behavior-studio.png)

행동 트리 편집기에서 트리와 블랙보드를 동시에 확인할 수 있습니다. 노드 찾기와 MCP는 문서 경로, 그래프, 노드 ID를 기준으로 검색합니다. MCP에서 전체 텍스트 교체 명령을 제거했고 구조화된 편집 명령은 유지했습니다.

### 이전 파일과 게임 적용

이전 Rune 1·2 파일은 가져올 수 있습니다. 새 문서와 수정한 그래프는 JSON으로 저장합니다. 예제 4개, [캠프 가디언](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-nodeonly-combat.md) 29개, [루멜른](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/lumern/posts/2026-12-26-nodeonly-growth.md) 34개를 변환하며 전후 데이터를 대조했습니다. 세 프로젝트에서 검사한 160개 문서 모두 JSON 형식이며 추가 변환 대상은 0개였습니다.

## 검증

Windows 엔진 검사 370건 통과, 29건 기본 제외. 예제 검사 279건 통과, 148건 기본 제외. 별도로 루네프린트 집중 검사 25건이 통과했습니다. 중복 항목은 합산하지 않습니다. 내장 MCP로 두 편집기를 열고 기존 분할 단축키 입력 후 화면과 상태를 확인했습니다. 2D Patrol과 3D Cloudway의 작업 실행과 데이터 전달, 행동 트리·그래프 저장과 다시 열기, 두 게임의 패키지 재시작을 검사했습니다. 이번에는 다른 OS와 실기기, 브라우저 실행은 확인하지 않았습니다.

## 첨부

- [루네프린트 노드 편집기](../assets/2026-12-26-nodeonly-runeprint-studio.png)
- [행동 트리와 블랙보드](../assets/2026-12-26-nodeonly-behavior-studio.png)

#루네크라엔진 #루네프린트 #노드편집기 #행동트리 #JSON
