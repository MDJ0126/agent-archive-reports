---
title: Codex 답변 서식과 이미지 생성 상태
date: 2026-12-07T15:56:09+09:00
---

# Codex 답변 서식과 이미지 생성 상태

## 사용자 요청 사항

채팅 답변에서 Markdown과 Mermaid를 렌더링하고 코드를 강조합니다. 이미지 생성 서비스를 구분하고, PixelLab 작업 초안에 접근할 수 있는 메뉴와 주황색 진행 표시를 제공합니다.

## 작업 결과

스트리밍 답변과 저장 답변에 공용 Markdown을 적용합니다. 완성된 코드 블록에는 로컬 Prism 강조와 복사를, Mermaid에는 공용 다이어그램 렌더러를 사용합니다. PixelLab 생성 및 비동기 응답 대기와 ImageGen 생성 상태를 이벤트에서 구분합니다. 첨부 메뉴에서 레퍼런스, 바리에이션, 애니메이션, Pixen 편집 초안을 선택할 수 있습니다. 초안 선택은 외부 도구를 호출하지 않습니다.

![코드 강조와 Mermaid를 표시한 답변](../assets/2026-12-07-codex-rich-diagrams.png)

## 검증

대시보드 빌드와 구문 검사를 통과했습니다. Edge에서 스트리밍 중 표와 굵은 글씨, 다시 연 대화의 렌더링, 코드 강조, SVG 다이어그램의 카드 폭 맞춤, + 메뉴 초안, 주황색 스피너를 확인했습니다. 모의 App Server의 상태 전환도 검증했습니다. 유료 생성이나 실제 모델 호출은 실행하지 않았습니다.

![요청 메뉴, 서비스별 상태와 답변 서식](../assets/2026-12-07-codex-rich-diagrams.gif)

## 첨부

- [코드 및 다이어그램 화면](../assets/2026-12-07-codex-rich-diagrams.png)
- [요청 메뉴와 생성 상태 검증](../assets/2026-12-07-codex-rich-diagrams.gif)

#캠프-가디언 #대시보드 #Codex #Markdown #Mermaid #PixelLab #ImageGen
