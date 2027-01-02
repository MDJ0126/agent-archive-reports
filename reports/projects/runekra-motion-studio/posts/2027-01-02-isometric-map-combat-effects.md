---
title: 시점을 조절하는 타일맵과 전투 이펙트 6종 개편
date: 2027-01-02T12:52:50+09:00
---

# 시점을 조절하는 타일맵과 전투 이펙트 6종 개편

## 사용자 요청 사항

타일맵과 전투 이펙트의 완성도를 높이고 아이소매트릭처럼 각도를 조절할 수 있도록 해 달라는 요청을 받았습니다. 각 기능에서 실제 결과를 뽑아 보며 반복되는 무늬와 부자연스러운 배치, 효과마다 비슷한 움직임을 점검했습니다.

## 작업 결과

### 시점과 타일맵 편집

![아이소매트릭 편집 화면과 칸 표시](../assets/2027-01-02-isometric-map-combat-effects-editor.png)

**Ctrl+9 → 맵과 타일 → 타일맵 편집**에서 시점을 아이소매트릭으로 고릅니다. 마우스를 올리면 선택할 바닥 칸에 테두리가 나타납니다. 왼쪽 드래그로 칠하고 오른쪽으로 지웁니다. 집과 나무는 발밑의 칸을 기준으로 배치합니다.

![강변 마을 30도](../assets/2027-01-02-isometric-map-combat-effects-village.png)

강변 마을을 내려다보는 각도 30°, 칸 크기 24픽셀로 출력했습니다. 도로가 현관과 다리로 이어지고, 같은 잔디에도 칸마다 다른 무늬를 적용합니다. 집에는 처마와 기와 줄눈, 옆면과 창문을 그렸습니다. 지형·건물·프랍을 각각 내보낼 수 있습니다.

![같은 마을의 시점 변화](../assets/2027-01-02-isometric-map-combat-effects-angles.gif)

같은 배치를 15°에서 60°까지 바꾼 결과입니다. 바닥과 벽, 가구의 윗면과 옆면이 각도에 맞춰 달라집니다. 집과 나무는 세워 놓은 2D 스프라이트라서 지붕 뒤편까지 자유롭게 회전하지는 않습니다. 작은 칸에서는 픽셀 반올림 때문에 이웃한 각도가 같아 보일 수 있습니다.

![강변 마을 탑다운](../assets/2027-01-02-isometric-map-combat-effects-top.png)

동일한 마을의 탑다운 화면입니다. 지형과 프랍의 좌표를 유지한 채 시점을 바꿉니다. 처음부터 직접 그릴 때는 시작 배치에서 빈 지형을 선택합니다.

![숲·석성·설원·사막 테마](../assets/2027-01-02-isometric-map-combat-effects-seasons.png)

왼쪽 위부터 숲·석성·설원·사막 순입니다. 바닥과 절벽, 수목과 지붕의 색을 테마에 맞췄습니다.

![숲길 배치](../assets/2027-01-02-isometric-map-combat-effects-path.png)

숲길 배치에서 길이 휘어지는 구간과 나무가 서로 가리는 부분을 확인했습니다. 시드를 바꾸면 주변 식생과 바위 배치가 바뀝니다.

![탑다운 지형 확장](../assets/2027-01-02-isometric-map-combat-effects-extended.png)

거울 반사로 집까지 뒤집혀 보이던 맵 확장에 테마 연결을 추가했습니다. 탑다운 지도의 원본 영역은 그대로 두고 가장자리의 색으로 길과 물을 판별해 이어 그립니다. 원본과 칸 크기나 색이 크게 다르면 끊긴 부분을 브러시로 정리해야 합니다.

[이전 타일맵의 반복 무늬와 배치 검토](2027-01-02-tilemap-visual-review.md)

### 실내, 건축 키트와 타일 재질

![두 시점에서 본 서재](../assets/2027-01-02-isometric-map-combat-effects-room.png)

책장과 카펫이 있는 서재를 두 시점에서 확인했습니다. 기울기에 따라 벽의 면을 연결하고, 침대·탁자·상자의 상판과 다리를 따로 그립니다. 서재의 자동 배치는 7×6칸 이상에서 작동합니다.

![기본 실내와 가구 분리](../assets/2027-01-02-isometric-map-combat-effects-cutout.png)

기본 실내, 분리 영역과 추출 결과입니다. 바닥 명암을 줄여 네 테마 모두에서 가구 세 개를 분리했습니다. 얇게 이어진 그림자를 끊는 설정은 가는 장식도 지울 수 있습니다. 카펫과 겹치는 가구는 실내 도구에서 개별 PNG를 내보내는 편이 정확합니다.

![등각 건축 키트 20종](../assets/2027-01-02-isometric-map-combat-effects-kit.png)

건축 키트의 등각 출력 20종입니다. 주택·나무처럼 큰 부품도 한 칸 안에 억지로 줄이지 않고 발밑을 기준으로 배치합니다.

![도로와 지형 16가지 연결 조합](../assets/2027-01-02-isometric-map-combat-effects-tiles.png)

윗줄은 도로와 교차로, 아랫줄은 지형 오토타일입니다. 각 16개 연결 조합을 사각·육각·등각 모양으로 확인했습니다. 육각은 출력 모양에 적용되며 연결 정보는 네 방향 또는 네 모서리를 사용합니다.

![타일 모양 3종과 재질 6종](../assets/2027-01-02-isometric-map-combat-effects-materials.png)

테마 지형·돌길·물결·마루·석벽·기와입니다. 원본 이미지를 비우면 재질을 고를 수 있습니다.

![재질별 반복 검수](../assets/2027-01-02-isometric-map-combat-effects-texture.png)

여섯 재질을 각각 가로세로 세 번 이어 붙여 반복 상태를 확인했습니다.

### 전투 이펙트

![전투 이펙트 개편 전후](../assets/2027-01-02-isometric-map-combat-effects-compare.gif)

위는 기존 방식, 아래는 새 방식입니다. 같은 색과 장수로 맞춰 차이를 확인했습니다. 비교용 GIF만 프레임당 80밀리초로 늦췄습니다.

![전투 이펙트 6종](../assets/2027-01-02-isometric-map-combat-effects-effects.gif)

위쪽부터 검기·타격·폭발, 발사체·마법진·불꽃입니다. 96픽셀, 12장, 프레임당 60밀리초로 재생했습니다. 이펙트와 지도는 로컬에서 계산합니다.

![효과별 중간 프레임](../assets/2027-01-02-isometric-map-combat-effects-frames.png)

검기는 앞날을 빠르게 휘두른 뒤 꼬리가 따라옵니다. 타격은 짧은 섬광을 중심으로 파편이 흩어지고 폭발은 불덩이가 식으면서 연기가 흩어집니다. 발사체는 진행 방향 뒤에 잔광이 남고 마법진은 안팎 고리가 서로 반대로 회전합니다. 불꽃은 위로 타오르는 곡선과 불씨를 반복합니다.

![검기의 광륜과 본체, 불꽃 및 합성](../assets/2027-01-02-isometric-map-combat-effects-layers.png)

왼쪽부터 검기의 광륜·본체·불꽃·합성본입니다. 광륜 강도와 불꽃 수를 따로 조절합니다. 반투명 광륜은 게임용 PNG 시트에 보존됩니다. 투명 GIF는 반투명을 표현할 수 없어 비교 GIF에는 배경색을 깔았습니다.

![전투 이펙트 설정 화면](../assets/2027-01-02-isometric-map-combat-effects-fx-ui.png)

기존 제작 도구의 캐릭터 결과를 불러와 미리보기 위치를 캐릭터 뒤로 지정했습니다.

![캐릭터 앞뒤 마법진 비교](../assets/2027-01-02-isometric-map-combat-effects-caster.gif)

같은 마법진을 캐릭터 앞과 뒤에 합성한 모습입니다. 얼굴이 가려지는 정도를 비교할 수 있고, 두 설정에서 내보내는 효과 시트는 같습니다.

[초기 제작 도구 화면과 결과](2027-01-02-production-workshop.md)

## 검증

- 편집기의 별도 테스트 창에서 실제 화면을 캡처했습니다. Qt로 등각 칸을 클릭해 배치하고 레이어별 지우기와 실행 취소, 각도 변경, 저장과 다시 열기를 확인했습니다. 물리 마우스로 장시간 그리는 작업은 확인하지 않았습니다.
- 네 가지 칸 크기와 네 각도에서 투영된 칸 중심과 편집 좌표를 대조했습니다. 새 레이어를 다시 합성한 결과와 전체 출력이 일치했습니다. 기존 프로젝트는 기존 방식으로 열리며 표현 설정에서 새 방식을 선택할 수 있습니다.
- 전체 테스트 410개 중 409개 통과, 선택 입력 파일이 필요한 1개 건너뜀입니다. 관련 테스트 16개를 별도로 다시 실행해 모두 통과했습니다. 정적 검사와 변경 구간의 공백 검사도 통과했습니다.
- 이미지 15개와 GIF 4개를 확인하고 메타데이터 정리 및 재검사를 마쳤습니다. 모두 처음부터 깨끗했고 미처리·실패는 없었습니다.

## 첨부

- [아이소매트릭 편집 화면과 칸 표시](../assets/2027-01-02-isometric-map-combat-effects-editor.png)
- [강변 마을 30도](../assets/2027-01-02-isometric-map-combat-effects-village.png)
- [같은 마을의 시점 변화](../assets/2027-01-02-isometric-map-combat-effects-angles.gif)
- [강변 마을 탑다운](../assets/2027-01-02-isometric-map-combat-effects-top.png)
- [숲·석성·설원·사막 테마](../assets/2027-01-02-isometric-map-combat-effects-seasons.png)
- [숲길 배치](../assets/2027-01-02-isometric-map-combat-effects-path.png)
- [탑다운 지형 확장](../assets/2027-01-02-isometric-map-combat-effects-extended.png)
- [두 시점에서 본 서재](../assets/2027-01-02-isometric-map-combat-effects-room.png)
- [기본 실내와 가구 분리](../assets/2027-01-02-isometric-map-combat-effects-cutout.png)
- [등각 건축 키트 20종](../assets/2027-01-02-isometric-map-combat-effects-kit.png)
- [도로와 지형 16가지 연결 조합](../assets/2027-01-02-isometric-map-combat-effects-tiles.png)
- [타일 모양 3종과 재질 6종](../assets/2027-01-02-isometric-map-combat-effects-materials.png)
- [재질별 반복 검수](../assets/2027-01-02-isometric-map-combat-effects-texture.png)
- [전투 이펙트 개편 전후](../assets/2027-01-02-isometric-map-combat-effects-compare.gif)
- [전투 이펙트 6종](../assets/2027-01-02-isometric-map-combat-effects-effects.gif)
- [효과별 중간 프레임](../assets/2027-01-02-isometric-map-combat-effects-frames.png)
- [검기의 광륜과 본체, 불꽃 및 합성](../assets/2027-01-02-isometric-map-combat-effects-layers.png)
- [전투 이펙트 설정 화면](../assets/2027-01-02-isometric-map-combat-effects-fx-ui.png)
- [캐릭터 앞뒤 마법진 비교](../assets/2027-01-02-isometric-map-combat-effects-caster.gif)

#루네크라-픽셀-스튜디오 #타일맵 #아이소매트릭 #전투-이펙트 #픽셀아트 #건축-키트 #제작-도구
