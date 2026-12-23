---
title: 신과 사도의 전장으로 바꾸고 스킬과 카드 효과를 공용 노드로 연결했다
date: 2026-12-22T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**플레이어를 신으로 설정하고 사도를 선택해 첫 전장으로 진입하도록 바꿨다. 캐릭터 스킬과 카드가 공용 전투 효과를 사용하게 하고, 편집기와 배포 경로 및 캐릭터 제작대를 정비했다.**

## 신과 사도의 전장으로 시작 흐름을 바꿨다

![첫 전장에서 사도를 선택하는 준비 화면](../assets/2026-12-22-camp-guardian-divine-tribute-1222-prep.png)

캠페인 저장을 하나로 통합하고, 시작 버튼을 누르면 저장 슬롯과 마을을 거치지 않고 첫 전장으로 진입하도록 바꿨다. 플레이어는 신으로 설정하고 사도를 선택해 전투를 시작한다. 전열·지원·소환 역할은 캐릭터 데이터로 결정하고 모의 전투는 참가자를 명시적으로 선택하도록 했다. 공물은 계정에 저장되며 초기 90, 상점 새로고침 8, 방어전 보상 15로 정했다. 전투 골드는 한 판 안에서만 유지하고 패배·포기 시 초기화한다. 기존 코인을 이전하는 경우 0도 보존했다. 격리된 Windows 가상 화면에서 공물 90→82와 전투 재진입 후 유지되는 것을 확인했다. 실제 브라우저 저장은 확인하지 않았고 계정 데이터는 로컬 저장 방식으로 유지했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/divine-tribute-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/single-campaign-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/character-roles-and-skill-guide-1222.md)

## 기존 스킬과 카드의 피해·효과를 공용 노드로 연결했다

![응급 처치 카드의 회복 함수](../assets/2026-12-22-camp-guardian-cg-effects-mend-1222.png)

캐릭터 14명의 전투 함수 28개를 공통 RunePrint 실행기로 옮겨 프레임 이벤트와 타격 순회, 투사체 명중·실패를 처리했다. 공격 함수 27개는 공용 피해 노드를 사용하며 실제 감소한 체력을 적중·피격 이벤트로 전달한다. 회복·보호막·강화·약화·상태 이상·정화·즉사를 위한 노드 7개와 이벤트 15개를 추가하고 기존 카드 7종과 냉기 고블린 주술사의 보호막에 적용했다. 기존에 없던 효과를 스킬에 임의로 추가하지 않았다. 장비 이벤트가 실제 피해 7을 회복으로 전달한 검사와 구독 해제 시 회복이 멈추는 검사를 통과했다. 최종 보고서에서 엔진 189개, 게임 117개 테스트 통과와 각각 16개·6개 제외를 기록했다. 장비 장착 시 자동 구독과 실제 게임 조작은 별도로 확인해야 한다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/native-runeprint-battle-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/standard-combat-functions-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/cg-attack-events-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/cg-skill-damage-coverage-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/cg-effects-1222.md)

## 루네위젯을 분리하고 월드 체력바와 공용 이징을 연결했다

![가상 점프 중 캐릭터와 함께 이동하는 체력바](../assets/2026-12-22-camp-guardian-2026-12-22-world-widget-timeline-air.png)

화면 15개와 재사용 템플릿 4개를 RuneWidget으로 분리하고 오브젝트는 RunePrint에 유지했다. 기존 캐릭터 22개에 공용 HealthBar 위젯을 연결하고 타임라인에서 위치·배율·회전·불투명도 및 이징을 편집할 수 있게 했다. 커브를 공용 에셋이나 변수로 참조하고 개별 키는 따로 수정할 수 있다. 테스트용 그래프에서 하나의 곡선을 두 노드에 연결해 보간 결과를 확인했으며, 가상 전투에서 점프와 함께 체력바가 이동하는 것도 확인했다.

![파일별 RunePrint·RuneWidget 탭](../assets/2026-12-22-camp-guardian-studio-file-tabs-1222.png)

씬 에디터만 기본으로 열고 필요한 파일은 경로별 탭으로 관리했다. 동일 파일 재선택과 닫기, 미저장 확인을 연결했다. 격리된 편집기 복사본에서는 플레이·일시정지 중 코드 적용이 보류되고 정지 후 일괄 갱신되는 것을 확인했다. 이후 호환성 차이로 라이브 DLL 교체가 차단된 사례는 새 프로세스 로드로 확인했으며 라이브 교체 자체는 재검증하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-22-runewidget-split.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-22-world-widget-timeline.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-22-runewidget-easing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-22-runeprint-easing-pins.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/studio-file-tabs-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/editor-hot-reload-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/production-reload-1222.md)

## 빌드 프로필을 공유하고 Android 네이티브 패키지를 만들었다

![Android ARM64 네이티브 빌드 검증](../assets/2026-12-22-camp-guardian-android-arm64-runtime-1222.png)

편집기와 게임이 같은 에셋 카탈로그와 프로필 순서를 읽도록 바꾸고, 선택한 씬의 배경만 포함하는 검증용 데모 패키지를 만들었다. Android는 초기 WebView 방식에서 공통 엔진의 Rust ARM64 NativeActivity·wgpu 방식으로 전환했다. Development AAB 96.20 MiB, APK 155.21 MiB와 OBB 2개를 생성해 서명·네이티브 진입점·16 KiB 정렬과 에셋 430개를 확인했다. Linux x64는 교차 빌드, 웹은 Wasm 초기화, Apple은 호스트 준비 구조를 검증했다. 실제 Android 기기·Linux 실행·브라우저 플레이·Apple 빌드와 배포는 확인하지 않았다. 실제 데모 범위는 아직 정하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/catalog-demo-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/android-arm64-runtime-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/apple-linux-web-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/profile-scenes-1222.md)

## 캐릭터 제작대와 충돌체의 역할을 나눴다

![복원된 모션 제작대 화면](../assets/2026-12-22-camp-guardian-cg-workbench-1222-motions.png)

기존 제작대 디자인을 복구하고 검색·필터·정렬과 모션 일괄 요청의 누락분 선택, 전체 교체 경고, 선행 모션 대기 및 요청 기록을 연결했다. 공통 모션 프리셋을 하나로 합치되 캐릭터별 시트·문구·타이밍은 유지했다. 실제 결제 요청 전에 검토하고, 받은 시트를 연결한 뒤 적용하도록 구분했다. 테스트는 모의 요청으로 진행했으며 유료 생성을 하지 않았다.

![RunePrint에서 저장한 충돌체를 읽는 제작대](../assets/2026-12-22-camp-guardian-cg-runeprint-hitbox-1222-inline.png)

캐릭터 22개의 기존 데이터와 Body Collider를 연결했다. 제작대에서는 저장된 충돌체를 읽어 표시하고 수정은 RunePrint에서만 한다. 가상 방어전에서 시작 위치와 마차가 겹쳐 이동이 막히던 문제는 인접 열의 충돌 여유 공간을 찾아 해결했다. 모의 전투에서 충돌체 높이에 따라 명중 여부가 달라지는 것과 가상 입력 재검사를 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/shared-motion-preset-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/character-body-collider-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/classic-board-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/orca-production-requests-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/cg-workbench-batch-layout-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/cg-runeprint-hitbox-preview-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/virtual-defense-entry-20261222.md)

## 오르카와 흑철 석궁병을 등록하고 진영색을 정리했다

![오르카의 진영별 색상 비교](../assets/2026-12-22-camp-guardian-orca-team-edge-colors-1222.png)

근접 영웅 오르카와 원거리 일반 용병 흑철 석궁병을 대표 도트와 이름으로 등록해 24개 캐릭터와 이미지 126개를 확인했다. 오르카의 제복과 망토 경계에 남던 시안색 번짐을 없애되 얼굴과 붉은 눈은 유지했다.

![은색 자동석궁이 유지되는 진영색 비교](../assets/2026-12-22-camp-guardian-arbalist-silver-all-1222.png)

석궁병은 깃과 어깨 천만 진영색이 달라지고 자동석궁은 은색으로 고정했다. 모두 정적 색상 비교까지 확인했으며 두 신규 캐릭터의 전투 모션·스킬·모집 연결은 아직 없다. 홍월 검사와 거너는 별도 시안으로 남겼다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/orca-arbalist-registered-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/orca-team-edge-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/arbalist-silver-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/orca-arbalist-catalog-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/hongwol-ranger-1222.md)

## 작업 문서를 간소화하고 대시보드의 문서 관계를 복원했다

![대시보드에서 확인한 Markdown 연결과 관계](../assets/2026-12-22-camp-guardian-project-dashboard-history-1222-documents.png)

기존 assets/docs 48개를 5개로 정리하고 링크와 문서 참조를 검사했다. 이후 스킬 작성·Markdown 관리 지침을 다시 연결해 관리 문서 13개와 핵심 문서 8개로 구분했다. 대시보드에는 관계도와 프로젝트 크기·Markdown 변화 그래프를 되살렸으나 집계 제외 경로가 바뀌어 과거 유효 용량과 단순 비교할 수 없다. 별도의 로컬 리소스 제작 지침 17개를 제거하고 픽셀 후처리 도구는 남겼다. Windows의 독립 헤드리스 Edge와 자동 검사로 확인했으며 내장 웹뷰는 아직 검증하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/studio-docs-cleanup-20261222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/project-dashboard-history-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/resource-skills-cleanup-1222.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/character-roles-and-skill-guide-1222.md)

#캠프-가디언 #RuneKra #RunePrint #RuneWidget #전투-효과 #사도 #빌드-프로필 #캐릭터-제작대 #문서-관계도
