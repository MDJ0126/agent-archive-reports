---
title: 검방병의 기본 모션을 정리하고 걷기 자세를 Rig2D 관절로 조절했다
date: 2026-12-29T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**일반 대기 동작을 등록하고 걷기·달리기를 분리했다. 검방병 34번의 보행 시안을 비교해 외형이 달라지는 문제를 확인하고 10번 걷기의 첫 자세를 관절로 분리했다.**

## 일반 대기와 기본 모션 슬롯

![일반 대기 8프레임의 재생 시간](../assets/2026-12-29-camp-guardian-idle-clip-timing.svg)

확정한 일반 대기 8장을 장당 200ms, 1.6초로 게임과 제작대에 등록했다. 기존의 반복 그림도 유지했다.

![검방병 모션 슬롯 구성](../assets/2026-12-29-camp-guardian-basic-motion-slots.svg)

대기·걷기·달리기·피격·그로기·사망·일어나기 일곱 기본 슬롯과 공격 두 종류로 정리했다. 중복 이동과 사용하지 않는 캐스팅·전투 대기·점프 등을 제거했다. 22개 캐릭터와 105개 경로를 대조했다. 별도 생성한 피격·그로기·사망·일어나기 등 다섯 시안에서 타격 효과와 방패 가림을 발견했으며 게임에는 등록하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-idle-clip-registration.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-basic-motions.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-basic-motion-slots.md)

## 제작대 설정을 제출 전에 검사한다

![기본 모션과 이동 자세 검사 결과](../assets/2026-12-29-camp-guardian-pixellab-preflight.png)

MotionPreset과 캐릭터별 재정의, 개별 프레임 시간을 읽어 Pixen 자세 및 PixMiniMax 모션 요청을 각각 검사한다. 검방병 걷기·달리기는 모두 100ms다. 시작 PNG 해시, 접수 기록, 첫·끝 자세와 루프 번호를 확인해 설정과 다른 요청을 차단한다. 모의 기록으로 56개 검사를 통과했지만 외부 접수 진위와 자연스러운 자세를 자동 판정하지 않는다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-pixellab-preflight.md)

## 걷기와 달리기의 시작 자세 및 보폭 비교

![왼쪽 걷기와 오른쪽 달리기](../assets/2026-12-29-camp-guardian-knight-34-move-run-02.gif)

34번 B안에서 정지 자세가 아닌 디딤 자세를 루프의 첫·끝으로 지정했다. 걷기와 달리기는 각각 8장, 800ms로 비교했다. 달리기는 분리된 잔점 50픽셀만 정리했다.

![상체를 세운 전방 걷기 04](../assets/2026-12-29-camp-guardian-knight-34-walk-04.gif)

03번의 시선을 오른쪽으로 맞추고 04번에서 상체를 세워 16장, 960ms의 보행을 만들었다. 05번은 원래 대표 도트에서 다시 시작해 누적 외형 변경을 줄였다.

![왼쪽 09번과 오른쪽 10번의 걷기 비교](../assets/2026-12-29-camp-guardian-knight-34-walk-10-compare.gif)

09번 골반·어깨 회전과 10번 검을 든 팔의 움직임을 비교했다. 손의 가로 이동 폭이 13픽셀에서 8픽셀로 줄었지만 흉갑 각도 변화는 작았다.

![왼쪽 10번 원본과 오른쪽 13번 시작 자세](../assets/2026-12-29-camp-guardian-knight-34-walk-13-pose.png)

11번에는 복부 판금선과 달라진 검끝 위치가 생겼다. 12·13번의 시작 자세도 사슬 갑옷과 허벅지 철갑이 변해 추가 8장 요청을 보류했다. 시안은 기존 게임 모션을 대체하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-move-run-02.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-03.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-04.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-05.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-09.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-10.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-11.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-12.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-34-walk-13.md)

## 10번 걷기 자세의 관절 분리와 상체 조절

![왼쪽 10번 원본과 오른쪽 수정안](../assets/2026-12-29-camp-guardian-knight-10-rig2d-compare.png)

10번 첫 장을 128×128에서 29개 관절과 31개 PNG로 분리했다. 흉갑 앞판 4픽셀, 복부 사슬 2픽셀, 목도리 1픽셀을 오른쪽으로 옮기고 견갑을 2픽셀 안으로 넣었다.

![원본과 수정 자세를 왕복하는 비교 GIF](../assets/2026-12-29-camp-guardian-knight-10-rig2d-turn.gif)

원본과 수정 자세를 1초 전환 클립으로 저장했다. 다시 합성한 원본은 픽셀 차이가 없었고 수정 자세는 상체 401픽셀이 달라졌다. 101개 시점에서 투구·검·방패·하체를 유지했다. Windows 엔진 611개, 게임 143개 테스트 통과 및 빌드 성공을 보고했다. 실제 게임 걷기와 이동 속도는 검증하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-29-knight-10-rig2d.md)

#캠프-가디언 #검방병 #기본-모션 #걷기 #PixelLab #Rig2D #관절 #제작대
