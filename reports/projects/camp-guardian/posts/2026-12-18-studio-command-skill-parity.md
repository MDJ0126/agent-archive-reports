---
title: 제작대 전투 대조와 공용 버튼
date: 2026-12-18T02:22:47+09:00
---

# 제작대 전투 대조와 공용 버튼

## 사용자 요청 사항

기존 스킬 80개를 실제로 실행해 비교하고 스킬과 아이템 편집기의 도구 모음 및 사이트 버튼 규격을 통일합니다.

## 스킬 편집기

![스킬 상단 도구 모음](../assets/shared-command-skill.png)

중복 제목을 숨기고 공용 도구 모음을 적용했습니다. 기본 높이 28px, 글자 12px, 안쪽 여백 4px 9px, 간격 5px를 studio-button.css에서 관리합니다.

## 아이템 편집기

![아이템 도구 모음](../assets/shared-command-item.png)

추가 메뉴와 배율, 정리, 이력, 저장 버튼을 공유합니다. 별도 스튜디오에서 추가 메뉴까지 확인했습니다. 26개 페이지를 빌드했고 자동 검사 136개가 통과했습니다.

## 실행 대조

39명의 독립 스킬 79개와 철갑 궁수 준비 액션 1개입니다. 스튜디오에서 실제 미리보기 캔버스를 가상 시간으로 재생하고 Godot 격리 전투에서 상대에게 발동했습니다. 대상의 폭, 깊이, 높이는 44, 44, 87로 맞추고 불기둥은 같은 배치 지점에서 확인했습니다. 전투에서는 히트 스톱과 체력 변화를 이용해 지속 피해를 구분했습니다. 전용 프리팹이 없는 mercenary, mercenary_6, mercenary_8은 로든 프리팹에 해당 캐릭터 ID를 지정했습니다. 수치는 직접 타격 횟수이며 버프는 발동 여부입니다. 모든 거리, 프레임별 화상 피해, 소리 및 시각 효과의 일치까지 검증한 것은 아닙니다.

| 제작대 ID | 실행한 액션 | 미리보기 | Godot |
|---|---|---:|---:|
| mercenary | attack-1/melee | 1 | 1 |
| mercenary | attack-2/melee | 1 | 1 |
| mercenary_10 | attack-1/magic | 1 | 1 |
| mercenary_10 | attack-2/magic | 1 | 1 |
| mercenary_11 | attack-1/magic | 1 | 1 |
| mercenary_11 | attack-2/magic | 1 | 1 |
| mercenary_12 | attack-1/magic | 1 | 1 |
| mercenary_12 | attack-2/magic | 1 | 1 |
| mercenary_13 | attack-1/magic | 1 | 1 |
| mercenary_13 | attack-2/magic | 1 | 1 |
| mercenary_14 | attack-1/magic | 1 | 1 |
| mercenary_14 | attack-2/buff | buff | buff |
| mercenary_15 | attack-1/magic | 1 | 1 |
| mercenary_15 | attack-2/magic | 1 | 1 |
| mercenary_16 | attack-1/magic | 1 | 1 |
| mercenary_16 | attack-2/magic | 1 | 1 |
| mercenary_3 | attack-1/melee | 1 | 1 |
| mercenary_3 | attack-2/melee | 1 | 1 |
| mercenary_4 | attack-1/melee | 1 | 1 |
| mercenary_4 | attack-2/melee | 1 | 1 |
| mercenary_5 | attack-1/melee | 1 | 1 |
| mercenary_5 | attack-2/melee | 1 | 1 |
| mercenary_6 | attack-1/melee | 1 | 1 |
| mercenary_6 | attack-2/melee | 1 | 1 |
| mercenary_7 | attack-1/ranged | 1 | 1 |
| mercenary_7 | attack-2/ranged | 1 | 1 |
| mercenary_7 | skill-set-4/melee → skill-set-3/ranged | 10 | 10 |
| mercenary_8 | attack-1/melee | 1 | 1 |
| mercenary_8 | attack-2/melee | 1 | 1 |
| mercenary_9 | attack-1/magic | 1 | 1 |
| mercenary_9 | attack-2/magic | 3 | 3 |
| goblin | attack-1/melee | 1 | 1 |
| goblin | attack-2/melee | 1 | 1 |
| goblin-stone-thrower | attack-1/ranged | 1 | 1 |
| goblin-stone-thrower | attack-2/ranged | 1 | 1 |
| dwarf-hammer-striker | attack-1/melee | 1 | 1 |
| dwarf-hammer-striker | attack-2/buff | buff | buff |
| dwarf-archer | attack-1/ranged | 1 | 1 |
| dwarf-archer | attack-2/buff | buff | buff |
| dwarf-frost | attack-1/melee | 1 | 1 |
| dwarf-frost | attack-2/magic | 1 | 1 |
| dwarf-polearm | attack-1/melee | 1 | 1 |
| dwarf-polearm | attack-2/magic | 1 | 1 |
| duchess-thunder | attack-1/melee | 1 | 1 |
| duchess-thunder | attack-2/magic | 1 | 1 |
| duchess-fighter | attack-1/melee | 1 | 1 |
| duchess-fighter | attack-2/buff | buff | buff |
| demon-envoy-frost | attack-1/melee | 1 | 1 |
| demon-envoy-frost | attack-2/magic | 1 | 1 |
| demon-envoy-polearm | attack-1/melee | 1 | 1 |
| demon-envoy-polearm | attack-2/magic | 1 | 1 |
| beastfolk-frost | attack-1/melee | 1 | 1 |
| beastfolk-frost | attack-2/magic | 1 | 1 |
| beastfolk-storm | attack-1/magic | 1 | 1 |
| beastfolk-storm | attack-2/buff | buff | buff |
| beastfolk-fire | attack-1/melee | 1 | 1 |
| beastfolk-fire | attack-2/magic | 1 | 1 |
| skeleton-frost | attack-1/melee | 1 | 1 |
| skeleton-frost | attack-2/magic | 1 | 1 |
| skeleton-guardian | attack-1/melee | 1 | 1 |
| skeleton-guardian | attack-2/buff | buff | buff |
| undead-shadow | attack-1/magic | 1 | 1 |
| undead-shadow | attack-2/buff | buff | buff |
| undead-fire | attack-1/melee | 1 | 1 |
| undead-fire | attack-2/magic | 1 | 1 |
| elf-ward-lancer | attack-1/melee | 1 | 1 |
| elf-ward-lancer | attack-2/magic | 1 | 1 |
| elf-support | attack-1/buff | buff | buff |
| elf-support | attack-2/magic | 1 | 1 |
| elf-fire | attack-1/melee | 1 | 1 |
| elf-fire | attack-2/magic | 1 | 1 |
| orc-thunder | attack-1/melee | 1 | 1 |
| orc-thunder | attack-2/magic | 1 | 1 |
| orc-fighter | attack-1/melee | 1 | 1 |
| orc-fighter | attack-2/buff | buff | buff |
| orc-ember | attack-1/magic | 1 | 1 |
| orc-ember | attack-2/buff | buff | buff |
| mercenary_2 | attack-1/melee | 1 | 1 |
| mercenary_2 | attack-2/melee | 1 | 1 |

## 첨부

- [스킬](../assets/shared-command-skill.png)
- [아이템](../assets/shared-command-item.png)

#스튜디오 #버튼 #전투
