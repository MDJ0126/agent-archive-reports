---
title: 음원 검색과 재생 노드, 기기 진동 API
date: 2026-12-23T18:37:10+09:00
published_at: 2026-12-26T07:18:25+09:00
---

# 음원 검색과 재생 노드, 기기 진동 API

## 사용자 요청 사항

편집기에서 효과음을 미리 듣고, 2D와 3D 게임의 플레이 이벤트에 소리와 진동을 연결하도록 요청했습니다.

## 작업 결과

![그래프에서 개별 사운드 노드의 속성을 확인했습니다.](../assets/capture-sound-haptics-1060.png)

그래프에서 개별 사운드 노드의 속성을 확인했습니다.

![재생 위치와 오디오 파형을 비교하는 편집 화면입니다.](../assets/capture-sound-haptics-1616.png)

재생 위치와 오디오 파형을 비교하는 편집 화면입니다.

![음원 검색과 재생 노드, 기기 진동 API 요약](../assets/2026-12-23-sound-haptics.png)

**작업 기록 · 2026년 12월 21~23일**  
Studio의 오디오 추천과 MCP search_gdc_audio를 복구했습니다. 후보는 프로젝트 외부에서 미리 듣고 선택한 구간만 게임 리소스에 반영합니다.

**재생과 입력 피드백**  
RunePrint 재생 노드로 배경음과 효과음을 연결했습니다. 혜성 순찰대는 발사와 명중에, 구름길 질주는 애니메이션의 좌우 발 접지 이벤트에 효과음을 연결했습니다. 공통 진동 API는 세기와 길이, 패턴을 받습니다. 세기를 구분하지 못하는 기기는 시간과 간격을 유지합니다.

## 검증

당시 GDC 미리듣기 호출 후 프로젝트 음원이 변경되지 않은 기록을 확인했습니다. 진동 API 검사에서 엔진 264개와 예제 160개가 통과했고 2D·3D 모두 돌진과 피격에 진동을 연결했습니다. Android·Web 빌드 검사와 Linux·iOS·macOS 모듈 타입 검사를 수행했습니다. 실제 진동 체감과 Apple 네이티브 빌드는 미확인입니다. 이 회고 자료는 이벤트 연결 구조만 다루며 재생 음질을 평가하지 않습니다.

[커밋 5194336](https://github.com/MDJ0126/runekra-engine/commit/5194336) · `src/rune_sound.rs` · `docs/haptics.md` · `examples/rune-game/tests/audio.rs`

## 첨부

- [그래프에서 개별 사운드 노드의 속성을 확인했습니다.](../assets/capture-sound-haptics-1060.png)
- [재생 위치와 오디오 파형을 비교하는 편집 화면입니다.](../assets/capture-sound-haptics-1616.png)
- [작업 요약 도표](../assets/2026-12-23-sound-haptics.png)

#루네크라-엔진 #RuneKra #사운드 #GDC #진동 #RunePrint
