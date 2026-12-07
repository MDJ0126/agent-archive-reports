---
title: PixelLab 작업별 양식과 ImageGen 생성 카드
date: 2026-12-07T16:51:10+09:00
---

# PixelLab 작업별 양식과 ImageGen 생성 카드

## 사용자 요청 사항

채팅 메뉴에서 모델을 표시하고 작업별 입력 양식을 엽니다. ImageGen은 결과가 준비되기 전에 진행 영역을 표시합니다.

## PixelLab 양식

스타일 레퍼런스는 PixelLab Pro 스타일 생성, 바리에이션은 PixelLab Pro 후보 4장, 애니메이션은 PixMiniMax (MiniMax H3) 8프레임, 단일 도트 편집은 Pixen을 사용합니다. 기존 채팅 이미지와 새 파일을 용도별 입력 슬롯에 선택할 수 있습니다. 폼 제출은 모델과 입력 값을 채팅으로 전달해 PixelLab 생성 승인을 준비합니다.

![PixelLab Pro 바리에이션 전용 양식](../assets/2026-12-07-codex-pixellab-task-form.png)

## ImageGen 생성 카드

ImageGen 시작 시 전용 영역을 표시합니다. 숫자 진행률이 제공되면 퍼센트를 표시하고, 없는 동안에는 진행 막대를 사용합니다. 결과 파일이 준비되면 기존 이미지 미리보기를 제공합니다.

![결과 파일이 준비되기 전 ImageGen 카드](../assets/2026-12-07-codex-imagegen-progress-card.png)

## 검증

Edge에서 네 양식의 모델과 입력 슬롯, 공격 캔버스 기본값, 기존 작성창 문구 보존, 모의 채팅으로의 양식 전송을 검증했습니다. ImageGen의 수치 없는 상태, 모의 47% 이벤트, 저장된 PNG 표시 및 완료 시 중복 방지를 확인했습니다. PixelLab 생성은 실행하지 않았습니다.

## 첨부

- [PixelLab 전용 양식](../assets/2026-12-07-codex-pixellab-task-form.png)
- [ImageGen 진행 카드](../assets/2026-12-07-codex-imagegen-progress-card.png)

#캠프-가디언 #대시보드 #Codex #PixelLab #ImageGen
