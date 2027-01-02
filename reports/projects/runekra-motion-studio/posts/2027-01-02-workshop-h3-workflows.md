---
title: 제작 도구 25개에 독립된 H3 Image 워크플로 적용
date: 2027-01-02T13:57:32+09:00
---

# 제작 도구 25개에 독립된 H3 Image 워크플로 적용

## 사용자 요청 사항

코드로 그리던 타일과 전투 이펙트를 포함해 추가 메뉴의 생성 방식을 점검하고 전부 H3로 전환합니다. 비슷한 기능도 ComfyUI 노드를 따로 보관해 메뉴별로 수정할 수 있어야 합니다.

## 작업 결과

### 메뉴별로 저장하는 생성 설정

![타일맵 편집 화면](../assets/2027-01-02-workshop-h3-workflows-map-ui.png)

기존 여덟 화면 중 원화 도트화를 제외한 일곱 화면은 주요 생성 단계에서 ComfyUI 형식의 H3를 사용했습니다. 관절 추출은 RTMPose, 번역과 참조 분석은 Qwen3-VL이 맡습니다. 이후 추가된 제작 도구 25개 중 H3를 직접 부르던 메뉴는 7개였습니다. 이번에 나머지 18개도 H3 Image로 연결하고 기존에 타일과 이펙트를 그리던 코드를 제거했습니다.

![타일맵 전용 ComfyUI 그래프](../assets/2027-01-02-workshop-h3-workflows-map-nodes.png)

Ctrl+9에서 도구를 선택한 뒤 ComfyUI 노드를 열면 해당 메뉴에 저장된 요청문과 샘플러, 단계 수, 생성 해상도를 편집할 수 있습니다. 다음 생성에 적용하면 이 메뉴에만 저장됩니다. 이미 대기 중인 작업은 등록 당시 그래프를 사용합니다. 비공개 창은 기본 노드만 실행합니다.

![중간 프레임의 독립된 입력 노드 두 개](../assets/2027-01-02-workshop-h3-workflows-between-nodes.png)

시작·끝 원화가 서로 다른 LoadImage 노드에 들어갑니다. 실루엣 변형도 원본과 목표 체형을 두 입력으로 받습니다. 각 메뉴에 별도 그래프가 있고 노드 연결이 끊기거나 원본이 부족하면 오류를 표시합니다.

### 지도와 타일

![첫 지도 생성에서 얻은 재질과 프랍](../assets/2027-01-02-workshop-h3-workflows-first.png)

첫 시도에는 바닥과 물에도 숲이 그려져 이웃 칸에 연결하기 어려웠습니다. 재질은 화면 전체를 채운 표면으로, 프랍은 여백이 있는 단일 물체로 요청을 나눴습니다.

![재생성한 원화로 구성한 강변 마을](../assets/2027-01-02-workshop-h3-workflows-map.png)

H3 원화 21장을 사용한 30도 지도입니다. 편집기는 칸 배치, 도로와 물의 연결 마스크, 바닥 투영, 그림자 합성을 담당합니다. 분홍 배경을 지울 때 붉은 지붕이 함께 지워지던 문제와 다리 판자가 끊기던 문제를 수정했습니다.

![동일한 원화를 15도·30도·45도·60도로 투영한 결과](../assets/2027-01-02-workshop-h3-workflows-angle.png)

왼쪽 위부터 읽는 순서로 내려다보는 각도를 바꿨습니다. 바닥이 실시간으로 변합니다. 세워 놓은 프랍의 시점까지 바꾸려면 새 각도에서 H3를 다시 실행해야 합니다.

![건축 키트 21종](../assets/2027-01-02-workshop-h3-workflows-kit.png)

건축 키트 자체 그래프로 생성했습니다. 지면·도로·물·마루·석벽·지붕과 프랍 15종을 개별 이미지로 꺼낼 수 있습니다.

![실내와 가구의 서재 배치](../assets/2027-01-02-workshop-h3-workflows-room.png)

별도로 생성한 실내 재질을 벽의 윗면과 옆면에 투영했습니다. 책장과 카펫, 침대, 보물상자, 탁자는 별도 원화입니다.

![가구 분리 결과](../assets/2027-01-02-workshop-h3-workflows-cutout.png)

기본 배치의 탑다운 실내에서 침대와 상자, 탁자를 분리했습니다. 그림의 가로세로 비율에 맞춰 여백을 잘라 문까지 들어오던 문제를 수정했습니다. 작은 가구 외곽에는 배경색이 일부 남을 수 있습니다.

![탑다운 지도 확장 결과](../assets/2027-01-02-workshop-h3-workflows-extend.png)

가운데 원본을 보존하고 H3가 생성한 외곽을 붙였습니다. 원본 경계에서 일부 길과 강이 어긋납니다.

![도로·지형 오토타일과 세 가지 투영 및 반복 텍스처](../assets/2027-01-02-workshop-h3-workflows-tiles.png)

위쪽은 북동남서 연결 16종과 네 모서리 조합 16종입니다. 아래쪽은 사각·육각·등각 타일과 반복 텍스처입니다. H3가 만든 표면을 연결 규칙과 투영에 따라 가공했습니다.

[이전 타일맵 검수](2027-01-02-tilemap-visual-review.md)

### 전투 이펙트와 연출

![검기·타격·폭발·발사체·마법진·불꽃](../assets/2027-01-02-workshop-h3-workflows-effects.gif)

각 효과의 H3 시트에서 12장을 골라 재생했습니다. 발광과 본체, 작은 입자는 시트의 밝기와 연결 영역으로 나뉩니다. 모델이 그린 불꽃 수와 요청값은 차이가 날 수 있습니다.

![발사체 요청 수정 전후](../assets/2027-01-02-workshop-h3-workflows-shot.gif)

왼쪽은 처음 생성한 발사체입니다. 오른쪽은 행별로 충전과 비행, 소멸을 명시해 다시 생성한 결과입니다.

![전투 효과 6종의 H3 시트 비교](../assets/2027-01-02-workshop-h3-workflows-sheets.png)

검은 배경의 각 시트에 16칸을 요청했습니다. 외곽을 넘어가는 꼬리와 소멸 단계의 입자는 프레임마다 확인해야 합니다.

![전투 이펙트 검수 화면](../assets/2027-01-02-workshop-h3-workflows-fx-ui.png)

생성한 효과를 캐릭터 앞뒤에 배치하고 타격 시점과 위치, 각도와 방향 수를 조절할 수 있습니다.

![전투 이펙트 전용 ComfyUI 그래프](../assets/2027-01-02-workshop-h3-workflows-fx-nodes.png)

이펙트의 시트 생성 요청과 샘플러를 변경해도 타일맵이나 다른 메뉴의 저장본은 바뀌지 않습니다.

![노멀맵과 광원 미리보기](../assets/2027-01-02-workshop-h3-workflows-normal.png)

왼쪽은 H3가 추정한 표면 방향에 원본 알파를 적용한 결과입니다. 오른쪽은 그 방향에 따라 조명을 계산한 미리보기입니다.

![패럴랙스 네 레이어 합성](../assets/2027-01-02-workshop-h3-workflows-parallax.gif)

하늘·원경·중경·근경을 각각 그리게 한 뒤 속도를 달리해 이동시켰습니다. 하늘 원화에도 배경 실루엣이 일부 남아 있어 겹치는 구간을 확인해야 합니다.

### 캐릭터와 이미지 편집

![캐릭터·콘셉트·초상화·화풍·깊이·크기 변환](../assets/2027-01-02-workshop-h3-workflows-images.png)

위쪽은 캐릭터 생성, 콘셉트 조합, 대화용 초상화입니다. 아래쪽은 여러 화풍 참조, 깊이 참조, AI 크기 변환입니다. 여섯 메뉴의 개별 그래프에서 생성했습니다.

![대사 립싱크](../assets/2027-01-02-workshop-h3-workflows-talk.gif)

H3에 네 가지 입 모양을 요청했습니다. 원본 얼굴 위에 입 영역을 합성하고 대사의 모음과 문장 부호에 맞춰 재생 시간을 정했습니다.

![첫 캐릭터 모션 시트에서 발견한 행과 열 오류](../assets/2027-01-02-workshop-h3-workflows-baseline.png)

2×2 요청에서 실제로 4×2가 나왔고 발밑 선이 각 칸을 이었습니다. 가로선을 제거하고 실제 간격을 먼저 찾도록 수정했습니다.

![다시 생성한 4칸 달리기](../assets/2027-01-02-workshop-h3-workflows-animated.gif)

수정 뒤 네 칸을 분리했습니다. 포즈의 변화가 작아 달리기의 보폭은 부족합니다.

![16칸 점프 검수](../assets/2027-01-02-workshop-h3-workflows-jump.gif)

행별로 준비, 도약, 공중, 착지를 지정한 별도 시트입니다. 동작 단계는 구분되지만 얼굴과 테두리에 흔들림이 있습니다.

![중간 프레임과 실루엣 변형의 초기 출력](../assets/2027-01-02-workshop-h3-workflows-attempts.png)

참조 두 장을 한 판으로 주자 H3가 두 인물을 함께 그렸습니다. 왼쪽부터 중간 프레임, 실루엣 변형, 입력 분리 중간 검수 결과입니다.

![두 입력 노드로 다시 생성한 중간 프레임 두 장](../assets/2027-01-02-workshop-h3-workflows-between.gif)

시작과 끝 원화를 각각 넘기자 한 프레임에 한 인물만 나왔습니다. 이 검수에서는 비슷한 자세를 사용해 큰 동작의 연속성은 확인하지 못했습니다.

![원래 배율 복원과 실루엣 변형](../assets/2027-01-02-workshop-h3-workflows-reshape.png)

왼쪽은 감지한 배율로 H3 결과를 맞춘 그림입니다. 오른쪽은 원본과 목표 체형을 분리해 전달한 결과입니다. 원래 픽셀과의 일치를 보장하지 않습니다.

![프랍 회전 요청 수정 전후](../assets/2027-01-02-workshop-h3-workflows-turn.gif)

왼쪽과 오른쪽 각각 H3에 여덟 방향을 요청했습니다. 오른쪽은 회전 각도와 보여야 하는 면을 추가해 측면과 후면이 더 분명해졌습니다. 일부 정면과 사선은 여전히 비슷합니다.

![RUNE 글꼴 견본](../assets/2027-01-02-workshop-h3-workflows-font.png)

네 글자를 H3로 각각 생성하고 윤곽을 추출했습니다. 소문자 자리에도 같은 대문자 모양을 사용합니다. 전체 문자 세트의 글자 인식과 일관성은 확인하지 않았습니다.

## 검증

- 25개 메뉴 모두 현재 배포용 그래프와 같은 그래프로 로컬 H3 출력을 받아 스튜디오 기록에서 열었습니다. 재시도를 포함한 ComfyUI 출력은 145장입니다.
- 각 메뉴의 노드 편집과 기본값 복원, 다른 메뉴 설정 격리, 제출 당시 그래프 유지, 두 원화 분리 전송, H3 원본이 없을 때의 오류 처리를 검사했습니다. 지도·이펙트·중간 프레임은 실제 생성 결과를 프로젝트로 저장하고 다시 열어 첫 프레임이 일치하는지 확인했습니다.
- 전체 자동 테스트 419개 중 418개가 통과했고 선택 참조 파일에 의존하는 1개는 건너뛰었습니다. 분홍 배경에서 빨간 지붕을 보존하는 검사를 추가한 뒤 지형과 이펙트 테스트 7개가 모두 통과했습니다. 변경한 Python 파일의 정적 검사와 서식 검사도 통과했습니다.
- 일반 창의 로컬 모델로 검수했습니다. 비공개 창의 실제 GPU 생성과 모든 옵션 조합은 검수하지 않았습니다.
- 출력과 보고서용 파일 173개는 모두 메타데이터가 깨끗했으며 재검사와 디코딩을 통과했습니다.

## 첨부

- [타일맵 편집 화면](../assets/2027-01-02-workshop-h3-workflows-map-ui.png)
- [타일맵 전용 ComfyUI 그래프](../assets/2027-01-02-workshop-h3-workflows-map-nodes.png)
- [중간 프레임의 독립된 입력 노드 두 개](../assets/2027-01-02-workshop-h3-workflows-between-nodes.png)
- [첫 지도 생성에서 얻은 재질과 프랍](../assets/2027-01-02-workshop-h3-workflows-first.png)
- [재생성한 원화로 구성한 강변 마을](../assets/2027-01-02-workshop-h3-workflows-map.png)
- [동일한 원화를 15도·30도·45도·60도로 투영한 결과](../assets/2027-01-02-workshop-h3-workflows-angle.png)
- [건축 키트 21종](../assets/2027-01-02-workshop-h3-workflows-kit.png)
- [실내와 가구의 서재 배치](../assets/2027-01-02-workshop-h3-workflows-room.png)
- [가구 분리 결과](../assets/2027-01-02-workshop-h3-workflows-cutout.png)
- [탑다운 지도 확장 결과](../assets/2027-01-02-workshop-h3-workflows-extend.png)
- [도로·지형 오토타일과 세 가지 투영 및 반복 텍스처](../assets/2027-01-02-workshop-h3-workflows-tiles.png)
- [검기·타격·폭발·발사체·마법진·불꽃](../assets/2027-01-02-workshop-h3-workflows-effects.gif)
- [발사체 요청 수정 전후](../assets/2027-01-02-workshop-h3-workflows-shot.gif)
- [전투 효과 6종의 H3 시트 비교](../assets/2027-01-02-workshop-h3-workflows-sheets.png)
- [전투 이펙트 검수 화면](../assets/2027-01-02-workshop-h3-workflows-fx-ui.png)
- [전투 이펙트 전용 ComfyUI 그래프](../assets/2027-01-02-workshop-h3-workflows-fx-nodes.png)
- [노멀맵과 광원 미리보기](../assets/2027-01-02-workshop-h3-workflows-normal.png)
- [패럴랙스 네 레이어 합성](../assets/2027-01-02-workshop-h3-workflows-parallax.gif)
- [캐릭터·콘셉트·초상화·화풍·깊이·크기 변환](../assets/2027-01-02-workshop-h3-workflows-images.png)
- [대사 립싱크](../assets/2027-01-02-workshop-h3-workflows-talk.gif)
- [첫 캐릭터 모션 시트에서 발견한 행과 열 오류](../assets/2027-01-02-workshop-h3-workflows-baseline.png)
- [다시 생성한 4칸 달리기](../assets/2027-01-02-workshop-h3-workflows-animated.gif)
- [16칸 점프 검수](../assets/2027-01-02-workshop-h3-workflows-jump.gif)
- [중간 프레임과 실루엣 변형의 초기 출력](../assets/2027-01-02-workshop-h3-workflows-attempts.png)
- [두 입력 노드로 다시 생성한 중간 프레임 두 장](../assets/2027-01-02-workshop-h3-workflows-between.gif)
- [원래 배율 복원과 실루엣 변형](../assets/2027-01-02-workshop-h3-workflows-reshape.png)
- [프랍 회전 요청 수정 전후](../assets/2027-01-02-workshop-h3-workflows-turn.gif)
- [RUNE 글꼴 견본](../assets/2027-01-02-workshop-h3-workflows-font.png)

#루네크라-픽셀-스튜디오 #제작-도구 #H3 #ComfyUI #타일맵 #이펙트
