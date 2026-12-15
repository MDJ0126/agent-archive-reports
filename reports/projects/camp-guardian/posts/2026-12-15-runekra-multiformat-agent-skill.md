---
title: RUNEKRA 리소스 메타데이터 스킬과 형식 확장
date: 2026-12-15T13:54:57+09:00
---

# RUNEKRA 리소스 메타데이터 스킬과 형식 확장

## 사용자 요청 사항

이미지와 영상 등 프로젝트 리소스의 기존 메타데이터를 갱신하고 RUNEKRA 태그를 넣는 에이전트 전용 스킬을 요청했습니다.

## 작업 결과

Codex 사용자 스킬을 등록하고 프로젝트 도구에 이미지와 미디어 컨테이너 처리를 추가했습니다. 배포 리소스 제작 가이드에 적용 순서와 보존 범위를 기록했습니다.

## 검증

프로젝트에서 지원 형식 1,220개를 검사했습니다. OGG 15개, OGV 1개, GIF 2개, WAV 1개를 갱신했습니다. OGG·OGV의 압축 스트림 해시를 대조했고, JPEG·WebP 샘플의 RGBA와 재실행 결과를 비교했습니다. 잠긴 PNG 1개와 SVG·폰트 12개는 매니페스트에 기록했습니다. 게임 내 재생과 나머지 미디어 컨테이너는 미검증입니다.

![메타데이터 갱신 검증 요약](../assets/runekra-resource-metadata-verification.png)

## 첨부

- [메타데이터 갱신 검증 요약](../assets/runekra-resource-metadata-verification.png)

#RUNEKRA #메타데이터 #리소스 #Codex-스킬
