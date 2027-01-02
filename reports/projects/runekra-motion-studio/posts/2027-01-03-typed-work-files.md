---
title: 기능별 편집 파일 35종과 PNG 결과 출력
date: 2027-01-03T01:07:45+09:00
---

# 기능별 편집 파일 35종과 PNG 결과 출력

## 사용자 요청 사항

각 기능의 편집 파일을 별도 확장자로 저장하고, 이미지 내보내기에는 필요한 PNG만 남긴다. 파일별로 다시 열어 확인한 화면을 기록한다.

## 작업 결과

![애니메이션 시트 인스펙터](../assets/2027-01-03-type-rkps.png)

애니메이션은 기존 .rkps를 유지한다. 일반 창에서 생성하면 result.rkps와 sheet.png가 함께 저장된다. 기존 기록을 열어 수정하면 편집 파일과 시트를 갱신한다. 내보내기에는 설정 JSON, 검수표, 미리보기 GIF, 개별 프레임이 들어가지 않는다. 기록 관리용 데이터는 스튜디오 내부에 남는다.

![점프 애니메이션 시트](../assets/2027-01-03-type-jump-sheet.png)

기존 MiniMax H3 점프 결과의 107프레임을 한 칸 256 × 256픽셀, 6열 18행으로 내보냈다. 편집기와 인스펙터에서 각각 만든 폴더에는 동일한 PNG 시트 한 장씩만 들어 있었다. 시트의 107칸이 모두 편집기 렌더링과 픽셀 단위로 일치했다. 같은 결과는 한 번만 첨부했다.

## 생성 결과를 복원한 작업 파일

![8방향 작업 파일](../assets/2027-01-03-type-rk8.png)

8방향 작업을 .rk8 파일에서 다시 열었다.

![원화 도트화 작업 파일](../assets/2027-01-03-type-rkdot.png)

원화 도트화 작업을 .rkdot 파일에서 다시 열었다.

![리깅 작업 파일](../assets/2027-01-03-type-rkrig.png)

리깅 작업을 .rkrig 파일에서 다시 열었다.

![포즈 한 장 작업 파일](../assets/2027-01-03-type-rkpose.png)

포즈 한 장 작업을 .rkpose 파일에서 다시 열었다.

![커스터마이징 작업 파일](../assets/2027-01-03-type-rkoutfit.png)

커스터마이징 작업을 .rkoutfit 파일에서 다시 열었다.

![사운드 작업 파일](../assets/2027-01-03-type-rksound.png)

사운드 작업을 .rksound 파일에서 다시 열었다.

![배경 생성 결과 작업 파일](../assets/2027-01-03-type-rkbackground.png)

배경 생성 결과 작업을 .rkbackground 파일에서 다시 열었다.

일반 이미지 출력은 한 장 또는 시트로 저장한다. 레이어가 결과물인 패럴랙스, 분리된 가구, 방향별 이펙트는 각각 필요한 PNG를 남긴다. 8방향 전체 묶음을 별도로 요청할 때만 시트와 방향별 PNG를 ZIP으로 묶는다. 사운드와 글꼴은 각각 오디오와 TTF로 내보낸다. 비공개 창의 생성 기록은 메모리에서만 유지한다.

## UI와 프랍 및 배경 설정

![UI 버튼](../assets/2027-01-03-type-rkui-button.png)

UI 버튼 설정을 .rkui 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![UI 아이콘](../assets/2027-01-03-type-rkui-icon.png)

UI 아이콘 설정을 .rkui 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![UI 슬롯](../assets/2027-01-03-type-rkui-slot.png)

UI 슬롯 설정을 .rkui 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![UI 게이지](../assets/2027-01-03-type-rkui-bar.png)

UI 게이지 설정을 .rkui 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![UI 패널](../assets/2027-01-03-type-rkui-panel.png)

UI 패널 설정을 .rkui 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![프랍 측면](../assets/2027-01-03-type-rkprop-side.png)

프랍 측면 설정을 .rkprop 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![프랍 정면](../assets/2027-01-03-type-rkprop-front.png)

프랍 정면 설정을 .rkprop 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![프랍 탑다운](../assets/2027-01-03-type-rkprop-top.png)

프랍 탑다운 설정을 .rkprop 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![프랍 아이소메트릭](../assets/2027-01-03-type-rkprop-iso.png)

프랍 아이소메트릭 설정을 .rkprop 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![배경 횡스크롤](../assets/2027-01-03-type-rkbackground-side.png)

배경 횡스크롤 설정을 .rkbackground 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![배경 탑다운](../assets/2027-01-03-type-rkbackground-top.png)

배경 탑다운 설정을 .rkbackground 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![배경 풍경](../assets/2027-01-03-type-rkbackground-scene.png)

배경 풍경 설정을 .rkbackground 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

![배경 실내](../assets/2027-01-03-type-rkbackground-room.png)

배경 실내 설정을 .rkbackground 파일로 저장한 뒤 해당 유형이 선택되는지 확인했다.

## 제작 도구 설정

![프랍 회전](../assets/2027-01-03-type-rkturn.png)

프랍 회전 설정을 .rkturn 파일에서 복원했다.

![가구 분리](../assets/2027-01-03-type-rkcutout.png)

가구 분리 설정을 .rkcutout 파일에서 복원했다.

![패럴랙스 배경](../assets/2027-01-03-type-rkparallax.png)

패럴랙스 배경 설정을 .rkparallax 파일에서 복원했다.

![실내와 가구](../assets/2027-01-03-type-rkroom.png)

실내와 가구 설정을 .rkroom 파일에서 복원했다.

![타일맵 편집](../assets/2027-01-03-type-rkmap.png)

타일맵 편집 설정을 .rkmap 파일에서 복원했다.

![맵 확장](../assets/2027-01-03-type-rkextend.png)

맵 확장 설정을 .rkextend 파일에서 복원했다.

![건축 키트](../assets/2027-01-03-type-rkkit.png)

건축 키트 설정을 .rkkit 파일에서 복원했다.

![지형 오토타일](../assets/2027-01-03-type-rkwang.png)

지형 오토타일 설정을 .rkwang 파일에서 복원했다.

![도로와 교차로](../assets/2027-01-03-type-rkroad.png)

도로와 교차로 설정을 .rkroad 파일에서 복원했다.

![입체·육각 타일](../assets/2027-01-03-type-rktiles.png)

입체·육각 타일 설정을 .rktiles 파일에서 복원했다.

![반복 텍스처](../assets/2027-01-03-type-rktexture.png)

반복 텍스처 설정을 .rktexture 파일에서 복원했다.

![전투 이펙트](../assets/2027-01-03-type-rkfx.png)

전투 이펙트 설정을 .rkfx 파일에서 복원했다.

![캐릭터 생성](../assets/2027-01-03-type-rkcharacter.png)

캐릭터 생성 설정을 .rkcharacter 파일에서 복원했다.

![캐릭터와 모션](../assets/2027-01-03-type-rkanimated.png)

캐릭터와 모션 설정을 .rkanimated 파일에서 복원했다.

![콘셉트 조합](../assets/2027-01-03-type-rkconcept.png)

콘셉트 조합 설정을 .rkconcept 파일에서 복원했다.

![대화용 초상화](../assets/2027-01-03-type-rkportrait.png)

대화용 초상화 설정을 .rkportrait 파일에서 복원했다.

![대사 립싱크](../assets/2027-01-03-type-rktalk.png)

대사 립싱크 설정을 .rktalk 파일에서 복원했다.

![중간 프레임](../assets/2027-01-03-type-rkbetween.png)

중간 프레임 설정을 .rkbetween 파일에서 복원했다.

![여러 화풍 참조](../assets/2027-01-03-type-rkstyle.png)

여러 화풍 참조 설정을 .rkstyle 파일에서 복원했다.

![깊이 참조](../assets/2027-01-03-type-rkdepth.png)

깊이 참조 설정을 .rkdepth 파일에서 복원했다.

![실루엣 변형](../assets/2027-01-03-type-rkreshape.png)

실루엣 변형 설정을 .rkreshape 파일에서 복원했다.

![원래 배율 복원](../assets/2027-01-03-type-rkunzoom.png)

원래 배율 복원 설정을 .rkunzoom 파일에서 복원했다.

![AI 크기 변환](../assets/2027-01-03-type-rkresize.png)

AI 크기 변환 설정을 .rkresize 파일에서 복원했다.

![노멀맵](../assets/2027-01-03-type-rknormal.png)

노멀맵 설정을 .rknormal 파일에서 복원했다.

![픽셀 글꼴](../assets/2027-01-03-type-rkfont.png)

픽셀 글꼴 설정을 .rkfont 파일에서 복원했다.

## 검증

작업 파일 46개의 내부 데이터를 읽어 파일 형식과 도구를 확인했다. 전용 확장자는 35종이다. 스튜디오에서 기존 생성 결과를 사용한 8개 사례와 생성 전 설정을 사용한 38개 사례의 전체 화면을 확인했다. 새 GPU 작업은 제출하지 않았다. 최초 생성과 동시 저장은 모의 생성 응답을 사용하는 대기열 테스트로 확인했다. 제작 도구별 완성 결과는 테스트 데이터로 저장과 복원을 검사했다.

초기 테스트에서 기존 확장자를 가정한 항목, 방향 이미지 재인식과 비동기 저장 대기 문제를 확인해 수정했다. 마지막 관련 테스트는 로컬 54개, 작업 브랜치 52개가 통과했다. 기존 사용자 작업 파일과 참조 파일은 첨부하지 않았다.

## 첨부

- [애니메이션](../assets/2027-01-03-type-rkps.png)
- [8방향](../assets/2027-01-03-type-rk8.png)
- [원화 도트화](../assets/2027-01-03-type-rkdot.png)
- [리깅](../assets/2027-01-03-type-rkrig.png)
- [포즈 한 장](../assets/2027-01-03-type-rkpose.png)
- [커스터마이징](../assets/2027-01-03-type-rkoutfit.png)
- [사운드](../assets/2027-01-03-type-rksound.png)
- [배경 생성 결과](../assets/2027-01-03-type-rkbackground.png)
- [UI 버튼](../assets/2027-01-03-type-rkui-button.png)
- [UI 아이콘](../assets/2027-01-03-type-rkui-icon.png)
- [UI 슬롯](../assets/2027-01-03-type-rkui-slot.png)
- [UI 게이지](../assets/2027-01-03-type-rkui-bar.png)
- [UI 패널](../assets/2027-01-03-type-rkui-panel.png)
- [프랍 측면](../assets/2027-01-03-type-rkprop-side.png)
- [프랍 정면](../assets/2027-01-03-type-rkprop-front.png)
- [프랍 탑다운](../assets/2027-01-03-type-rkprop-top.png)
- [프랍 아이소메트릭](../assets/2027-01-03-type-rkprop-iso.png)
- [배경 횡스크롤](../assets/2027-01-03-type-rkbackground-side.png)
- [배경 탑다운](../assets/2027-01-03-type-rkbackground-top.png)
- [배경 풍경](../assets/2027-01-03-type-rkbackground-scene.png)
- [배경 실내](../assets/2027-01-03-type-rkbackground-room.png)
- [프랍 회전](../assets/2027-01-03-type-rkturn.png)
- [가구 분리](../assets/2027-01-03-type-rkcutout.png)
- [패럴랙스 배경](../assets/2027-01-03-type-rkparallax.png)
- [실내와 가구](../assets/2027-01-03-type-rkroom.png)
- [타일맵 편집](../assets/2027-01-03-type-rkmap.png)
- [맵 확장](../assets/2027-01-03-type-rkextend.png)
- [건축 키트](../assets/2027-01-03-type-rkkit.png)
- [지형 오토타일](../assets/2027-01-03-type-rkwang.png)
- [도로와 교차로](../assets/2027-01-03-type-rkroad.png)
- [입체·육각 타일](../assets/2027-01-03-type-rktiles.png)
- [반복 텍스처](../assets/2027-01-03-type-rktexture.png)
- [전투 이펙트](../assets/2027-01-03-type-rkfx.png)
- [캐릭터 생성](../assets/2027-01-03-type-rkcharacter.png)
- [캐릭터와 모션](../assets/2027-01-03-type-rkanimated.png)
- [콘셉트 조합](../assets/2027-01-03-type-rkconcept.png)
- [대화용 초상화](../assets/2027-01-03-type-rkportrait.png)
- [대사 립싱크](../assets/2027-01-03-type-rktalk.png)
- [중간 프레임](../assets/2027-01-03-type-rkbetween.png)
- [여러 화풍 참조](../assets/2027-01-03-type-rkstyle.png)
- [깊이 참조](../assets/2027-01-03-type-rkdepth.png)
- [실루엣 변형](../assets/2027-01-03-type-rkreshape.png)
- [원래 배율 복원](../assets/2027-01-03-type-rkunzoom.png)
- [AI 크기 변환](../assets/2027-01-03-type-rkresize.png)
- [노멀맵](../assets/2027-01-03-type-rknormal.png)
- [픽셀 글꼴](../assets/2027-01-03-type-rkfont.png)
- [점프 애니메이션 PNG 시트](../assets/2027-01-03-type-jump-sheet.png)

#스프라이트시트 #편집파일 #생성기록 #PNG #인스펙터
