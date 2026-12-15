---
title: 유닛 110종 체격과 진영색 전수 점검
date: 2026-12-15T14:48:09+09:00
---

# 유닛 110종 체격과 진영색 전수 점검

## 사용자 요청 사항

도트 라이브러리 유닛의 진영색 면적과 종족별·병과별 실제 체격 차이를 전수 점검하고 다시 그린다.

## 작업 결과

원화에 큰 탱커·강타병과 작은 궁수·주술사를 다른 체격으로 배치하고, 내보낼 때도 종족·병과별 높이와 폭을 따로 설정했다. 모든 도트를 최대 캔버스 높이에 맞추는 방식을 수정했다. 진영색이 약한 유닛의 천은 넓은 색면으로 요청했다.

| 부대 | 교체 | 이전 재작화 유지 | 보류 |
| --- | ---: | ---: | ---: |
| 기사 지휘관 | 10 | 0 | 0 |
| 습지 족장 | 10 | 0 | 0 |
| 변경백 | 10 | 0 | 0 |
| 공성대장 | 10 | 0 | 0 |
| 예언관 | 10 | 0 | 0 |
| 투기장 감독관 | 10 | 0 | 0 |
| 망자 원수 | 10 | 0 | 0 |
| 사절 | 10 | 0 | 0 |
| 몰락한 왕 | 10 | 0 | 0 |
| 밀수단장 | 10 | 0 | 0 |
| 추방 기사 | 10 | 0 | 0 |

## 검증

기존에 진영색 픽셀이 캐릭터 불투명 영역의 3% 미만이던 26종을 확인했다. 갱신 후 같은 조건에서는 수인 번개 1종만 2.88%였고, 제작대 미리보기 함수로 적용한 8진영 출력은 110종 모두 구분됐다.

고블린 탱커는 같은 부대의 일반형 64 px보다 넓은 몸과 방패를 수용하도록 96 px로 옮겼다. 아래 그림은 마지막 파일 기준이며 실제 스프라이트 발밑을 맞췄다.

![궁수와 탱커 원본 크기 비교](../assets/2026-12-15-body-variation-team-color-audit-scale.png)

| 부대 | 궁수 중앙 구간 폭 (px) | 탱커 중앙 구간 폭 (px) | 시안 3% 미만 |
| --- | ---: | ---: | ---: |
| 습지 족장 | 39 → 34 | 52 → 75 | 0 |
| 공성대장 | 40 → 36 | 84 → 84 | 0 |
| 밀수단장 | 54 → 38 | 109 → 104 | 1 |
| 몰락한 왕 | 48 → 38 | 98 → 95 | 0 |
| 사절 | 52 → 42 | 104 → 104 | 0 |
| 추방 기사 | 57 → 48 | 103 → 108 | 0 |
| 망자 원수 | 49 → 43 | 90 → 99 | 0 |
| 예언관 | 50 → 40 | 108 → 92 | 0 |
| 투기장 감독관 | 50 → 45 | 114 → 112 | 0 |
| 기사 지휘관 | 52 → 39 | 90 → 108 | 0 |
| 변경백 | 46 → 36 | 98 → 105 | 0 |

중앙 구간 폭은 실루엣 중간 높이에서 불투명 픽셀 수의 중간값이다. 방패나 무기 일부가 포함될 수 있다.


원래 각 도트의 64·96·128 px 크기를 유지했다. 투명도와 시안 키 범위에 들어오는 픽셀을 검사했다. 검사 기준에 미달한 후보는 비교표에만 남기고 기존 도트를 유지했다. 게임에서 직접 셰이더를 실행하는 검증은 아직 하지 않았다.

### 기사 지휘관 원화

![기사 지휘관 원화](../assets/2026-12-15-body-variation-team-color-audit-knight-source.png)

### 습지 족장 원화

![습지 족장 원화](../assets/2026-12-15-body-variation-team-color-audit-goblin-source.png)

### 변경백 원화

![변경백 원화](../assets/2026-12-15-body-variation-team-color-audit-border-source.png)

### 공성대장 원화

![공성대장 원화](../assets/2026-12-15-body-variation-team-color-audit-dwarf-source.png)

### 예언관 원화

![예언관 원화](../assets/2026-12-15-body-variation-team-color-audit-elf-source.png)

### 투기장 감독관 원화

![투기장 감독관 원화](../assets/2026-12-15-body-variation-team-color-audit-orc-source.png)

### 망자 원수 원화

![망자 원수 원화](../assets/2026-12-15-body-variation-team-color-audit-undead-source.png)

### 사절 원화

![사절 원화](../assets/2026-12-15-body-variation-team-color-audit-envoy-source.png)

### 몰락한 왕 원화

![몰락한 왕 원화](../assets/2026-12-15-body-variation-team-color-audit-skeleton-source.png)

### 밀수단장 원화

![밀수단장 원화](../assets/2026-12-15-body-variation-team-color-audit-beast-source.png)

### 추방 기사 원화

![추방 기사 원화](../assets/2026-12-15-body-variation-team-color-audit-exile-source.png)

### 기사 지휘관

![기사 지휘관 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-knight.png)

### 습지 족장

![습지 족장 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-goblin.png)

### 변경백

![변경백 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-border.png)

### 공성대장

![공성대장 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-dwarf.png)

### 예언관

![예언관 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-elf.png)

### 투기장 감독관

![투기장 감독관 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-orc.png)

### 망자 원수

![망자 원수 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-undead.png)

### 사절

![사절 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-envoy.png)

### 몰락한 왕

![몰락한 왕 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-skeleton.png)

### 밀수단장

![밀수단장 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-beast.png)

### 추방 기사

![추방 기사 명암 비교](../assets/2026-12-15-body-variation-team-color-audit-exile.png)

## 첨부

- [기사 지휘관](../assets/2026-12-15-body-variation-team-color-audit-knight.png)
- [습지 족장](../assets/2026-12-15-body-variation-team-color-audit-goblin.png)
- [변경백](../assets/2026-12-15-body-variation-team-color-audit-border.png)
- [공성대장](../assets/2026-12-15-body-variation-team-color-audit-dwarf.png)
- [예언관](../assets/2026-12-15-body-variation-team-color-audit-elf.png)
- [투기장 감독관](../assets/2026-12-15-body-variation-team-color-audit-orc.png)
- [망자 원수](../assets/2026-12-15-body-variation-team-color-audit-undead.png)
- [사절](../assets/2026-12-15-body-variation-team-color-audit-envoy.png)
- [몰락한 왕](../assets/2026-12-15-body-variation-team-color-audit-skeleton.png)
- [밀수단장](../assets/2026-12-15-body-variation-team-color-audit-beast.png)
- [추방 기사](../assets/2026-12-15-body-variation-team-color-audit-exile.png)

#캠프가디언 #도트라이브러리 #명암 #재작화
