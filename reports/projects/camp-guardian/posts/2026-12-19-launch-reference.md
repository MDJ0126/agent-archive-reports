---
title: 사출 위치 노드와 언리얼 소켓 비교
date: 2026-12-19T16:43:29+09:00
---

# 사출 위치 노드와 언리얼 소켓 비교

## 사용자 요청 사항

사출 위치를 지정하기 위해 연결하는 모션 노드를 통합할 수 있는지 검토했습니다.

## 조사 결과

![현재 사출 위치와 참조 모션](../assets/2026-12-19-launch-reference.png)

현재 사출 위치 미리보기는 실행 그래프에서 프레임을 읽습니다. 사출 위치 노드에서 모션을 참조하고 프레임별 좌표를 편집하되 발사 시점은 실행선에 연결된 모션 이벤트로 유지하는 방안을 제안했습니다.

## 검증

production-board.js의 launchPreview와 copiedMotionCard를 확인했습니다. [Paper 2D 소켓](https://dev.epicgames.com/documentation/unreal-engine/paper-2d-sprite-sockets-in-unreal-engine)과 [애니메이션 노티파이](https://dev.epicgames.com/documentation/en-us/unreal-engine/animation-notifies-in-unreal-engine)의 역할을 비교했습니다. 코드 변경은 없습니다.

## 첨부

- [현재 구성](../assets/2026-12-19-launch-reference.png)

#스튜디오 #노드편집기 #사출위치
