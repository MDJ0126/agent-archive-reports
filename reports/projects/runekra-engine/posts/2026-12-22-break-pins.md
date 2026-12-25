---
title: 복합 값을 핀에서 펼치거나 Break 노드로 분해하기
date: 2026-12-22T11:07:58+09:00
published_at: 2026-12-26T07:30:22+09:00
---

# 복합 값을 핀에서 펼치거나 Break 노드로 분해하기

## 사용자 요청 사항

벡터와 사용자 정의 데이터의 일부만 꺼내 쓸 때 매번 전용 노드를 만들지 않도록 요청했습니다.

## 작업 결과

### 기존 연결에서 필드 펼치기

![기존 연결에서 필드 펼치기](../assets/view-22-break-pins-186.png)

출력 핀의 구조를 알고 있으면 Split Pin으로 필요한 필드를 펼칩니다. 같은 값의 여러 필드가 어디로 연결됐는지 원래 노드에서 추적할 수 있습니다.

### Break 출력 목록

![Break 출력 목록](../assets/view-22-break-pins-185.png)

여러 곳에서 가져온 값을 분해할 때는 Break에 연결합니다. 입력 형식에 따라 출력 목록이 바뀌며 중첩된 값에는 다음 Break를 연결할 수 있습니다.

### 그래프에 배치한 분해 노드

![그래프에 배치한 분해 노드](../assets/view-22-break-pins-183.png)

그래프에서는 분해할 값과 필요한 출력만 연결합니다. 구조를 알 수 없는 자료형에는 인스펙터에서 예시를 지정하는 경로를 마련했습니다.

## 검증

12월 22일 라이브러리 테스트 142개가 통과했고 내장 가상 화면에서 핀 확장과 Break를 확인했습니다. 이후 검색용 키워드가 메뉴 문구로 노출되던 문제도 수정했습니다.

[엔진 커밋 373139d](https://github.com/MDJ0126/runekra-engine/commit/373139d) · `src/rune_split.rs` · `src/rune_break.rs`

## 첨부

- [기존 연결에서 필드 펼치기](../assets/view-22-break-pins-186.png)
- [Break 출력 목록](../assets/view-22-break-pins-185.png)
- [그래프에 배치한 분해 노드](../assets/view-22-break-pins-183.png)

#루네크라-엔진 #RuneKra #RunePrint #Split-Pin #Break
