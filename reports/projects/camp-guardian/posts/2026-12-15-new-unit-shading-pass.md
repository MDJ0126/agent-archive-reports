---
title: 신규 유닛 명암 개선
date: 2026-12-15T13:43:59+09:00
---

# 신규 유닛 명암 개선

## 사용자 요청 사항

신규 유닛에 재질별 밝은 면과 짙은 그림자 면을 더 분명히 잡는다.

## 작업 결과

기존 유닛 시트와 제작대·컴뱃 스프라이트 2종을 ImageGen 참조로 사용했다. 촬영 시점과 병과 구성을 유지하며 조명 방향, 재질의 밝은 면과 그늘의 색면을 재작화했다. 이전 작업에서 라이브러리에 반영한 드워프 강타병은 보존했다.

| 부대 | 교체 | 이전 재작화 유지 | 보류 |
| --- | ---: | ---: | ---: |
| 기사 지휘관 | 10 | 0 | 0 |
| 습지 족장 | 10 | 0 | 0 |
| 변경백 | 10 | 0 | 0 |
| 공성대장 | 9 | 1 | 0 |
| 예언관 | 10 | 0 | 0 |
| 투기장 감독관 | 10 | 0 | 0 |
| 망자 원수 | 10 | 0 | 0 |
| 사절 | 10 | 0 | 0 |
| 몰락한 왕 | 10 | 0 | 0 |
| 밀수단장 | 10 | 0 | 0 |
| 추방 기사 | 10 | 0 | 0 |

## 검증

원래 각 도트의 96×96 또는 128×128 크기를 유지했다. 투명도와 시안 키 범위에 들어오는 픽셀을 검사했다. 검사 기준에 미달한 후보는 비교표에만 남기고 기존 도트를 유지했다. 게임에서 직접 셰이더를 실행하는 검증은 아직 하지 않았다.

### 기사 지휘관

![기사 지휘관 명암 비교](../assets/2026-12-15-new-unit-shading-pass-knight.png)

### 습지 족장

![습지 족장 명암 비교](../assets/2026-12-15-new-unit-shading-pass-goblin.png)

### 변경백

![변경백 명암 비교](../assets/2026-12-15-new-unit-shading-pass-border.png)

### 공성대장

![공성대장 명암 비교](../assets/2026-12-15-new-unit-shading-pass-dwarf.png)

### 예언관

![예언관 명암 비교](../assets/2026-12-15-new-unit-shading-pass-elf.png)

### 투기장 감독관

![투기장 감독관 명암 비교](../assets/2026-12-15-new-unit-shading-pass-orc.png)

### 망자 원수

![망자 원수 명암 비교](../assets/2026-12-15-new-unit-shading-pass-undead.png)

### 사절

![사절 명암 비교](../assets/2026-12-15-new-unit-shading-pass-envoy.png)

### 몰락한 왕

![몰락한 왕 명암 비교](../assets/2026-12-15-new-unit-shading-pass-skeleton.png)

### 밀수단장

![밀수단장 명암 비교](../assets/2026-12-15-new-unit-shading-pass-beast.png)

### 추방 기사

![추방 기사 명암 비교](../assets/2026-12-15-new-unit-shading-pass-exile.png)

## 첨부

- [기사 지휘관](../assets/2026-12-15-new-unit-shading-pass-knight.png)
- [습지 족장](../assets/2026-12-15-new-unit-shading-pass-goblin.png)
- [변경백](../assets/2026-12-15-new-unit-shading-pass-border.png)
- [공성대장](../assets/2026-12-15-new-unit-shading-pass-dwarf.png)
- [예언관](../assets/2026-12-15-new-unit-shading-pass-elf.png)
- [투기장 감독관](../assets/2026-12-15-new-unit-shading-pass-orc.png)
- [망자 원수](../assets/2026-12-15-new-unit-shading-pass-undead.png)
- [사절](../assets/2026-12-15-new-unit-shading-pass-envoy.png)
- [몰락한 왕](../assets/2026-12-15-new-unit-shading-pass-skeleton.png)
- [밀수단장](../assets/2026-12-15-new-unit-shading-pass-beast.png)
- [추방 기사](../assets/2026-12-15-new-unit-shading-pass-exile.png)

#캠프가디언 #도트라이브러리 #명암 #재작화
