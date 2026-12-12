---
title: Pixelcore 스킬 조사
date: 2026-12-12T22:55:04+09:00
---

# Pixelcore 스킬 조사

## 사용자 요청 사항

Pixelcore 스킬의 기능과 사용 방법을 조사합니다.

## 작업 결과

xikhar/pixelcore는 MIT 라이선스의 에이전트 스킬입니다. 텍스트나 이미지 참조에서 구도와 팔레트를 계획한 뒤 JavaScript로 깊이, 형태, 재질, 조명과 움직임을 구현합니다. WebGL2 엔진은 광원, 그림자, 반사를 계산하고 결과를 지정한 팔레트에 맞춥니다. 정지 화면, 루프, UI, 캐릭터 모델 시트와 브라우저 게임을 다룹니다. [공식 저장소와 갤러리](https://github.com/xikhar/pixelcore#gallery)

![Pixelcore 렌더링 과정](../assets/2026-12-12-pixelcore-research.png)

캠프 가디언에서는 횃불, 안개, 물 반사처럼 시간에 따라 조명이 바뀌는 배경과 연출이 적합한 후보입니다. 기존 캐릭터 이미지는 참조로 분석하며 장면의 텍스처로 붙이지 않는 방식이어서, 동일한 스프라이트를 유지한 모션 제작에는 재작도 비용이 듭니다. Godot에서 동적 조명까지 사용하려면 별도의 구현이 필요합니다. [스킬 원문](https://github.com/xikhar/pixelcore/blob/main/skills/pixelcore/SKILL.md)

## 검증

공식 README, SKILL.md, 변경 기록의 0.2.0을 확인했습니다. 로컬 스크립트 요구 사항은 Node.js 22 이상과 Chrome 또는 Chromium입니다. ffmpeg를 사용하면 GIF와 MP4를 기록할 수 있으며, ffmpeg가 없으면 PNG 프레임을 저장합니다. 설치 명령은 `npx skills add xikhar/pixelcore --skill pixelcore`입니다. 실제 설치와 렌더링, Godot 반입은 미검증입니다. [실행 요구 사항](https://github.com/xikhar/pixelcore#requirements) · [변경 기록](https://github.com/xikhar/pixelcore/blob/main/CHANGELOG.md)

## 첨부

- [Pixelcore 렌더링 과정](../assets/2026-12-12-pixelcore-research.png)

#Pixelcore #스킬-조사 #픽셀아트 #WebGL2 #캠프-가디언
