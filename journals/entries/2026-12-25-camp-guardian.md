---
title: 망치병의 두 기술을 전장에 적용하고 기사단 대표 도트와 전투 표시를 정리했다
date: 2026-12-25T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**중갑 망치병의 돌진 연격과 회전 투척을 달빛 성벽에 연결하고 화면 확대를 제거했다. 캐릭터 진영색을 없애되 체력바로 소속을 구분하며, 검방병과 장도끼병 대표 이미지를 교체하고 여러 기사단 시안과 모션 생성 방식을 비교했다.**

## 달빛 성벽에서 망치병의 돌진과 투척을 확인했다

![기본 배율에서 돌진하고 내려찍는 망치병](../assets/2026-12-25-camp-guardian-hammer-fixed-rush.gif)

새 게임의 기본 전장을 달빛 성벽으로 바꿨으며 기존 열 개 맵은 여행 목록에 남겼다. 돌진 연격의 올려치기·내려찍기를 각각 타격 시점에 연결했다. 가상 전투에서 고블린 체력 130→94→36을 확인했다.

![기본 배율에서 회전 망치가 전방에 남는 전투](../assets/2026-12-25-camp-guardian-hammer-fixed-spin.gif)

회전 투척은 캐릭터가 움직일 수 있게 된 후에도 투사체가 0.24초 간격으로 6회 타격한다. 투척 직후 빈손을 0.15초 보여 주고 기본 무장 자세로 전환했다. 시전과 타격 확대를 없애고 수평 추적만 남겼으며 발과 바닥의 같은 좌표 변환을 두 해상도 회귀 검사로 확인했다. 독립 실행 창은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-hammer-skills-moonwall.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-hammer-camera-follow.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-moonwall-zoom-drift.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-hammer-fixed-scale.md)

## 전투의 진영 구분을 체력바와 호버 정보로 분리했다

![원화에 진영색 없이 아군 민트색과 적군 붉은색 체력바](../assets/2026-12-25-camp-guardian-health-hover-idle.png)

캐릭터 제작의 여덟 진영색 슬롯과 색상 변환 제한을 제거하고 원래 원화와 모션을 보존했다. 모든 색 표시를 없앴던 중간 상태에서 체력바와 디버그 사거리 원의 소속 색을 복원했다. 매혹 시 현재 소속을 사용한다.

![선택한 아군의 이름과 마나·보호막 표시](../assets/2026-12-25-camp-guardian-health-hover-ally.png)

마우스를 올린 살아 있는 캐릭터만 이름, 마나와 보호막을 표시한다. 분리 세이브에서 아군→적군→빈 공간을 순서대로 확인했고 Windows 게임과 편집기 모듈 빌드에 성공했다. 당시 엔진 323개 통과·26개 제외, 게임 124개 통과·2개 실패·6개 제외였다. 겹침과 점프, 실제 데스크톱 플레이는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-faction-color-removal.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-healthbar-hover-name.md)

## 기사단의 대표 이미지를 바꾸고 명단을 23개로 정리했다

![검방병 확정본과 카엘의 새 디자인 비교](../assets/2026-12-25-camp-guardian-pilgrim-kael.png)

검방병의 남색 방패와 은색 장식을 확정해 제작대의 원화·대표 도트·외형 설명을 갱신했다. 보라색 어깨천 석궁병은 한때 적용한 뒤 자료를 보관하고 명단에서 제외했다. 남은 흑철 석궁병은 석궁병으로 표시하고 기존 원거리 공격과 리소스 경로를 유지했다. RunePrint와 캐릭터 표는 각 23개다.

![등록된 기사단 캐릭터 일곱 명의 대표 도트](../assets/2026-12-25-camp-guardian-halberd-127-registered.png)

검방병 체형과 눈높이를 기준으로 기사단 7인을 비교했다. 약 127픽셀 장도끼를 양손으로 든 136×136 카엘 대표 원화와 도트를 게임에 반영했다. 기존 모션 여덟 개를 포함한 자료와 RunePrint 파일 78개의 해시는 변경 전후 일치했다.

![갑옷 톤과 망토를 조정한 기사단 시안](../assets/2026-12-25-camp-guardian-knight-armor-revision-seven.png)

두건 궁병의 활 방향, 세 기사의 망토와 허리 판금, 장도끼병 투구 앞판을 다시 비교했다. 당일 이후 시안은 원화 폴더에만 보관하고 게임의 대표 이미지와 모션은 변경하지 않았다. 마지막 투구 시안에서 눈높이 폭을 약 20→16픽셀로 줄였다. Windows 도트 테스트 13개와 게임 바이너리 빌드는 통과했으나 마지막 엔진 312개 통과·8개 실패·26개 제외, 게임 124개 통과·2개 실패·6개 제외이며 게임 내 표시는 미확인이다.

![무기와 전투 방식이 다른 네 무테 캐릭터 시안](../assets/2026-12-25-camp-guardian-four-heroes-native.png)

백발 귀면 검사, 은발 장검 검사 등 무기와 전투 방식이 다른 무테 디자인도 비교했다. 시안은 제작 자료이며 실제 게임 슬롯에 추가한 결과는 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-pilgrim-kael.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-arbalist-pass-warden.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-warden-steel-arbalist-roster.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-halberd-knight-roster.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-hooded-archer-horizontal.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-knight-capes-and-armor.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-halberdier-visor.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-four-combat-heroes.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-silver-mask-coat.md)

## 모션 후보 선별과 공통 제작 절차를 정리했다

![백발 귀면 검사의 전진 연격 후보](../assets/2026-12-25-camp-guardian-oni-abc-motion.gif)

PixelLab 원본 40장씩을 비교했다. 캔버스 내부 캐릭터를 작게 배치한 두 조건의 외곽 도달은 0장(기존 3장)이었다. 두 조건은 각각 6회분이 차감됐으며 몸 변형 표현을 달리해도 실제 차이를 특정 변수의 효과로 단정하지 못했다. 검광 주변 잔점을 정리하고 유지할 동작을 분류했다.

![Kandinsky 원본에서 선별한 112픽셀 망치병](../assets/2026-12-25-camp-guardian-kandinsky-hammer-dot.gif)

Kandinsky 영상 121장 중 40장을 뽑아 112×112, 공통 28색으로 변환했다. 일부 무기가 화면 경계에서 잘리고 손과 손잡이가 겹쳐 남았다. GIF와 시트는 확인했지만 새 게임 리소스로 적용하지 않았다.

![공통 액션 스킬 인식과 타격 시각 검사](../assets/2026-12-25-camp-guardian-pixellab-action-checks.png)

PixelLab 액션 공통 절차에 프롬프트 예시 9종, 원본 보관, 팔레트와 선별 기준을 담고 캠프 가디언 전용 제작대 및 RunePrint 규칙과 분리했다. 전진량·타수·투사체 도착 전 타격·무기 분리 등 기록 검산을 통과했으나 그림의 실제 자세나 피해를 판정하는 검사는 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-hammer-instant-flurry.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-oni-combo.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-oni-abc.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-oni-c-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-pixellab-action-edges.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-kandinsky-hammer-dot.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-pixellab-action-skill.md)

## 로컬 모션 생성과 출시명 후보를 조사했다

![중고 그래픽카드와 DDR4 메모리 가격 비교](../assets/2026-12-25-camp-guardian-motion-gpu-market.png)

16GB GPU와 DDR4 32GB 표본 조합은 4060 Ti 92~108만원, 5060 Ti 111~126만원이었다. RTX 3090 24GB의 최근 단품 호가 여섯 건 중앙값은 200만원이었다. H3 공개 라이선스 국내 적용 제외와 장비 조건을 확인했다. 실제 구매, 로컬 추론, 장착·성능 검증은 하지 않았다.

![크래쉬와 체이서 조합의 공개 스팀 검색](../assets/2026-12-25-camp-guardian-crash-chaser-steam.png)

크래쉬와 체이서를 포함한 영문 후보에서 공개 스팀 한국·미국 동명 결과가 없는 여섯 개를 골랐다. 상표권이나 비공개 등록은 확인하지 않았고 출시명을 확정하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-h3-local-setup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-pixel-h3-motion-study.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-motion-gpu-market.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-motion-rtx3090-market.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-25-crash-chaser-steam.md)

#캠프가디언 #픽셀아트 #PixelLab #망치병 #RunePrint #전투UI #기사단 #모션 #Kandinsky #게임명
