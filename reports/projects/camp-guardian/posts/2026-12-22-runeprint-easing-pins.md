---
title: 루네프린트 이징 핀과 컴포넌트 프로퍼티
date: 2026-12-22T02:43:37+09:00
---

# 루네프린트 이징 핀과 컴포넌트 프로퍼티

## 사용자 요청 사항

루네프린트에서 이징 곡선을 변수로 연결하고 일반 컴포넌트의 인스펙터에서도 같은 프로퍼티를 사용하도록 합니다.

## 작업 결과

![이징 노드와 입력 핀](../assets/2026-12-22-runeprint-easing-pins-ease-node.png)

이징 보간 노드는 A, B, Alpha와 이징 커브를 입력으로 받습니다. 이징 변수는 이름으로 검색해 가져올 수 있으며 청록색 커브 핀끼리 연결합니다.

![노드의 이징 팝업](../assets/2026-12-22-runeprint-easing-pins-ease-pin.png)

연결이 없는 핀에서는 프리셋이나 사용자 정의 곡선, 프로젝트 에셋을 직접 고르고 움직임을 확인할 수 있습니다.

![컴포넌트 이징 프로퍼티](../assets/2026-12-22-runeprint-easing-pins-ease-cmp-popup.png)

씬 컴포넌트 인스펙터의 이징 커브 추가 버튼으로 같은 속성을 지정할 수 있습니다. 실제 움직임을 적용하는 코드는 이 값을 읽어서 사용합니다.

## 검증

![변수 하나를 두 노드에 연결한 결과](../assets/2026-12-22-runeprint-easing-pins-ease-result.png)

내장 computer_use에서 테스트용 DoorMotion 그래프의 Rise 출력을 두 노드에 연결했습니다. 위쪽 노드를 실행해 Alpha 0.5에서 Height가 50이 되는 것을 확인했습니다.

Windows에서 엔진 143개와 게임 80개 테스트가 통과했습니다. 기본 검사에서 제외된 엔진 테스트 4개 중 이징 화면 검사는 별도로 실행했습니다. 게임 오디오 미리보기 테스트는 제외했습니다. 스킬 인스펙터가 기존 프레임 값을 열 때 자동 보정하던 문제도 수정해 읽기 전용 검사를 통과했습니다.

## 첨부

- [이징 노드와 입력 핀](../assets/2026-12-22-runeprint-easing-pins-ease-node.png)
- [노드의 이징 팝업](../assets/2026-12-22-runeprint-easing-pins-ease-pin.png)
- [컴포넌트 이징 프로퍼티](../assets/2026-12-22-runeprint-easing-pins-ease-cmp-popup.png)
- [변수 하나를 두 노드에 연결한 결과](../assets/2026-12-22-runeprint-easing-pins-ease-result.png)

#캠프가디언 #루네프린트 #이징 #인스펙터
