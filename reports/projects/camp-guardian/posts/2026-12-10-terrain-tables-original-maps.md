---
title: 전술 테이블 확대와 지형 추가, 원본 전투 배경 복원
date: 2026-12-10T12:07:44+09:00
---

# 전술 테이블 확대와 지형 추가, 원본 전투 배경 복원

## 사용자 요청 사항

전술 테이블을 더 크게 만들고 상판 안에 테마별 지형을 추가합니다. 원경에는 자르기 전의 전투맵 다섯 장을 사용하고, 이후 제작한 분리·확장 배경을 정리합니다.

## 작업 결과

테이블 다섯 장을 가로 약 11%, 세로 약 12% 확대했습니다. 이끼 숲에는 뿌리와 이끼 바위, 황혼 산길에는 돌무더기, 붉은 협곡에는 사암, 설원 관문에는 눈더미, 해안 폐허에는 돌담과 해변 돌을 넣었습니다. 중앙의 전투 공간을 열린 지면으로 두었습니다.

전투 씬이 이끼 숲부터 테마별 원본 PNG를 불러오도록 변경하고, 해당 다섯 테마의 분리·확장 PNG 15장과 Godot 가져오기 메타데이터를 게임 에셋 폴더에서 삭제했습니다.

![이끼 숲의 실제 교전 화면](../assets/2026-12-10-terrain-table-combat.png)

![원본 배경과 확대된 새 테이블 5종](../assets/2026-12-10-terrain-tables-overview.png)

## 검증

게임에서 참조하는 원본 PNG 다섯 장의 SHA-256이 최초 보고서 첨부본과 모두 일치합니다. 삭제한 배경을 참조하는 코드와 씬이 없음을 확인했습니다. C# 빌드, Godot 전투 통합 테스트와 대시보드 빌드가 통과했습니다. 첫 교전의 이끼 숲을 실제 화면으로 확인했고 두 번째 교전에서 황혼 산길 원본과 새 테이블이 함께 로드되는 것을 확인했습니다. 나머지 세 테마는 에셋 합성으로 확인했습니다.

## 첨부

- [실제 교전 화면](../assets/2026-12-10-terrain-table-combat.png)
- [테이블 5종 비교](../assets/2026-12-10-terrain-tables-overview.png)

## 내장 ImageGen 생성 프롬프트

### mossy-forest

Edit the source image of Camp Guardian's tactical war table. Keep its perspective, width-to-height ratio, entire existing outer frame and front fascia, and empty transparency around it. The input table is the edit target. Replace its empty inner surface with a miniature landscape built inside the frame. Terrain: weathered earth, irregular patchy moss and leaf litter, patches of low grass, clusters of small boulders with moss and exposed roots, two short stumps. The tabletop should unmistakably read as a miniature real battlefield, with coarse pixel-art relief, layered contours, and tiny contact shadows. Render relatively flat ground throughout the middle 70% width and middle 70% depth so unit feet remain readable and can move through it. Place the taller natural forms primarily in two irregular clusters along the inner back-left and back-right corners and a few low details near the side rims. Preserve a wide open central irregular clearing; make the ground visibly textured but low-contrast. Quarter-view consistent with existing table. No new legs, UI, text, characters, roads that divide the playable area, grid, flames or background. Foreground asset with true transparent alpha outside the original table. Use large crisp pixel clusters and subdued dark-fantasy color.

### twilight-pass

Edit the source image of Camp Guardian's tactical war table. Keep its perspective, width-to-height ratio, entire existing outer frame and front fascia, and empty transparency around it. The input table is the edit target. Replace its empty inner surface with a miniature landscape built inside the frame. Terrain: packed rust-brown mountain soil, small scree, short rough grass, low ledges, worn trail and two stone cairns. The tabletop should unmistakably read as a miniature real battlefield, with coarse pixel-art relief, layered contours, and tiny contact shadows. Render relatively flat ground throughout the middle 70% width and middle 70% depth so unit feet remain readable and can move through it. Place the taller natural forms primarily in two irregular clusters along the inner back-left and back-right corners and a few low details near the side rims. Preserve a wide open central irregular clearing; make the ground visibly textured but low-contrast. Quarter-view consistent with existing table. No new legs, UI, text, characters, roads that divide the playable area, grid, flames or background. Foreground asset with true transparent alpha outside the original table. Use large crisp pixel clusters and subdued dark-fantasy color.

### red-canyon

Edit the source image of Camp Guardian's tactical war table. Keep its perspective, width-to-height ratio, entire existing outer frame and front fascia, and empty transparency around it. The input table is the edit target. Replace its empty inner surface with a miniature landscape built inside the frame. Terrain: fine warm red sand, muted clay tracks, layers of eroded ochre sandstone, patches of pebbles, and low broken rock outcrops. The tabletop should unmistakably read as a miniature real battlefield, with coarse pixel-art relief, layered contours, and tiny contact shadows. Render relatively flat ground throughout the middle 70% width and middle 70% depth so unit feet remain readable and can move through it. Place the taller natural forms primarily in two irregular clusters along the inner back-left and back-right corners and a few low details near the side rims. Preserve a wide open central irregular clearing; make the ground visibly textured but low-contrast. Quarter-view consistent with existing table. No new legs, UI, text, characters, roads that divide the playable area, grid, flames or background. Foreground asset with true transparent alpha outside the original table. Use large crisp pixel clusters and subdued dark-fantasy color.

### snow-gate

Edit the source image of Camp Guardian's tactical war table. Keep its perspective, width-to-height ratio, entire existing outer frame and front fascia, and empty transparency around it. The input table is the edit target. Replace its empty inner surface with a miniature landscape built inside the frame. Terrain: light dusting of bluish snow over dark frost-hardened soil, little tracks in the snow, low snow banks, and half-buried rock. The tabletop should unmistakably read as a miniature real battlefield, with coarse pixel-art relief, layered contours, and tiny contact shadows. Render relatively flat ground throughout the middle 70% width and middle 70% depth so unit feet remain readable and can move through it. Place the taller natural forms primarily in two irregular clusters along the inner back-left and back-right corners and a few low details near the side rims. Preserve a wide open central irregular clearing; make the ground visibly textured but low-contrast. Quarter-view consistent with existing table. No new legs, UI, text, characters, roads that divide the playable area, grid, flames or background. Foreground asset with true transparent alpha outside the original table. Use large crisp pixel clusters and subdued dark-fantasy color.

### coastal-ruins

Edit the source image of Camp Guardian's tactical war table. Keep its perspective, width-to-height ratio, entire existing outer frame and front fascia, and empty transparency around it. The input table is the edit target. Replace its empty inner surface with a miniature landscape built inside the frame. Terrain: weathered sand and small olive pebbles, low broken masonry, tide-worn stones, short dry seagrass and deposits of driftwood. The tabletop should unmistakably read as a miniature real battlefield, with coarse pixel-art relief, layered contours, and tiny contact shadows. Render relatively flat ground throughout the middle 70% width and middle 70% depth so unit feet remain readable and can move through it. Place the taller natural forms primarily in two irregular clusters along the inner back-left and back-right corners and a few low details near the side rims. Preserve a wide open central irregular clearing; make the ground visibly textured but low-contrast. Quarter-view consistent with existing table. No new legs, UI, text, characters, roads that divide the playable area, grid, flames or background. Foreground asset with true transparent alpha outside the original table. Use large crisp pixel clusters and subdued dark-fantasy color.

#캠프-가디언 #전투맵 #전술-테이블 #지형
