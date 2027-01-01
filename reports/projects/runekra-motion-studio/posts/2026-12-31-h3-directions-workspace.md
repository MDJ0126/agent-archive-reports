---
title: H3로 캐릭터 8방향을 만들고 방향별 구간에서 한 장씩 고르기
date: 2026-12-31T14:13:38+09:00
---

# H3로 캐릭터 8방향을 만들고 방향별 구간에서 한 장씩 고르기

## 사용자 요청 사항

H3 회전 시험을 편집기에서 반복할 수 있도록 홈에 전용 입구를 만들고, 아바타 실루엣으로 여덟 방향을 표시해 달라는 요청이 있었습니다. 카메라 각도를 기본 설정에서 고르고, 라이브러리에 별도 생성 기록을 두며, 각 방향에서 짧은 구간을 재생하고 한 장씩 조절하는 기능도 요청하셨습니다.

## 작업 결과

![0도 시트](../assets/2026-12-31-h3-directions-workspace-preview-1.png)

![0도 회전](../assets/2026-12-31-h3-directions-workspace-preview-2.gif)

![30도 시트](../assets/2026-12-31-h3-directions-workspace-preview-3.png)

![30도 회전](../assets/2026-12-31-h3-directions-workspace-preview-4.gif)

![45도 시트](../assets/2026-12-31-h3-directions-workspace-preview-5.png)

![45도 회전](../assets/2026-12-31-h3-directions-workspace-preview-6.gif)

### 작업 과정

![아바타 실루엣과 여덟 화살표가 있는 홈](../assets/2026-12-31-h3-directions-workspace-entry.png)

홈의 **8방향 만들기** 또는 Ctrl+4로 시작합니다. 홈 카드와 편집기 탭, 라이브러리에 같은 실루엣을 사용했습니다.

![원화 방향과 카메라 고도를 지정하는 설정 창](../assets/2026-12-31-h3-directions-workspace-settings.png)

전신 PNG를 열고 시작 방향, 카메라 각도, 회전 순서, 출력 크기와 회전 장수를 고릅니다. 각도는 −30°부터 90°까지입니다. 일반 창에서는 시드와 원화를 제외한 설정을 기본값으로 저장할 수 있습니다.

![전용 라이브러리와 4×2 방향 검수 화면](../assets/2026-12-31-h3-directions-workspace-review.png)

**8방향 생성 기록**에는 각도와 시드가 표시됩니다. 첫 회전 시험과 30°, 45° 시험 세 건 모두 이 그룹에만 표시됐습니다. 이전 시험 파일은 유지하고 열 때 자동 선별을 적용했습니다.

## 구간별 조절

![오른쪽 구간 반복과 프레임 선택을 캡처한 모습](../assets/2026-12-31-h3-directions-workspace-play.gif)

회전 원본에서 자동으로 고른 프레임 사이의 중간점을 경계로 구간을 나눕니다. 각 칸의 ▶로 반복하고 Ⅱ로 멈추면 해당 프레임이 선택됩니다. 이동 막대를 끌어 한 장씩 확인해도 됩니다. 구간을 넘어가야 할 때는 하단 전체 구간을 사용합니다.

## 검증

![목표 고도 45도로 생성하고 선별한 여덟 장](../assets/2026-12-31-h3-directions-workspace-turn.gif)

로컬 H3로 30°와 45°를 시험했습니다. 30° 시험은 수평 시점과 큰 차이가 없어 45° 시험에서 회전 전 17장을 카메라 이동에 배정했습니다. 총 124장 중 107장을 선별에 사용했습니다. 투구와 어깨 윗면이 보이지만 실제 고도는 일정하지 않고 방패 무늬와 검의 길이에도 차이가 있습니다. 각도는 생성 목표이며 다른 캐릭터와 모든 고도에서의 재현성은 미확인입니다.

실제 45° 결과에서 뒷면 62~74번 구간을 반복하고 일시 정지, 마지막 장까지 드래그, 자동 선별 68번 복원을 확인했습니다. 저장한 프로젝트의 여덟 장과 시트의 각 칸이 일치했습니다. 출력 GIF는 서로 다른 8장으로 총 3.12초입니다. 편집기 테스트 227개 중 226개가 통과했고 선택적 로컬 참조 파일을 사용하는 테스트 1개는 건너뛰었습니다. 변경한 Python 파일의 정적 검사도 통과했습니다.

[처음 진행한 H3 회전 시험](2026-12-31-h3-knight-eight-views.md)

## 첨부

- [0도 시트](../assets/2026-12-31-h3-directions-workspace-preview-1.png)
- [0도 회전](../assets/2026-12-31-h3-directions-workspace-preview-2.gif)
- [30도 시트](../assets/2026-12-31-h3-directions-workspace-preview-3.png)
- [30도 회전](../assets/2026-12-31-h3-directions-workspace-preview-4.gif)
- [45도 시트](../assets/2026-12-31-h3-directions-workspace-preview-5.png)
- [45도 회전](../assets/2026-12-31-h3-directions-workspace-preview-6.gif)
- [홈과 실루엣 아이콘](../assets/2026-12-31-h3-directions-workspace-entry.png)
- [기본 설정](../assets/2026-12-31-h3-directions-workspace-settings.png)
- [전용 기록과 여덟 칸](../assets/2026-12-31-h3-directions-workspace-review.png)
- [한 방향 구간 재생과 선택](../assets/2026-12-31-h3-directions-workspace-play.gif)
- [선별한 8방향 GIF](../assets/2026-12-31-h3-directions-workspace-turn.gif)

#루네크라-모션-스튜디오 #H3 #8방향 #카메라-각도 #구간-재생 #스프라이트 #라이브러리
