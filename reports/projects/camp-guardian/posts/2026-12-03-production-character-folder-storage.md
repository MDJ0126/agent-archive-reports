---
title: 제작대 자료의 캐릭터별 폴더 통합
date: 2026-12-03T19:37:16+09:00
---

# 제작대 자료의 캐릭터별 폴더 통합

## 사용자 요청 사항

제작대 자료를 각 캐릭터 폴더에 보관하고 그라벤트에 남은 별도 콘셉트 폴더를 확인합니다.

## 작업 결과

등록 도트 9개를 각 캐릭터의 대표 도트 고정 경로로 옮겼습니다. 그라벤트와 고블린 전사에게 남아 있던 이전 콘셉트 단계 폴더의 파일 3개는 각 캐릭터 최상단으로 옮겨 별도 폴더를 없앴습니다. 고블린 전사의 기존 이동 결과는 같은 캐릭터의 PixelLab 이동 폴더에 유지했습니다. 도트 라이브러리에 있는 미등록 원본은 보존했습니다.

![캐릭터별 제작대 저장 검증](../assets/2026-12-03-production-character-folder-storage.png)

| 기존 위치 | 현재 위치 |
|---|---|
| `dashboard/art/도트/고블린 궁수/고블린 궁수.png` | `dashboard/art/제작대/고블린 궁수/대표-도트.png` |
| `dashboard/art/도트/고블린/고블린.png` | `dashboard/art/제작대/고블린 전사/대표-도트.png` |
| `dashboard/art/도트/그라벤트/그라벤트.png` | `dashboard/art/제작대/그라벤트/대표-도트.png` |
| `dashboard/art/도트/드룩하르/드룩하르.png` | `dashboard/art/제작대/드룩하르/대표-도트.png` |
| `dashboard/art/도트/레온/레온 (2).png` | `dashboard/art/제작대/레온/대표-도트.png` |
| `dashboard/art/도트/베르사/베르사.png` | `dashboard/art/제작대/베르사/대표-도트.png` |
| `dashboard/art/도트/브람/브람 (2).png` | `dashboard/art/제작대/브람/대표-도트.png` |
| `dashboard/art/도트/케르반/케르반.png` | `dashboard/art/제작대/케르반/대표-도트.png` |
| `dashboard/art/도트/하르덴/하르덴.png` | `dashboard/art/제작대/하르덴/대표-도트.png` |
| `dashboard/art/제작대/고블린 전사/character/이미지-01.png` | `dashboard/art/제작대/고블린 전사/콘셉트-참고.png` |
| `dashboard/art/제작대/그라벤트/character/이미지-01.png` | `dashboard/art/제작대/그라벤트/콘셉트-참고.png` |
| `dashboard/art/제작대/그라벤트/character/제작-참고.json` | `dashboard/art/제작대/그라벤트/제작-참고.json` |

## 검증

제작대 로컬 페이지와 카탈로그 API가 HTTP 200을 반환했습니다. 이동한 파일 12개의 새 주소는 모두 200, 이전 주소는 모두 404를 확인했습니다. 대시보드 빌드와 제작 등록 모듈 구문 검사도 통과했습니다.

## 첨부

- [캐릭터별 제작대 저장 검증](../assets/2026-12-03-production-character-folder-storage.png)

#제작대 #캐릭터별보관 #대표도트
