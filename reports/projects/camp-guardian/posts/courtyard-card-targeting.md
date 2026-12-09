---
title: 성벽 앞뜰 전투 화면과 카드 조준 UI
date: 2026-12-09T13:11:27+09:00
---

# 성벽 앞뜰 전투 화면과 카드 조준 UI

## 사용자 요청 사항

이전 카드 조준 GIF의 화면 구성에 맞추고, 추가로 첨부한 횃불과 성벽, 금테 UI가 보이는 장면을 참고합니다.

## 작업 결과

- 중앙에 전장과 양측 부대를 놓고, 왼쪽 위에는 아군별 초상화와 체력, 중앙 위에는 교전과 남은 시간 및 점수를 배치했습니다.
- 금테 하단에 지휘관 초상과 조작 안내, 부채꼴 손패, 지휘력 수치를 배치했습니다. 마우스 또는 숫자 1–3으로 고른 카드가 올라오며 대상 후보는 발밑 타원으로 확인합니다. 포인터가 가리키는 유효 대상은 금색으로 표시됩니다.
- 첨부 이미지의 성벽과 횃불을 반영한 전장을 내장 ImageGen으로 생성했습니다. 원본은 캠프 가디언의 `dashboard/art/battle/torchlit-courtyard.png`, 928×522 게임용 배경은 `game/assets/battle/torchlit-courtyard.png`입니다.

![아군을 조준하는 실제 전투 화면](../assets/courtyard-card-targeting.png)

## 검증

- Godot .NET에서 마우스와 숫자키로 카드를 선택하고, 조준 취소와 잘못된 대상에서 지휘력이 유지되는지 확인했습니다. 정상 발동, 보호막 흡수, 장벽 만료, 다음 교전 준비도 검증했습니다.
- 캠페인 저장 슬롯에서 전투 진입, 설정 일시정지·재개 및 마을 복귀 검사가 통과했습니다. 헤드리스 실행 한 번에서 종료 시 리소스 정리 경고가 출력됐습니다.
- Godot 렌더에서 카드와 지휘 패널의 여백, 적·아군과 조준 대상의 색 구분을 확인하고 코드 다이어그램 미리보기를 갱신했습니다.

![성벽 전장의 조준과 카드 발동](../assets/courtyard-card-targeting.gif)

## ImageGen 프롬프트

> Create an original GAME BACKGROUND ONLY for Camp Guardian, based on the supplied reference as art direction. Wide 16:9 pixel-art game stage, front view with shallow elevated perspective on a wide cobblestone courtyard. Dark crenellated medieval stone wall across the back, at upper half, night sky above, two warm orange wall torches flanking a central dark gold-trimmed heraldic banner; muted burgundy banners near the two edge towers. Wall meets ground at 43 percent of image height. Open unobstructed continuous warm charcoal and umber stone ground across full width from 43 percent to bottom; quiet midtones for readable unit sprites. Small stones in extreme lower corners only. Clean chunky pixels, rich hand-placed pixel textures, a dark cool rim and warm amber lighting, original medieval fantasy game. No people, knights, creatures, portraits, commands, cards, interface, no bottom panel, text, symbols resembling lettering, logos, or watermark. Fill entire 16:9 canvas with environment. Preserve clear depth and front-facing stage organization of reference, remove all characters, UI, and their shadows.

## 첨부

- [카드 조준 화면](../assets/courtyard-card-targeting.png)
- [성벽 전장의 조준과 카드 발동 GIF](../assets/courtyard-card-targeting.gif)

#캠프-가디언 #Godot #카드-대전 #타기팅 #성벽-전장 #전투-HUD #ImageGen
