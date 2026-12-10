---
title: 증원 소환 카드와 등장 연출 세 가지
date: 2026-12-10T16:55:00+09:00
---

# 증원 소환 카드와 등장 연출 세 가지

## 사용자 요청 사항

전투 중 유닛이 하늘에서 낙하하거나, 좌우에서 날아오거나, 땅의 마법진에서 올라오는 세 가지 연출과 이를 사용하는 소환 카드 한 장을 제작합니다.

## 작업 결과

마나 5를 써서 아군 진영의 빈 땅에 수호자를 부르는 증원 소환 카드를 추가했습니다. 유효한 카드 사용마다 낙하·포물선 비행·마법진 순으로 연출합니다. 낙하는 착지 때 기존 다운 모션을 재생하고, 포물선 비행은 아군과 적군이 각각 왼쪽과 오른쪽에서 진입합니다. 마법진은 바닥에 먼저 나타나고 유닛이 서서히 드러납니다. 연출이 끝난 유닛이 교전에 합류합니다.

![증원 소환 카드와 실제 전투](../assets/2026-12-10-summon-entrances.png)

## 검증

Godot 실제 교전 재생에서 세 연출과 다운 모션, 소환 완료 후 전열 등록을 확인했습니다. 회귀 테스트에서 빈 지점에 소환할 때의 마나 차감과 실패·취소 시 마나 보존을 확인했습니다. 창 모드 회귀 실행에서 한 차례 방어막 조준이 실패했고, 독립 헤드리스 재검증에서 방어막을 포함한 전체 테스트가 종료 코드 0으로 통과했습니다. 기존 종료 리소스 정리 메시지가 남아 있습니다.

![세 가지 소환 연출 재생](../assets/2026-12-10-summon-entrances.gif)

## 카드 삽화

내장 이미지 생성 도구에 기존 카드 삽화 아틀라스를 화풍 참조로 사용했습니다.

> Vertical card illustration for Camp Guardian, using the supplied existing card-art atlas strictly as palette/pixel density reference, one single illustration. A single anonymous steel armored warrior silhouette materializes above a luminous muted jade and pale amber summoning circle in dark mossy glade, low slabs and ochre dust. Ancient forest battle fantasy, dramatic broad olive charcoals and umber silhouette, light concentrated at feet as sharp pixel clusters, crisp chunky game pixel art, no black outlines, no realism. The warrior and magic circle stay centered and inside middle 55% horizontally and vertically for portrait crop. Portrait 3:4. No HUD, borders, labels, text, numbers, logo, card frame or UI.

## 첨부

- [증원 소환 카드 전투 캡처](../assets/2026-12-10-summon-entrances.png)
- [세 가지 소환 연출 GIF](../assets/2026-12-10-summon-entrances.gif)

#캠프-가디언 #전투 #증원-소환 #카드 #등장-연출
