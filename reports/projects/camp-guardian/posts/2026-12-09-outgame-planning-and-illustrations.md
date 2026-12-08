---
title: 아웃게임 기획 페이지와 섹션별 삽화 추가
date: 2026-12-09T01:17:22+09:00
---

# 아웃게임 기획 페이지와 섹션별 삽화 추가

## 사용자 요청 사항

게임 기획 탭에 아웃게임 시스템을 별도 페이지로 추가하고, 스킬 트리 참고 이미지와 수집·프리셋 편성·전투 중 무작위 등장 흐름을 정리합니다. 게임 기획 문서의 주요 섹션에 이미지젠 삽화를 추가합니다.

## 작업 결과

아웃게임 시스템과 실시간 카드 대전을 게임 기획 탭에서 오갈 수 있게 연결했습니다. 아웃게임에는 카드 언팩과 도감, 동료 섭외, 지휘관 스킬 트리, 장비 수집과 프리셋을 정리했습니다. 보유 항목을 편성한 뒤 카드·동료·장비가 각 프리셋에서 무작위로 등장하는 시점을 명시했습니다. 참고용 스킬 트리 스크린샷과 전투 프로토타입 GIF를 포함했습니다.

기본 이미지젠으로 아웃게임 섹션 삽화 5장과 실시간 카드 대전 섹션 삽화 4장을 제작했습니다. 원본 PNG는 캠프 가디언의 `dashboard/site/outgame/`과 `dashboard/site/combat/`에 저장했습니다.

![아웃게임 프리셋과 등장 흐름의 대시보드 화면](../assets/20261209-outgame-planning.png)

![실시간 카드 대전 부대 성장과 편성의 대시보드 화면](../assets/20261209-combat-planning-art.png)

## 검증

대시보드 빌드에 19개 페이지가 포함됐습니다. 문서 관계도에서 새 Markdown을 확인했습니다. Edge 격리 미리보기에서 기획 탭 이동과 두 페이지의 이미지 11개 로드 및 본문 너비를 확인했습니다.

## 이미지젠 프롬프트

- **card-unpack.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. A sealed waxed parchment tactical card pack bursting open on a war-room table, five illustrated medieval spell cards fanned out, and a leather collection codex with a neat card grid, clearly depicting pack opening and a card collection. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **companion-recruitment.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. A commander recruits distinct recruits at a camp firelit hall, armored shield bearer, hooded archer and staff mage across a wooden table. An open illustrated companion catalogue in foreground shows their portraits in rows. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **commander-skill-tree.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. An original fantasy tactical RPG skill tree concept, a central command seal with clear connected nodes radiating outward into distinct multi-tier branching paths, cyan card magic, emerald companions, amber equipment. Fine luminous edges on a dark map, readable branching graph, no text, no existing game UI. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **equipment-collection.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. An open equipment chest revealing a rune sword, shield, chainmail and ring, with a nearby armory catalogue laid out as an illustrated equipment grid. Show that loot and cataloguing are distinct but connected. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **battle-presets.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. A top-down commander table with three clearly separated collections arranged side by side, a hand of tactical spell cards, companion portraits, and armor and weapon tokens. Below the pools several of each kind emerge onto a single miniature arena, visually communicating a selected pool leading to a smaller randomized draw, no text. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **battle-flow.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. Three adjacent scenes clearly progressing left to right as a wordless storyboard: arranging miniature units and cards at a camp table, two groups fighting across a real-time board with a commander raising a tactical card, then the surviving commander reorganizing the formation back at camp. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **squad-growth.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. A game-design concept illustration: on the left the same dark-haired shield knight grows from plain leather to reinforced steel to ornate veteran armor with one, two and three small gold stars above each respective incarnation. On the right differing guardian companions stand united beneath a shared cyan rune, with a visible sword and shield in the foreground. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **card-targeting.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. An overhead tabletop skirmish concept illustrating tactical card targeting, an amber card held in the bottom foreground, a single allied miniature with a clear cyan targeting ring, a rival miniature with a red mark, and a faint rectangular placement highlight on empty tiles for a stone wall. Readable as game-design art. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.
- **battle-counterplay.png** — Landscape section illustration for Camp Guardian, an original medieval tactical RPG design document. Two opposing fantasy commanders standing behind opposite ends of a compact tactical arena. A shield bearer is covered by a luminous azure ward, a rear archer is struck by a muted violet weakening curse, and a rising stone wall splits the opposing front and rear ranks. Clear spatial storytelling. Cohesive premium hand-pixelled art, crisp clustered pixels, restrained charcoal and warm amber palette with cyan accents, dark readable background, clear silhouettes, no typography, no watermarks, no logos. Wide composition.

## 첨부

- [아웃게임 기획 화면](../assets/20261209-outgame-planning.png)
- [실시간 카드 대전 기획 화면](../assets/20261209-combat-planning-art.png)

#캠프-가디언 #게임-기획 #아웃게임 #프리셋 #실시간-카드-대전 #이미지젠
