---
title: 제작대 공격 판정 추천과 모의 판정 및 전체 검사
date: 2026-12-15T22:01:46+09:00
---

# 제작대 공격 판정 추천과 모의 판정 및 전체 검사

## 사용자 요청 사항

제작대에서 사용자가 직접 설정하고 에이전트도 같은 기준으로 여러 캐릭터의 공격 판정을 편집하고 검증할 수 있게 해 달라는 요청입니다.

## 작업 결과

캐릭터 제작 상단의 전체 공격 검사에서 누락 항목을 검색하고 해당 캐릭터로 이동할 수 있습니다. 공격 범위 창에는 횡베기, 찌르기, 내려찍기, 폭발, 오라, 충격파를 추가했습니다. 모션 분석 추천은 프레임별 실루엣 변화와 전방으로 뻗은 거리를 이용합니다. 모의 판정에서는 대상의 발 위치, 키와 반경으로 명중 여부를 확인합니다.

![공격 범위와 가상 대상](../assets/lab-recommend.png)

사출 위치는 모션에서, 충돌 박스는 사출 이미지의 불투명한 영역에서 추천합니다. 긴 잔상이나 이펙트가 있는 모션은 추천 위치를 직접 검토해야 합니다. 사출 모의 판정은 이미지 위 박스의 겹침만 확인합니다.

![사출 위치 추천](../assets/lab-launch.png)

에이전트는 프로젝트 루트에서 다음 명령으로 확인할 수 있습니다.

~~~powershell
node dashboard/tools/production/attack-lab.mjs audit
node dashboard/tools/production/attack-lab.mjs recommend all
node dashboard/tools/production/attack-lab.mjs simulate mercenary_2 1 '{"recommend":true}'
node dashboard/tools/production/attack-lab.mjs set mercenary_2 1 '{"preset":"sweep"}'
~~~

batch - 명령은 표준 입력으로 characterId, item, recommend 또는 명시한 판정값이 담긴 JSON 배열을 받습니다. set과 batch는 --apply를 명시할 때 저장합니다. 일괄 입력은 전체 사전 검사 후 개별 저장하고 게임 모션에 반영합니다. 일부 저장 실패 시 이미 적용한 슬롯은 유지됩니다.

## 검증

격리한 제작대에서 근접 추천과 가상 대상 추가, 사출 추천, 검사 목록을 확인했습니다. 39명 78개 슬롯 중 범위 누락 73개, 점 판정 사출 5개가 있었습니다. 이 중 이펙트 누락 13개, 게임 반영 확인 대상 8개가 있습니다. 전체 추천값 사전 검증과 Node 테스트 9개를 통과했습니다. 실제 캐릭터 설정 변경과 게임 전투 검증은 진행하지 않았습니다.

![전체 공격 검사](../assets/lab-audit.png)

## 첨부

- [근접 판정](../assets/lab-recommend.png)
- [사출 추천](../assets/lab-launch.png)
- [검사 목록](../assets/lab-audit.png)
