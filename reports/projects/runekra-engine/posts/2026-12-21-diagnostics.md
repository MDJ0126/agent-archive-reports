---
title: 프레임 분석과 MCP 검사 도구, Git 변경 검토
date: 2026-12-21T21:11:41+09:00
published_at: 2026-12-26T07:14:32+09:00
---

# 프레임 분석과 MCP 검사 도구, Git 변경 검토

## 사용자 요청 사항

프레임이 느려지는 지점을 찾고 AI가 씬과 그래프의 문제를 읽기 전용으로 검사할 수 있게 해 달라는 요청이었습니다.

## 작업 결과

![후속 검사에서 남긴 프로파일러입니다. 같은 프레임을 기준으로 여러 지표를 비교합니다.](../assets/capture-diagnostics-1432.png)

후속 검사에서 남긴 프로파일러입니다. 같은 프레임을 기준으로 여러 지표를 비교합니다.

![초기 가상 화면에서 확인한 RunePrint의 실행 연결입니다.](../assets/capture-diagnostics-2032.png)

초기 가상 화면에서 확인한 RunePrint의 실행 연결입니다.

![가상 게임 화면에서 입력 결과를 확인한 장면입니다.](../assets/capture-diagnostics-2034.png)

가상 게임 화면에서 입력 결과를 확인한 장면입니다.

![프레임 분석과 MCP 검사 도구, Git 변경 검토 요약](../assets/2026-12-21-diagnostics.png)

**작업 기록 · 2026년 12월 21일**  
F9로 최근 240프레임을 열고 한 지점을 선택하면 프레임 간격, 업데이트 시간, 그리기 명령 수, 텍스처 추정량이 같은 시점을 가리킵니다. 프레임을 고정해 명령 순서를 추적하거나 두 스냅샷의 차이를 확인합니다. read_profile은 저장한 기록을 조회합니다.

**프로젝트 검사**  
씬·RunePrint·행동 트리 조회, 실행 핀 검사, AI 경로 추적, 번역과 에셋 감사, 내보내기 사전 검사를 MCP에 연결했습니다. 문서 변경은 미리보기와 적용으로 분리했습니다. 액션 입력 경로와 가상 화면 조작을 연결해 반복 입력도 확인할 수 있게 했습니다.

**변경 이력**  
Git 패널에서 작업 파일과 스테이징 목록을 분리하고 줄별 차이와 상태 배지를 표시합니다. 긴 목록은 화면에 보이는 행만 그립니다.

## 검증

초기 프로파일러 테스트 57개와 Git 관련 테스트 2개가 통과한 기록을 확인했습니다. MCP에서 프레임 9개, 그리기 명령 23개, 메모리 항목 11개를 조회했습니다. 별도 검사에서는 AI 판단 30건을 추적하고 영어 번역 누락·빈 값 18개를 찾았습니다. 텍스처 추정량은 프로세스 전체 메모리를 포함하지 않습니다.

[커밋 70db303](https://github.com/MDJ0126/runekra-engine/commit/70db303) · `src/profiler.rs` · `src/git.rs` · `src/input.rs`

[관련 보고서 · MCP](../../camp-guardian/posts/2026-12-21-mcp-workspace.md) · [관련 보고서 · 액션](../../camp-guardian/posts/20261221-input-actions-mcp.md) · [관련 보고서 · 가상화면](../../camp-guardian/posts/20261221-virtual-computer.md)

## 첨부

- [후속 검사에서 남긴 프로파일러입니다. 같은 프레임을 기준으로 여러 지표를 비교합니다.](../assets/capture-diagnostics-1432.png)
- [초기 가상 화면에서 확인한 RunePrint의 실행 연결입니다.](../assets/capture-diagnostics-2032.png)
- [가상 게임 화면에서 입력 결과를 확인한 장면입니다.](../assets/capture-diagnostics-2034.png)
- [작업 요약 도표](../assets/2026-12-21-diagnostics.png)

#루네크라-엔진 #RuneKra #프로파일러 #MCP #Git #입력
