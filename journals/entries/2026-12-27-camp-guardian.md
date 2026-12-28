---
title: 전장과 캐릭터의 조화를 비교하고 검방병 연격과 주인공 복장 시안을 만들었다
date: 2026-12-27T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**인간과 고블린 22명을 여러 전장에 세워 조명·팔레트를 비교했다. 검방병의 연격 스프라이트를 제작하고 128픽셀 주인공 체형과 여행 복장을 검토했다.**

## 열세 전장 비교와 봄날의 성곽 초원

![달빛 고성에 배치한 양 진영](../assets/2026-12-27-camp-guardian-dec27-field-C-clean.png)

성문·황혼 전쟁터·달빛 고성 세 후보에 이어 기존 지휘관 전장 10종의 원경과 바닥을 비교했다. 11대11의 ID·좌표·방향을 유지해 가상 화면에서 비교했고, 일반 전투 재생은 포함하지 않았다.

![햇빛을 공유하는 성곽 초원 콘셉트](../assets/2026-12-27-camp-guardian-dec27-spring-citadel-standoff.png)

제작대 도트 22명을 참고한 별도 콘셉트와 캐릭터가 없는 초원 원화를 만들었다. 콘셉트 그림 자체는 게임에 적용하지 않았다.

![초원에 배치한 인간과 고블린 22명](../assets/2026-12-27-camp-guardian-dec27-spring-meadow-clean.png)

촬영용 그림자와 대열 간격을 조정해 도트 원본을 같은 전장에 배치했다. 사용자 세이브 및 언어와 촬영용 소스는 복원했다.

![채도 조정과 조명 보정 및 32색 비교](../assets/2026-12-27-camp-guardian-dec27-tone-detail.png)

채도를 28% 줄이고 흰색을 16% 섞은 시안은 배경에 묻히는 부분이 있었다. 어두운 영역은 청보라, 밝은 영역은 따뜻하게 조정한 C안을 권장했다. 32색 팔레트는 천 주름이 선명했으나 얼굴·문양의 중간색은 줄었다. 정지 화면 비교로, 원본 도트와 기본 배경은 유지했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-three-battlefields.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-commander-maps-and-spring-citadel.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-spring-citadel-workshop.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-spring-character-colors.md)

## 대표 도트를 유지하며 3연타와 6연타를 제작했다

![베기 두 번과 찌르기 연격](../assets/2026-12-27-camp-guardian-roden-sword-combo-sprite.gif)

첫 요청 40장 중 24장을 선별해 1.19초 연격 시트를 만들었다. 192픽셀 입력 캔버스, 구독 4회분을 사용했다.

![무기별 액션 제작과 제출 전 검사](../assets/2026-12-27-camp-guardian-pixellab-action-weapon-workflow.png)

액션과 메타데이터 정리 스킬 이름을 호출 ID로 맞추고 무기별 설계부터 비용 확인·선별·재생 검증까지 8단계로 정리했다. 정상 요청 7건과 오류 9건을 오프라인으로 검사했다. 메타데이터 정리는 이번 출력 범위에서 픽셀·재생 및 스트림을 보존하며, 기존 파일을 일괄 변경하지 않는다.

![앞으로 내딛는 세 타격](../assets/2026-12-27-camp-guardian-roden-advancing-combo.gif)

256픽셀 입력의 40장 중 28장을 골라 1.32초로 만들고, 미리보기에 누적 24·52·90픽셀 이동을 적용했다. 첫 타는 요청한 방패 공격 대신 찌르기에 가깝다. 구독 6회분을 사용했다.

![편집 전 40장 생성 결과](../assets/2026-12-27-camp-guardian-roden-six-hit-40-raw.gif)

새 요청 한 건(6회분)은 여덟 타처럼 반복되고 33번 프레임이 깨졌다.

![선별한 40칸의 6연타](../assets/2026-12-27-camp-guardian-roden-six-hit-40.gif)

39장으로 40칸을 채워 1.51초로 재편집했다. 미리보기에만 100픽셀 전진을 적용했다. 남은 검광 끊김과 방패 가림은 확인했으며 세 연격 모두 게임 슬롯·이동·판정은 바꾸지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-sword-combo-sprite.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-pixellab-action-gen-clean-metadata.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-pixellab-action-weapon-workflow.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-advancing-combo.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-six-hit-40.md)

## 검방병 체형과 방랑기사 복장 시안

![귀면 검사 체형을 참고한 검방병](../assets/2026-12-27-camp-guardian-roden-proportion-study.png)

귀면 검사 자세를 기준으로 96픽셀 정지 후보를 만든 뒤 검과 방패를 든 직립 128픽셀 체형을 비교했다.

![어깨와 다리 폭을 조정한 A·B안](../assets/2026-12-27-camp-guardian-roden-armor-fit-128.png)

기존 5등신에서 약 6등신으로 조정했다. 같은 발 기준선 Y119와 높이 112픽셀에서 어깨 폭 47→39, 종아리 폭 16→12인 B안을 추천했다.

![가느다란 검 가드와 남색 방패](../assets/2026-12-27-camp-guardian-roden-128-sword-shield.png)

장난감처럼 보이던 두꺼운 가드와 넓은 방패 테두리를 줄였다. 74×112픽셀의 기반 체형은 유지했다.

![청록 후드와 적갈색 망토 비교](../assets/2026-12-27-camp-guardian-wandering-knight-poncho.png)

주인공 후보 B안의 정체를 감추는 청록 판초와 투구가 보이는 적갈색 망토를 따로 그렸다. 겉옷을 벗는 동작은 만들지 않았다.

![기본 복장의 가죽띠와 붉은 목도리](../assets/2026-12-27-camp-guardian-roden-base-leather-cloth.png)

망토 없는 기본 복장도 가죽과 빛바랜 붉은 천으로 비교했다. 후보만 저장했고 대표 도트 및 기존 모션을 교체하지 않았다. PixelLab을 사용하지 않은 정지 시안이다. 마지막 Windows 게임 테스트 141건 통과·6건 제외, 바이너리 빌드 성공이나 엔진 검사는 530건 통과·9건 실패·29건 제외였다. 실제 게임 표시와 재생은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-proportion-study.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-standing-128.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-armor-fit-128.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-128-sword-shield.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-wandering-knight-poncho.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-roden-base-leather-cloth.md)

## 빌드 캐시와 테스트 결과물을 정리했다

![정리 전후 파일 합계와 해시](../assets/2026-12-27-camp-guardian-build-output-cleanup.png)

33,090개를 제거해 파일 크기 합계 38.97→12.43GiB, 26.54GiB를 줄였다. 보존 대상 23,297개 경로와 내용 해시가 일치했다. 하드 링크 때문에 실제 디스크 확보량과는 다를 수 있다. 이 정리 작업에서는 재빌드하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-27-build-output-cleanup.md)

#캠프-가디언 #전장 #검방병 #도트 #연격 #주인공 #캐시
