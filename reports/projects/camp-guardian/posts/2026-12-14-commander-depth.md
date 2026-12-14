---
title: 전투 지휘관의 하단 고정과 테이블 경계 정렬
date: 2026-12-14T23:00:04.9451008+09:00
---

# 전투 지휘관의 하단 고정과 테이블 경계 정렬

## 사용자 요청 사항
지휘관이 테이블 앞에 보이거나 공중에 뜨는 문제를 공통 컴포넌트에서 해결합니다.

## 작업 결과
EnemyCommander 프리팹이 투명 여백을 제외한 그림 하단을 테이블 뒤로 6단위 넣습니다. 호흡과 카드 사용은 이 지점을 고정하고 크기를 바꿉니다. 통합 배경 9장은 실제 테두리 첫 줄에서 분리하고 숲은 기존 독립 전경을 사용합니다.

## 검증
빌드 경고 및 오류 0건. Godot BattleTest --stage-maps --commander-depth에서 10명 × 2개 동작의 하단 고정과 전경 순서를 확인했습니다. 전장별 캡처에서 손과 몸통 아래에 배경이 비치지 않는지 확인했습니다. 전체 전투 회귀 검사는 포함하지 않았습니다.

![commander-depth-picker](../assets/commander-depth-picker.png)

![commander-depth-stage-01](../assets/commander-depth-stage-01.png)

![commander-depth-stage-02](../assets/commander-depth-stage-02.png)

![commander-depth-stage-03](../assets/commander-depth-stage-03.png)

![commander-depth-stage-04](../assets/commander-depth-stage-04.png)

![commander-depth-stage-05](../assets/commander-depth-stage-05.png)

![commander-depth-stage-06](../assets/commander-depth-stage-06.png)

![commander-depth-stage-07](../assets/commander-depth-stage-07.png)

![commander-depth-stage-08](../assets/commander-depth-stage-08.png)

![commander-depth-stage-09](../assets/commander-depth-stage-09.png)

![commander-depth-stage-10](../assets/commander-depth-stage-10.png)

## 첨부

- [commander-depth-picker](../assets/commander-depth-picker.png)
- [commander-depth-stage-01](../assets/commander-depth-stage-01.png)
- [commander-depth-stage-02](../assets/commander-depth-stage-02.png)
- [commander-depth-stage-03](../assets/commander-depth-stage-03.png)
- [commander-depth-stage-04](../assets/commander-depth-stage-04.png)
- [commander-depth-stage-05](../assets/commander-depth-stage-05.png)
- [commander-depth-stage-06](../assets/commander-depth-stage-06.png)
- [commander-depth-stage-07](../assets/commander-depth-stage-07.png)
- [commander-depth-stage-08](../assets/commander-depth-stage-08.png)
- [commander-depth-stage-09](../assets/commander-depth-stage-09.png)
- [commander-depth-stage-10](../assets/commander-depth-stage-10.png)

#캠프가디언 #지휘관 #테이블 #전투
