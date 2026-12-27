---
title: 액터와 UI의 Tag·Layer·Static 편집 통일
date: 2026-12-27T23:14:34+09:00
---

# 액터와 UI의 Tag·Layer·Static 편집 통일

## 사용자 요청 사항

씬 액터와 UI 오브젝트에서 같은 방식으로 Tag, Layer, Static을 편집하고, 인스펙터의 큰 체크박스와 입력란마다 달랐던 배경색을 정리해 달라는 요청입니다.

## 작업 결과

![Patrol 액터를 저장하고 다시 연 화면](../assets/2026-12-27-shared-scene-object-fields-patrol.png)

기존 액터는 표시 이름과 프리셋, 컴포넌트만 저장했습니다. UI 오브젝트가 갖고 있던 태그, 레이어, 정적 표시를 액터 데이터에 추가하고 같은 인스펙터 헤더를 사용하도록 했습니다. 기존 파일에 속성이 없으면 Untagged, Default, Static 해제로 열립니다. 기본값은 액터를 저장할 때 생략합니다.

![Title UI 오브젝트의 공통 헤더](../assets/2026-12-27-shared-scene-object-fields-title.png)

오브젝트 이름과 활성화 체크박스, Static이 첫 줄에 있고 Tag와 Layer가 다음 줄에 있습니다. 액터의 표시 이름은 스크립트에서 참조하는 ID를 유지한 채 변경할 수 있습니다. UI는 기존 ID가 표시됩니다. 텍스트 입력란과 숫자, 드롭다운이 같은 배경색을 사용하고 포커스는 테두리로 표시합니다. 체크박스의 한 변은 16에서 13으로 줄였습니다.

![Cloudway에서 다시 연 Pip의 속성](../assets/2026-12-27-shared-scene-object-fields-cloudway.png)

컴파일한 씬에서도 액터 속성을 읽을 수 있습니다. 액터와 UI의 Layer는 오브젝트 분류용이며 물리 충돌 레이어와 마스크는 별도입니다. Static은 UI와 동일하게 정적 상태를 기록합니다. 오브젝트 자체의 활성화를 끄면 해당 액터는 씬 시뮬레이션과 조종 대상에서 빠집니다.

![숫자 필드 너비를 정리하기 전 중간 화면](../assets/2026-12-27-shared-scene-object-fields-initial.png)

중간 검사에서 숫자의 길이에 따라 입력란의 너비가 달라지는 부분을 확인했습니다. 렌더러 크기와 이동 속도 등은 트랜스폼에서 사용하는 공통 숫자 필드로 정리했습니다.

## 검증

- 처음에는 씬 계층의 부모 관계가 바뀌어야 상단 저장 버튼이 액터 변경을 감지했습니다. 액터 속성 변경까지 감지하도록 수정한 뒤 예제 프로젝트 복사본에서 Ctrl+S로 저장하고 편집기를 다시 열었습니다.
- 엔진 내장 가상 화면에서 2D Patrol의 Comet과 3D Cloudway의 Pip에 Player와 Water, Title의 UI에 Player와 UI를 지정했습니다. 세 오브젝트 모두 Static을 켰습니다. 다시 열었을 때 세 값이 유지됐으며 Static 변경 취소와 재생도 확인했습니다. 캡처의 값은 검사용 복사본에만 적용했습니다.
- Windows 엔진과 도구 빌드에 성공했습니다. 엔진은 549건 통과, 기본 제외 30건이고 rune-game은 373건 통과, 기본 제외 256건입니다. 세션 중단 후 남은 파일과 충돌한 엔진 검사는 새 임시 폴더에서 전체 재실행했습니다. 내장 가상 화면에서 공통 속성 편집, 인스펙터 조작, 부모 변환 상속, 프리셋 명령, 3D 프리팹 수정과 복원, 액터와 UI 선택 전환의 6종을 별도 실행해 모두 통과했습니다.
- Windows에서 실행했습니다. 실제 데스크톱 편집기 조작, macOS와 Linux는 확인하지 않았습니다. Static을 지정해도 자동으로 조명 베이크나 렌더링 최적화를 수행하는 기능은 추가하지 않았습니다.

## 첨부

- [2D Patrol](../assets/2026-12-27-shared-scene-object-fields-patrol.png)
- [Title UI](../assets/2026-12-27-shared-scene-object-fields-title.png)
- [3D Cloudway](../assets/2026-12-27-shared-scene-object-fields-cloudway.png)
- [중간 화면](../assets/2026-12-27-shared-scene-object-fields-initial.png)

#루네크라엔진 #인스펙터 #액터 #UI #Tag #Layer #Static #rune-game