---
title: 원화 기반 모션 생성과 도트화를 통합하고 기사단·리깅·라이브러리를 검수했다
date: 2027-01-01T23:59:00+09:00
project: runekra-motion-studio
---

## 금일 주요 작업

**작은 도트의 배율과 공통 후처리를 비교한 뒤, 원화로 움직임을 만들고 배경 정리와 도트 축소를 이어서 처리하는 경로를 기본으로 연결했다. 기사단 모션과 원화의 색·체격을 검수하고 리깅 회전과 파일 관리 기능을 추가했다.**

## 적 72종과 기사단 동작 검수

![72종 최종 편성의 선별 프레임과 타격 시점](../assets/2027-01-01-runekra-motion-studio-enemy-sets-final.png)

전날의 적 제작을 이어 72종의 기본·공격·고유 기술 792개를 선별했다. 총 21,750장, 편집상 타격 시점 553개, 약 1,792.8초였다. 무기 방향은 원화부터 11종을 다시 잡았고 석궁은 근접 두 타 뒤 마지막 화살을 발사하도록 편집했다. 보관본까지 990동작의 경계를 검사했고 보류한 일곱 종은 제외했다.

![발 기준을 맞춘 체급 비교의 검증 결과](../assets/2027-01-01-runekra-motion-studio-sprite-lineup-72.png)

기준 검방병을 매 행에 세워 적 72종의 원본 도트를 비교했다. 실제 게임 내 배율이나 이동·피해 판정은 확인하지 않았다.

![초기 기사 네 명의 44개 동작 비교 수치](../assets/2027-01-01-runekra-motion-studio-imperial-knights-motion.png)

초기 기사 네 명은 이전 영상을 찾지 못해 44개 동작을 비교용으로 다시 생성했다. 일부 무기와 방패의 형태 변화가 남았으며 이후 저장 자료 정리로 이전 영상은 남아 있다고 단정할 수 없다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-enemy-sets-final.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-lineup-72.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-imperial-knights-motion.md)

## 색 수보다 원화와 배경 정리의 영향 분리

![기준 검방병과 적 72종의 밝기 분포](../assets/2027-01-01-runekra-motion-studio-sprite-tone-check.png)

기준 도트의 평균 밝기는 32색으로 제한해도 121.9에서 122.0이었다. 적의 원화와 도트 평균 밝기 중앙값은 67.4와 67.7이었다. 원화의 재질과 반사광이 주요 차이로 관찰됐다. 두 기사에 윤곽을 고정한 색 보정과 새 원화를 도트화한 시안을 비교했으나 모션 일관성은 확인하지 않았다.

![팔레트 변환 전후 투명도 비교](../assets/2027-01-01-runekra-motion-studio-knight-palette-diagnosis.png)

2,074장을 32색에서 16색으로 바꿔도 알파는 바뀌지 않았다. 비교 영상의 가는 창대는 별도 배경 제거에서 사라졌고 다른 장면의 창은 생성 원본에서 이미 손과 떨어졌다. 가는 선·명암 정리를 시험한 버전은 2,328장에서 일부 수치가 개선됐지만 이후 되돌렸다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-tone-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-tone-pilot.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-palette-diagnosis.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-stroke-shading-cleanup.md)

## 생성 기록 정리와 비용 환산

![12월 31일부터의 생성 자료 용량 분포](../assets/2027-01-01-runekra-motion-studio-motion-storage.png)

측정 시점 91,304개 파일의 크기 합계는 32.79GiB였다. 압축본과 풀어 둔 파일을 각각 계산한 값이며 실제 확보 용량은 아니다. 보존 대상으로 지정한 486개 파일은 유지하고 나머지 대상 90,818개와 빈 폴더 2,434개를 정리했다.

![상태 표시줄에 누적 추정 사용량 표시](../assets/2027-01-01-runekra-motion-studio-motion-usage-bar.png)

PixelLab 40장당 6회분 모델로 적 제작 요청 876건·58,712장을 분할 환산하면 11,082회분, 약 53.19달러였다. 기록에서 확인한 누적 1,265건·87,457장에 같은 가정을 적용해 16,386회분, 약 78.65달러를 하단에 표시했다. 실제 결제액이나 절약액이 아니다. 결과 삭제 후에도 집계를 유지하고 실패·취소와 별도 생성 유형은 제외했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-motion-storage.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-motion-output-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-enemy-pixminimax-estimate.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-motion-usage-bar.md)

## 8색 검방병과 공통 후처리 복원

![128픽셀 검방병의 명암 단순화 전후](../assets/2027-01-01-runekra-motion-studio-knight-34b-flat-sprite-result-1.png)

같은 112픽셀 높이와 66픽셀 폭의 대표 도트에서 명암을 단순화했다. 몸과 장비 형태도 달라져 색 수만의 비교는 아니다.

![기존 도트와 8색 도트의 방패 3연격](../assets/2027-01-01-runekra-motion-studio-knight-shield-combo-palette-result-1.gif)

같은 시드로 각각 107장을 생성해 20개의 자세를 골라 검날과 효과를 보완한 30장 편집본을 만들었다. 두 결과의 2.18초 길이와 0.29·0.67·1.53초 타격 시점은 유지했다.

![12월 31일 공통 필터의 재현 검사](../assets/2027-01-01-runekra-motion-studio-restore-hood-frame-cleanup.png)

단순화 도트에서 팔레트 매핑에 따른 순간 색 변화가 커졌다. 새 색 안정화 기능은 일부 안정 영역에서는 개선됐지만, 사용자 선택으로 별도 가는 선 복구와 추가 명암·이전색 재사용을 제거하고 후드 작업 당시 공통 처리를 복원했다. 같은 입력 411장과 세 영상 321장이 해당 기준과 일치했다. 기존 후드 완성본에는 수작업 기준 자세 8장이 별도로 들어가 자동 처리만 비교해서는 같은 결과를 얻을 수 없다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-34b-flat-sprite.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-shield-combo-palette.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-frame-color-instability.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-motion-palette-stability.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-restore-hood-frame-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hood-era-render-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hood-keypose-vs-common.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-34b-redraw-review.md)

## 원화에서 장식과 명암을 추적해 자동 복원

![기준 자세 및 부위별 추적 설정](../assets/2027-01-01-runekra-motion-studio-sprite-pose-tracking-ui.png)

비슷한 연속 자세에서 대표 프레임을 자동 선택하고 부분 이동을 추정하도록 했다. 타격·잠금·직접 수정은 제외한다. 로컬 장식 위치 시험은 217장이 기존 좌표 2픽셀 이내였으나 같은 영상에서 기준을 정한 실험이며 다른 캐릭터에는 일반화하지 않았다.

![검방병과 후드 점프의 원화 기반 복원 비교](../assets/2027-01-01-runekra-motion-studio-sprite-reference-restoration-result-1.gif)

원화와 프레임 사이의 무늬를 맞추고 기준 자세의 색면을 다른 자세에 옮기는 옵션을 추가했다. 원화와 공통 팔레트·추적 등을 사용하는 새 영상에 적용하며 기존 파일은 명시적으로 적용할 때만 바뀐다. 검방병 32색의 순간 색 복귀가 2,141→906회로 줄었으나 후드 달리기 강한 변화는 초기 복원에서 3,117→3,497회로 늘었다. 원본에 없는 검과 실루엣은 복원하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-pose-tracking.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-local-reference-repair-study.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-reference-restoration.md)

## 장식 위치와 윤곽 잔점의 단계별 보정

![44~46프레임 및 전체 달리기의 비교 수치](../assets/2027-01-01-runekra-motion-studio-ornament-motion-and-edge-votes.png)

원화 복원 뒤 주변 불투명 색을 비교하고 앞뒤 두 장씩 다섯 장에서 부위 움직임을 확인했다. 머리 주변 강한 색 변화가 3,497→2,896→2,560회로 줄고 45번째 프레임은 256→20회가 됐다. 정상 움직임을 포함한 수치이며 일부 구간은 증가했다.

![후드 달리기 외곽선 보정 비교](../assets/2027-01-01-runekra-motion-studio-silhouette-stroke-review-result-1.gif)

붙은 같은 색 잔점은 조각 단위로 검사하고 밝은 외곽점은 주변의 연속된 선과 시간상 이동을 확인했다. 직접 분류한 17곳 중 잔점 12곳은 자동으로 보정하고 나머지 5곳은 유지했다. 마지막 프레임은 시간 비교를 하지 않았다.

![검방병과 후드의 보정 위치](../assets/2027-01-01-runekra-motion-studio-edge-motion-comparison-result-1.png)

후드와 검방병 15편, 1,778프레임 중 153장·186픽셀이 달라졌다. 전체 강한 색 변화는 50,474→50,467회로 감소 폭이 제한적이었다. 다른 네 캐릭터 140장 중 15장·19픽셀도 비교했고 가는 명암이나 의도한 장식을 보존했는지 판단은 남았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-restored-neighbor-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-ornament-motion-and-edge-votes.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-connected-speck-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-pale-edge-pixels.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-silhouette-stroke-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-edge-motion-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-other-character-comparison.md)

## 입력 배율 조정과 원화 모션 기본 경로

![2배 입력과 기존 입력의 3연격 비교](../assets/2027-01-01-runekra-motion-studio-sprite-input-scale-impact-result-1.gif)

같은 시드의 7건에서 작은 도트를 최근접 2배로 확대하고 실제 장비만 명시한 입력을 비교했다. 일부 정지 자세와 검의 선명도가 나아졌으나 방패의 위치 및 문양 변화가 남았다. 내장 일반 영상에서 긴 변 160px 이하의 작은 도트는 2배 입력과 공격 여백을 기본으로 했다. 리깅·8방향·사용자 지정 노드·기존 대기열은 제외했다.

![도트화 순서를 달리한 공통 32색 비교](../assets/2027-01-01-runekra-motion-studio-motion-art-first-experiment-result-3.gif)

한 캐릭터의 4조건에서는 384px 원화에서 몸통 회전이 잘 읽혔다. 256px 원화도 배경 제거·축소 단계에서 검날이 일부 사라졌다. 단일 시드의 비교다.

![원화 영상 생성과 축소의 통합 설정](../assets/2027-01-01-runekra-motion-studio-artwork-motion-default.png)

원화가 연결된 도트나 160px보다 큰 원화에는 원화로 영상 생성→영상 해상도에서 배경 제거→동일 비율·기준점을 적용한 도트화를 기본으로 연결했다. 작은 미연결 도트는 이전 경로를 유지한다. 팔레트·잔점 등 추가 보정은 원화 경로의 기본값에서 껐다. 기존 영상 12개 757장을 재사용했고 발 기준을 맞춘 11편 650장의 보이는 픽셀은 이전 자동 처리와 일치했다. 대기 107장은 기존 별도 편집과 차이가 남았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-input-scale-impact.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-sprite-video-defaults.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-motion-art-first-experiment.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-artwork-motion-default.md)

## 망토 시안 중단과 기사단 모션 검수

![중력 방향으로 정리한 망토 시안](../assets/2027-01-01-runekra-motion-studio-34b-cloak-drape-result-1.png)

붉은 깃과 검보라 망토를 추가하고 정지 자세의 최대 망토 폭을 78→65픽셀로 정리했다. 대기와 피격 영상에서는 입김과 망토 변형이 발생했다. 비교를 중단하고 깃이 없는 기존 8색 도트를 기본형으로 보존했다.

![기사단 네 명의 8색 변환 전후](../assets/2027-01-01-runekra-motion-studio-imperial-palette-gate-idle-result-1.png)

네 기사의 정지 도트를 같은 여덟 색으로 맞췄다. 성문지기 원화 대기에서 입김을 제외하고 48~84프레임을 양방향으로 연결해 3초 반복을 만들었다.

![기준 도트 크기로 맞춘 성문지기 대기](../assets/2027-01-01-runekra-motion-studio-gate-idle-native-size-result-1.gif)

성문지기는 128×128에 인물 높이 111픽셀과 발 여백을 맞췄다. 신규 11개 동작을 합쳐 12종에서 자세·시간·발 기준을 편집했다.

![자동 처리와 수동 편집된 찌르기·피격](../assets/2027-01-01-runekra-motion-studio-gatekeeper-automatic-vs-selected-result-1.gif)

자동 출력 757장, 완성본의 원본과 연결된 380개 자세를 대조했다. 별도 자동본과 287장은 같았고 93장은 위치·검날 등 차이가 있었다. 거의 투명한 녹색 4픽셀 때문에 배경 전용 처리 일부가 건너뛰는 원인을 확인했으며 이 비교에서는 코드를 변경하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-34b-resting-cloak.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-34b-cloak-drape.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-34b-cloak-motion-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-baseline-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-imperial-palette-gate-idle.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-gate-idle-native-size.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-gatekeeper-motions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-gatekeeper-automatic-vs-selected.md)

## 기사단 톤의 원화로 실제 공격과 주인공 16종 재생성

![검과 창 공격의 원화 기반 자동 출력](../assets/2027-01-01-runekra-motion-studio-knight-attack-artwork-batch-result-1.gif)

통합 경로로 실제 7건, 392장을 생성했다. 넓은 캔버스에서도 창의 흰 효과 분리와 칼날·광원 잘림이 남았다. 초기 원화를 쓴 주인공은 기사단 톤 시안으로 교체해 두 크기의 횡베기를 다시 생성했다.

![검방병 동작 16종 및 시트 검증 도표](../assets/2027-01-01-runekra-motion-studio-hero-knight-motion-set.png)

이동·피격·방어·공격·연격·쓰러짐과 일어나기 16종, 자동 출력 시트 1,066칸을 검증했다. 프레임을 직접 고르거나 덧그리지 않았으며 완료된 시안 중 본편을 선택했다. 15종은 경계에 닿지 않았지만 연격의 효과와 검끝 일부는 위쪽 경계에 닿았다. 달리기 반복 경계, 일어나기 방패 폭과 양손 무기 기본 표기가 남았고 게임 적용은 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-attack-artwork-batch.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-tone-correction.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-knight-motion-set.md)

## 리깅의 조작점과 가슴·골반 회전

![원화 표시를 끈 상태에서 관절 추출 확인](../assets/2027-01-01-runekra-motion-studio-rig-extraction.png)

한 장 및 영상에 배경 제거·공통 팔레트 처리를 연결했다. 기존 40장 재처리를 통해 픽셀과 원본 보존을 확인했고, 별도 원화 추출로 관절 18개를 얻었다. 실제 한 장 생성 원본부터 방패와 한쪽 발이 사라진 사례가 남았다.

![머리 점으로 얼굴의 다섯 관절 이동](../assets/2027-01-01-runekra-motion-studio-rig-head.gif)

머리 조작점 하나에서 눈·귀·코 다섯 점을 함께 이동시킨다. 표시점 14개와 생성용 관절 18개를 구분했다. 자세를 미리 가늠하는 실루엣은 출력 결과에 포함되지 않는다.

![가슴과 골반을 독립적으로 회전하는 실루엣](../assets/2027-01-01-runekra-motion-studio-rig-rotation.gif)

가슴과 골반을 세로축 기준 각각 ±180도로 회전해 깊이를 추정한 뼈대와 실루엣을 2차원에 투영했다. 170→−170도는 등쪽을 지나는 짧은 경로로 보간한다. 22프레임의 입력 관절과 저장·복원을 확인했으나 새 GPU 결과가 지정 각도를 따르는지는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-rig-processing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-rig-extraction.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-rig-head.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-rig-silhouette.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-rig-rotation.md)

## 원화 라이브러리의 비교·등록·표시 이름

![작업 중인 영상 옆의 원화 미리보기](../assets/2027-01-01-runekra-motion-studio-library-preview-clip.png)

파일을 한 번 선택하면 비어 있는 화면 또는 작업 중 왼쪽 아래에 미리 보인다. 기존 재생과 편집을 유지하며 두 번 클릭 또는 Enter로 연다.

![영상 입력에서 확인된 고해상도 원화 다섯 장](../assets/2027-01-01-runekra-motion-studio-knight-video-originals-preview-1.png)

처음 18장의 목록을 백업하고 주인공과 하급·상급 기사 네 명을 남겼다. 8색 대표 도트와 당시 영상 입력 원화를 구분하고, 기사 네 장을 고해상도 입력 원화로 교체했다. 다섯 경로의 영상 입력 일치를 확인했다.

![파일 메뉴에서 작업 파일만 추가](../assets/2027-01-01-runekra-motion-studio-library-drop-menu.png)

기존 ＋·우클릭·Insert 등록에 이어 왼쪽 라이브러리로 여러 파일을 끌어 놓아 개별 항목으로 추가하고 상단 메뉴에서도 추가하도록 했다. 가운데에 여러 장을 놓는 기존 연속 프레임 열기는 유지했다. 테스트 이벤트로 일반/비공개 창의 분리와 미저장 상태 유지 확인.

![F2 이름 변경 입력창과 목록 갱신](../assets/2027-01-01-runekra-motion-studio-library-rename.gif)

라이브러리의 파일 및 생성 기록 표시 이름을 F2 또는 우클릭으로 변경하고 양쪽 이름으로 검색하거나 복원하도록 했다. 원본 경로와 설정은 유지한다. Qt 오프스크린 검증과 재시작에서 이름 저장을 확인했다. 이 변경은 당시 작업 브랜치 푸시까지이며 기본 브랜치 반영 및 실제 사용 중인 창 조작은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-library-preview.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-video-library-five.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-library-add-png.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-library-context-menu.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-input-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-video-originals.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-library-drop-menu.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-library-rename.md)

## 기사단의 부위별 색과 주인공 체형·면갑 시안

![창기사 두 명의 부위별 색 보정 후 기사단](../assets/2027-01-01-runekra-motion-studio-knight-pair-match-result-1.png)

같은 등급의 검방 기사에 창기사의 흉갑·정강이·붉은 천 색을 맞췄다. 표본의 하급 흉갑 밝기 108.7→97.0, 상급 흉갑 160.2→151.4, 상급 망토 41.4→27.9. 알파는 그대로였고 결과는 별도 시안으로 저장했다.

![사슬갑옷과 겹판 흉갑 전신 시안](../assets/2027-01-01-runekra-motion-studio-hero-body-pair-result-1.png)

좁은 눈틈과 각진 면갑 두 안, 몸체 두 안을 비교했다. 이후 기존 34B 장비를 유지하는 방향으로 어깨와 사지를 조정했다. 어깨 폭은 354→330픽셀, 팔뚝 99→88픽셀로 조정했다.

![좁은 눈틈과 각진 면갑의 클로즈 헬름](../assets/2027-01-01-runekra-motion-studio-hero-angular-helm-result-1.png)

투구 상부 두 줄을 제거해 본 뒤 새로운 면갑과 통풍구를 적용했다. 몸체와 무기는 유지했다. 이 날 마지막 투구 시안은 별도 파일이며, 라이브러리 및 영상·게임에 최종 반영됐다고 볼 수 없다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-pair-tones.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-knight-pair-match.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-helm-pair.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-body-pair.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-original-fit.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-plain-dome.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-hero-angular-helm.md)

## 거인족 성문 파쇄자의 돌진 연격 비교

![검방병과 성문 파쇄자의 체격 비교](../assets/2027-01-01-runekra-motion-studio-giant-height-result-1.png)

같은 바닥선에서 검방병 440픽셀, 거인족 726픽셀로 표시해 1.65배 체격을 비교했다. 실제 게임 배율은 아니다.

![전진과 마무리 내려찍기 시안](../assets/2027-01-01-runekra-motion-studio-giant-combo-result-1.gif)

공성 망치 돌진 연격을 두 버전으로 생성했다. 2안은 전진하고 97프레임 무렵 내려찍는다. 각각 107장, 24fps, 4.458초로 경계 접촉은 없지만 빠른 회전에서 망치 머리가 달라졌다. 픽셀 평균 가로 좌표 변화량은 발 이동 거리가 아니며 실제 이동과 타격 판정은 미설정이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-giant-height.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2027-01-01-giant-combo.md)

#루네크라-픽셀-스튜디오 #도트애니메이션 #원화 #모션생성 #공통후처리 #팔레트 #리깅 #라이브러리 #기사단 #검수
