---
title: 제작대에서 공격 범위와 전투 행동을 설정할 수 있게 했다
date: 2026-12-15T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**공격별 발사 위치·범위와 캐릭터 행동 규칙을 제작대에서 지정할 수 있게 했다. 공격 슬롯 78개를 점검해 빠져 있던 마법·버프 이펙트 13건을 보완했다.**

## 직선 투사체와 곡사의 판정을 분리했다

직선은 경로상 첫 적을 맞히고, 곡사는 발사할 때 정한 위치에 떨어지도록 했다. 직선 속도를 초당 450픽셀에서 900픽셀로 올렸다. 격리된 Godot에서 첫 표적이 피하면 뒤쪽 적이 맞고 앞쪽 적이 가로막으면 그 자리에서 멈추는 것을 확인했다. 화살과 돌에는 지나온 경로를 따라 바람과 먼지 궤적을 붙였다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-fast-line.md)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-attack-aim.md)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/fe0d25f8bde060e4a5b18dce7b0f2ead635d5aa5)

![직선과 곡사의 실제 비행 비교](../assets/2026-12-15-camp-guardian-fast-line.gif)

## 제작대에서 발사점과 공격 범위를 지정했다
투사체 이미지가 없어도 공격 프레임과 발사 위치를 먼저 정할 수 있게 하고, 실제 선택한 프레임의 썸네일과 위치를 표시했다. 근접·마법·버프의 범위에는 사각형, 원, 부채꼴, 도넛형, 타원형을 지정할 수 있다. 투사체 자체의 충돌 박스는 사각형으로 유지하고, 이미지를 교체할 때 이전 박스를 초기화했다. 새 게임 에셋 반영에는 공격별 발사 위치나 범위가 필요하며 기존 에셋은 종전 판정을 유지한다. 격리된 Godot에서 좌우 반전, 범위 경계와 도넛 중앙 제외를 확인했다. 제작대 실제 포인터 드래그 및 저장 후 다시 여는 과정은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/9f8b406926aa4e887065ddb5b52bc5d6a798aa3b)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/85475063cf9d617d9a694b270406431fc9c3a3ab)

![근접 공격 부채꼴 범위와 방향](../assets/2026-12-15-camp-guardian-shape-sector.png)

## 전투 행동 규칙을 편집해 다음 전투에 적용했다
공통 행동 규칙과 캐릭터별 설정을 나누고, 순서와 값이 같은 개별 설정은 중복 저장하지 않도록 했다. 적용한 규칙은 다음 전투부터 읽으며 직접 명령이 자동 행동보다 우선한다. 격리된 Godot에서 후퇴와 직접 이동 명령 우선을 확인했다. 제작대에서는 노드를 끌어 옮기거나 키보드로 순서를 바꿀 수 있게 했다. 별도 브라우저에서 조작과 모의 저장을 확인했지만, 당시 전체 스튜디오 빌드는 발사 높이 항목(`attack1_launch_height`)이 표 스키마에 연결되지 않아 중단됐다. 최종 발행 전 후속 수정·빌드 근거가 있는지 확인한다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/0ba29ebcdc3f05064cc5527103f97a41c7700921)

![제작대에서 행동 노드의 연결과 순서를 편집하는 화면](../assets/2026-12-15-camp-guardian-behavior-node-canvas.png)

## 39종의 공격 슬롯을 갱신하고 제작대에서 미리 볼 수 있게 했다
39종의 공격 슬롯 78개를 게임 리소스에 반영했다. 범위형 73개는 프레임과 범위·높이, 사출형 5개는 발사 위치와 투사체 충돌 박스를 설정했다. 이후 마법·버프 이펙트 13건을 보완했고 78개를 다시 검사해 누락이 없음을 확인했다. 화염 분출의 여섯 기둥과 천둥 고리의 세 차례 타격은 공격 2로 추가했으며, 격리 실행에서 선행 동작 중에는 맞지 않는 것과 연속 타격 순서를 확인했다. 제작대에서 훈련 표적의 피격과 공중 상태를 확인할 수 있게 했지만, 78개를 실제 전투에서 전수 검증한 것은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/ffc319e148b27fbf5e54944d809640af18ff4d4e)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/af4737b0292ac50ea5a3c0bd9802c68be90f2bfd)

![제작대 훈련 표적을 이용한 공격 범위 확인](../assets/2026-12-15-camp-guardian-attack-ranged-review.png)

## 새 유닛 등록과 제작대 상세 복구

신규 유닛 12종을 게임 프리팹까지 등록했다. 오크 화염술사는 중단돼 완료 수에서 제외했다. 일부 콘셉트에 목록 필드가 없으면 제작대 상세가 멈추던 문제를 고쳤고, 별도 브라우저에서 등록된 31종의 상세에 모션 슬롯 7개씩 나타나는 것을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-new-commander-units-pixellab.md)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-production-board-loading.md)

![오크 전열병의 상세가 정상적으로 열린 제작대](../assets/2026-12-15-camp-guardian-production-detail-loading.png)

## 피격 범위와 승급 표시 정리

39종의 발밑과 머리 높이를 확인했다. 발·발굽 양쪽에 5픽셀씩 여유를 두고, 머리 높이가 달랐던 31종의 값을 갱신했다. 게임 프리팹이 있는 36종은 격리 실행에서 검사했다. 0성은 빛을 끄고, 1~5성은 흰색·파란색·초록색·보라색·빨간색의 실루엣 빛으로 구분했다. 격리 실행에서 승급과 초기화를 확인했다. 교체한 고블린·드워프 도트를 포함해 110종의 팀 색상 8가지를 제작대에서 다시 비교했다. 전투 화면에서의 가독성은 아직 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-head-height-hitboxes.md)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-game-rank-highlight-colors.md)

![유닛의 머리 높이에 맞춘 피격 범위](../assets/2026-12-15-camp-guardian-head-height-hitboxes.png)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/ed95efaa7f)

![드워프 도트의 팀 색상 비교](../assets/2026-12-15-camp-guardian-dwarf-team-colors.png)

## 시작 화면과 부적 상점

시작 화면은 건너뛸 수 있는 1.05초 정지 로고로 바꿨다. Windows 내보내기에서의 재생은 확인하지 않았다. 부적 상점은 미라가 있는 전체 화면으로 바꾸고 구매·장착·새로고침·저장을 격리 실행에서 확인했다. 마을 없는 로비는 시안만 비교했다. 승인된 데스 아이 효과음 5종과 원정 UI 효과음 3종은 Ogg로 바꿔 적용했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-runekra-static-logo-splash.md)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-15-talisman-counter.md)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/1b56dc9ab7)

## 게임 리소스에 제작자 정보를 기록했다

게임 리소스에 RUNEKRA 제작자 정보를 넣고 외부 저작권 정보는 그대로 남겼다. PNG·오디오 등에 이어 SVG 6개에도 정보를 넣었으며 글꼴은 목록에서만 관리했다. 배포본에 외부 고지가 실제로 들어가는지는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/848b8a7865)

![SVG에 적용한 제작자 정보](../assets/2026-12-15-camp-guardian-svg-publisher.png)

#캠프-가디언 #제작대 #전투-판정 #투사체 #피격범위 #승급
