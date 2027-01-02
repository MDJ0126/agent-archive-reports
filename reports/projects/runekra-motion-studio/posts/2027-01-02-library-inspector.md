---
title: 라이브러리에서 파일을 선택해 편집하는 인스펙터
date: 2027-01-02T23:20:29+09:00
---

# 라이브러리에서 파일을 선택해 편집하는 인스펙터

## 사용자 요청 사항

파일과 생성 기록을 선택하면 해당 항목의 옵션이 나오고 가운데 화면을 누르면 하던 작업을 이어갈 수 있게 한다. 각 작업의 오른쪽 패널을 인스펙터로 통일하고 모션 프리셋 탭과 관련 기능을 제거한다. 전체 작업 화면을 캡처해 비교한다.

## 작업 결과

한 번 클릭하면 선택 항목을 확인한다. 더블클릭, Enter 또는 열기로 작업에 적용한다. 가운데 첫 클릭은 라이브러리 선택만 해제한다. Esc와 작업 설정 탭도 같은 역할을 한다. 인스펙터 경계선을 끌면 폭이 조절되고 일반 창에서는 다음 실행에도 유지된다.

모션 프리셋의 선택기와 탭, 저장·불러오기·삭제, 단축키, 기본 목록과 전용 등록 명령을 제거했다. 기존 로컬 데이터와 프로젝트는 유지했다. 애니메이션은 현재 요청을 사용하고 내용이 비어 있으면 대기 동작을 사용한다. 같은 방식으로 새 화면을 구성하도록 개발 지침에도 반영했다.

### 파일별 옵션

![거인 원화 · 지정 192px](../assets/2027-01-02-inspector-01-image.png)

거인 원화의 긴 변을 192px로 저장한 뒤 편집기를 다시 열었다. 512×512 영상 중앙에 172×192로 들어간다.

![기사 원화 · 기본 128px](../assets/2027-01-02-inspector-62-knight.png)

성문지기를 선택하면 오른쪽은 기본 128px로 바뀐다. 가운데 거인 작업을 유지하면서 기사 구도 74×128을 확인했다.

![프로젝트 · RKPS](../assets/2027-01-02-inspector-52-project.png)

프로젝트를 열기 전에 원본 장수와 타임라인 길이를 확인한다. 표시 이름 변경과 목록 제외는 원본을 유지한다.

![애니메이션 파일 · GIF](../assets/2027-01-02-inspector-53-gif.png)

128×128 걷기 GIF의 24장을 확인했다. GIF와 WebP는 미리보기를 재생할 수 있고 최대 폭과 재생 속도가 파일별로 저장된다.

![영상 파일 · MP4](../assets/2027-01-02-inspector-54-movie.png)

영상은 원본 폭 유지 또는 최대 폭과 재생 속도를 정한 뒤 애니메이션으로 가져온다.

### 생성 기록

![도트 생성 기록](../assets/2027-01-02-inspector-55-history.png)

변환 결과를 다시 열거나 애니메이션의 기준 원화로 연결한다.

![애니메이션 생성 기록](../assets/2027-01-02-inspector-56-history.png)

시드와 영상 크기, 장수와 동작을 확인한 뒤 결과 열기와 조건 재사용 중 선택한다.

![8방향 생성 기록](../assets/2027-01-02-inspector-57-history.png)

방향별 작업의 조건을 확인하고 필요한 기록만 연다.

![사운드 생성 기록](../assets/2027-01-02-inspector-58-history.png)

사운드 기록의 요청문과 재생 길이, 시드를 확인하고 사운드 작업으로 이동한다.

![커스터마이징 생성 기록](../assets/2027-01-02-inspector-59-history.png)

선택한 외형 작업을 다시 열거나 생성 조건을 재사용한다.

![게임 에셋 생성 기록](../assets/2027-01-02-inspector-60-history.png)

게임 에셋의 생성 기록에서 결과 열기와 조건 재사용을 확인했다.

![애니메이션 기록 여러 개 선택](../assets/2027-01-02-inspector-61-compare.png)

Ctrl로 애니메이션 후보 두 개를 선택하면 비교 버튼이 표시된다. 후보는 최대 네 개까지 비교할 수 있다.

### 작업 화면

![애니메이션](../assets/2027-01-02-inspector-02-video.png)

가운데 작업 화면을 누르면 원래 애니메이션 설정으로 돌아온다. 원화, 모델, 해상도와 프롬프트가 한 패널에 표시된다.

![원화 도트화](../assets/2027-01-02-inspector-03-dot.png)

원화 도트화의 변환 설정과 결과 영역을 확인했다.

![사운드](../assets/2027-01-02-inspector-04-sound.png)

사운드 작업을 열어 인스펙터와 요청 입력 영역을 확인했다.

![8방향](../assets/2027-01-02-inspector-05-directions.png)

8방향 원화를 불러온 뒤 작업 화면과 인스펙터를 확인했다.

![리깅](../assets/2027-01-02-inspector-06-rig.png)

리깅에 원화를 연결한 뒤 작업 화면과 인스펙터를 확인했다.

![포즈 한 장](../assets/2027-01-02-inspector-08-pose_image.png)

포즈 한 장에 원화를 연결하고 인스펙터 전환을 확인했다.

### 커스터마이징

![커스터마이징 · 인페인팅](../assets/2027-01-02-inspector-07-wardrobe.png)

**커스터마이징 · 인페인팅** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![커스터마이징 · 의상 입히기](../assets/2027-01-02-inspector-47-wardrobe-1.png)

**커스터마이징 · 의상 입히기** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![커스터마이징 · 베리에이션](../assets/2027-01-02-inspector-48-wardrobe-2.png)

**커스터마이징 · 베리에이션** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![커스터마이징 · 외형 상태](../assets/2027-01-02-inspector-49-wardrobe-3.png)

**커스터마이징 · 외형 상태** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![커스터마이징 · 애니메이션](../assets/2027-01-02-inspector-50-wardrobe-4.png)

**커스터마이징 · 애니메이션** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![커스터마이징 · 장비 관리](../assets/2027-01-02-inspector-51-wardrobe-5.png)

**커스터마이징 · 장비 관리** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

### UI

![UI · 버튼](../assets/2027-01-02-inspector-09-ui-button.png)

**UI · 버튼** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![UI · 아이콘](../assets/2027-01-02-inspector-10-ui-icon.png)

**UI · 아이콘** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![UI · 슬롯](../assets/2027-01-02-inspector-11-ui-slot.png)

**UI · 슬롯** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![UI · 게이지](../assets/2027-01-02-inspector-12-ui-bar.png)

**UI · 게이지** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![UI · 패널](../assets/2027-01-02-inspector-13-ui-panel.png)

**UI · 패널** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

### 프랍

![프랍 · 측면](../assets/2027-01-02-inspector-14-prop-side.png)

**프랍 · 측면** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![프랍 · 정면](../assets/2027-01-02-inspector-15-prop-front.png)

**프랍 · 정면** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![프랍 · 탑다운](../assets/2027-01-02-inspector-16-prop-top.png)

**프랍 · 탑다운** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![프랍 · 아이소메트릭](../assets/2027-01-02-inspector-17-prop-iso.png)

**프랍 · 아이소메트릭** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![프랍 · 프랍 회전](../assets/2027-01-02-inspector-18-turn.png)

**프랍 · 프랍 회전** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![프랍 · 가구 분리](../assets/2027-01-02-inspector-19-cutout.png)

**프랍 · 가구 분리** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

### 배경

![배경 · 횡스크롤](../assets/2027-01-02-inspector-20-background-side.png)

**배경 · 횡스크롤** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![배경 · 탑다운](../assets/2027-01-02-inspector-21-background-top.png)

**배경 · 탑다운** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![배경 · 풍경](../assets/2027-01-02-inspector-22-background-scene.png)

**배경 · 풍경** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![배경 · 실내](../assets/2027-01-02-inspector-23-background-room.png)

**배경 · 실내** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![배경 · 패럴랙스 배경](../assets/2027-01-02-inspector-24-parallax.png)

**배경 · 패럴랙스 배경** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![배경 · 실내와 가구](../assets/2027-01-02-inspector-25-room.png)

**배경 · 실내와 가구** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

### 맵과 이펙트

![타일맵 편집](../assets/2027-01-02-inspector-26-map.png)

**타일맵 편집** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![맵 확장](../assets/2027-01-02-inspector-27-extend.png)

**맵 확장** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![건축 키트](../assets/2027-01-02-inspector-28-kit.png)

**건축 키트** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![지형 오토타일](../assets/2027-01-02-inspector-29-wang.png)

**지형 오토타일** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![도로와 교차로](../assets/2027-01-02-inspector-30-road.png)

**도로와 교차로** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![입체·육각 타일](../assets/2027-01-02-inspector-31-tiles.png)

**입체·육각 타일** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![반복 텍스처](../assets/2027-01-02-inspector-32-texture.png)

**반복 텍스처** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![전투 이펙트](../assets/2027-01-02-inspector-33-fx.png)

**전투 이펙트** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

### 캐릭터와 도구

![캐릭터 생성](../assets/2027-01-02-inspector-34-character.png)

**캐릭터 생성** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![캐릭터와 모션](../assets/2027-01-02-inspector-35-animated.png)

**캐릭터와 모션** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![콘셉트 조합](../assets/2027-01-02-inspector-36-concept.png)

**콘셉트 조합** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![대화용 초상화](../assets/2027-01-02-inspector-37-portrait.png)

**대화용 초상화** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![대사 립싱크](../assets/2027-01-02-inspector-38-talk.png)

**대사 립싱크** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![중간 프레임](../assets/2027-01-02-inspector-39-between.png)

**중간 프레임** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![여러 화풍 참조](../assets/2027-01-02-inspector-40-style.png)

**여러 화풍 참조** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![깊이 참조](../assets/2027-01-02-inspector-41-depth.png)

**깊이 참조** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![실루엣 변형](../assets/2027-01-02-inspector-42-reshape.png)

**실루엣 변형** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![원래 배율 복원](../assets/2027-01-02-inspector-43-unzoom.png)

**원래 배율 복원** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![AI 크기 변환](../assets/2027-01-02-inspector-44-resize.png)

**AI 크기 변환** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![노멀맵](../assets/2027-01-02-inspector-45-normal.png)

**노멀맵** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

![픽셀 글꼴](../assets/2027-01-02-inspector-46-font.png)

**픽셀 글꼴** 도구를 선택했을 때 표시되는 작업 화면과 인스펙터다.

## 검증

- 실행 중인 편집기의 전용 MCP에서 작업 공간과 도구를 전환하고 인스펙터의 활성 여부를 확인했다. 원본 전체 화면 62장의 크기는 모두 1480×944이며 중복은 없다.
- 자동 테스트에서 선택 전환, 가운데 첫 클릭, 작업 유지, GIF 폭과 속도 적용, 파일별 크기 저장과 비공개 창 분리를 확인했다. 로컬 작업 트리는 486개 중 485개, 공개 작업 브랜치는 453개 중 452개가 통과했다. 각 환경에서 선택 사항인 로컬 참조 파일 테스트 한 건을 건너뛰었다.
- 현재 편집기에는 다른 개발 중인 기능도 포함돼 있다. 원격 작업 브랜치에는 이번 변경만 분리해 올렸다. 화면은 현재 로컬 편집기에서 촬영했다. 새 GPU 생성과 모든 도구의 개별 내보내기는 수행하지 않았다.

## 첨부

- [거인 원화 · 지정 192px](../assets/2027-01-02-inspector-01-image.png)
- [기사 원화 · 기본 128px](../assets/2027-01-02-inspector-62-knight.png)
- [프로젝트 · RKPS](../assets/2027-01-02-inspector-52-project.png)
- [애니메이션 파일 · GIF](../assets/2027-01-02-inspector-53-gif.png)
- [영상 파일 · MP4](../assets/2027-01-02-inspector-54-movie.png)
- [도트 생성 기록](../assets/2027-01-02-inspector-55-history.png)
- [애니메이션 생성 기록](../assets/2027-01-02-inspector-56-history.png)
- [8방향 생성 기록](../assets/2027-01-02-inspector-57-history.png)
- [사운드 생성 기록](../assets/2027-01-02-inspector-58-history.png)
- [커스터마이징 생성 기록](../assets/2027-01-02-inspector-59-history.png)
- [게임 에셋 생성 기록](../assets/2027-01-02-inspector-60-history.png)
- [애니메이션 기록 여러 개 선택](../assets/2027-01-02-inspector-61-compare.png)
- [애니메이션](../assets/2027-01-02-inspector-02-video.png)
- [원화 도트화](../assets/2027-01-02-inspector-03-dot.png)
- [사운드](../assets/2027-01-02-inspector-04-sound.png)
- [8방향](../assets/2027-01-02-inspector-05-directions.png)
- [리깅](../assets/2027-01-02-inspector-06-rig.png)
- [포즈 한 장](../assets/2027-01-02-inspector-08-pose_image.png)
- [커스터마이징 · 인페인팅](../assets/2027-01-02-inspector-07-wardrobe.png)
- [커스터마이징 · 의상 입히기](../assets/2027-01-02-inspector-47-wardrobe-1.png)
- [커스터마이징 · 베리에이션](../assets/2027-01-02-inspector-48-wardrobe-2.png)
- [커스터마이징 · 외형 상태](../assets/2027-01-02-inspector-49-wardrobe-3.png)
- [커스터마이징 · 애니메이션](../assets/2027-01-02-inspector-50-wardrobe-4.png)
- [커스터마이징 · 장비 관리](../assets/2027-01-02-inspector-51-wardrobe-5.png)
- [UI · 버튼](../assets/2027-01-02-inspector-09-ui-button.png)
- [UI · 아이콘](../assets/2027-01-02-inspector-10-ui-icon.png)
- [UI · 슬롯](../assets/2027-01-02-inspector-11-ui-slot.png)
- [UI · 게이지](../assets/2027-01-02-inspector-12-ui-bar.png)
- [UI · 패널](../assets/2027-01-02-inspector-13-ui-panel.png)
- [프랍 · 측면](../assets/2027-01-02-inspector-14-prop-side.png)
- [프랍 · 정면](../assets/2027-01-02-inspector-15-prop-front.png)
- [프랍 · 탑다운](../assets/2027-01-02-inspector-16-prop-top.png)
- [프랍 · 아이소메트릭](../assets/2027-01-02-inspector-17-prop-iso.png)
- [프랍 · 프랍 회전](../assets/2027-01-02-inspector-18-turn.png)
- [프랍 · 가구 분리](../assets/2027-01-02-inspector-19-cutout.png)
- [배경 · 횡스크롤](../assets/2027-01-02-inspector-20-background-side.png)
- [배경 · 탑다운](../assets/2027-01-02-inspector-21-background-top.png)
- [배경 · 풍경](../assets/2027-01-02-inspector-22-background-scene.png)
- [배경 · 실내](../assets/2027-01-02-inspector-23-background-room.png)
- [배경 · 패럴랙스 배경](../assets/2027-01-02-inspector-24-parallax.png)
- [배경 · 실내와 가구](../assets/2027-01-02-inspector-25-room.png)
- [타일맵 편집](../assets/2027-01-02-inspector-26-map.png)
- [맵 확장](../assets/2027-01-02-inspector-27-extend.png)
- [건축 키트](../assets/2027-01-02-inspector-28-kit.png)
- [지형 오토타일](../assets/2027-01-02-inspector-29-wang.png)
- [도로와 교차로](../assets/2027-01-02-inspector-30-road.png)
- [입체·육각 타일](../assets/2027-01-02-inspector-31-tiles.png)
- [반복 텍스처](../assets/2027-01-02-inspector-32-texture.png)
- [전투 이펙트](../assets/2027-01-02-inspector-33-fx.png)
- [캐릭터 생성](../assets/2027-01-02-inspector-34-character.png)
- [캐릭터와 모션](../assets/2027-01-02-inspector-35-animated.png)
- [콘셉트 조합](../assets/2027-01-02-inspector-36-concept.png)
- [대화용 초상화](../assets/2027-01-02-inspector-37-portrait.png)
- [대사 립싱크](../assets/2027-01-02-inspector-38-talk.png)
- [중간 프레임](../assets/2027-01-02-inspector-39-between.png)
- [여러 화풍 참조](../assets/2027-01-02-inspector-40-style.png)
- [깊이 참조](../assets/2027-01-02-inspector-41-depth.png)
- [실루엣 변형](../assets/2027-01-02-inspector-42-reshape.png)
- [원래 배율 복원](../assets/2027-01-02-inspector-43-unzoom.png)
- [AI 크기 변환](../assets/2027-01-02-inspector-44-resize.png)
- [노멀맵](../assets/2027-01-02-inspector-45-normal.png)
- [픽셀 글꼴](../assets/2027-01-02-inspector-46-font.png)

#인스펙터 #라이브러리 #원화 #애니메이션 #에셋
