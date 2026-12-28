---
title: 액터 메시 콜라이더와 카메라 스택 지원 범위
date: 2026-12-28T14:03:05+09:00
---

# 액터 메시 콜라이더와 카메라 스택 지원 범위

## 사용자 요청 사항

메시를 물리 충돌에 쓸 수 있는지, 카메라 컴포넌트에서 베이스와 오버레이 카메라를 구성할 수 있는지 확인했습니다.

## 메시 충돌

![기존 3D 삼각형 충돌 검사 화면](../assets/view-25-pose-mesh-1078.png)

액터에서 컴포넌트 추가 → 콜라이더 → 충돌 메시로 들어가 GLB 모델을 고릅니다. 기본값인 상자 / 복합을 선택하면 메시 지정이 해제됩니다. 애니메이션 추적을 켜면 렌더러의 모델과 현재 자세를 사용합니다. 2D에서는 GLB 삼각형을 XY 평면에 투영하고 3D에서는 공간의 삼각형을 검사합니다.

일반 3D 씬 오브젝트의 컴포넌트 추가 메뉴에는 박스 충돌체가 있습니다. 모델을 클릭할 때 나타나는 선택 점선이 물리 충돌체를 자동으로 생성하지는 않습니다.

[기존 메시 충돌 검사](2026-12-25-pose-mesh.md) · [모델 선택 실루엣](2026-12-28-mesh-silhouette.md)

## 카메라

[Unity 6 URP의 카메라 스택](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/camera-stacking.html)은 베이스 카메라에 오버레이 카메라를 연결합니다. 현재 루네크라 엔진의 카메라 컴포넌트에는 이 역할 지정과 스택 목록이 없습니다.

예제 게임은 2D Patrol에서 월드와 부스트 효과를 별도로 그리고, 3D Cloudway에서는 씬을 그린 뒤 화면 요소를 그립니다. HUD에도 적용 옵션은 후처리가 켜져 있으면 HUD에 쓸 조명과 색상 보정 설정을 복사합니다. 이 옵션으로 별도 카메라를 지정하거나 그리는 순서를 바꿀 수는 없습니다.

## 검증

- 충돌 설정과 로딩 경로는 `src/actor_inspector.rs`, `src/collider_parts_editor.rs`, `src/actor_mesh.rs`, `src/actor_collision.rs`, `src/model3d/world/editor/panels.rs`에서 확인했습니다.
- 카메라 필드와 HUD 처리 경로는 `src/actor_camera.rs`, `src/actor_post.rs`, `src/model3d/scene.rs`에서 확인했습니다. 예제의 2D와 3D 렌더링 순서는 `examples/rune-game/src/lib.rs`와 `examples/rune-game/src/stage.rs`에서 대조했습니다.
- 기존 검사 자료와 소스 코드를 확인한 조사입니다. 엔진 수정이나 테스트 재실행, 새 화면 캡처는 하지 않았습니다.

## 첨부

- [기존 3D 메시 충돌 화면](../assets/view-25-pose-mesh-1078.png)

#루네크라엔진 #콜라이더 #메시 #카메라 #카메라스택 #HUD