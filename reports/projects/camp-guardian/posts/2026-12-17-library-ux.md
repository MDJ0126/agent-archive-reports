---
title: 스튜디오 리소스 관리 화면 통일과 효과음 노드 미리듣기
date: 2026-12-17T12:46:45+09:00
---

# 스튜디오 리소스 관리 화면 통일과 효과음 노드 미리듣기

## 사용자 요청 사항

이펙트와 효과음, UI 관리 페이지를 같은 기준으로 정리하고 스킬 편집기에서 사용자가 소리를 켰을 때만 모션에 맞춰 효과음을 미리 듣게 합니다.

## 작업 결과

세 페이지의 검색과 초기화, 결과 수, 카드 간격과 선택 표시를 맞췄습니다. 효과음 카드에서 진행 시간과 재생 상태를 보고 정지할 수 있습니다. 이펙트는 확대해서 볼 수 있고 UI 파일은 하위 폴더까지 검색합니다.

![효과음 관리](../assets/library-ux-sfx-alt.png)

![이펙트 관리](../assets/library-ux-fx-alt.png)

![UI 관리](../assets/library-ux-ui-alt.png)

효과음 노드에 현재 프레임과 소리 토글을 넣었습니다. 노드를 처음 열거나 화면에서 벗어나면 음소거됩니다.

![효과음 노드](../assets/library-ux-node.png)

## 검증

별도 스튜디오에서 UI 이미지 155개와 이펙트 37개의 원본 및 게임용 PNG를 디코딩했습니다. 검색 초기화, UI 편집기 확대, 이펙트 종류 필터와 상세 사용처, 확대 창을 확인했습니다. 효과음 17개 모두 Web Audio에서 무음이 아닌 데이터를 확인하고 정지, 피치 변경, 자연 종료와 화면 숨김을 시험했습니다. 철갑 궁수 스킬 3에 임시로 지정한 2프레임 효과음은 음소거 해제 중에만 시작했습니다. 출력 장치로 보내기 전에 신호를 검사했으며 실제 청음이나 사용자 데이터 저장은 하지 않았습니다. 제작 관련 자동 테스트 22건과 사이트 빌드가 통과했습니다.

![밝은 효과음 관리](../assets/library-ux-sfx.png)

![밝은 이펙트 관리](../assets/library-ux-fx.png)

![밝은 UI 관리](../assets/library-ux-ui.png)

## 첨부

- [효과음 관리](../assets/library-ux-sfx-alt.png)
- [이펙트 관리](../assets/library-ux-fx-alt.png)
- [UI 관리](../assets/library-ux-ui-alt.png)
- [효과음 노드](../assets/library-ux-node.png)
- [밝은 효과음 관리](../assets/library-ux-sfx.png)
- [밝은 이펙트 관리](../assets/library-ux-fx.png)
- [밝은 UI 관리](../assets/library-ux-ui.png)

#스튜디오 #효과음 #이펙트 #UI
