---
title: 인간과 고블린 22명의 대표 도트를 정리하고 전투 계산을 단일 노드 문서로 연결했다
date: 2026-12-26T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**기사단·마법사·고블린 대표 도트를 교체해 인간 11명과 고블린 11명을 전장에 나란히 배치했다. 공격·방어·증원·카드 계산을 루네프린트 JSON으로 통일하고 공통 행동 트리와 편집기의 배선 정리를 연결했다.**

## 기사단과 고블린의 대표 도트를 확정했다

![기사단 7인의 대표 도트](../assets/2026-12-26-camp-guardian-knight-roster-visor-plume.png)

장도끼병 투구 폭을 원안과 종전 시안 사이로 조정했다. 석궁병은 설산 추적자 시안을 적용하고 다른 여섯 명은 설산 원정 전 형태를 기준으로 정리했다. 모션 자료 365개와 RunePrint 7개는 보존했다.

![고블린 세 명의 얼굴 확대 비교](../assets/2026-12-26-camp-guardian-dec26-goblin-faces-detail.png)

오르카를 제작대와 표에서 제거하고 마법사 4명, 속성 주술사 4명, 고블린 7명의 대표 이미지 및 외형 설명을 교체했다. 독창 사냥꾼·뼈 주술사·쌍검 약탈자의 얼굴 방향을 보정하고 발 기준선을 유지했다.

![석궁병 코받침 제거 전후](../assets/2026-12-26-camp-guardian-dec26-crossbow-open-compare.png)

황동 코받침 제거로 112×112 안의 91픽셀만 바뀌었다. 투명도는 유지했다.

![최종 제작대 명단 22명](../assets/2026-12-26-camp-guardian-production-roster-22-v5.png)

제작대와 대시보드 명단 22명이 일치하고 대표 도트의 불투명 픽셀 65,204개를 대조했다. 도트 검사 13개와 Windows 빌드를 확인했으나 기존 모션에는 이전 디자인이 남아 있을 수 있다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-halberdier-visor-fit.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-halberdier-visor-applied.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-crossbowman-watchtower-winter.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-knight-roster-visor-plume.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-elemental-mages-roster.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-mages-goblin-redesign.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-goblin-roster-22.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-goblin-roles-v2.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-goblin-roles-v3.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-goblin-roster-22-v3.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-goblin-facing-trio.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-crossbow-open-helm.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-production-roster-22-v5.md)

## 전장에 두 진영의 실루엣을 비교했다

![게임 가상 전장의 인간과 고블린 각 11명](../assets/2026-12-26-camp-guardian-dec26-camp-22-battle.png)

영어 격리 세이브에서 게임이 그린 지형·그림자·UI 위에 22명을 배치했다.

![전투 UI를 숨긴 크기 비교](../assets/2026-12-26-camp-guardian-dec26-camp-22-clean.png)

정지된 대치 장면이다. 모션 미등록 7명과 이전 모션을 쓰는 캐릭터도 대표 도트를 대기 자세로 사용했다. 일반 플레이 전투와 모션 검증을 뜻하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-human-goblin-standoff.md)

## 전투 판단과 계산을 공통 노드로 편집했다

![피해와 잔여 보호막 계산](../assets/2026-12-26-camp-guardian-graph-formula.png)

피해·보호막·회복 한도·후퇴 등 계산을 그래프로 옮겼다. 공격력·체력·방어력·보호막 300조합을 기존 식과 대조했다. 실제 충돌, 이동과 캐릭터 탐색은 게임 런타임에 남겼다.

![스킬 실행 순서 노드 문서](../assets/2026-12-26-camp-guardian-nodeonly-order.png)

계산 그래프 28개와 스킬 순서, 기존 JSON 81개 등 110개 문서를 왕복 검증했다. 중간 텍스트 형식에서 최종 JSON 노드 원본으로 통일하고 기존 수치와 ID를 유지했다.

![증원과 병종·등급 계산](../assets/2026-12-26-camp-guardian-p2-reinforcement.png)

데이터 표, 개별 콘텐츠 오버라이드, 출현·원정·카드 효과 및 공통 이벤트 등록을 연결했다. 동시 8명, 0.25초 재시도와 3초 출현 간격 유지. 60Hz 30분 분량 계산에서 600회 출현 순서를 대조했다. 실제 30분 플레이는 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-rune-attack.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-graph-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-action-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-routing-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-flow-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-ruststyle-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-nodeonly-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-priority-combat.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-p2-combat.md)

## 배선과 함수 추출의 복원성을 확인했다

![카엘 기본 콤보에서 타격 이벤트로 이동](../assets/2026-12-26-camp-guardian-node-studio-ckael.png)

공통 편집기에서 원래 노드와 아이콘, 블랙보드를 읽고 10개 프리셋·작업 그래프 12개·캐릭터 연결 35개를 대조했다. 탐색은 전투를 실행하지 않는다.

![카드 효과 배선 복원](../assets/2026-12-26-camp-guardian-graph-persistence-cardRest.png)

경유점과 함수 추출을 검사하고 생성 Rust를 512입력의 f32·f64 결과로 비교했다. 원본 밸런스 수치를 유지했다.

![증원 계산 정리 전](../assets/2026-12-26-camp-guardian-branch-routing-ReinforcementBefore.png)

분기 배선이 길게 이어진 상태다.

![증원 계산 정리 후](../assets/2026-12-26-camp-guardian-branch-routing-ReinforcementAfter.png)

가로 흐름과 공유 조회 배선을 정리했다. 네 문서 연결 82개 유지, 교차 25→1쌍. 최종 Windows 게임 테스트 141개 통과, 6개 제외, 실패 0개였다. 대치 촬영 당시 엔진 검사 9개 실패는 별도 결과이며 실제 창·모바일·배포는 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-node-editor-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-node-studio.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-graph-persistence.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-wire-routing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-compact-rows.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-reader-wires.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-26-branch-routing.md)

#캠프가디언 #RunePrint #도트 #전투 #행동트리 #배선
