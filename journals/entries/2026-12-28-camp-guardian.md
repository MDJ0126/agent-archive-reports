---
title: 검방병의 일반·전투 자세를 리깅하고 전투 스크립트를 Rust로 사전 컴파일했다
date: 2026-12-28T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**검방병의 방패와 자세를 비교하고 Blender 마네킹 및 2D 관절 문서를 준비했다. 기존 게임의 스킬과 전투 이벤트를 빌드 시 Rust로 변환하도록 바꿨다.**

## 붉은 목도리와 방패의 크기를 비교했다

![남색·갈색 목재·붉은 띠 방패](../assets/2026-12-28-camp-guardian-roden-red-scarf-shields.png)

남색 방패 대신 갈색 목재와 붉은 세로 띠를 비교했다. 128×128에서 높이 112, 발 기준선 Y119를 유지했다.

![붉은 띠 방패 높이 비교](../assets/2026-12-28-camp-guardian-roden-small-striped-shield.png)

붉은 띠 방패의 높이를 42→33픽셀, 갈색 목재 방패를 56→53픽셀로 조정한 시안을 따로 보관했다. 대표 도트에는 적용하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-roden-red-scarf-shields.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-roden-small-striped-shield.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-roden-wood-shield-fit.md)

## 마네킹으로 자세와 장비를 교체했다

![교체형 검과 방패를 든 마네킹](../assets/2026-12-28-camp-guardian-knight-pose-rig-M-Guard.png)

18개 본과 교체형 장비를 구성하고 1~25프레임의 네 장비 조합에서 손잡이 위치와 교차를 검사했다. 장비를 쥔 손은 교차 검사에서 제외했다.

![04번 원화와 자세·카메라 비교](../assets/2026-12-28-camp-guardian-mannequin-b04-match-B04-Compare.png)

04번 원화의 머리·발·방패 위치에 카메라를 맞췄다. 보이지 않는 깊이와 관절은 추정했다.

![04·06·07 도트 비교](../assets/2026-12-28-camp-guardian-roden-idle-shield-shape-dot.png)

팔을 내리고 방패를 뒤로 돌린 05·06안을 거쳐 06번을 일반 아이들로 별도 보관했다. 07번은 같은 팔 자세에 04번 방패 형상을 적용한 시안이다. 게임 대표 도트는 유지했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-pose-rig.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-rear-carry.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-roden-b-rear-shield.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-mannequin-b04-match.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-b04-rest-arm.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-b04-shield-turn.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-roden-b-shield-grip.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-roden-idle-shield-shape.md)

## 일반 아이들과 전투 가드를 별도 문서로 만들었다

![일반 아이들과 전방 가드](../assets/2026-12-28-camp-guardian-knight-forward-guard-dot.png)

06번 일반 아이들과 별도로 무릎을 굽히고 검을 올린 전투 가드를 작성했다. 04번 B안의 비율을 기준으로 다듬었다.

![분리한 관절과 장비 PNG](../assets/2026-12-28-camp-guardian-knight06-rig2d-parts.png)

본 19개와 공용 PNG 24장으로 Idle·Sword Ready, Guard 문서를 만들었다. 방패 앞뒤는 독립된 평면 그림이라 회전 방향이 크게 바뀌면 다른 그림이나 겹침 조정이 필요하다.

![프로젝트 도킹 탭의 Guard](../assets/2026-12-28-camp-guardian-knight06-project-rig-guard.png)

프로젝트 안에서 문서를 열고 클립을 선택해 액터에 연결하는 경로를 마련했다. 가상 샘플의 연결·취소·재열기를 확인했지만 기존 게임 씬과 대표 도트는 변경하지 않았다. 프로젝트 자체 렌더러의 원래 스프라이트는 자동으로 숨겨지지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-combat-idle.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-forward-guard.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight06-rig2d.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight06-project-rig.md)

## 부츠 크기와 신발 재질을 검토했다

![11번 은색 판금 신발 원화](../assets/2026-12-28-camp-guardian-knight-b-silver-sabatons.png)

08번 축소, 실물 사바톤과 기사 장비 조사, 09번 합성 가죽 신발과 10번 전신 재작화를 거쳤다. 04번 복귀 결정을 정정하고 최종 11번은 10번 비율에 겹판과 낮은 앞코를 다시 그린 1254×1254 원화다. 기존 리그·게임 파일은 유지했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-b-boots.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-sabaton-reference.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-boots-game-reference.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-b-leather-shoes.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-b-shoes-redrawn.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-b-original-sabatons.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-knight-b-silver-sabatons.md)

## 실행 그래프를 빌드에서 Rust로 변환했다

![게임 전용 모드의 방어전](../assets/2026-12-28-camp-guardian-native-defense.png)

스킬·연속 공격·전투 이벤트의 실행 코드를 생성하고 게임용 문서에서는 원본 실행 그래프와 로컬 Rust 본문을 제거했다. 디버그 등록 스크립트 102개, 게임 142개 통과·6개 제외, 별도 패키지 검사 1개 통과를 기록했다. 디버그와 릴리즈 각각 15명×두 스킬의 실행·취소·연속 공격·충돌 피해를 검사했다. Windows 가상 방어전까지 확인했고 실제 다른 운영체제와 모바일·웹, 성능 비교는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-28-native-runeprint.md)

#캠프-가디언 #검방병 #Rig2D #마네킹 #루네프린트 #Rust
