---
title: 게임과 Studio를 가상 화면에서 조작하는 MCP 도구
date: 2026-12-21T21:11:16+09:00
---

# 게임과 Studio를 가상 화면에서 조작하는 MCP 도구

## 사용자 요청 사항

사용자의 Windows 화면과 입력 장치를 사용하지 않고 엔진 안에서 게임과 편집 화면을 조작하고 촬영한다.

## 입력 설정과 RunePrint

![점프 키를 누른 입력 설정](../assets/20261221-virtual-input.png)

입력 설정 사본에서 C를 누르자 Jump에 Pressed와 Held가 표시됐다. 설정 저장은 비활성화했다.

![이동 액션 실행 그래프](../assets/20261221-virtual-runeprint.png)

Player Controls의 이동 이벤트를 열고 왼쪽 목록에서 점프 이벤트로 전환했다. 같은 프레임을 다시 촬영했을 때 PNG 해시가 같았다.

## MCP와 게임 검증

![입력 모의 실행 응답](../assets/20261221-virtual-mcp.png)

로컬 MCP 서버의 computer_use 도구가 별도 렌더 대상에서 PNG와 프레임 상태를 반환한다. 가상 MCP 패널에서는 입력 조회와 모의 실행만 허용한다. 실제 클립보드나 기기 입력은 연결하지 않는다.

![방어전 가상 화면](../assets/20261221-virtual-defense.png)

게임 시작 버튼을 클릭해 슬롯 화면으로 전환했다. 별도 방어전에서 캐릭터 X 좌표는 416에서 438.75로 바뀌고 키를 놓은 뒤 유지됐다. 점프 높이는 촬영 시점에 51.43이었다. 플레이어 슬롯과 분리된 메모리 상태를 사용했다.

Windows에서 엔진과 게임의 전체 대상 테스트가 통과했다. 가상 화면은 게임, 방어전, 입력 설정, Player Controls 그래프와 MCP 패널로 한정된다. macOS와 Linux에서는 확인하지 않았다.

## 첨부

- [입력 설정](../assets/20261221-virtual-input.png)
- [RunePrint](../assets/20261221-virtual-runeprint.png)
- [MCP](../assets/20261221-virtual-mcp.png)
- [방어전](../assets/20261221-virtual-defense.png)

#캠프가디언 #MCP #가상화면 #RunePrint
