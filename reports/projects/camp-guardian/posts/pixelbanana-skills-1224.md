---
title: PixelBanana의 도트 생성 방식과 Codex 지원 범위 조사
date: 2026-12-24T23:36:03+09:00
---

# PixelBanana의 도트 생성 방식과 Codex 지원 범위 조사

## 사용자 요청 사항

GitHub에서 ‘픽섹 바나나’로 지칭한 프로젝트를 찾아 기능과 사용 조건을 확인해 달라는 요청입니다.

## 작업 결과

![정지 이미지와 동작 시트, 영상 변환의 출력 및 제약](../assets/pixelbanana-skills-1224.png)

이름과 게임 그래픽 용도를 바탕으로 [pkid9212/pixelbanana-skills](https://github.com/pkid9212/pixelbanana-skills)를 조사했습니다. Chrome에서 Gemini에 격자와 견본을 보내고 로컬 Python 도구가 결과를 한 칸씩 읽어 원래 크기의 PNG로 만듭니다. 격자가 어긋나면 다시 생성해야 할 수 있습니다. 512픽셀은 256픽셀 초안에 이어 영역별로 다시 그립니다.

[Codex 안내](https://github.com/pkid9212/pixelbanana-skills/blob/main/codex/README.md)와 [설치 코드](https://github.com/pkid9212/pixelbanana-skills/blob/main/codex/install.py)에서 정지 이미지용 스킬과 공용 도구만 설치하는 것을 확인했습니다. Chrome 확장, 이미지 생성이 가능한 Gemini 계정, Python 3.11 이상이 필요합니다. 참조 이미지를 쓰면 Gemini로 전송됩니다.

[8방향 제작 코드](https://github.com/pkid9212/pixelbanana-skills/blob/main/pixelbanana-anim/lab/tools/eight.py)는 다섯 방향을 그리고 세 방향을 좌우 반전합니다. 양손의 장비가 다르면 손이 바뀌어 보일 수 있습니다. [측면 동작 코드](https://github.com/pkid9212/pixelbanana-skills/blob/main/pixelbanana-anim/lab/tools/anim.py)는 지상 동작에서 가장 아래쪽 픽셀을 정렬합니다. 무기가 발보다 아래로 내려가는 포즈는 발 위치를 확인해야 합니다. [영상 방식](https://github.com/pkid9212/pixelbanana-skills/blob/main/pixelbanana-video-anim/SKILL.md)은 별도로 Veo를 이용해 대기와 걷기를 추출합니다.

## 검증

[공개 공격 예시](https://github.com/pkid9212/pixelbanana-skills/blob/main/docs/attack_check.png)에서 기준 캐릭터와 공격 네 프레임을 확인했습니다. 캠프 가디언의 tools/production/process-character-dot.mjs는 고해상도 원본을 96×96 시안으로 맞추는 과정에서 캐릭터 높이와 발 기준선을 지정합니다. 정지 이미지 시안과 포즈 구성에 먼저 활용하고 최종 후처리는 기존 도구를 유지하는 편을 권합니다.

저장소 문서와 코드, 제작자가 공개한 샘플을 확인했습니다. 스킬 설치, Gemini 생성, 게임 적용 및 빌드는 수행하지 않았습니다.

## 첨부

- [PixelBanana 지원 범위 요약 도표](../assets/pixelbanana-skills-1224.png)

#PixelBanana #픽셀아트 #Gemini #Codex #스프라이트시트 #캠프가디언
