---
title: 제작대가 승인된 애니메이션을 직접 제출하고 생성 진행률을 보여준다
date: 2026-12-05T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**승인된 애니메이션은 제작 실행기에서 PixelLab에 직접 제출하고, 응답 작업 ID로 제작대에서 실제 생성 진행률을 조회하게 했다. 새 애니메이션의 기본 출력은 128×128픽셀 8프레임으로 맞췄다.**

기존 완료 응답으로 프레임 조립을 검증했고, 같은 작업 ID가 이미 있는 요청은 재제출하지 않는 테스트를 통과했다. 직접 제출 변경을 적용한 새 유료 작업의 전체 흐름과 소요 시간은 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-05-pixellab-direct-animation-http.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-05-production-animation-128px.md)

![직접 제출과 작업 ID 기반 결과 조회의 검증 결과](../assets/2026-12-05-camp-guardian-direct-submit.png)

## 모션 프롬프트 직접 입력

제작대에서 한국어 모션 프롬프트를 편집하고 제출 전 입력 문구를 확인할 수 있게 했다. PixMiniMax 1,000자와 Pixen 500자 한도를 적용하고, 글자 수가 한도를 넘으면 저장과 제출을 막도록 했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-05-motion-prompt-editor.md)

## 로웬 다운과 기상 등록

피격 마지막 프레임에서 다운을 시작하고, 다운 마지막 프레임과 대기 첫 프레임을 이어서 기상 모션을 만들었다. 두 모션을 각각 128×128픽셀 8프레임으로 등록하고 작업 완료 기록을 확인했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-05-rowen-knockdown-get-up.md)

![로웬 다운과 기상 등록 프레임](../assets/2026-12-05-camp-guardian-rowen-recovery.gif)

#캠프-가디언 #캐릭터-제작 #PixelLab #진행률 #로웬
