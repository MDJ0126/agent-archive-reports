---
title: 원거리 공격의 발사 설정을 제작대에서 전투로 연결했다
date: 2026-12-14T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**원거리 유닛 10종의 공격 1·2에 발사 프레임과 좌표를 지정할 수 있게 했다. 제작대에서 발사 위치를 입력하고 슬롯 미리보기로 확인할 수 있다.**

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-14-projectile-launch.md)

![제작대 발사 위치 편집](../assets/2026-12-14-camp-guardian-projectile-editor.png)

## 전투 상태와 보상 연출

감전은 청백색 전류, 둔화는 푸른 색조와 서리로 구분했다. 빙결 중 강한 공격을 추가로 맞아도 모션 프레임이 멈춘 상태를 유지하고, 해동 뒤 대기 모션부터 재생하는 것을 Godot에서 확인했다. 영입·장비·증강에는 각각 다른 보상 받침대를 적용하고 선택 연출과 중복 입력 차단을 검증했다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-14-element-revised.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-14-reward-pedestals-in-game.md)

![영입·장비·증강이 함께 표시된 보상](../assets/2026-12-14-camp-guardian-reward-pedestals-in-game-mixed.png)

## 빠진 공격 모션 등록

철갑 기병과 고블린 망치 돌격병 등 다섯 유닛의 공격 모션 여덟 건을 제작대에 등록했다. 각 시트의 8프레임을 확인했고, 일부 공격에서 궤적과 프레임 경계 문제가 확인됐다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-14-missing-attacks.md)

#캠프-가디언 #원거리-공격 #제작대 #상태-효과 #전투-보상
