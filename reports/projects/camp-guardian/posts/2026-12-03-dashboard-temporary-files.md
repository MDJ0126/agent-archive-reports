---
title: 대시보드 임시 파일 정리와 저장 경로 갱신
date: 2026-12-03T19:26:40+09:00
---

# 대시보드 임시 파일 정리와 저장 경로 갱신

## 사용자 요청 사항

사이트 전체에서 임시 파일과 폴더가 누적되는 코드를 찾아 수정하고 기존 파일도 정리합니다.

## 작업 결과

- 날짜별 제작 폴더 15개를 제거했습니다. 이미지·설정·호출 기록 등 52개를 정식 위치로 옮기고 동일한 시안 복사본 4개를 삭제했습니다. 몬스터 결과물도 파일을 보존하며 경로를 이전했습니다.
- 새 요청은 날짜별 폴더 대신 정식 단계 및 PixelLab 항목 경로를 씁니다. 파일 삭제가 숨은 복사본을 만들지 않게 수정했습니다.
- 요청 종료 후 등록 기록에서 사용하지 않는 요청 첨부를 정리합니다. 알림 상태 파일의 임시 저장은 오류가 나도 정리합니다.
- 음성 테스트는 요청 JSON을 생성하지 않고 최신 성공 샘플만 보존합니다. 기존 10개 중 이전 샘플 폴더 9개를 제거했고 최신 샘플의 중간 JSON 2개도 삭제했습니다.
- 사이트 활동 로그는 약 4 MiB에서 정리하고, 용량 측정은 최근 31일과 문서 비교 기준점만 유지합니다.
- 구형 사이트 페이지 경로의 HTTP 500을 수정했습니다.
- 루트 작업 지침에 중간 산출물 누적 금지와 성공·실패·취소 시 정리 규칙을 추가했습니다.

![파일 정리와 검증 집계](../assets/2026-12-03-dashboard-temporary-files.png)

## 파일별 처리 내역

| 이전 제작 파일 | 처리 |
|---|---|
| `dashboard/art/제작대/고블린 궁수/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/고블린 궁수/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/고블린 궁수/작업-2026-12-02/concept_sheet/01/고블린 궁수.png` | `dashboard/art/제작대/고블린 궁수/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/고블린 궁수.png`으로 이동 |
| `dashboard/art/제작대/고블린 궁수/작업-2026-12-02/concept_sheet/앞뒤-시안도.png` | 동일 복사본 삭제 |
| `dashboard/art/제작대/고블린 궁수/작업-2026-12-02/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/고블린 궁수/concept_sheet/프롬프트-호출-기록.json`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/고블린 전사/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-02/concept_sheet/앞뒤-시안도.png` | 동일 복사본 삭제 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/first_frame.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/first_frame.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-contact.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-contact.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-00.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-00.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-01.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-01.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-02.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-02.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-03.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-03.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-04.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-04.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-05.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-05.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-06.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-06.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-07.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-07.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-08.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-08.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-09.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-09.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-10.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-10.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-11.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-11.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-frame-12.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-frame-12.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-walk-right.gif` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-walk-right.gif`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/goblin-walking-first.png` | `dashboard/art/제작대/고블린 전사/pixellab/move/goblin-walking-first.png`으로 이동 |
| `dashboard/art/제작대/고블린 전사/작업-2026-12-03/result.gif` | `dashboard/art/제작대/고블린 전사/pixellab/move/result.gif`으로 이동 |
| `dashboard/art/제작대/그라벤트/작업-2026-12-02/character/제작-참고.json` | `dashboard/art/제작대/그라벤트/character/제작-참고.json`으로 이동 |
| `dashboard/art/제작대/그라벤트/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/그라벤트/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/그라벤트/작업-2026-12-02-2/concept_sheet/앞뒤-시안도.png` | 동일 복사본 삭제 |
| `dashboard/art/제작대/그라벤트/작업-2026-12-02-2/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/그라벤트/concept_sheet/프롬프트-호출-기록.json`으로 이동 |
| `dashboard/art/제작대/그라벤트/작업-2026-12-02-2/concept_sheet/호출-01/그라벤트.png` | `dashboard/art/제작대/그라벤트/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/그라벤트.png`으로 이동 |
| `dashboard/art/제작대/드룩하르/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/드룩하르/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/드룩하르/작업-2026-12-02-2/concept_sheet/01/드룩하르.png` | `dashboard/art/제작대/드룩하르/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/드룩하르.png`으로 이동 |
| `dashboard/art/제작대/드룩하르/작업-2026-12-02-2/concept_sheet/앞뒤-시안도.png` | 동일 복사본 삭제 |
| `dashboard/art/제작대/드룩하르/작업-2026-12-02-2/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/드룩하르/concept_sheet/프롬프트-호출-기록.json`으로 이동 |
| `dashboard/art/제작대/레온/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/레온/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/레온/작업-2026-12-02/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/레온/concept_sheet/프롬프트-호출-기록.json`으로 이동 |
| `dashboard/art/제작대/레온/작업-2026-12-02/concept_sheet/호출-01/레온 (2).png` | `dashboard/art/제작대/레온/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/레온 (2).png`으로 이동 |
| `dashboard/art/제작대/레온/작업-2026-12-02/concept_sheet/호출-01/앞뒤-시안도.png` | `dashboard/art/제작대/레온/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/앞뒤-시안도.png`으로 이동 |
| `dashboard/art/제작대/베르사/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/베르사/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/베르사/작업-2026-12-02/concept_sheet/01/베르사.png` | `dashboard/art/제작대/베르사/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/베르사.png`으로 이동 |
| `dashboard/art/제작대/베르사/작업-2026-12-02/concept_sheet/01/브람-앞뒤-시안도.png` | `dashboard/art/제작대/베르사/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/브람-앞뒤-시안도.png`으로 이동 |
| `dashboard/art/제작대/베르사/작업-2026-12-02/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/베르사/concept_sheet/프롬프트-호출-기록.json`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-11-28/submission-pose.json` | `dashboard/art/제작대/브람/submission/submission-pose.json`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-12-02-2/캐릭터-설정.txt` | `dashboard/art/제작대/브람/pixellab/move/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-12-03-3/idle-0.png` | `dashboard/art/제작대/브람/pixellab/idle/idle-0.png`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-12-03-3/result.gif` | `dashboard/art/제작대/브람/pixellab/idle/result.gif`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-12-03-7/first_frame.png` | `dashboard/art/제작대/브람/pixellab/move/first_frame.png`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-12-03-7/result.gif` | `dashboard/art/제작대/브람/pixellab/move/result.gif`으로 이동 |
| `dashboard/art/제작대/브람/작업-2026-12-03-7/이동-중.png` | `dashboard/art/제작대/브람/pixellab/move/이동-중.png`으로 이동 |
| `dashboard/art/제작대/케르반/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/케르반/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/케르반/작업-2026-12-02/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/케르반/concept_sheet/프롬프트-호출-기록.json`으로 이동 |
| `dashboard/art/제작대/케르반/작업-2026-12-02/concept_sheet/회차-01/브람.png` | `dashboard/art/제작대/케르반/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/브람.png`으로 이동 |
| `dashboard/art/제작대/케르반/작업-2026-12-02/concept_sheet/회차-01/케르반.png` | `dashboard/art/제작대/케르반/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/케르반.png`으로 이동 |
| `dashboard/art/제작대/하르덴/작업-2026-12-02/character/캐릭터-설정.txt` | `dashboard/art/제작대/하르덴/캐릭터-설정.txt`으로 이동 |
| `dashboard/art/제작대/하르덴/작업-2026-12-02/concept_sheet/01/브람-앞뒤-시안도.png` | `dashboard/art/제작대/하르덴/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/브람-앞뒤-시안도.png`으로 이동 |
| `dashboard/art/제작대/하르덴/작업-2026-12-02/concept_sheet/01/하르덴.png` | `dashboard/art/제작대/하르덴/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/하르덴.png`으로 이동 |
| `dashboard/art/제작대/하르덴/작업-2026-12-02/concept_sheet/프롬프트-호출-기록.json` | `dashboard/art/제작대/하르덴/concept_sheet/프롬프트-호출-기록.json`으로 이동 |

음성 테스트에서 삭제한 경로는 기존 로컬 음성 테스트 출력 폴더 기준입니다.

| 삭제한 음성 테스트 파일 | 바이트 |
|---|---:|
| `52c35123-8001-4eb7-bf4c-a988978b9c43/request.json` | 156 |
| `52c35123-8001-4eb7-bf4c-a988978b9c43/result.json` | 214 |
| `8aa8c698-041c-4022-b8f8-dea329ff3b85/job.json` | 542 |
| `8aa8c698-041c-4022-b8f8-dea329ff3b85/request.json` | 164 |
| `8aa8c698-041c-4022-b8f8-dea329ff3b85/result.json` | 212 |
| `8aa8c698-041c-4022-b8f8-dea329ff3b85/sample.mp3` | 31916 |
| `ae4a8810-1274-4dc8-aaa4-e30e823a4aa7/job.json` | 542 |
| `ae4a8810-1274-4dc8-aaa4-e30e823a4aa7/request.json` | 162 |
| `ae4a8810-1274-4dc8-aaa4-e30e823a4aa7/result.json` | 214 |
| `ae4a8810-1274-4dc8-aaa4-e30e823a4aa7/sample.mp3` | 32300 |
| `648b54cf-74a6-4348-b9e5-5ceee8dbb126/job.json` | 608 |
| `648b54cf-74a6-4348-b9e5-5ceee8dbb126/request.json` | 219 |
| `648b54cf-74a6-4348-b9e5-5ceee8dbb126/result.json` | 223 |
| `648b54cf-74a6-4348-b9e5-5ceee8dbb126/sample.mp3` | 96044 |
| `02590a71-cac7-46d7-8629-2ce5b55913fb/job.json` | 606 |
| `02590a71-cac7-46d7-8629-2ce5b55913fb/request.json` | 218 |
| `02590a71-cac7-46d7-8629-2ce5b55913fb/result.json` | 222 |
| `02590a71-cac7-46d7-8629-2ce5b55913fb/sample.mp3` | 109868 |
| `ca01be22-f4c4-47fd-b463-7b87e41e76b3/job.json` | 710 |
| `ca01be22-f4c4-47fd-b463-7b87e41e76b3/request.json` | 320 |
| `ca01be22-f4c4-47fd-b463-7b87e41e76b3/result.json` | 224 |
| `ca01be22-f4c4-47fd-b463-7b87e41e76b3/sample.mp3` | 200492 |
| `7ebd513e-82d3-42ab-8a6f-6fc1b3038393/job.json` | 539 |
| `7ebd513e-82d3-42ab-8a6f-6fc1b3038393/request.json` | 159 |
| `7ebd513e-82d3-42ab-8a6f-6fc1b3038393/result.json` | 214 |
| `7ebd513e-82d3-42ab-8a6f-6fc1b3038393/sample.mp3` | 29612 |
| `c3aeda23-0621-4661-95df-dd0823a83b94/job.json` | 546 |
| `c3aeda23-0621-4661-95df-dd0823a83b94/request.json` | 157 |
| `c3aeda23-0621-4661-95df-dd0823a83b94/result.json` | 223 |
| `c3aeda23-0621-4661-95df-dd0823a83b94/sample.mp3` | 38060 |
| `25d6b9af-08ec-401f-954b-112a75bb8697/job.json` | 681 |
| `25d6b9af-08ec-401f-954b-112a75bb8697/request.json` | 300 |
| `25d6b9af-08ec-401f-954b-112a75bb8697/result.json` | 215 |
| `25d6b9af-08ec-401f-954b-112a75bb8697/sample.mp3` | 190892 |
| `79372100-65a7-4358-a218-df87ff2b4424/job.json` | 680 |
| `79372100-65a7-4358-a218-df87ff2b4424/request.json` | 300 |
| `79372100-65a7-4358-a218-df87ff2b4424/result.json` | 214 |
| `79372100-65a7-4358-a218-df87ff2b4424/sample.mp3` | 183980 |

## 진행 중이던 브람 요청 정리

담당 실행이 종료됐고 결과가 등록되지 않은 것을 확인한 뒤 요청을 중단 상태로 정리했습니다. 현재 등록된 이동 GIF는 그대로 유지했습니다. 생성됐던 검수용 임시 이미지 14개와 날짜 폴더 한 개를 추가 삭제했습니다.

| 삭제한 이미지 | 바이트 |
|---|---:|
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-00.png` | 10307 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-01.png` | 9030 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-02.png` | 8949 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-03.png` | 8871 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-04.png` | 8995 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-05.png` | 8895 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-06.png` | 8727 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-07.png` | 8836 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-08.png` | 8843 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-09.png` | 8860 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-10.png` | 8763 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-11.png` | 8701 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/frame-12.png` | 8815 |
| `dashboard/art/제작대/브람/작업-2026-12-03-9/검수-전체프레임.png` | 180964 |


## 검증

- 대시보드 빌드와 변경된 JavaScript 파일의 구문 검사, Git 공백 검사를 통과했습니다.
- 로컬 사이트 페이지 18개 및 제작대·TTS API 2개가 HTTP 200을 반환했습니다. 기존 이미지 주소 38개는 404, 새 주소 38개는 200을 반환했습니다.
- 실제 PixelLab 재생성과 TTS 음성 합성은 실행하지 않았습니다.

## 첨부

- [파일 정리와 검증 집계](../assets/2026-12-03-dashboard-temporary-files.png)

#대시보드 #제작대 #임시파일 #정리
