---
title: 라이브러리에서 결과 크기와 시트를 수정하고 바로 내보내기
date: 2027-01-03T01:35:31+09:00
---

# 라이브러리에서 결과 크기와 시트를 수정하고 바로 내보내기

## 사용자 요청 사항

프레임별 유지 입력칸을 없애고 각 파일의 결과 형식을 인스펙터에서 조절해 내보낼 수 있도록 요청했다. 파일별로 실제 선택 화면도 기록했다.

## 작업 결과

![애니메이션 생성 기록 선택](../assets/2027-01-03-inspect-history.png)

생성 기록을 한 번 누르면 해당 결과의 출력 설정과 미리보기가 열린다. 프레임 시간, 생성 상태, 요청문과 시드 상세 정보는 제외했다. 원본의 재생 시간과 타격 시점은 보존한다. 열기 또는 더블클릭으로 작업을 전환하고 가운데 화면을 클릭하면 기존 작업으로 돌아간다.

시트는 한 칸 크기와 열 수를, 한 장은 출력 크기를 바꿀 수 있다. 원본 비율 고정을 기본으로 두었다. 게임 에셋 시트에는 칸 간격이 추가된다. 레이어와 분리 결과는 개별 PNG로 저장하거나 PNG 시트 또는 이미지로 내보낸다. 사운드는 구간과 WAV·OGG, 글꼴은 TTF·PNG를 선택한다. 애니메이션 기록의 열 수와 한 칸 크기는 기록과 시트에 반영된다. 다른 파일의 출력 선택은 이 기기에서 파일별로 기억한다.

## 파일별 인스펙터와 출력

아래에서 각 전체 화면과 실제 출력 파일을 확인할 수 있다. 35종의 편집 파일은 기존 검수 결과 사본을 이용했다. 이전 공용 확장자로 저장된 작업도 내용에 따라 해당 기능으로 불러왔다. 별도의 GPU 생성 요청은 없었다.

### PNG 원화 (.png)

![PNG 원화 (.png) 인스펙터](../assets/2027-01-03-inspect-png.png)

PNG 크기 · 영상 캐릭터 크기

### 애니메이션 (.rkps)

![애니메이션 (.rkps) 인스펙터](../assets/2027-01-03-inspect-rkps.png)

PNG · 1024 × 1792 px · 8열

![애니메이션 · sheet.png](../assets/2027-01-03-inspect-rkps-sheet.png)

### 8방향 (.rk8)

![8방향 (.rk8) 인스펙터](../assets/2027-01-03-inspect-rk8.png)

PNG · 1024 × 512 px · 4열

![8방향 · sheet.png](../assets/2027-01-03-inspect-rk8-sheet.png)

### 원화 도트화 (.rkdot)

![원화 도트화 (.rkdot) 인스펙터](../assets/2027-01-03-inspect-rkdot.png)

PNG · 128 × 128 px

![원화 도트화 · result.png](../assets/2027-01-03-inspect-rkdot-result.png)

### 리깅 (.rkrig)

![리깅 (.rkrig) 인스펙터](../assets/2027-01-03-inspect-rkrig.png)

PNG · 1024 × 1024 px

![리깅 · result.png](../assets/2027-01-03-inspect-rkrig-result.png)

### 포즈 한 장 (.rkpose)

![포즈 한 장 (.rkpose) 인스펙터](../assets/2027-01-03-inspect-rkpose.png)

PNG · 256 × 256 px

![포즈 한 장 · result.png](../assets/2027-01-03-inspect-rkpose-result.png)

### 커스터마이징 (.rkoutfit)

![커스터마이징 (.rkoutfit) 인스펙터](../assets/2027-01-03-inspect-rkoutfit.png)

PNG · 1254 × 1254 px

![커스터마이징 · result.png](../assets/2027-01-03-inspect-rkoutfit-result.png)

### 사운드 (.rksound)

![사운드 (.rksound) 인스펙터](../assets/2027-01-03-inspect-rksound.png)

WAV · 0.3–2.6초

[사운드 · sound.wav](../assets/2027-01-03-inspect-rksound-sound.wav)

### 배경 (.rkbackground)

![배경 (.rkbackground) 인스펙터](../assets/2027-01-03-inspect-rkbackground.png)

PNG · 320 × 180 px · 2열

![배경 · sheet.png](../assets/2027-01-03-inspect-rkbackground-sheet.png)

### 프랍 회전 (.rkturn)

![프랍 회전 (.rkturn) 인스펙터](../assets/2027-01-03-inspect-rkturn.png)

PNG · 256 × 128 px · 4열

![프랍 회전 · sheet.png](../assets/2027-01-03-inspect-rkturn-sheet.png)

### 가구 분리 (.rkcutout)

![가구 분리 (.rkcutout) 인스펙터](../assets/2027-01-03-inspect-rkcutout.png)

PNG · 6장

![가구 분리 · prop-001-shadow.png](../assets/2027-01-03-inspect-rkcutout-prop-001-shadow.png)

![가구 분리 · prop-001.png](../assets/2027-01-03-inspect-rkcutout-prop-001.png)

![가구 분리 · prop-002-shadow.png](../assets/2027-01-03-inspect-rkcutout-prop-002-shadow.png)

![가구 분리 · prop-002.png](../assets/2027-01-03-inspect-rkcutout-prop-002.png)

![가구 분리 · prop-003-shadow.png](../assets/2027-01-03-inspect-rkcutout-prop-003-shadow.png)

![가구 분리 · prop-003.png](../assets/2027-01-03-inspect-rkcutout-prop-003.png)

### 패럴랙스 배경 (.rkparallax)

![패럴랙스 배경 (.rkparallax) 인스펙터](../assets/2027-01-03-inspect-rkparallax.png)

PNG · 4장

![패럴랙스 배경 · far.png](../assets/2027-01-03-inspect-rkparallax-far.png)

![패럴랙스 배경 · middle.png](../assets/2027-01-03-inspect-rkparallax-middle.png)

![패럴랙스 배경 · near.png](../assets/2027-01-03-inspect-rkparallax-near.png)

![패럴랙스 배경 · sky.png](../assets/2027-01-03-inspect-rkparallax-sky.png)

### 실내와 가구 (.rkroom)

![실내와 가구 (.rkroom) 인스펙터](../assets/2027-01-03-inspect-rkroom.png)

PNG · 456 × 284 px

![실내와 가구 · result.png](../assets/2027-01-03-inspect-rkroom-result.png)

### 타일맵 편집 (.rkmap)

![타일맵 편집 (.rkmap) 인스펙터](../assets/2027-01-03-inspect-rkmap.png)

PNG · 672 × 392 px

![타일맵 편집 · result.png](../assets/2027-01-03-inspect-rkmap-result.png)

### 맵 확장 (.rkextend)

![맵 확장 (.rkextend) 인스펙터](../assets/2027-01-03-inspect-rkextend.png)

PNG · 528 × 384 px

![맵 확장 · result.png](../assets/2027-01-03-inspect-rkextend-result.png)

### 건축 키트 (.rkkit)

![건축 키트 (.rkkit) 인스펙터](../assets/2027-01-03-inspect-rkkit.png)

PNG · 395 × 400 px

![건축 키트 · result.png](../assets/2027-01-03-inspect-rkkit-result.png)

### 지형 오토타일 (.rkwang)

![지형 오토타일 (.rkwang) 인스펙터](../assets/2027-01-03-inspect-rkwang.png)

PNG · 192 × 128 px

![지형 오토타일 · result.png](../assets/2027-01-03-inspect-rkwang-result.png)

### 도로와 교차로 (.rkroad)

![도로와 교차로 (.rkroad) 인스펙터](../assets/2027-01-03-inspect-rkroad.png)

PNG · 192 × 128 px

![도로와 교차로 · result.png](../assets/2027-01-03-inspect-rkroad-result.png)

### 입체·육각 타일 (.rktiles)

![입체·육각 타일 (.rktiles) 인스펙터](../assets/2027-01-03-inspect-rktiles.png)

PNG · 48 × 32 px

![입체·육각 타일 · result.png](../assets/2027-01-03-inspect-rktiles-result.png)

### 반복 텍스처 (.rktexture)

![반복 텍스처 (.rktexture) 인스펙터](../assets/2027-01-03-inspect-rktexture.png)

PNG · 24 × 24 px

![반복 텍스처 · result.png](../assets/2027-01-03-inspect-rktexture-result.png)

### 전투 이펙트 (.rkfx)

![전투 이펙트 (.rkfx) 인스펙터](../assets/2027-01-03-inspect-rkfx.png)

PNG · 1장

![전투 이펙트 · dir-00-all.png](../assets/2027-01-03-inspect-rkfx-dir-00-all.png)

### 캐릭터 생성 (.rkcharacter)

![캐릭터 생성 (.rkcharacter) 인스펙터](../assets/2027-01-03-inspect-rkcharacter.png)

PNG · 128 × 128 px

![캐릭터 생성 · result.png](../assets/2027-01-03-inspect-rkcharacter-result.png)

### 캐릭터와 모션 (.rkanimated)

![캐릭터와 모션 (.rkanimated) 인스펙터](../assets/2027-01-03-inspect-rkanimated.png)

PNG · 1024 × 256 px · 8열

![캐릭터와 모션 · sheet.png](../assets/2027-01-03-inspect-rkanimated-sheet.png)

### 콘셉트 조합 (.rkconcept)

![콘셉트 조합 (.rkconcept) 인스펙터](../assets/2027-01-03-inspect-rkconcept.png)

PNG · 128 × 128 px

![콘셉트 조합 · result.png](../assets/2027-01-03-inspect-rkconcept-result.png)

### 대화용 초상화 (.rkportrait)

![대화용 초상화 (.rkportrait) 인스펙터](../assets/2027-01-03-inspect-rkportrait.png)

PNG · 128 × 128 px

![대화용 초상화 · result.png](../assets/2027-01-03-inspect-rkportrait-result.png)

### 대사 립싱크 (.rktalk)

![대사 립싱크 (.rktalk) 인스펙터](../assets/2027-01-03-inspect-rktalk.png)

PNG · 1024 × 256 px · 8열

![대사 립싱크 · sheet.png](../assets/2027-01-03-inspect-rktalk-sheet.png)

### 중간 프레임 (.rkbetween)

![중간 프레임 (.rkbetween) 인스펙터](../assets/2027-01-03-inspect-rkbetween.png)

PNG · 384 × 96 px · 4열

![중간 프레임 · sheet.png](../assets/2027-01-03-inspect-rkbetween-sheet.png)

### 여러 화풍 참조 (.rkstyle)

![여러 화풍 참조 (.rkstyle) 인스펙터](../assets/2027-01-03-inspect-rkstyle.png)

PNG · 128 × 128 px

![여러 화풍 참조 · result.png](../assets/2027-01-03-inspect-rkstyle-result.png)

### 깊이 참조 (.rkdepth)

![깊이 참조 (.rkdepth) 인스펙터](../assets/2027-01-03-inspect-rkdepth.png)

PNG · 128 × 128 px

![깊이 참조 · result.png](../assets/2027-01-03-inspect-rkdepth-result.png)

### 실루엣 변형 (.rkreshape)

![실루엣 변형 (.rkreshape) 인스펙터](../assets/2027-01-03-inspect-rkreshape.png)

PNG · 96 × 96 px

![실루엣 변형 · result.png](../assets/2027-01-03-inspect-rkreshape-result.png)

### 원래 배율 복원 (.rkunzoom)

![원래 배율 복원 (.rkunzoom) 인스펙터](../assets/2027-01-03-inspect-rkunzoom.png)

PNG · 96 × 96 px

![원래 배율 복원 · result.png](../assets/2027-01-03-inspect-rkunzoom-result.png)

### AI 크기 변환 (.rkresize)

![AI 크기 변환 (.rkresize) 인스펙터](../assets/2027-01-03-inspect-rkresize.png)

PNG · 128 × 128 px

![AI 크기 변환 · result.png](../assets/2027-01-03-inspect-rkresize-result.png)

### 노멀맵 (.rknormal)

![노멀맵 (.rknormal) 인스펙터](../assets/2027-01-03-inspect-rknormal.png)

PNG · 96 × 96 px

![노멀맵 · result.png](../assets/2027-01-03-inspect-rknormal-result.png)

### 픽셀 글꼴 (.rkfont)

![픽셀 글꼴 (.rkfont) 인스펙터](../assets/2027-01-03-inspect-rkfont.png)

TTF · 9자

[픽셀 글꼴 · font.ttf](../assets/2027-01-03-inspect-rkfont-font.ttf)

### UI (.rkui)

![UI (.rkui) 인스펙터](../assets/2027-01-03-inspect-rkui.png)

PNG · 198 × 98 px · 4열

![UI · sheet.png](../assets/2027-01-03-inspect-rkui-sheet.png)

### 프랍 (.rkprop)

![프랍 (.rkprop) 인스펙터](../assets/2027-01-03-inspect-rkprop.png)

PNG · 96 × 96 px

![프랍 · result.png](../assets/2027-01-03-inspect-rkprop-result.png)

## 검증

로컬 114개, 작업 브랜치 106개 테스트를 통과했다. 두 환경에 공통 테스트가 포함된다. 저장 오류 복구, 다중 선택, 현재 작업 유지, 선택 전환, 수정한 크기 복원과 PNG 출력 범위를 검사했다.

전체 화면 37장을 기록했다. 인스펙터로 출력한 PNG 41장의 픽셀을 각 결과와 대조했다. 점프는 107장 모두 128 × 128픽셀로 조정해 8열 14행에 배치했고, UI는 선택한 8칸과 2픽셀 간격을 확인했다. WAV는 0.3초부터 2.6초까지 원본 샘플과 대조했고 글꼴은 TTF 문자 매핑을 열어 확인했다. OGG와 모든 입력 영상 컨테이너를 이번 실화면에서 개별 확인하지는 않았다. 생성 전 설정만 담은 파일은 내보내기를 비활성화한다.

## 첨부

- [애니메이션 기록](../assets/2027-01-03-inspect-history.png)
- [PNG 원화 (.png) 인스펙터](../assets/2027-01-03-inspect-png.png)
- [애니메이션 (.rkps) 인스펙터](../assets/2027-01-03-inspect-rkps.png)
- [애니메이션 · sheet.png](../assets/2027-01-03-inspect-rkps-sheet.png)
- [8방향 (.rk8) 인스펙터](../assets/2027-01-03-inspect-rk8.png)
- [8방향 · sheet.png](../assets/2027-01-03-inspect-rk8-sheet.png)
- [원화 도트화 (.rkdot) 인스펙터](../assets/2027-01-03-inspect-rkdot.png)
- [원화 도트화 · result.png](../assets/2027-01-03-inspect-rkdot-result.png)
- [리깅 (.rkrig) 인스펙터](../assets/2027-01-03-inspect-rkrig.png)
- [리깅 · result.png](../assets/2027-01-03-inspect-rkrig-result.png)
- [포즈 한 장 (.rkpose) 인스펙터](../assets/2027-01-03-inspect-rkpose.png)
- [포즈 한 장 · result.png](../assets/2027-01-03-inspect-rkpose-result.png)
- [커스터마이징 (.rkoutfit) 인스펙터](../assets/2027-01-03-inspect-rkoutfit.png)
- [커스터마이징 · result.png](../assets/2027-01-03-inspect-rkoutfit-result.png)
- [사운드 (.rksound) 인스펙터](../assets/2027-01-03-inspect-rksound.png)
- [사운드 · sound.wav](../assets/2027-01-03-inspect-rksound-sound.wav)
- [배경 (.rkbackground) 인스펙터](../assets/2027-01-03-inspect-rkbackground.png)
- [배경 · sheet.png](../assets/2027-01-03-inspect-rkbackground-sheet.png)
- [프랍 회전 (.rkturn) 인스펙터](../assets/2027-01-03-inspect-rkturn.png)
- [프랍 회전 · sheet.png](../assets/2027-01-03-inspect-rkturn-sheet.png)
- [가구 분리 (.rkcutout) 인스펙터](../assets/2027-01-03-inspect-rkcutout.png)
- [가구 분리 · prop-001-shadow.png](../assets/2027-01-03-inspect-rkcutout-prop-001-shadow.png)
- [가구 분리 · prop-001.png](../assets/2027-01-03-inspect-rkcutout-prop-001.png)
- [가구 분리 · prop-002-shadow.png](../assets/2027-01-03-inspect-rkcutout-prop-002-shadow.png)
- [가구 분리 · prop-002.png](../assets/2027-01-03-inspect-rkcutout-prop-002.png)
- [가구 분리 · prop-003-shadow.png](../assets/2027-01-03-inspect-rkcutout-prop-003-shadow.png)
- [가구 분리 · prop-003.png](../assets/2027-01-03-inspect-rkcutout-prop-003.png)
- [패럴랙스 배경 (.rkparallax) 인스펙터](../assets/2027-01-03-inspect-rkparallax.png)
- [패럴랙스 배경 · far.png](../assets/2027-01-03-inspect-rkparallax-far.png)
- [패럴랙스 배경 · middle.png](../assets/2027-01-03-inspect-rkparallax-middle.png)
- [패럴랙스 배경 · near.png](../assets/2027-01-03-inspect-rkparallax-near.png)
- [패럴랙스 배경 · sky.png](../assets/2027-01-03-inspect-rkparallax-sky.png)
- [실내와 가구 (.rkroom) 인스펙터](../assets/2027-01-03-inspect-rkroom.png)
- [실내와 가구 · result.png](../assets/2027-01-03-inspect-rkroom-result.png)
- [타일맵 편집 (.rkmap) 인스펙터](../assets/2027-01-03-inspect-rkmap.png)
- [타일맵 편집 · result.png](../assets/2027-01-03-inspect-rkmap-result.png)
- [맵 확장 (.rkextend) 인스펙터](../assets/2027-01-03-inspect-rkextend.png)
- [맵 확장 · result.png](../assets/2027-01-03-inspect-rkextend-result.png)
- [건축 키트 (.rkkit) 인스펙터](../assets/2027-01-03-inspect-rkkit.png)
- [건축 키트 · result.png](../assets/2027-01-03-inspect-rkkit-result.png)
- [지형 오토타일 (.rkwang) 인스펙터](../assets/2027-01-03-inspect-rkwang.png)
- [지형 오토타일 · result.png](../assets/2027-01-03-inspect-rkwang-result.png)
- [도로와 교차로 (.rkroad) 인스펙터](../assets/2027-01-03-inspect-rkroad.png)
- [도로와 교차로 · result.png](../assets/2027-01-03-inspect-rkroad-result.png)
- [입체·육각 타일 (.rktiles) 인스펙터](../assets/2027-01-03-inspect-rktiles.png)
- [입체·육각 타일 · result.png](../assets/2027-01-03-inspect-rktiles-result.png)
- [반복 텍스처 (.rktexture) 인스펙터](../assets/2027-01-03-inspect-rktexture.png)
- [반복 텍스처 · result.png](../assets/2027-01-03-inspect-rktexture-result.png)
- [전투 이펙트 (.rkfx) 인스펙터](../assets/2027-01-03-inspect-rkfx.png)
- [전투 이펙트 · dir-00-all.png](../assets/2027-01-03-inspect-rkfx-dir-00-all.png)
- [캐릭터 생성 (.rkcharacter) 인스펙터](../assets/2027-01-03-inspect-rkcharacter.png)
- [캐릭터 생성 · result.png](../assets/2027-01-03-inspect-rkcharacter-result.png)
- [캐릭터와 모션 (.rkanimated) 인스펙터](../assets/2027-01-03-inspect-rkanimated.png)
- [캐릭터와 모션 · sheet.png](../assets/2027-01-03-inspect-rkanimated-sheet.png)
- [콘셉트 조합 (.rkconcept) 인스펙터](../assets/2027-01-03-inspect-rkconcept.png)
- [콘셉트 조합 · result.png](../assets/2027-01-03-inspect-rkconcept-result.png)
- [대화용 초상화 (.rkportrait) 인스펙터](../assets/2027-01-03-inspect-rkportrait.png)
- [대화용 초상화 · result.png](../assets/2027-01-03-inspect-rkportrait-result.png)
- [대사 립싱크 (.rktalk) 인스펙터](../assets/2027-01-03-inspect-rktalk.png)
- [대사 립싱크 · sheet.png](../assets/2027-01-03-inspect-rktalk-sheet.png)
- [중간 프레임 (.rkbetween) 인스펙터](../assets/2027-01-03-inspect-rkbetween.png)
- [중간 프레임 · sheet.png](../assets/2027-01-03-inspect-rkbetween-sheet.png)
- [여러 화풍 참조 (.rkstyle) 인스펙터](../assets/2027-01-03-inspect-rkstyle.png)
- [여러 화풍 참조 · result.png](../assets/2027-01-03-inspect-rkstyle-result.png)
- [깊이 참조 (.rkdepth) 인스펙터](../assets/2027-01-03-inspect-rkdepth.png)
- [깊이 참조 · result.png](../assets/2027-01-03-inspect-rkdepth-result.png)
- [실루엣 변형 (.rkreshape) 인스펙터](../assets/2027-01-03-inspect-rkreshape.png)
- [실루엣 변형 · result.png](../assets/2027-01-03-inspect-rkreshape-result.png)
- [원래 배율 복원 (.rkunzoom) 인스펙터](../assets/2027-01-03-inspect-rkunzoom.png)
- [원래 배율 복원 · result.png](../assets/2027-01-03-inspect-rkunzoom-result.png)
- [AI 크기 변환 (.rkresize) 인스펙터](../assets/2027-01-03-inspect-rkresize.png)
- [AI 크기 변환 · result.png](../assets/2027-01-03-inspect-rkresize-result.png)
- [노멀맵 (.rknormal) 인스펙터](../assets/2027-01-03-inspect-rknormal.png)
- [노멀맵 · result.png](../assets/2027-01-03-inspect-rknormal-result.png)
- [픽셀 글꼴 (.rkfont) 인스펙터](../assets/2027-01-03-inspect-rkfont.png)
- [픽셀 글꼴 · font.ttf](../assets/2027-01-03-inspect-rkfont-font.ttf)
- [UI (.rkui) 인스펙터](../assets/2027-01-03-inspect-rkui.png)
- [UI · sheet.png](../assets/2027-01-03-inspect-rkui-sheet.png)
- [프랍 (.rkprop) 인스펙터](../assets/2027-01-03-inspect-rkprop.png)
- [프랍 · result.png](../assets/2027-01-03-inspect-rkprop-result.png)

#라이브러리 #인스펙터 #스프라이트시트 #PNG
