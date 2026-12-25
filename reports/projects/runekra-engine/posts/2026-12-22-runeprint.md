---
title: RunePrint 매크로와 프로젝트별 노드 확장
date: 2026-12-22T23:00:15+09:00
published_at: 2026-12-26T07:16:40+09:00
---

# RunePrint 매크로와 프로젝트별 노드 확장

## 사용자 요청 사항

게임에서 정의한 노드와 반복되는 실행 흐름을 기본 그래프 편집기에서 함께 편집하고 재사용하도록 요청했습니다.

## 작업 결과

![행동 그래프에서 프로젝트가 등록한 이벤트를 검색합니다.](../assets/capture-runeprint-176.png)

행동 그래프에서 프로젝트가 등록한 이벤트를 검색합니다.

![입력 타입을 선택하면 Break에서 꺼낼 수 있는 필드가 표시됩니다.](../assets/capture-runeprint-185.png)

입력 타입을 선택하면 Break에서 꺼낼 수 있는 필드가 표시됩니다.

![원래 노드의 핀을 펼쳐 필요한 값만 연결할 수 있습니다.](../assets/capture-runeprint-186.png)

원래 노드의 핀을 펼쳐 필요한 값만 연결할 수 있습니다.

![RunePrint 매크로와 프로젝트별 노드 확장 요약](../assets/2026-12-22-runeprint.png)

**작업 기록 · 2026년 12월 21~22일**  
컴포넌트 계층과 실행 그래프를 한 편집기에서 다룹니다. 그룹 메모를 저장하고 이력에서 이전 상태로 이동합니다. 현재 문서 또는 프로젝트 전체의 노드 배치를 정리할 수 있고, 전체 적용에는 확인 단계가 있습니다.

**재사용과 확장**  
공용 매크로 라이브러리는 여러 실행 핀, 타입이 있는 데이터 핀, 중첩 호출과 Delay 재개를 처리하고 순환 참조를 막습니다. Extension::register_runeprint_nodes로 순수 계산, 실행, 대기·재개·취소와 이벤트를 등록합니다. 검색과 이벤트 목록에는 프로젝트 아이콘과 배지를 표시하고 등록이 끊긴 노드는 누락 상태로 남깁니다.

**공통 실행 기능**  
애니메이션 알림 대기, 형태별 충돌 조회, 반복, 투사체와 피해 이벤트를 월드에 연결했습니다. 복합 타입은 핀을 펼치거나 Break로 분해합니다. 검색어가 메뉴 문구에 노출되는 현상도 고쳤습니다.

## 검증

그룹 메모 저장·재열기와 이력 이동, 매크로 호출과 내부 그래프의 가상 화면 검증을 확인했습니다. 당시 Windows 병렬 실행에서 핸들 오류가 한 차례 발생했고 순차 테스트 139개는 통과했습니다. Break 추가 시점에는 라이브러리 테스트 142개가 통과했습니다. 실제 프로젝트 전체 일괄 정리는 실행하지 않았습니다.

[커밋 373139d](https://github.com/MDJ0126/runekra-engine/commit/373139d) · `docs/runeprint-macros.md` · `docs/runeprint-nodes.md` · `src/rune_break.rs`

[관련 보고서 · 편집기](../../camp-guardian/posts/runeprint-editor-1221.md) · [관련 보고서 · 표준노드](../../camp-guardian/posts/standard-combat-functions-1222.md)

## 첨부

- [행동 그래프에서 프로젝트가 등록한 이벤트를 검색합니다.](../assets/capture-runeprint-176.png)
- [입력 타입을 선택하면 Break에서 꺼낼 수 있는 필드가 표시됩니다.](../assets/capture-runeprint-185.png)
- [원래 노드의 핀을 펼쳐 필요한 값만 연결할 수 있습니다.](../assets/capture-runeprint-186.png)
- [작업 요약 도표](../assets/2026-12-22-runeprint.png)

#루네크라-엔진 #RuneKra #RunePrint #매크로 #커스텀노드 #Break
