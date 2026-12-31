---
title: 영상·사운드·원화 도트화 작업을 통합하고 H3 연격 프레임과 색상 편차를 검증했다
date: 2026-12-30T23:59:00+09:00
project: runekra-motion-studio
---

## 금일 주요 작업

**모션 스튜디오를 독립 프로젝트로 정리하고 영상·사운드·원화 도트화의 홈·편집·저장·내보내기 흐름을 통일했다. 로컬 H3와 영문 요청문을 이용한 검방병·후드 연격을 생성·선별하고 타격 시점, 도트 외곽, 팔레트의 한계를 비교했다.**

## 독립 프로젝트와 Windows 실행·모델 설치

![작업표시줄 전용 실행 아이콘](../assets/2026-12-30-runekra-motion-studio-motion-studio-taskbar.png)

창을 직접 소유하는 실행 파일로 바꾸고 고정 아이콘과 앱 이름을 통일했다. 작업별 저장소 규칙과 보고서 전용 게시판을 등록하고 기존 이력과 작업 17개, 모델을 확인했다. 원격 main과 로컬의 변경 상태를 점검했다. 게시판 테스트 12건 중 11건 통과, 기존 Pixora 문서 위치에 따른 과거 분류 테스트 1건 실패를 기록했다.

![새 설치본의 모델 선택 화면](../assets/2026-12-30-runekra-motion-studio-start-model-search.png)

첫 실행 환경 설치와 모델 선택을 지원한다. 초기 Wan 모델을 조사한 뒤 Wan 가중치 등을 제거해 36.06 GB를 확보했고, 카탈로그·워크플로에서 Wan을 제거해 H3만 남겼다. H3 필수 가중치 42.03 GB. 전용 모델 자동 설치는 일반 창에서만 사용하며 사용자 삭제 H3는 복구하지 않는다. 새 PC에서 전체 모델 재다운로드·고해상도 생성은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-task-publishing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-motion-studio-windows-launcher.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-main-push-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-start-model-search.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-local-model-storage-filters.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-minimax-only.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-workflow-model-inventory.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-only-catalog.md)

## 영상 해상도와 직접 수정하는 로컬 요청문

![영상 출력 해상도와 결과 폭 설정](../assets/2026-12-30-runekra-motion-studio-resolution-controls.png)

영상 생성 크기와 프레임 가져오기 크기를 분리했다. 새 작업은 원본 크기를 유지하고 직접 크기를 지정할 수 있다. 기존 프리셋의 결과 폭은 보존하며 H3 크기 간격은 32픽셀이다. 입력 검사를 했으나 최대 해상도의 실제 생성은 보장하지 않는다.

![네 시드 언어별 연격 비교](../assets/2026-12-30-runekra-motion-studio-h3-language-four-seeds.png)

같은 입력으로 한국어·영어·중국어를 한 번씩 비교하는 초기 실험에 이어 네 시드를 비교했다. 영어에서 첫 방어가 네 번 모두 읽히고 두 편에서 공중 추격을 확인했다. 이 동작에 한정해 영어를 선택하는 근거다.

![4B·8B·14B 번역 비교](../assets/2026-12-30-runekra-motion-studio-qwen-14b-translation-progress.png)

같은 한글 요청의 GPU 번역 중앙값 4B 5.61초, 8B 8.74초, 14B 13.75초를 대조했다. 8B를 유지하고 4B·14B 가중치를 제거했다.

![프롬프트만 잠기는 번역 중 화면](../assets/2026-12-30-runekra-motion-studio-workspace-loading.png)

한국어 입력만으로는 번역하지 않고 버튼을 눌러 로컬 GPU에서 번역한다. 영문 문장 직접 수정과 취소, 재생 상태 복원을 지원한다. Vulkan 비교에서 CPU 53.66초에 비해 GPU 5초대였으나 한 요청문의 비교이며 영상 품질 보장은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-frame-resolution.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-generation-import-resolution.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-resolution-controls.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-prompt-editor-language-test.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-language-four-seeds.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-local-english-prompt.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-vulkan-translation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-qwen-4b-8b-translation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-qwen-14b-translation-progress.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-cursor-manual-translation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-workspace-cursors-8b.md)

## 공통 모션 프리셋과 34-B 생성 검증

![가져온 모션 중 공통 7개 보존](../assets/2026-12-30-runekra-motion-studio-camp-common-only.png)

제작대의 프리셋 108개를 대조·가져온 뒤 캐릭터별 수정과 추가 공격 101개를 삭제해 대기·걷기·달리기·피격·그로기·사망·일어나기만 보존했다. 기존 27개 유지, 전체 34개 확인.

![실제 생성 작업별 프레임 수와 시간](../assets/2026-12-30-runekra-motion-studio-knight-34b-live-motions.png)

성벽 10연격과 공통 7개·공격 8개를 로컬로 생성했다. 달리기·피격 재시도를 포함해 20개, 1,902프레임, 처리 16분 23초. 전체 디코딩 및 압축 검사는 했으나 방패 문양·원화와 다른 장비, 섬광으로 가려진 접촉이 남았다. PixelLab 사례에서 환산한 수량은 실제 결제·차감이 아니다.

![20스텝과 터보 8스텝 시간 및 효과 비교](../assets/2026-12-30-runekra-motion-studio-h3-20-vs-turbo.png)

동일 시드에서 기본 184.50초, 터보 112.06초. 둘 모두 지시한 10타와 공중 추격을 모두 재현하지 못했다. 개별 합성은 접촉 타이밍을 지정할 수 있다. 별도 검광 39장을 투명 시트로 추출해 기존 연격 일곱 구간에 합성했으나 엔진 판정과 동기화하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-camp-preset-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-camp-motion-import.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-camp-common-only.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-knight-34b-live-motions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-knight-pixminimax-cost.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-combo-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-20-vs-turbo.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-standalone-h3-slash.md)

## 클라우드 GPU 대여 비용과 수명 주기 검토

![로컬 12개 작업 시간과 대여 비교](../assets/2026-12-30-runekra-motion-studio-h3-gpu-rental.png)

4070 Ti SUPER에서 768×448·158장·20스텝 작업 12건 합계 39분 56초. 대여 GPU가 2배 빠르다는 가정에서 준비·전송 10분이면 약 10분 절약, 20분이면 차이가 거의 없다. 비용은 가정이며 실제 대여·과금은 미검증.

![대여·생성·저장·반납 흐름](../assets/2026-12-30-runekra-motion-studio-cloud-gpu-lifecycle.png)

Runpod·Vast.ai의 별도 승인 후 최대 10대에 분할 대여·환경 설치·완료 결과 저장·정상 및 실패 시 해당 서버 반납을 구현했다. 모의 API 15개 테스트에서 응답 유실·비용 초과·취소·반납 재시도를 확인했다. 전체 78개 통과, 원화 필요 1개 제외. H3 보관 용량 41.42 GB 안팎, 오디오 VAE 포함 약 42.03 GB. 실제 계정·GPU 할당·추론·외부 원화 전송·반납·과금은 미검증이며 공유 볼륨은 반납 후에도 남는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-gpu-rental.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-storage.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-cloud-gpu-lifecycle.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-cloud-gpu-rentals.md)

## H3 영상·사운드 연결과 독립 효과음

![원화와 요청문이 H3 샘플로 이어지는 노드](../assets/2026-12-30-runekra-motion-studio-comfyui-h3-node-flow.png)

일반 창은 로컬 ComfyUI 서버의 작업 ID를 조회하고 비공개 창은 별도 프로세스에서 실행한다. 원래 기본 경로는 영상만 디코딩하며 중간·끝 포즈 입력은 없다.

![같은 H3 샘플에서 영상과 오디오로 나뉘는 연결](../assets/2026-12-30-runekra-motion-studio-h3-stereo-combo.png)

스테레오 연결로 32kHz 음원과 생성 영상 MP4 내보내기를 지원한다. 동일 조건 첫 생성 158개 프레임 픽셀 일치, 별도 편집본 영상 패킷 유지. 음악이 남고 접촉 시점 자동 분석이 없어서 기존 영상에 맞춘 소리 편집은 수동 작업이다.

![독립 사운드 탭과 WAV 구간 선택](../assets/2026-12-30-runekra-motion-studio-h3-sound-tab.png)

원화 없이 소리 설명·길이·시드로 오디오만 디코딩한다. 영상 계산 일부는 남는다. 문 닫는 소리 시험에서 두 충격음 중 하나를 선택 저장했다. 노드 편집은 사운드 다음 생성에만 적용한다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-knight-h3-audio.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-standalone-sound-feasibility.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-sound-output-review.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-comfyui-backend-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-comfyui-h3-node-flow.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-stereo-combo.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-h3-sound-tab.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-sound-node-editor.md)

## 영상·사운드·원화 도트화의 작업 화면 통일

![세 제작 기능의 홈 화면](../assets/2026-12-30-runekra-motion-studio-studio-home.png)

홈과 창 메뉴, F1 도움말에서 영상·사운드·원화 도트화에 접근한다. 원화 한 장을 64·96·128·192·256픽셀 등으로 변환해 PNG 저장 또는 모션 기준으로 연결하며 기존 프레임은 유지한다.

![영상 생성과 공통 저장·내보내기 도구](../assets/2026-12-30-runekra-motion-studio-simple-video.png)

세 작업의 상단 저장·내보내기 및 중앙 편집 배치를 통일했다. 한 편은 끝나면 자동 재생하되 기존 편집이 진행 중이면 보호한다.

![영상 탭 생성 모니터](../assets/2026-12-30-runekra-motion-studio-video-tab-monitor.png)

모니터에서 진행률, 경과 시간과 결과를 볼 수 있고 편집으로 돌아가도 생성은 계속된다. 직접 마우스는 기본 커서, 내장 자동 조작만 별도 가상 포인터를 표시한다.

![프레임 메뉴와 단축키](../assets/2026-12-30-runekra-motion-studio-dock-menu.png)

우클릭 메뉴를 패널별로 제공하고 Ctrl+1~3 작업 전환, Alt+1~5 패널 선택, Shift+F10 메뉴, F4 입력 이동을 추가했다. 가상 Qt 화면에서 프레임 복제·이동·Undo를 확인했다. 122개 테스트 통과, 원화 필요 1개 제외. 물리 입력과 새 GPU 생성은 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-illustration-auto-dot.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-dot-maker-tool.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-three-tools.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-home-help.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-screen-capture.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-workspace-tabs.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-simple-studio-generation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-gradient-cursors.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-studio-virtual-pointer.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-video-tab-monitor.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-dock-menus.md)

## 도트 정리의 효과와 한계

![고립점과 팔레트 적용 전후 측정](../assets/2026-12-30-runekra-motion-studio-pixel-cleanup-audit.png)

737프레임에서 배경 제거 뒤 49개 고립점을 확인하고 정리 후 0개가 됐다. 비슷한 외곽의 198쌍에서는 32색 변환 이후 평균 밝기 차가 줄어도 큰 색 변화가 늘었다. 112색 비교에서 중간 변화는 줄었으나 큰 변화는 증가했다. 외곽 고립점과 갑옷 안의 반짝임은 다른 지표다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-pixel-cleanup-audit.md)

## 기사 연격의 프레임 선별과 회복 자세

![검방병의 지상 및 공중 연격 타이밍 도표](../assets/2026-12-30-runekra-motion-studio-34b-smear-combos.gif)

34-B의 지상·공중 10연격과 스미어·타격 시점을 따로 편집했다. 방향 전환, 반격과 회복 자세를 새로 생성·선별했다.

![기사의 3연격 투명 시트 검증](../assets/2026-12-30-runekra-motion-studio-34b-three.gif)

3연격 후보 중 찌르기·사선베기·내려베기를 골라 84프레임을 사용했다. 외형·충돌 시점·회복을 보정하고 투명 시트를 만들었다. 실제 게임 판정과 동작 등록은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-34b-smear-combos.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-34b-gale.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-34b-iron-guard.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-34b-anvil.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-34b-three.md)

## 보라 후드의 네 장면과 타격·색상 비교

![128픽셀 후드 원화 도트 확인](../assets/2026-12-30-runekra-motion-studio-hood-still.png)

참고 영상 네 편을 재확인했다. 초기 다른 캐릭터로 생성한 실험은 중단했고 보라 후드 원화에서 시작했다. 로컬 H3로 등불 공격·발차기·도약·착지·달리기를 나눠 선별했다.

![네 장면의 타격 시점 22개 및 재생 구간](../assets/2026-12-30-runekra-motion-studio-hood-full-comparison.png)

추가 9회, 90장씩 생성하고 기존 후보 포함 서로 다른 275장을 골라 737프레임의 네 장면을 구성했다. 비교 영상과 재생·프레임 이동, 원본 시트를 대조했다. 인코딩 전후 오차는 같은 쪽 화면의 차이이며 참고 영상과 일치율이 아니다.

![등불 접촉 위치와 폭발 검토](../assets/2026-12-30-runekra-motion-studio-hood-effects-contact-check.svg)

타격 효과 시점, 접촉 자세와 등불 위치, 폭발 위치를 수정했다. 첫 타격 직전 22~24프레임 낮은 이동 자세, 25프레임 등불 타격으로 보정했다.

![첫 타격의 팔레트 적용 전후 그림자 비교](../assets/2026-12-30-runekra-motion-studio-hood-palette-audit.svg)

고정 32색 변환 뒤 수동 보정으로 25프레임에 59색이 쓰이고 불투명 픽셀의 72.6%가 고정 범위 밖이었다. 색상 변환 생략만으로 수동 지정 그림자는 변하지 않았다. 실제 영상과 원화는 해당 조사에서 변경하지 않았다. 참고 제작자의 팔레트와 내부 구현은 알 수 없으며 게임 내 판정은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-motion-reference-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-lantern.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-still.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-motion-timing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-pose-holds.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-h3-selection.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-full-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-effects-comparison.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-effects-timing.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-effects-contact-check.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-first-attack.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-motion-studio/posts/2026-12-30-hood-palette-audit.md)

#루네크라모션스튜디오 #MiniMaxH3 #ComfyUI #Qwen3 #영상 #사운드 #도트 #프레임선별 #팔레트 #GPU
