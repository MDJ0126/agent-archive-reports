---
title: Pixelcore 프로젝트 설치와 배경화면 참조 테스트
date: 2026-12-12T22:58:56+09:00
---

# Pixelcore 프로젝트 설치와 배경화면 참조 테스트

## 사용자 요청 사항

캠프 가디언 프로젝트에 Pixelcore 스킬을 설치하고 현재 Windows 배경화면을 참조로 테스트합니다.

## 작업 결과

프로젝트 루트의 `.agents/skills/pixelcore`에 공식 스킬과 내장 엔진, CLI 스크립트를 함께 설치했습니다. 소스는 GitHub 리비전 `d6ed15e496217985402e6ef0f6c37bb6d35d7b42`로 확인했습니다. [공식 소스](https://github.com/xikhar/pixelcore/tree/d6ed15e496217985402e6ef0f6c37bb6d35d7b42/skills/pixelcore)

## 검증

Windows에 설정된 배경화면 원본을 로컬에서 직접 읽어 `refkit plan`으로 480×270 장면 계획, 비교 이미지, 구도 시안을 만들었습니다. 깊이 레이어 5개, 형태 28개, 팔레트 24색을 얻었습니다. `plan-check`는 누락과 모순 없이 통과했습니다. 이 결과는 원본의 색과 덩어리를 분석한 초기 구도입니다. 검증 이미지에는 수치와 결과를 기록했습니다.

![Pixelcore 참조 분석 검증 결과](../assets/2026-12-12-pixelcore-wallpaper-test.png)

## 첨부

- [참조 분석 검증 결과](../assets/2026-12-12-pixelcore-wallpaper-test.png)

#Pixelcore #스킬-설치 #참조-이미지 #픽셀아트 #캠프-가디언
