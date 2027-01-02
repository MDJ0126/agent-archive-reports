---
title: 연출부터 맵과 캐릭터 편집까지 한 화면에서 쓰는 제작 도구 25개
date: 2027-01-02T12:11:46+09:00
---

# 연출부터 맵과 캐릭터 편집까지 한 화면에서 쓰는 제작 도구 25개

## 사용자 요청 사항

PixelLab과 비교해 정리한 제작·편집 기능 전반을 기존 스튜디오의 화면 구성과 조작 방식에 맞춰 추가해 달라는 요청을 받았습니다.

## 작업 결과

![홈 화면](../assets/2027-01-02-production-workshop-home.png)

홈의 아홉 번째 카드나 **Ctrl+9**로 제작 도구를 엽니다. 가운데에서 분야와 도구를 선택하고 오른쪽에서 설정합니다. 기존 라이브러리와 생성 모니터를 함께 쓰며 현재 모션이나 게임 에셋도 가져올 수 있습니다. **Ctrl+Enter**로 적용하거나 생성하고 **Space**로 재생합니다. **Ctrl+S**로 프로젝트를 저장하고 **Ctrl+E**로 결과를 내보냅니다.

### 연출 3개

![전투 이펙트 설정 화면](../assets/2027-01-02-production-workshop-fx.png)

현재 모션의 첫 타격 시점에 효과를 맞추고 화면에서 중심을 옮길 수 있습니다. 캐릭터는 미리보기에만 표시해 효과를 따로 사용할 수 있게 했습니다.

![전투 이펙트 6종](../assets/2027-01-02-production-workshop-effects.gif)

검기, 타격, 폭발, 발사체, 마법진, 불꽃을 재생한 결과입니다. 1·4·8·16방향을 선택해 합성 시트와 광륜·본체·불꽃 시트를 따로 출력합니다.

![원화와 노멀맵, 조명 미리보기](../assets/2027-01-02-production-workshop-normal.png)

밝기와 투명한 경계를 이용해 노멀맵을 만들고 조명 각도와 녹색 채널 방향을 바꿔 확인합니다.

![테스트용 횡스크롤 배경](../assets/2027-01-02-production-workshop-forest.png)

패럴랙스 배경을 시험하기 위해 로컬 모델로 만든 숲입니다.

![패럴랙스 레이어 4장](../assets/2027-01-02-production-workshop-layers.png)

높이와 색의 변화를 기준으로 하늘·원경·중경·근경 네 층을 분리했습니다. 가려진 부분을 주변색으로 채우므로 나무와 지면이 겹치는 경계에 잔상이 남을 수 있습니다.

![다층 스크롤 미리보기](../assets/2027-01-02-production-workshop-forest-motion.gif)

네 층에 각각 다른 속도를 적용해 가로 스크롤을 확인했습니다.

### 맵과 타일 9개

![도로와 건물 배치](../assets/2027-01-02-production-workshop-map.png)

세 레이어에 지형과 건물을 배치하고 길을 그렸습니다. 왼쪽 드래그로 칠하고 오른쪽으로 지웁니다. 인접한 도로가 자동으로 이어지며 실행 취소도 가능합니다.

![가구가 있는 방](../assets/2027-01-02-production-workshop-room.png)

테마와 출입구를 지정해 가구가 있는 실내를 만들었습니다. 레이어 이미지와 바닥 위치 정보를 함께 내보냅니다.

![바닥색으로 가구 분리](../assets/2027-01-02-production-workshop-cutout.png)

단색 바닥을 기준으로 떨어진 가구 세 개를 분리했습니다. 서로 닿는 가구는 하나로 묶일 수 있고 그림자는 추정값입니다.

![반사 방식으로 확장한 맵](../assets/2027-01-02-production-workshop-extended.png)

맵 확장은 가장자리를 반사해 빈 곳을 채운 뒤 직접 덧그리는 방식입니다. 새로운 지형을 추론해 그리는 기능은 포함하지 않았습니다.

![타일과 건축 부품](../assets/2027-01-02-production-workshop-tiles.png)

건축 키트, 모서리 조합 16가지의 지형 오토타일, 도로와 교차로 16종, 등각·육각 등 타일 유형과 가로세로 반복 텍스처를 지원합니다.

### 캐릭터 7개

![캐릭터와 크기 변환, 콘셉트, 초상화](../assets/2027-01-02-production-workshop-characters.png)

설명으로 생성한 캐릭터와 AI 크기 변환, 여러 콘셉트를 조합한 결과와 대화용 초상화를 모았습니다. 콘셉트는 최대 네 장을 한 참조판으로 만들고 기존 8방향 작업으로 이어갈 수 있습니다.

![네발 캐릭터 달리기](../assets/2027-01-02-production-workshop-animated.gif)

네발 캐릭터의 외형과 달리기 지시를 함께 입력한 뒤 로컬 H3 Image가 그린 네 칸을 재생했습니다.

![달리기 원본 4칸 비교](../assets/2027-01-02-production-workshop-fox.png)

두 번째 칸에서 꼬리 색이 달라집니다. 4칸 또는 16칸으로 생성한 모션은 외형, 발 위치와 순서를 검수해야 합니다.

![광학 흐름으로 연결한 두 자세](../assets/2027-01-02-production-workshop-between.gif)

두 자세 사이의 픽셀 이동을 양방향으로 추정해 중간 프레임을 만들었습니다. 가려지거나 새로 나타나는 부위가 많으면 형태가 흐려질 수 있습니다.

![입 위치와 대사 편집](../assets/2027-01-02-production-workshop-talk-ui.png)

초상화에서 입 중심을 클릭하고 대사를 입력합니다.

![네 가지 입 모양](../assets/2027-01-02-production-workshop-mouth.png)

입 위치에 맞춰 그린 네 가지 입 모양입니다.

![대사 립싱크](../assets/2027-01-02-production-workshop-talk.gif)

한글 모음과 영문 철자로 입 모양과 재생 시간을 정합니다. 녹음 음성을 분석하지 않습니다.

![프랍 8방향 결과 시트](../assets/2027-01-02-production-workshop-prop.png)

프랍 회전에서 평면 회전을 미리 보거나 8방향 생성으로 넘길 수 있습니다. 실제 가방을 여덟 칸 모두 생성했으나 일부 방향은 서로 비슷했습니다.

![프랍 회전 검수](../assets/2027-01-02-production-workshop-prop.gif)

회전 순서대로 재생한 결과입니다. 각도와 끈의 형태가 일정하지 않아 해당 방향을 선별해서 다시 생성할 필요가 있습니다.

### 이미지와 글꼴 6개

![화풍과 깊이 참조 수정 전후](../assets/2027-01-02-production-workshop-references.png)

여러 화풍 참조와 깊이 참조의 수정 전후입니다. 첫 화풍 시험에서는 가방 대신 인물이 나왔습니다. 최대 네 장에서 색과 질감 표본을 추려 전달하도록 바꾼 뒤 가방을 얻었습니다. 깊이 참조에는 밝기와 윤곽 안쪽 거리를 섞어 추정한 명암을 사용합니다.

![실루엣 변형과 원래 배율 복원](../assets/2027-01-02-production-workshop-resize-grid.png)

다른 그림의 투명 윤곽에 맞춰 실루엣을 바꾸고, 세 배로 확대한 도트의 원래 배율을 복원했습니다. AI 크기 변환은 위 캐릭터 비교처럼 새 해상도에 맞춰 다시 그립니다.

![영문 픽셀 글꼴 견본](../assets/2027-01-02-production-workshop-font.png)

이름, 굵기와 자간을 정해 컬러 견본과 단색 TTF를 내보냅니다. 영문 대문자 형태와 숫자, 일부 기호를 지원합니다. 소문자는 대문자 형태로 표시되며 한글 글리프는 없습니다.

[Rune Blocks 글꼴 파일](../assets/2027-01-02-production-workshop-RuneBlocks.ttf)

[이전 보고서에서 제작·편집 기능 비교 보기](2027-01-02-pixellab-feature-gaps.md)

## 검증

- 편집기 메뉴에서 4개 분야의 도구 25개를 확인했습니다. 별도 Qt 테스트 창에서 화면을 캡처하고 로컬 H3 생성 결과, 6개 GIF의 프레임 변화와 TTF의 글꼴 이름을 확인했습니다. 사용 중인 기존 편집기 창은 다시 시작하지 않았습니다.
- 전체 테스트 402개 중 401개가 통과했습니다. 선택 입력 파일을 사용하는 테스트 1개는 건너뛰었습니다. 입 모양과 배경 처리를 보완한 뒤 제작 도구 테스트 8개를 다시 실행해 모두 통과했습니다. 정적 검사와 변경 구간의 공백 검사도 통과했습니다.
- 이미지와 GIF 32개에 메타데이터 정리와 재검사를 실행했습니다. 모두 처음부터 깨끗했고 미처리와 실패는 없었습니다. 개별 결과 8장은 캐릭터 및 참조 비교 이미지 두 장에서 함께 볼 수 있습니다.
- 제작·편집 범위에 집중했습니다. 웹·모바일 환경, 외부 앱 확장과 게임 배포는 이번 작업에 포함하지 않았습니다.

## 첨부

- [홈 화면](../assets/2027-01-02-production-workshop-home.png)
- [전투 이펙트 설정 화면](../assets/2027-01-02-production-workshop-fx.png)
- [전투 이펙트 6종](../assets/2027-01-02-production-workshop-effects.gif)
- [원화와 노멀맵, 조명 미리보기](../assets/2027-01-02-production-workshop-normal.png)
- [테스트용 횡스크롤 배경](../assets/2027-01-02-production-workshop-forest.png)
- [패럴랙스 레이어 4장](../assets/2027-01-02-production-workshop-layers.png)
- [다층 스크롤 미리보기](../assets/2027-01-02-production-workshop-forest-motion.gif)
- [도로와 건물 배치](../assets/2027-01-02-production-workshop-map.png)
- [가구가 있는 방](../assets/2027-01-02-production-workshop-room.png)
- [바닥색으로 가구 분리](../assets/2027-01-02-production-workshop-cutout.png)
- [반사 방식으로 확장한 맵](../assets/2027-01-02-production-workshop-extended.png)
- [타일과 건축 부품](../assets/2027-01-02-production-workshop-tiles.png)
- [캐릭터와 크기 변환, 콘셉트, 초상화](../assets/2027-01-02-production-workshop-characters.png)
- [네발 캐릭터 달리기](../assets/2027-01-02-production-workshop-animated.gif)
- [달리기 원본 4칸 비교](../assets/2027-01-02-production-workshop-fox.png)
- [광학 흐름으로 연결한 두 자세](../assets/2027-01-02-production-workshop-between.gif)
- [입 위치와 대사 편집](../assets/2027-01-02-production-workshop-talk-ui.png)
- [네 가지 입 모양](../assets/2027-01-02-production-workshop-mouth.png)
- [대사 립싱크](../assets/2027-01-02-production-workshop-talk.gif)
- [화풍과 깊이 참조 수정 전후](../assets/2027-01-02-production-workshop-references.png)
- [프랍 8방향 결과 시트](../assets/2027-01-02-production-workshop-prop.png)
- [프랍 회전 검수](../assets/2027-01-02-production-workshop-prop.gif)
- [실루엣 변형과 원래 배율 복원](../assets/2027-01-02-production-workshop-resize-grid.png)
- [영문 픽셀 글꼴 견본](../assets/2027-01-02-production-workshop-font.png)
- [Rune Blocks 글꼴 파일](../assets/2027-01-02-production-workshop-RuneBlocks.ttf)

#루네크라-픽셀-스튜디오 #제작-도구 #전투-이펙트 #타일맵 #립싱크 #노멀맵 #픽셀-글꼴
