---
title: 루네위젯 애니메이션과 월드 공간 체력바
date: 2026-12-22T02:00:15+09:00
---

# 루네위젯 애니메이션과 월드 공간 체력바

## 사용자 요청 사항

루네위젯에 애니메이션 타임라인을 추가하고 캐릭터 머리 위에 체력바를 부착해 전투 화면에서 확인합니다.

## 작업 결과

![캐릭터의 HealthBar 컴포넌트](../assets/2026-12-22-world-widget-timeline-component.png)

캐릭터 루네프린트 22개에 공용 HealthBar.runewidget을 연결했습니다. 위젯 컴포넌트에서 위치, 배율, 표시 여부와 참조 자산을 지정할 수 있습니다. 캐릭터 미리보기의 기준 높이를 80으로 설정해 뷰포트 확대에 맞춰 위젯 위치와 크기를 계산합니다.

![1초 키프레임 선택](../assets/2026-12-22-world-widget-timeline-keyframe.png)

디자이너에서 Name 트랙의 1초 키를 선택했습니다. Y 오프셋은 -2이며 2초에 원래 위치로 돌아옵니다. 하단에서 키를 추가하거나 지우고 X, Y, 배율을 편집할 수 있습니다.

![타임라인 재생](../assets/2026-12-22-world-widget-timeline-running.png)

시간 눈금을 누르거나 드래그해 원하는 시점으로 이동합니다. 재생하면 마지막 키까지 선형 보간하고 반복합니다.

![지상 전투](../assets/2026-12-22-world-widget-timeline-world.png)

아군 체력은 민트색, 적 체력은 붉은색으로 표시합니다. Health, Mana, Shield는 각각 체력, 마나, 보호막에 따라 너비가 변하고 Name은 실제 캐릭터 이름을 표시합니다.

## 검증

![점프 중 머리 위 체력바](../assets/2026-12-22-world-widget-timeline-air.png)

내장 computer_use로 방어전에서 C를 눌러 점프했습니다. 캐릭터 높이가 0에서 55.36으로 바뀌고 이름과 체력바가 함께 이동했습니다.

Windows에서 엔진 테스트 128개, 게임 테스트 78개가 통과했습니다. 기존 오디오 미리보기 테스트 1개는 제외됐습니다. 부모 트랙의 자식 변환, 체력 25%, 마나 상한과 보호막 0, 루네프린트 저장과 재열기를 확인했습니다.

## 첨부

- [캐릭터의 HealthBar 컴포넌트](../assets/2026-12-22-world-widget-timeline-component.png)
- [1초 키프레임 선택](../assets/2026-12-22-world-widget-timeline-keyframe.png)
- [타임라인 재생](../assets/2026-12-22-world-widget-timeline-running.png)
- [지상 전투](../assets/2026-12-22-world-widget-timeline-world.png)
- [점프 중 머리 위 체력바](../assets/2026-12-22-world-widget-timeline-air.png)

#캠프가디언 #루네위젯 #타임라인 #체력바
