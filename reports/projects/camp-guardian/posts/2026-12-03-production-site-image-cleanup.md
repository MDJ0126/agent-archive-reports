---
title: 제작대 미사용 이미지의 사이트 노출 제거
date: 2026-12-03T19:12:29+09:00
---

# 제작대 미사용 이미지의 사이트 노출 제거

## 사용자 요청 사항

사이트에서 노출되는 제작대 미사용 캐릭터 이미지를 몬스터 제외 기준으로 삭제합니다.

## 작업 결과

이전 정리 후에도 사이트의 전체 이미지 선택 목록에 나왔던 이미지 12개(15,779,940바이트)를 삭제했습니다. 네 캐릭터의 공개 시안과 제작대가 실제로 읽는 프롬프트 첨부, 몬스터 이미지는 보존했습니다.

![사이트 이미지 목록 검증](../assets/2026-12-03-production-site-image-cleanup.png)

| 삭제된 파일 | 크기 (바이트) |
|---|---:|
| `dashboard/art/제작대/레온/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/1-레온 (2).png` | 5630 |
| `dashboard/art/제작대/레온/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/2-앞뒤-시안도.png` | 1858205 |
| `dashboard/art/제작대/레온/작업-2026-12-02/concept_sheet/앞뒤-시안도.png` | 2115272 |
| `dashboard/art/제작대/베르사/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/1-베르사.png` | 9400 |
| `dashboard/art/제작대/베르사/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/2-브람-앞뒤-시안도.png` | 1858205 |
| `dashboard/art/제작대/베르사/작업-2026-12-02/concept_sheet/앞뒤-시안도.png` | 2149086 |
| `dashboard/art/제작대/케르반/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/1-케르반.png` | 7732 |
| `dashboard/art/제작대/케르반/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/2-브람.png` | 1858205 |
| `dashboard/art/제작대/케르반/작업-2026-12-02/concept_sheet/앞뒤-시안도.png` | 1947372 |
| `dashboard/art/제작대/하르덴/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/1-하르덴.png` | 5566 |
| `dashboard/art/제작대/하르덴/concept_sheet/프롬프트-첨부/앞뒤-시안도.png/2-브람-앞뒤-시안도.png` | 1858205 |
| `dashboard/art/제작대/하르덴/작업-2026-12-02/concept_sheet/앞뒤-시안도.png` | 2107062 |

## 검증

삭제 전후의 프로젝트 파일 API 및 개별 이미지 URL 응답을 비교했습니다.

## 첨부

- [사이트 이미지 목록 검증](../assets/2026-12-03-production-site-image-cleanup.png)

#제작대 #이미지 #삭제내역
