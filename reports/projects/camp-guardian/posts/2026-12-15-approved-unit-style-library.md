---
title: 승인 화풍 기준 도트 라이브러리 갱신
date: 2026-12-15T14:12:56+09:00
---

# 승인 화풍 기준 도트 라이브러리 갱신

## 사용자 요청 사항

승인된 수인 도트의 명암과 디테일 밀도로 지휘관별 유닛을 다시 그려, 96·128 투명 도트로 라이브러리에 반영한다.

## 작업 결과

승인된 수인 3종, 이전 부대 시트, 제작대 대표 도트와 컴뱃 스프라이트를 ImageGen 참조로 사용했다. 따뜻한 중간톤과 완만한 그림자, 재질당 제한된 색면과 실루엣을 기준으로 다시 그렸다. 제작 가이드에는 승인된 1배율 화풍과 종족·무기·역할 중심의 이름 기준을 반영했다. 기존 라이브러리 경로와 파일명을 유지했다.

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

원래 각 도트의 96×96 또는 128×128 크기를 유지했다. 투명도와 시안 키 범위에 들어오는 픽셀을 검사했다. 시안 표식이 판정 범위에서 벗어난 10종은 확인된 청록 영역을 같은 밝기의 시안 키로 보정했다. 검사 기준에 미달한 후보는 비교표에만 남기고 기존 도트를 유지했다. 게임에서 직접 셰이더를 실행하는 검증은 아직 하지 않았다.

### 기사 지휘관 원화

![기사 지휘관 원화](../assets/2026-12-15-approved-unit-style-library-knight-source.png)

### 습지 족장 원화

![습지 족장 원화](../assets/2026-12-15-approved-unit-style-library-goblin-source.png)

### 변경백 원화

![변경백 원화](../assets/2026-12-15-approved-unit-style-library-border-source.png)

### 공성대장 원화

![공성대장 원화](../assets/2026-12-15-approved-unit-style-library-dwarf-source.png)

### 예언관 원화

![예언관 원화](../assets/2026-12-15-approved-unit-style-library-elf-source.png)

### 투기장 감독관 원화

![투기장 감독관 원화](../assets/2026-12-15-approved-unit-style-library-orc-source.png)

### 망자 원수 원화

![망자 원수 원화](../assets/2026-12-15-approved-unit-style-library-undead-source.png)

### 사절 원화

![사절 원화](../assets/2026-12-15-approved-unit-style-library-envoy-source.png)

### 몰락한 왕 원화

![몰락한 왕 원화](../assets/2026-12-15-approved-unit-style-library-skeleton-source.png)

### 밀수단장 원화

![밀수단장 원화](../assets/2026-12-15-approved-unit-style-library-beast-source.png)

### 추방 기사 원화

![추방 기사 원화](../assets/2026-12-15-approved-unit-style-library-exile-source.png)

### 기사 지휘관

![기사 지휘관 명암 비교](../assets/2026-12-15-approved-unit-style-library-knight.png)

### 습지 족장

![습지 족장 명암 비교](../assets/2026-12-15-approved-unit-style-library-goblin.png)

### 변경백

![변경백 명암 비교](../assets/2026-12-15-approved-unit-style-library-border.png)

### 공성대장

![공성대장 명암 비교](../assets/2026-12-15-approved-unit-style-library-dwarf.png)

### 예언관

![예언관 명암 비교](../assets/2026-12-15-approved-unit-style-library-elf.png)

### 투기장 감독관

![투기장 감독관 명암 비교](../assets/2026-12-15-approved-unit-style-library-orc.png)

### 망자 원수

![망자 원수 명암 비교](../assets/2026-12-15-approved-unit-style-library-undead.png)

### 사절

![사절 명암 비교](../assets/2026-12-15-approved-unit-style-library-envoy.png)

### 몰락한 왕

![몰락한 왕 명암 비교](../assets/2026-12-15-approved-unit-style-library-skeleton.png)

### 밀수단장

![밀수단장 명암 비교](../assets/2026-12-15-approved-unit-style-library-beast.png)

### 추방 기사

![추방 기사 명암 비교](../assets/2026-12-15-approved-unit-style-library-exile.png)

## 첨부

- [기사 지휘관](../assets/2026-12-15-approved-unit-style-library-knight.png)
- [습지 족장](../assets/2026-12-15-approved-unit-style-library-goblin.png)
- [변경백](../assets/2026-12-15-approved-unit-style-library-border.png)
- [공성대장](../assets/2026-12-15-approved-unit-style-library-dwarf.png)
- [예언관](../assets/2026-12-15-approved-unit-style-library-elf.png)
- [투기장 감독관](../assets/2026-12-15-approved-unit-style-library-orc.png)
- [망자 원수](../assets/2026-12-15-approved-unit-style-library-undead.png)
- [사절](../assets/2026-12-15-approved-unit-style-library-envoy.png)
- [몰락한 왕](../assets/2026-12-15-approved-unit-style-library-skeleton.png)
- [밀수단장](../assets/2026-12-15-approved-unit-style-library-beast.png)
- [추방 기사](../assets/2026-12-15-approved-unit-style-library-exile.png)

#캠프가디언 #도트라이브러리 #명암 #재작화
