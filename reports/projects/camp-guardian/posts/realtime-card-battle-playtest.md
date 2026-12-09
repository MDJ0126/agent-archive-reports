---
title: 실시간 카드 대전 첫 플레이테스트
date: 2026-12-09T12:53:39+09:00
---

# 실시간 카드 대전 첫 플레이테스트

## 사용자 요청 사항

캠프 가디언의 인게임 기획을 실제로 플레이할 수 있게 구현하고, 생성한 이미지 원본과 게임 리소스를 분리해 보관한 뒤 기획서와 대조해 검증합니다.

## 작업 결과

- 한 전장에서 같은 부대로 출발하는 플레이어 대 AI 경기를 구현했습니다. 출전 편성, 자동 교전, 교전 결과와 다음 준비 단계가 이어집니다. 교전은 최대 30초이며, 6승 또는 11교전에서 경기를 마칩니다.
- 손패 3장, 지휘력 회복, 카드 소모 후 보충, 아군·적군·지면 조준, 취소와 지속 효과 표시를 구현했습니다. 수호의 장막은 피해를 흡수하고, 전투 격려와 무력화는 공격력을 조정하며, 돌의 장벽은 물리 충돌과 우회 판단에 참여합니다.
- 동료 영입, 출전·대기 전환, 동일 등급 3기 합성, 준비 단계의 장비 보상 및 슬롯 재배치, 수호자 시너지와 경기 증강을 연결했습니다. 마나가 가득 찼을 때 발동하는 세 유형의 기술은 3성에서 강화됩니다.
- 기본 후보 6명과 공통 카드 4종으로 검증했습니다. 사람 간 네트워크 대전, 저장된 아웃게임 프리셋 연동, 승률과 카드 밸런스는 후속 검증 대상입니다.

![두 번째 교전의 준비 화면](../assets/card-battle-preparation.png)

## 검증

- Godot .NET에서 카드 발동·보충, 대상 오류와 취소 시 자원 보존, 보호막 피해 흡수, 장벽 생성·만료, 교전 결과와 두 번째 준비 화면의 동료·장비·증강 버튼을 확인했습니다.
- 경기 모델에서 장비 수량 제한과 이동, 1성·2성 합성, 출전 인원 제한과 다승 종료를 확인했습니다. 3성 합성은 모델에서 재현했으며 경기 전체를 수동으로 플레이하는 밸런스 검증은 남아 있습니다.
- 전투 씬과 캐릭터 프리팹을 실제 Godot에서 캡처하고 대시보드의 씬·프리팹 및 스크립트 관계도를 갱신했습니다.

![네 가지 카드 효과를 적용한 교전 화면](../assets/card-battle-effects.png)

![실시간 카드 사용과 장벽 유지, 교전 결과](../assets/card-battle-playtest.gif)

- C# 컴파일은 경고·오류 없이 통과했습니다. Godot 시작 흐름 검사에서 저장 슬롯 유지, 마을에서 전투 진입, 설정 팝업의 일시정지와 재개, 같은 슬롯의 마을로 복귀를 확인했습니다.

## 이미지 원본

내장 ImageGen에 네 번 제출했습니다. 원본 PNG는 캠프 가디언의 `dashboard/art/battle/cards/`에 보관했고, 64×64 RGBA로 가공한 게임용 PNG는 `game/assets/battle/cards/`에 넣었습니다.

네 요청은 아래 공통 문구의 `{subject}`만 바꿔 제출했습니다.

> Camp Guardian game action card icon. One centered object: {subject}. Original medieval fantasy pixel art, crisp hand-placed pixels, limited palette, chunky silhouette readable at 40 px, orthographic three-quarter view, ample empty margin, genuine transparency, no words, no border, no UI.

- 수호의 장막 · `a steel shield surrounded by a teal protective veil`
- 전투 격려 · `a gold pennant with rising radiant streaks`
- 무력화 · `a cracked violet sword pointed downward`
- 돌의 장벽 · `a small slate stone barricade rising among dust`

## 첨부

- [두 번째 교전의 준비 화면](../assets/card-battle-preparation.png)
- [카드 효과 적용 화면](../assets/card-battle-effects.png)
- [실시간 카드 교전 GIF](../assets/card-battle-playtest.gif)

#캠프-가디언 #Godot #전투 #카드 #타기팅 #증강 #등급-합성 #장비 #시너지 #ImageGen
