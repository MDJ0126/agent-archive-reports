---
title: 기존 게임을 정리하고 새 2.5D 액션의 전장과 기사 시안을 비교했다
date: 2026-12-30T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**캠프 가디언의 게임 파일을 비우고 제작대 등록 캐릭터 22명의 대표 도트와 원화만 보관했다. 새 2.5D 소울라이크 방향의 전장·기사 시안을 만들고 Iron Dirge라는 이름을 적용했으나 동명 게임 발견으로 출시명 후보를 다시 검토했다.**

## 기존 프로젝트와 보관 이미지 정리

![초기 빌드 캐시 정리 전후](../assets/2026-12-30-camp-guardian-build-cache-cleanup.svg)

먼저 빌드 캐시를 정리해 프로젝트 파일 집계가 16.48 GiB에서 6.98 GiB로 줄었다. 이후 게임 소스·도구·설정·빌드와 나머지 에셋을 삭제했다.

![최종 등록 캐릭터 보관 수량](../assets/2026-12-30-camp-guardian-roster-only.png)

처음 보존한 146개 PNG 중 미등록·별도 자세 등을 정리해 최종 대표 도트 22장·대응 원화 22장만 보관했다. 44개 해시를 대조했다. 작업 규칙에서 존재하지 않는 경로를 정리했다. 기존 게임의 실행·기능 복구를 의미하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-build-cache-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-character-retention.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-roster-only.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-agents-cleanup.md)

## 새 전장과 회피 깊이 비교

![침묵의 종루 2D 횡스크롤 보스 시안](../assets/2026-12-30-camp-guardian-silent-belfry.png)

기존 도트로 거대 보스, 가드 자세와 전투 UI를 합성했다. 후처리 강도를 비교했다.

![비스듬한 원형 전장 시안](../assets/2026-12-30-camp-guardian-belfry-depth.png)

원형 전장과 깊이에 따른 발 위치·크기·그림자를 구현한 별도 미리보기다. 좌우 위치를 유지하고 깊이 값을 바꿔 범위 안·밖을 확인했다. 실제 3D 지형이나 전투 판정이 구현된 것은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-silent-belfry.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-belfry-depth.md)

## 탐사대와 호위대 초기 디자인

![기존 검방병과 탐사대·호위대 비교](../assets/2026-12-30-camp-guardian-knight-tone-128.png)

초기 참고 자료와 11인 시안을 검토하고 은빛 갑옷·적갈색 목도리의 기준에 맞춰 128픽셀의 투명 도트를 만들었다. 얼굴·체형을 조정해 검사와 엘프 마법사를 선택했다. 초기 시안은 기존 게임 정리 이전 작업이다.

![치유사 4차 시안 비교](../assets/2026-12-30-camp-guardian-healer-04-ab.png)

치유사의 얼굴, 자세, 지팡이와 망토의 외곽선을 조정했다. 4차 두 후보와 기존 도트의 발 기준선 Y=119를 맞췄다. 선택·등록·플레이는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-expedition-and-caravan-concepts-v2.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-anime-reference-index.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-knight-tone.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-explorer-faces.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-selected-explorers.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-healer-03.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-healer-04.md)

## 프로젝트 이름 변경과 동명 게임 재조사

![프로젝트 이름 변경 결과](../assets/2026-12-30-camp-guardian-iron-dirge-rename.png)

Steam 한국·미국 검색 결과가 없던 후보 중 Iron Dirge를 프로젝트 표시명과 폴더·저장소 이름에 적용했다. 기존 기사 지휘관 아이콘을 복구했지만 게임 소스는 복원하지 않았다.

![동명 게임 재검토](../assets/2026-12-30-camp-guardian-iron-dirge-recheck.png)

추가 조사에서 일본 제작자의 정확한 동명 3D 액션 게임과 전략 카드 게임 캠페인을 발견했다. 출시명 후보에서는 제외할 것을 권하는 결과다. Knellscar·Sable Knell·Irongrieve 등 20개 후보를 추가 검토했으며 검색 결과는 권리 확인이 아니다. 새 이름은 확정하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-steam-name-search.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-iron-dirge-rename.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-iron-dirge-commander-icon.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-iron-dirge-recheck.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-short-title-20.md)

## 몰락한 제국 기사단의 계급과 장비

![네 기사 검방·장창 초기 도트](../assets/2026-12-30-camp-guardian-imperial-guard-four-dots.png)

외성의 가죽·보급 장비와 내성의 장식 갑옷을 구분하고 계급별 검방·장창 4명을 만들었다. 손 위치·창날과 직선 축·망토의 빈 공간·은회색 금속을 조절했다.

![망자 기사의 파손 장비](../assets/2026-12-30-camp-guardian-undead-guard-dots.png)

갑옷, 방패와 망토에 손상 흔적을 넣었다. 상급 기사들의 가로 눈구멍과 좁아진 투구를 비교했다.

![날개 달린 사자 장창의 기본형과 장창형](../assets/2026-12-30-camp-guardian-winged-lion-lance-dots.png)

장창형은 인물 배율을 그대로 유지하며 위에 16행을 추가한 128×144 도트로, 발 기준선을 Y=135로 조정했다. 네 기사는 시안이며 게임 등록·동작 검증은 진행하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-imperial-knights.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-imperial-guard-four.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-silver-guards.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-straight-spears.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-narrow-spearheads.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-cape-gap-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-round-helms-full-capes.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-undead-guard.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-guard-silver-tone.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-guard-horizontal-visors.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-guard-helm-and-spear.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-winged-lion-lance.md)

## 주인공 34-B의 크기와 투구 재검토

![올바른 사자 방패 34-B와 기사단 비교](../assets/2026-12-30-camp-guardian-hero-34b-lineup-dots.png)

이전 96픽셀 무늬 없는 방패 자료를 기준으로 내린 머리·손발 비율 판단을 철회했다. 모션 스튜디오의 128픽셀 사자 방패 34-B로 대조했다.

![장비의 마모와 눈틈 시안](../assets/2026-12-30-camp-guardian-hero-34b-weathered-dots.png)

시야 틈과 마모 흔적을 조정하고, 가로 눈틈과 기존 둥근 투구를 각각 체형에 맞춰 비교했다. 아이콘 기반 전신 기사 및 가벼운 어깨갑옷의 방랑 기사 시안도 만들었다.

![세 구멍 원안과 축소·수정 투구 비교](../assets/2026-12-30-camp-guardian-34b-head-scale-dots.png)

투구 세로 구멍 안으로 돌아온 뒤 목 높이와 정수리 위치를 재조정했다. 투구 중간 폭 18 → 14 → 16픽셀, 전신 높이 112픽셀을 다시 확보했다. 세부 통풍구는 도트에서 모두 선명하지 않다. 적용·플레이는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-hero-imperial-lineup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-hero-34b-lineup-correction.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-hero-34b-weathered.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-hero-34b-helm-proportions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-hero-34b-gate-guard-build.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-iron-dirge-icon-knight.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-wandering-knight.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-34b-three-slots.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-30-34b-head-scale.md)

#아이언더지 #캠프가디언 #2.5D #소울라이크 #캐릭터원화 #도트 #검방병 #기사단 #프로젝트정리
