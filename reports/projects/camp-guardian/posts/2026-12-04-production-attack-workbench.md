---
title: 제작대 공격 모션의 Pixel Workbench 후처리 자동 적용
date: 2026-12-04T19:17:15+09:00
---

# 제작대 공격 모션의 Pixel Workbench 후처리 자동 적용

## 사용자 요청 사항

공격 및 특수 공격 생성 후 Pixel Workbench를 항상 적용하고, 브람 공격 1의 프롬프트에서 이펙트 금지 여부를 확인합니다.

## 작업 결과

새 공격·특수 공격 요청은 생성이 완료되면 갤러리 결과에 무료 repair의 defringe·stray를 적용합니다. 이후 시작 이미지 복사본을 제외한 8프레임과 Workbench 결과 ID를 등록합니다. 브람 공격 1에는 효과 금지 문구가 없고, 검기나 타격광을 요청하는 문구도 없었습니다.

![자동 적용에 사용한 기존 브람 Workbench 비교 시험](../assets/2026-12-04-bram-workbench-cleanup.gif)

## 검증

테스트 12개가 통과했습니다. 기존 브람 Workbench 실결과 9칸을 등록용 8프레임으로 변환하는 경로를 검증했습니다. 실제 제작대에서 새 생성부터 자동 후처리까지 이어지는 전체 작업은 실행하지 않았습니다. 커밋 b03d34cc9를 main에 푸시했습니다.

## 첨부

- [기존 Workbench 후처리 비교 GIF](../assets/2026-12-04-bram-workbench-cleanup.gif)

#제작대 #공격 #특수-공격 #PixelLab #Pixel-Workbench
