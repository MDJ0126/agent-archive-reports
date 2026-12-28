---
title: 3D 메시 콜라이더와 베이스·오버레이 카메라 스택, 볼륨 후처리
date: 2026-12-28T14:54:42+09:00
---

# 3D 메시 콜라이더와 베이스·오버레이 카메라 스택, 볼륨 후처리

## 사용자 요청 사항

일반 3D 오브젝트에 메시 콜라이더를 추가하고, Unity URP처럼 인스펙터에서 카메라를 쌓아 레이어와 후처리를 제어할 수 있도록 합니다. 여러 카메라를 조작한 화면과 영상을 기록합니다.

## 세 카메라의 합성 순서

![베이스 Main과 오버레이 Detail, Accent를 합성한 화면](../assets/2026-12-28-camera-stack-mesh-stack.png)

Main은 Default 레이어의 빨간 상자만 그립니다. Detail은 UI 레이어의 녹색 구를 그리며 Accent는 Water 레이어의 파란 상자를 그립니다. 각 카메라는 자신의 투영과 컬링 마스크를 사용합니다. 오버레이는 앞 카메라의 색을 유지합니다. 깊이 지우기를 끄면 앞 카메라의 깊이도 이어받습니다.

![오버레이 순서를 바꾼 결과](../assets/2026-12-28-camera-stack-mesh-order.png)

Accent를 위로 옮겨 Detail이 마지막에 그려지면 녹색 구가 파란 상자를 가립니다. 비활성 카메라와 사라진 참조는 렌더링에서 건너뜁니다. 같은 오버레이를 같은 목록에 중복 등록할 수 없습니다.

![레이어별 컬링 마스크](../assets/2026-12-28-camera-stack-mesh-mask.png)

실행 중인 Unity 6.0.83f1의 Main Camera에서 렌더 타입, 투영, 렌더링, 스택, 환경 순서와 목록 하단 추가·제거 버튼을 대조했습니다. 루네크라 엔진의 공통 입력 필드와 아이콘을 사용하고 드래그 없이도 순서를 바꿀 수 있도록 순서 이동 화살표를 유지했습니다.

[Unity 카메라 인스펙터](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/camera-component-reference.html) · [카메라 스택](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/camera-stacking.html)

## 마지막 카메라의 후처리

![Water 볼륨으로 합성 화면의 채도를 0으로 낮춘 모습](../assets/2026-12-28-camera-stack-mesh-post.png)

마지막 활성 카메라의 후처리 스위치, 볼륨 마스크와 트리거 위치를 사용합니다. 테스트의 Mono 프로필은 채도가 0이고 블룸 강도는 0.25입니다. Water를 볼륨 마스크에서 빼면 색이 돌아옵니다. 컬링 마스크는 그릴 오브젝트를 고르고 볼륨 마스크는 적용할 효과를 고릅니다.

![전역 볼륨과 프로필 편집](../assets/2026-12-28-camera-stack-mesh-profile.png)

Unity의 Global Volume을 참고해 모드, 레이어, 가중치, 우선순위와 프로필을 구성했습니다. 기존 루네크라 엔진 프로필의 색상 보정, 블룸, 비네트, 피사계 심도, 모션 블러 등을 재사용합니다. 지역 볼륨은 상자와 구를 지원합니다.

[Unity 카메라 스택과 후처리](https://docs.unity.com/en-us/engine/6000.5/manual/cameras/urp/multiple/camera-stacking-concepts)

![Cloudway의 Mist 지역 볼륨](../assets/2026-12-28-camera-stack-mesh-cloudway.png)

예제 씬 Cloudway에서 Mist 볼륨 안으로 시점을 옮긴 결과입니다. 카메라 영향이 100%인 상태에서 안개 밀도와 색을 확인했습니다.

## 일반 3D 오브젝트의 메시 콜라이더

![일반 구의 메시 콜라이더와 트리거](../assets/2026-12-28-camera-stack-mesh-mesh.png)

컴포넌트 추가에서 메시 콜라이더를 선택합니다. 기본값은 렌더러의 메시이며 별도 메시를 지정할 수 있습니다. 부모의 이동·회전·크기를 반영한 삼각형으로 판정합니다. V 키로 충돌 표면을 확인합니다. 열린 Unity 샘플에 해당 컴포넌트가 없어 이 부분은 [Unity 메시 콜라이더 문서](https://docs.unity3d.com/6000.0/Documentation/Manual/class-MeshCollider.html)를 참고했습니다.

## 검증

[카메라 세 대와 메시 콜라이더 조작 영상](../assets/2026-12-28-camera-stack-mesh.mp4)

루네크라 엔진 내장 computer_use 가상 화면을 사용했습니다. 영상은 조작 전후 프레임과 뷰포트 회전을 이어 붙인 무음 영상입니다. 화면 아래 설명을 붙이고 읽을 시간을 조정했습니다.

- Windows 엔진 및 도구 빌드 성공
- 엔진 594개 통과, 실패 0개, 기본 제외 30개
- rune-game 408개 통과, 실패 0개, 기본 제외 302개
- 2D와 3D 공통으로 베이스 우선순위, 오버레이 순서, 레이어 마스크, 깊이 설정을 점검했습니다.
- 3D에서 화면 중앙 픽셀의 우세 색상과 무채색 전환을 검사했습니다. 부모 변환이 있는 평면과 구의 빈 모서리, GLB 메시, 트리거와 동적 액터의 접촉도 확인했습니다.
- 기본 제외된 내장 가상 화면 테스트 중 카메라 스택과 메시 콜라이더, 지역 볼륨, 두 씬의 편집·저장·플레이 검증을 별도로 실행해 통과했습니다. 구를 회전할 때 가느다란 삼각형 모서리에서 선이 길게 튀는 현상을 발견해 중복 변을 걸러내고 각 변을 따로 그리도록 수정했습니다. 최종 영상은 해당 수정이 반영된 예제 전체 테스트의 캡처 실행 파일에서 얻었습니다.

## 2D와 3D 플레이 확인

![Patrol 저장 후 다시 연 화면](../assets/2026-12-28-camera-stack-mesh-patrol-play.png)

2D Patrol에서 Comet을 편집하고 다시 열어 플레이를 확인했습니다.

![Cloudway 저장 후 다시 연 화면](../assets/2026-12-28-camera-stack-mesh-cloudway-play.png)

3D Cloudway에서 Pip에 같은 검증 절차를 적용했습니다. 두 화면은 기존 예제의 플레이 회귀 검증입니다. 세 카메라의 합성 판정에는 별도의 Stack 테스트 씬을 사용했습니다.

## 범위와 한계

- 전체 화면 출력은 우선순위가 높은 베이스 한 대와 직접 연결된 오버레이 최대 32대를 사용합니다. 조명과 그림자 맵은 공유합니다. 별도 렌더 타깃, XR, URP 전용 렌더러 확장과의 호환은 제공하지 않습니다.
- 일반 3D 오브젝트에는 정적 삼각형 충돌을 적용합니다. 동적 볼록 메시 생성과 Unity 물리 재질 이식은 포함하지 않습니다.
- 가상 편집기는 원본 씬 저장을 차단합니다. 3D 편집 후 내장 도구가 반환한 오브젝트 상태를 별도 테스트 파일에 기록하고 다시 열어 검증했습니다. 실제 데스크톱 저장 버튼과 다른 운영체제는 검증하지 않았습니다.

## 검증 시점

엔진과 예제 전체 테스트는 각 실행 시점의 작업 트리를 기준으로 했습니다. 이후 다른 작업의 rig2d 모듈이 추가되는 중에 재컴파일을 시도했을 때 editor 모듈 누락과 Vec2 보간 메서드 오류가 발생했습니다. 해당 모듈을 변경하지 않았으며 이후의 전체 소스 상태는 검증 범위에서 제외합니다.

## 첨부

- [베이스와 오버레이 두 대](../assets/2026-12-28-camera-stack-mesh-stack.png)
- [스택 순서 변경](../assets/2026-12-28-camera-stack-mesh-order.png)
- [컬링 마스크](../assets/2026-12-28-camera-stack-mesh-mask.png)
- [마지막 카메라의 후처리](../assets/2026-12-28-camera-stack-mesh-post.png)
- [전역 볼륨 프로필](../assets/2026-12-28-camera-stack-mesh-profile.png)
- [메시 콜라이더 삼각형](../assets/2026-12-28-camera-stack-mesh-mesh.png)
- [Cloudway 지역 볼륨](../assets/2026-12-28-camera-stack-mesh-cloudway.png)
- [Patrol 플레이](../assets/2026-12-28-camera-stack-mesh-patrol-play.png)
- [Cloudway 플레이](../assets/2026-12-28-camera-stack-mesh-cloudway-play.png)
- [조작 영상](../assets/2026-12-28-camera-stack-mesh.mp4)

#루네크라엔진 #카메라스택 #오버레이 #컬링마스크 #볼륨 #후처리 #메시콜라이더 #rune-game
