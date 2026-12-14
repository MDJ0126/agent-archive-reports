---
title: GDC 사운드 라이브러리 7145개 검색 및 개별 미리듣기
date: 2026-12-14T21:30:50.4333545+09:00
---

# GDC 사운드 라이브러리 7145개 검색 및 개별 미리듣기

## 사용자 요청 사항
설치하지 않은 효과음도 검색하고 가능한 파일만 개별 전송하도록 범용 효과음 추출기를 GDC 전용으로 전환합니다.

## 작업 결과
[Sonniss 아카이브](https://sonniss.com/gameaudiogdc/)와 [공개 ZIP 목록](https://github.com/yansixing/gdc-bundle-finder), [미러](https://ftpmirror.your.org/pub/misc/) 목차를 대조했습니다. 73개 파트 7145개 중 5668개는 파트 전체 설치 없이 미리듣는 대상입니다. 나머지 1447개는 설치 후 재생하며 512 MiB 초과 30개는 검색만 지원합니다.

![마법 효과음 검색](../assets/gdc-search-1214.png)

## 검증
21페이지 빌드와 별도 Chrome 검증에서 설치된 두 ZIP의 317개를 인식하고 WAV를 열었습니다. 연도별 2015~2020년 원격 ZIP에서 30바이트씩 정상 헤더를 받았습니다. 선택한 음원의 압축 해제와 무결성은 기존 로컬 ZIP을 부분 전송 응답으로 이용해 검증했습니다. 원격 음원 본문이나 전체 ZIP을 받지 않았고 모든 음원의 재생 및 청감은 확인하지 않았습니다.

![설치된 음원 미리듣기](../assets/gdc-preview-1214.png)

## 첨부
- [검색 화면](../assets/gdc-search-1214.png)
- [미리듣기 화면](../assets/gdc-preview-1214.png)

#GDC #사운드 #Sonniss #음원검색 #개별재생
