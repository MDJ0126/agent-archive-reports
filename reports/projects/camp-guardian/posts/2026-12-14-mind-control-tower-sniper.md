---
title: 마인드 컨트롤과 망루의 저격수 카드
date: 2026-12-14T19:27:08+09:00
---

# 마인드 컨트롤과 망루의 저격수 카드

## 사용자 요청 사항

마인드 컨트롤과 닐스나이퍼에서 착안한 전투 카드를 디자인하고 구현합니다.

## 작업 결과

보랏빛 정신 지배와 석궁 저격수의 전용 그림을 제작했습니다. 프리즘 카드 두 종을 카드 테이블과 마을 보관소에 연결했습니다. 마인드 컨트롤은 지휘력 6을 사용해 적 하나를 6초 동안 아군으로 편입합니다. 망루의 저격수는 지휘력 7을 한 번 사용한 뒤 세 지점을 직접 조준하고, 각 발은 적 하나에게 기본 피해 46을 줍니다.

![두 카드 전용 일러스트](../assets/2026-12-14-mind-control-tower-sniper-art.png)

![실제 전투 손패](../assets/2026-12-14-mind-control-tower-sniper-hand.png)

![마인드 컨트롤의 진영 전환](../assets/2026-12-14-mind-control-tower-sniper-control.png)

![망루의 저격수 조준 화면](../assets/2026-12-14-mind-control-tower-sniper-aim.png)

## 검증

C# 빌드가 통과했습니다. Godot에서 조종된 적이 이전 진영을 공격하고 시간이 끝나면 돌아가는 것을 확인했습니다. 조준 사격 세 발과 지휘력 단일 차감, 마을 보관소에서 두 카드 편성·저장 및 전투 손패 로딩도 통과했습니다. 격리된 편성 테스트에서 렌더러 캐시 저장 경고가 출력됐습니다.

## 첨부

- [카드 일러스트](../assets/2026-12-14-mind-control-tower-sniper-art.png)
- [전투 손패](../assets/2026-12-14-mind-control-tower-sniper-hand.png)
- [정신 지배](../assets/2026-12-14-mind-control-tower-sniper-control.png)
- [저격 조준](../assets/2026-12-14-mind-control-tower-sniper-aim.png)

#캠프-가디언 #카드 #마인드-컨트롤 #저격
