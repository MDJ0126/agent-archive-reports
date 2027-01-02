---
title: 가상 화면에 스튜디오의 포인터와 클릭 표시를 연결했다
date: 2027-01-01T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**엔진 내장 computer_use가 반환하는 가상 화면에 스튜디오의 아홉 가지 커서와 클릭 표시를 합성했다. 운영체제의 커서는 건드리지 않고 에디터와 2D·3D 가상 화면에서 포인터 상태를 확인할 수 있게 됐다.**

## 가상 캡처의 커서와 클릭 위치

![스튜디오에서 내보낸 아홉 가지 커서와 클릭 표시](../assets/2027-01-01-runekra-engine-motion-cursor-sheet.png)

기본 화살표, 링크, 도움말, 글자 입력, 잡기, 끌기, 수평·수직 조절, 대기 아이콘을 엔진에 포함했다. 최종 PNG에 한 번 합성하며 스튜디오 설치 없이 사용할 수 있다.

![125% 배율 설정 입력란의 글자 커서](../assets/2027-01-01-runekra-engine-motion-cursor-editor.png)

에디터 설정 입력란에서 포인터 상태를 확인했다. 클릭 표시가 24프레임 뒤 숨겨지고 커서가 216프레임 뒤 사라지며 새 이동 시 나타나고 가상 터치 때 숨겨지는 동작을 확인했다.

![2D 혜성 순찰대 클릭 위치 표시](../assets/2027-01-01-runekra-engine-motion-cursor-2d.png)

2D 카드 선택과 플레이 전환, 동일 프레임 반복 캡처에서 상태를 유지했다.

![3D 구름길 질주 클릭 위치 표시](../assets/2027-01-01-runekra-engine-motion-cursor-3d.png)

3D에서도 같은 좌표의 파란 클릭 표시를 확인했다. Windows Build.cmd 및 test-all과 별도 가상 화면 테스트를 통과했다. 요청 위치에 즉시 표시하며 스튜디오의 210ms 이동 보간은 넣지 않았다. 분리 도킹과 타 운영체제는 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2027-01-01-motion-cursor.md)

#루네크라엔진 #가상화면 #MCP #computer_use #커서 #2D #3D
