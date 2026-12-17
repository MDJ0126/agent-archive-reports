---
title: 스킬 제작대에서 준비 동작과 연사를 따로 조립할 수 있게 했다
date: 2026-12-16T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**스킬의 준비 동작과 타격을 독립 액션으로 나눠 한 그래프에서 조립할 수 있게 했다. 철갑 궁수 스킬 3에 준비 한 번과 곡사 열 번을 저장했고, 별도 Godot 실행에서는 캐릭터 깊이 판정과 이동 먼지를 확인했다.**

## 준비 동작은 한 번, 발사는 열 번으로 분리했다

결과 노드는 액션 순서만 정하고, 각 액션에서 판정과 발사를 연결하도록 바꿨다. 반복 횟수와 마나 소모도 별도 노드로 나눴다. 게임 어셈블리를 직접 실행한 검사에서는 반복용 마나 10에 회당 5, 최대 4회로 설정했을 때 두 발 뒤 마무리 동작으로 넘어갔다.

철갑 궁수 스킬 3은 같은 원본 모션을 준비 구간과 발사 구간으로 나눴다. 원본 발사 프레임 5는 발사 구간의 세 번째 프레임이 됐다. 저장한 그래프와 게임 리소스에서 실행 순서·반복 횟수·곡사 설정을 확인했다. 별도 제작대의 6프레임 미리보기에서는 프레임당 40ms를 10ms로 바꿨을 때 발사 간격이 240ms에서 60ms로 줄었다. 이 스킬의 실제 전투 발사는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/6e38a238bfffb8022877b6c65fcf0768b630adce)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/aa3e7ed3e687c88b7649dbc7cd55012ec0c51c2b)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/1853f1045de4af98a8fe44c8ae9c3c1b58286b74)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/b85a5c5cdb12bb42ab880c77aa2a30e7aa190a09)

![준비 동작 한 번과 곡사 열 번의 모션 구간 및 발사 프레임](../assets/2026-12-16-camp-guardian-archer-volley.svg)

## 스킬 그래프 78개의 기본 배치를 저장했다

캐릭터 39종의 스킬 그래프 78개를 정리하고 프로젝트 기본 배치로 저장했다. 새 제작대 프로필에서 철갑 궁수의 사출 그룹과 자동 경유점이 표시되는 것을 확인했다. 개인 배치는 정리만 하고 새로고침하면 사라지고, 적용한 뒤 다시 열면 복원됐다. 배치만 바꿀 때 게임 데이터는 저장하지 않는다. 기존 사용자 창에서 맞춤 그룹과 메모가 유지되는지는 확인하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/83a3fc0e28552fe0cbc6a36fa5c0dde3bed325d1)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/7442e7fabb727f8a4d43f4540437c30bd49d3ffc)

![새 제작대 프로필에서 복원된 사출 그룹과 경유점](../assets/2026-12-16-camp-guardian-skill-project-layout-restored.png)

## 피격 판정에 발밑 깊이와 공중 높이를 반영했다

제작대에서 캐릭터의 발밑 타원 깊이를 조절하고, 근접·투사체·범위 공격이 깊이와 공중 높이를 함께 보도록 연결했다. 별도 영어 Godot 프로필에서 다섯 가지 범위 모양과 공중 표적, 투사체를 포함한 조준 검사 55건이 통과했다. 제작대 저장과 재조회는 모의 저장소로 확인했으며, 실제 캐릭터 파일을 바꿔 전투에서 읽는 과정은 검증하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/11b8b411af3df13db72c5a17aa80d76a792b2b0c)

![발밑 타원의 깊이를 조정하는 제작대 화면](../assets/2026-12-16-camp-guardian-body-volume-studio.png)

## 이동 프레임에서 발이 닿는 순간을 찾아 먼지를 냈다

캐릭터별 접지 좌표표 41개를 없애고 이동 프레임 하단의 픽셀을 읽는 공용 방식으로 바꿨다. 실제 Godot 전투 씬을 2초간 촬영해 두건 창방패병과 고블린 전사에서 이동 프레임 0·4에 각각 먼지가 여섯 번 발생하는 것을 확인했다. 확대하면 발뒤꿈치 쪽에 입자가 보이지만 흙 배경과 색이 비슷했다. 전체 캐릭터와 후진은 검증하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/59912bd535647b9ef0c6b3fa7df52f5be351891d)

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/commit/0cf9249d96149bdab4954ea124ac795d973dadf1)

![실제 Godot 전투 씬에서 두 캐릭터의 발밑 먼지를 비교한 GIF](../assets/2026-12-16-camp-guardian-steps-contact.gif)

#캠프-가디언 #스킬-그래프 #제작대 #피격-판정 #이동-먼지
