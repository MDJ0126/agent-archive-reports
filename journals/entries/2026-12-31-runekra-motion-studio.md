---
title: 도트 모션의 색과 타격을 검수하고 8방향 이미지·리깅 생성으로 확장했다
date: 2026-12-31T23:59:00+09:00
project: runekra-motion-studio
---

## 금일 주요 작업

**원화 픽셀을 유지하도록 영상 생성과 후처리를 조정하고 기존 연격의 타격 전후 자세 및 적 모션을 선별했다. 영상·사운드·도트화에 더해 방향별 정적 이미지와 관절 가이드 생성까지 연결하고 공용 대기열과 저장 흐름을 정리했다.**

## 노드 편집기와 공용 생성 설정

![핀에서 끌어 호환 노드를 추가하고 실행 취소하는 검증](../assets/2026-12-31-runekra-motion-studio-wire-connect.gif)

영상·사운드의 노드를 16픽셀 격자로 끌어 옮기고 정렬·복제·핀 연결 해제·실행 취소를 지원했다. 핀에서 빈 곳으로 선을 끌면 타입에 맞는 노드를 검색하고 연결한다. 취소하면 기존 연결을 보존한다.

![전체 프리셋과 연결된 후처리 노드](../assets/2026-12-31-runekra-motion-studio-generation-dock-nodes.png)

생성 모델과 후처리를 하나의 전체 프리셋으로 관리하고 자동 시드와 직접 입력을 구분했다. 단일 프리셋으로 단계별 설정을 복원할 수 있게 했다.

![저장 노드의 출력 핀과 속성](../assets/2026-12-31-runekra-motion-studio-comfy-save-ports.png)

설치된 ComfyUI와 대조해 SaveImage·SaveWEBM의 IMAGE, SaveVideo의 VIDEO 출력을 복구했다. 11개 구성의 노드와 형식을 점검했다. 가상 화면과 로컬 CPU 확인이며 새 GPU 실행 검증은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-comfy-save-ports.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-node-editing-seek-history.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-generation-postprocess.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-node-menu-and-pins.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-generation-dock-nodes.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-wire-node-picker.md)

## 공용 라이브러리와 편집·생성 대기열

![원화·원문·영문과 실행 버튼 배치](../assets/2026-12-31-runekra-motion-studio-unified-generation-docks-video.png)

영상·사운드·원화 도트화의 작업 순서와 생성 도구를 통일했다. 공용 라이브러리에는 파일과 생성 기록, 프리셋에는 다중 선택과 폴더 이동을 마련했다. 원화·언어별 요청·생성 버튼을 같은 방식으로 배치하고 기록을 다시 선택해 기존 결과를 연다.

![영상과 사운드의 공용 대기열 모의 화면](../assets/2026-12-31-runekra-motion-studio-automatic-generation-queue-jobs.png)

생성 중 영상과 사운드를 등록하면 설정과 시드를 보존해 순차 실행한다. 모의 작업 7건에서 취소·실패 뒤에도 후속 작업을 수행했다. 사운드 대기 요청은 창의 메모리에 보관되며 실제 혼합 GPU 실행과 유료 대여는 확인하지 않았다.

![원화 도트화 생성 기록](../assets/2026-12-31-runekra-motion-studio-dot-generation-history.png)

원화 도트화 결과를 자체 생성 기록에 보관하고 네 작업 탭에서 공통 새 작업 버튼을 사용한다. 중복 실행을 막고 기존 창을 복원한다. 생성 기록의 로딩·취소와 알림을 정리했다.

![확대한 미리보기 화면 이동 검증](../assets/2026-12-31-runekra-motion-studio-video-preview-left-drag.gif)

영상 탐색과 재생·일시 정지, 휠 확대 및 왼쪽 드래그 이동을 지원했다. 가상 화면의 확대 배율에서 동작을 확인했으며 물리 입력 검증과 구분했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-library-docks.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-generation-model-menu.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-unified-generation-docks.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-library-tree-reference.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dot-generation-history.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-workspace-order.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-library-video-playback.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-automatic-generation-queue.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-preset-delete-video-start.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-transport.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-preset-add-label.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-shared-dock-headers.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-studio-single-instance.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-sound-tab-home-gem.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-history-loading.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-history-toast.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-editor-menu-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-new-workspace.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-new-workspace-label.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-toolbar-spacing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-preview-controls.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-preview-left-drag.md)

## 원본 도트 크기와 공통 팔레트 기본값

![원화 자동 확대 및 결과 축소 제거 설정](../assets/2026-12-31-runekra-motion-studio-native-video-scale.png)

투명 원화의 크기를 유지한 채 영상 해상도를 선택한다. 기존 자동 확대와 결과 재축소를 제거했다. 기준 128×128 원화의 실제 영역 107×109픽셀을 512×512 및 640×480에 그대로 배치하고, 저장한 기존 90장도 원본과 대조했다.

![입력 여백과 실제 생성물 오른쪽 경계 측정](../assets/2026-12-31-runekra-motion-studio-dash-frame-boundary.png)

기존 검격의 잘림은 생성 원본에서 이미 화면 경계를 넘은 결과였다. 512×512 원본 크기 배치로 오른쪽 여백은 194→326픽셀이 됐으나 동작 중 모든 효과가 경계 안에 머문다는 보장은 아니다.

![영상 공통 팔레트의 색상 제한](../assets/2026-12-31-runekra-motion-studio-dot-palette-step-video.png)

배경색·녹색 번짐·고립점 정리와 원화 기준 최대 32색을 새 영상에 기본 적용한다. 저장된 프리셋의 선택을 보존하며 팔레트 목표와 원화 도트화의 색상 제한을 나눴다. 고립된 한 픽셀의 의도된 불꽃도 제거될 수 있다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dot-edges.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-palette-targets.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-reference-palette-default.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dash-frame-boundary.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-native-video-scale.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dot-palette-step.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-video-palette-background-defaults.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-isolated-pixel-default.md)

## 팔레트와 VAE의 떨림 원인 분리

![참고 영상에서 추출한 대표색 비교](../assets/2026-12-31-runekra-motion-studio-hood-reference-palette.svg)

참고 영상 18장에서 캐릭터의 30색을 추출하고 기존 737프레임에 적용했다. 해당 영상으로 원래 제작자의 팔레트를 확정할 수는 없고, 12·16·32색과 윤곽 정리도 비교했다.

![정지 원화 반복과 실제 영상의 프레임 변화 시점](../assets/2026-12-31-runekra-motion-studio-h3-static-control.png)

동일 시드 512 해상도와 녹색 경계, 배경 제거 이후에도 남는 떨림을 분리했다. 정지 원화 90장을 VAE에만 넣어 복원했는데 첫 22프레임의 변화 시점과 실제 영상 간 상관계수는 0.982였다. 픽셀 일치율이나 생성 모델 전체의 원인별 비율은 아니다.

![32색 정지 영역 고정과 움직임 추적 비교](../assets/2026-12-31-runekra-motion-studio-hood-tracking-32.png)

정지 영역 고정으로 대조군의 변화 건수 2,133→82, 공격 중 같은 좌표의 일시 색 반전 1,258→976을 확인했다. 서로 다른 측정이며 회전 중 장식 형태 변화는 남았다. 모델 학습을 수행하지 않았고 추가 입력 조사와 실제 자세 제어는 뒤의 리깅 작업으로 이어졌다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-reference-palette.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-outline-12.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dash-512-seed-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-green-edge-analysis.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-edge-flicker-study.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dash-cleanup-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-pixel-clusters.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-16-32.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-static-control.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-tracking-32.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-character-guides-local.md)

## 윤곽 잔점 정리와 기준 자세 보정

![13개 모션의 자동 잔점 정리 전후](../assets/2026-12-31-runekra-motion-studio-hood-motions-auto-comparison.png)

윤곽에 붙은 색 점과 밝은 점 묶음을 이웃 불투명 색으로 보정하고, 투명 틈과 의도된 검광을 보호하는 조건을 더했다. 동일 팔레트에서 주변 여덟 칸에 같은 색이 없는 점은 6,683→5,280개였다. 13개 모션 1,547프레임에서 11,269픽셀이 달라졌으나 변화량은 화질 점수가 아니다.

![기준 자세로 세 모션의 장식과 외곽 보정](../assets/2026-12-31-runekra-motion-studio-hood-keypose-transfer.png)

적극적인 시간 보정은 오히려 변화량이 커지는 사례가 있었다. 선택적으로 보정하고 손으로 정리한 기준 자세 8장을 대기·달리기·공격에 대응했다.

![대기·달리기·공격 비교본 재생 및 프레임 검증](../assets/2026-12-31-runekra-motion-studio-hood-final-comparison.png)

세 모션을 각각 90장으로 비교한 270프레임·11.25초의 결과를 내보냈다. 공개 자료는 측정 도표이고 원화 및 완성 영상은 로컬에 보관했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-sprite-contour-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-ornament.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-automatic-edge-flecks.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-motions-auto-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-pixel-motion-stability-trial.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-keypose-transfer.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-neighbor-color-cleanup.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-palette-tone-flecks.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-transparent-gap-guard.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-general-edge-contrast.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-pale-edge-groups.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-final-comparison.md)

## 동작 타이밍을 보존한 수동 검수와 연격

![기존 공격 영상의 타격 전후 자세 보존 수](../assets/2026-12-31-runekra-motion-studio-grounded-combo-selection.png)

기존 공격 영상 8개를 각각 16장으로 선별할 때 타격 직전·직후 자세 32장 중 기존 13장, 변경 후 32장을 보존했다. 전용 3연격 프리셋과 경고는 이후 제거하고 일반 새 요청에 발 접지·무게 이동·반동과 회복 지시를 적용했다. 직접 수정한 영문과 저장한 시드를 재사용할 때는 문장을 변경하지 않는다.

![방패 연격의 62장과 30장 타이밍](../assets/2026-12-31-runekra-motion-studio-30-frame-combo-timing.png)

원화 크기 돌진·두 번 횡베기와 내려찍기, 방패 타격→찌르기→내려찍기 사례를 검토했다. 방패 연격을 62장 3.31초에서 30장 2.18초로 수동 선별하고 준비 0.4초를 유지했다. 0.29·0.67·1.53초 편집기 표시를 배치했다.

![준비 자세와 타격 사이의 이펙트 배치](../assets/2026-12-31-runekra-motion-studio-combo-effects-between-poses.png)

같은 길이와 표시에서 서로 다른 몸 자세 29장을 20장으로 줄이고 9장을 효과 전용으로 구성했다. 화면의 접촉과 효과를 비교할 수 있으나 실제 게임의 타격 판정, 입력 반응과 이펙트 결합은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-grounded-combo-selection.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-motion-draft-guidance.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-motion-comparison-notes.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-single-model-native-sprite.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-native-horizontal-double-slash.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-shield-bash-thrust-slam.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-30-frame-combo-timing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-combo-effects-between-poses.md)

## 로컬 참고 파일 분석과 4B 모델 통합

![참고 PNG·GIF·영상으로 요청문 작성](../assets/2026-12-31-runekra-motion-studio-local-reference-prompt.png)

PNG·GIF·MP4 한 개에서 최대 16장 표본을 분석해 요청문 초안을 생성하고 직접 복사·수정한다. 참고 파일을 생성 입력으로 자동 전송하거나 기록에 붙이지 않는다.

![참고 이미지 첫 분석의 Vulkan·CUDA 시간 비교](../assets/2026-12-31-runekra-motion-studio-vision-cold-start.png)

로컬 RTX 4070 Ti SUPER에서 같은 PNG의 첫 분석이 Vulkan 51.73초에서 CUDA 3.62초로 줄어든 사례를 확인했다.

![통합 모델로 번역과 참고 파일 분석](../assets/2026-12-31-runekra-motion-studio-unified-4b-translation.png)

별도 8B 번역의 CUDA 비교 후 Qwen3-VL 4B를 번역·시각 분석에 통합했다. 최초 번역 2.50초, 이후 0.18초는 시각 분석을 제외한 측정이다. 8B 전용 파일 약 4.68GiB를 정리하고 공유 데이터는 유지했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-local-reference-prompt.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-reference-gpu-timing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-reference-model-reuse.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-vision-cold-start.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-translation-cuda-shared-model.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-unified-4b-translation.md)

## 8방향 작업 화면과 원화 크기 보존

![회전 영상의 방향별 후보 선택](../assets/2026-12-31-runekra-motion-studio-h3-directions-workspace-review.png)

회전 영상에서 각 방향의 구간을 골라 여덟 장을 추출하는 작업을 추가했다. 30도·45도 카메라 고도 요청을 시험했다. 45도 시험에서 124장 중 107장을 선별에 사용하고 8장 비교본을 구성했다. 각도의 정확한 계측이나 모든 방향의 애니메이션은 아니다. 뒤편 장비·방패 문양이 바뀌는 한계도 남았다.

![원본 크기와 미리보기 배율 분리](../assets/2026-12-31-runekra-motion-studio-directions-native-scale-view1.png)

원화 방향 자동 판별과 프리셋·선택 저장을 추가한 뒤 미리보기와 출력 배율을 분리했다. 검방병의 투명 영역 55×99픽셀을 1배와 3배에서 동일하게 유지했다. 64픽셀 칸에서는 28×50으로 작아진다. 이 회전 영상 중심 구성은 이후 방향별 이미지 생성 중심으로 바뀌었다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-dot-character-eight-directions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-knight-eight-views.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-directions-workspace.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-directions-selection.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-directions-inline-controls.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-directions-auto-facing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-directions-front-default.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-directions-scale-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-directions-native-scale.md)

## H3 Image의 방향별 생성과 선택 재생성

![검수한 칸 잠금과 방향별 생성 화면](../assets/2026-12-31-runekra-motion-studio-eight-image-ui.png)

기존 회전 영상 대신 H3 Image로 한 방향씩 만드는 방식을 기본으로 바꿨다. 검방병 여덟 장과 뒤 방향 재시도를 검토하고 잠금·선택 재생성·빈 칸 채우기를 지원했다. 실제 두 장 재생성 약 40초, 선택하지 않은 여섯 PNG는 그대로 유지됐다.

![두건 원화의 첫 8방향 크기 측정](../assets/2026-12-31-runekra-motion-studio-hood-8-test.png)

원화 방향 설정과 칸별 재생 바를 제거하고 정적 방향 화면에 맞게 정리했다. 두건 첫 묶음은 108.4초에 8장을 생성했다. 모두 두건과 등불을 유지했으나 후면에서 눈과 머리 방향이 어색한 경우가 남았다.

![128픽셀 칸과 투명 시트 후처리 검증](../assets/2026-12-31-runekra-motion-studio-hood-postcheck.png)

저장된 1024픽셀 원본에 당시 후처리를 재실행한 128×128 결과와 512×256 투명 시트의 보이는 색·투명도가 일치했다. 여덟 장은 공통 48색, 단일 고립점 0개였다. 선택 재생성은 새로 만든 방향끼리만 팔레트를 추출하므로 전체 색 일치는 별도 검수 대상이다. 당일 리깅 기본 후처리와 영상의 기본 32색은 서로 달랐다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-image-eight-views.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-eight-image-ui.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-static-views.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-8-test.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-hood-postcheck.md)

## 리깅 자세 입력과 영상·한 장 생성 분리

![리그의 관절·부품 데이터와 편집기 가져오기 비교](../assets/2026-12-31-runekra-motion-studio-rig2d-review.png)

기존 Rig2D 부품·키프레임을 가져오면 평면 프레임으로 읽히는 문제를 확인했다. 엔진 예시 리그의 자체 저장·복원은 확인했으나 스튜디오와 손실 없는 교환은 미검증이다. 입력 가이드 방식은 별도로 구현했다.

![리깅 작업 화면과 공용 생성 대기열](../assets/2026-12-31-runekra-motion-studio-h3-rig-panel.png)

CPU 관절 추정과 키 자세를 이용해 18개 관절의 자세 가이드를 만들고 로컬 H3 영상에 전달했다. 22장 시험은 약 29.8초였고 끝 손목이 가이드와 약 29픽셀 차이 났다. 영상·사운드·리깅은 공용 대기열을 사용하며 복합 작업의 실제 GPU 순차 실행은 별도 검증이 필요하다.

![직선 보간과 회전 보간의 팔 가이드 비교](../assets/2026-12-31-runekra-motion-studio-rig-arm-arc.gif)

직선 보간에서 32.4픽셀이던 아래팔이 7번째 장에 11.7픽셀로 줄어드는 문제를 회전 보간으로 35.1픽셀로 완화했다. 동일 조건 생성에서도 칼날 단절이 남았다. 추가 39장 비교는 시드와 자세도 달라져 무기 형태 변화를 보간 효과로만 볼 수 없다.

![현재 자세의 한 장 생성과 영상 생성 분리](../assets/2026-12-31-runekra-motion-studio-rig-image-video.png)

현재 자세 한 장을 H3 Image로 만드는 기능과 영상 생성을 분리했다. 1024픽셀 정지 한 장의 생성 17.7초, 가이드 손목과 약 26픽셀 차이를 확인했다. 무기 파지와 모양, 전체 8방향 동작은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-rig2d-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-pose-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-h3-rig-shared-queue.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-rig-arm-arc.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-rig-single-frame-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-rig-image-video.md)

## 적 여섯 세트의 동작 선별과 새해 인사

![적 6종과 동작 66개 검수 도표](../assets/2026-12-31-runekra-motion-studio-enemy-sets-06-review.png)

중갑 거인 13개 생성 후보에서 11종 205프레임을 선별했다. 이후 체급별 적 6종의 공통 6개·공격 3개·스킬 2개, 총 66개 동작을 검수했다. 1,244프레임, 104.68초, 편집기 타격 표시 50개를 확인했다. 모션 압축 결과를 검사했으나 게임 등록과 충돌·전투 판정은 확인하지 않았다.

![새해 인사의 폭죽·복주머니 효과음 시점](../assets/2026-12-31-runekra-motion-studio-new-year-sebae.png)

검방 기사의 큰절과 새해 축하 자막, 두 폭죽과 복주머니의 8초 인사를 만들었다. 영상 192장 및 무음 GIF 96장, 효과음 접촉 시점을 비교했다. 완성 영상 및 원화는 로컬 보관하며 공개 도표만 사용했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-enemy-set-01-motion-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-enemy-sets-06-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-new-year-sebae.md)

## 작업 이력 최신화와 다른 PC 이전 준비

![새 복제본에서 읽은 공통 모션 7개](../assets/2026-12-31-runekra-motion-studio-bundle-common-motions.png)

새 PC에서 사용할 대기·걷기·달리기·피격·그로기·사망·일어나기 7개 기본 프리셋을 main에 포함했다. 기존 Python 환경에서 깨끗한 복제본의 목록과 요청문을 대조하고 274개 중 273개 테스트 통과, 원화 필요 1개 제외를 확인했다. 로컬 개인 자료는 포함하지 않았으며 다른 물리 PC의 초기 설치나 새 GPU 생성은 미검증이다.

![추가 이미지 모델 설치 전 저장 공간 측정](../assets/2026-12-31-runekra-motion-studio-storage-usage.png)

하드 링크 중복을 제외한 81.21GiB 측정은 뒤이어 추가된 H3 Image 가중치 약 22.15GB 이전 상태다. 현재 필요한 총 저장 공간으로 해석하지 않는다.

![작업 브랜치와 main 반영 확인](../assets/2026-12-31-runekra-motion-studio-commit-audit.png)

21:27 기록 기준 작업 브랜치 9개의 내용이 main에 포함되고 누적 100개 커밋임을 확인했다. 로컬 원화·모델과 타 PC에만 있는 자료는 검증 범위에 포함하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-storage-usage.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-pc-migration-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-bundle-common-motions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-31-commit-audit.md)

#루네크라모션스튜디오 #H3 #ComfyUI #도트 #팔레트 #연격 #8방향 #리깅 #Qwen3 #대기열 #프레임선별 #모션
