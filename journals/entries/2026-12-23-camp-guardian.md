---
title: 대시보드의 문서 탐색과 홈을 복구하고 공격 유형별 전투 이벤트를 분리했다
date: 2026-12-23T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**프로젝트 대시보드에서 문서 관계도와 홈을 복구해 개발 지침, 제작 현황과 출시 일정을 다시 한곳에서 볼 수 있게 했다. 전날 통합한 공용 피해 노드는 그대로 유지하면서 근거리·원거리 공격에만 반응하는 이벤트를 추가했다.**

## 전체 문서 관계도의 탐색과 편집을 복구했다

![AGENTS.md부터 캐릭터 스킬 제작 지침까지 펼친 문서 카드](../assets/2026-12-23-camp-guardian-document-map-1223-menu.png)

프로젝트 Markdown 13개를 트리로 표시하고 기본 문서 보기에서는 루트와 assets/docs의 8개를 보여 주도록 했다. 카드마다 직속 메뉴 수와 하위 문서 수를 표시하며, 이전에 삭제한 Studio 문서는 되살리지 않았다.

![카드 탐색과 제목 검색, 정렬 표 전환](../assets/2026-12-23-camp-guardian-document-map-1223-walk.gif)

제목과 페이지 이름의 정확한 일치를 우선하도록 검색을 정비했다. 검색 중에도 상하위 경로를 보존하고 문서 수를 다시 계산하며, 검색을 해제하거나 다른 페이지에서 돌아오면 펼쳐 둔 카드와 스크롤 위치가 복구된다.

![문자 수 기준으로 정렬한 문서 목록](../assets/2026-12-23-camp-guardian-document-map-1223-metrics.png)

문자 수, 줄 수, 파일 용량을 각각 정렬하고 문서 미리보기에서 이동·검색·원문 보기·복사·편집을 할 수 있게 했다. 원본 이름과 내용이 일치할 때만 저장하며 파일 선택 기능이 없는 브라우저에서는 사본을 내려받는다. Node 검사 7개와 독립 헤드리스 Edge에서 13개 문서의 경로·본문, 검색, 정렬과 폭 390px 화면을 확인했다. 원본 저장과 충돌 차단은 모의 파일로 검증했으며 실제 파일 선택 및 내장 웹뷰는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/document-map-1223.md)

## 홈에서 출시 일정과 캐릭터 제작 현황을 확인하도록 했다

![기사 배너와 제작 현황, 출시 일정을 함께 표시하는 대시보드 홈](../assets/2026-12-23-camp-guardian-dashboard-home-1223.png)

웹 탭의 첫 화면을 홈으로 복원하고 로고와 메뉴로 돌아올 수 있게 했다. 홈과 출시 계획은 같은 로드맵 29개 항목을 사용하고 한국 시간 기준 다음 일정과 D-Day를 표시한다. Steam 보고서 파일을 불러오면 정식판 위시리스트와 데모 활성화 지표를 나눠 보여 준다. 지표 반영은 테스트 자료로 검증했다.

![대표 도트와 모션 수가 보이는 캐릭터 제작 현황](../assets/2026-12-23-camp-guardian-dashboard-home-1223-roster.png)

확인 시점에 등록된 캐릭터 24명의 대표 도트와 RunePrint 표시명, 모션 수를 표시하고 저장된 제작 초안과 요청을 집계했다. 이는 등록 현황이며 24명 모두 전투 가능한 상태임을 뜻하지 않는다.

![홈에서 제작대와 출시 계획, 데이터 테이블로 이동하는 화면](../assets/2026-12-23-camp-guardian-dashboard-home-1223-walk.gif)

대시보드에서 데이터 테이블 10개의 원본 경로를 보거나 사본을 받을 수 있도록 했다. 네이티브 편집기 탭을 직접 여는 기능은 아직 없으므로 실제 편집은 기존 RuneKra 도구에서 진행한다. 대시보드 검사 8개와 독립 헤드리스 Edge에서 화면 이동, 좁은 화면, 24개 이미지와 시트 링크를 검증했다. 내장 웹뷰와 macOS·Linux 실행은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/dashboard-home-1223.md)

## 공용 피해 계산을 유지하면서 근거리·원거리 이벤트를 추가했다

![기본 피해와 실제 피해를 연결하는 공용 피해 노드](../assets/2026-12-23-camp-guardian-cg-hit-events-combat-1223.png)

어제 통합한 Apply Attack Damage에서 피해는 한 번만 계산하고 공격자와 피격자의 공통 이벤트 및 해당 공격 유형의 전용 이벤트에 동일한 결과를 넘기도록 했다. 기존 장비와 스킬의 공통 이벤트 연결을 유지했다.

![근거리 공격자의 적중 이벤트와 피격자의 피해 이벤트](../assets/2026-12-23-camp-guardian-cg-hit-events-melee-1223.png)

근거리 공격자는 On Attack Hit와 On Melee Attack Hit를, 피격자는 On Damage Taken과 On Melee Damage Taken을 받는다.

![원거리 공격의 공통 및 원거리 전용 이벤트](../assets/2026-12-23-camp-guardian-cg-hit-events-ranged-1223.png)

원거리도 같은 구조로 On Ranged Attack Hit와 On Ranged Damage Taken을 받는다. 특정 공격 유형에만 반응하는 장비나 증강은 전용 이벤트에만 연결하면 된다. 기본 피해 12, 방어력 2, 보호막 3의 모의 공격에서 체력이 80→73으로 한 번 감소하고 공통 및 해당 유형 이벤트가 각각 한 번 호출됐다. 반대 유형의 이벤트는 호출되지 않았으며 전용 이벤트에 연결한 증강도 실제 피해 7을 받았다.

Windows 최종 검사에서 엔진 테스트 261개 통과·25개 제외, 게임 테스트 119개 통과·2개 실패·6개 제외를 기록했다. 실패는 MCP 도구 수 기대값(27개, 실제 41개)과 임시 파일명 변경으로 저장 실패를 유도하지 못한 검사로, 각각 단독 재실행해 재현했다. 두 검사를 제외한 대상 검사와 가상 편집기 캡처·게임 바이너리 및 DLL 빌드는 통과했다. 실제 게임 조작과 macOS·Linux 실행은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/cg-hit-events-1223.md)

#캠프가디언 #RuneKra #RunePrint #대시보드 #문서관계도 #문서검색 #출시일정 #캐릭터제작대 #전투이벤트 #근거리 #원거리
