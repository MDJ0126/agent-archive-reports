---
title: 3D 재질 기능 비교와 우선 보완 항목
date: 2026-12-29T12:12:47+09:00
---

# 3D 재질 기능 비교와 우선 보완 항목

## 사용자 요청 사항

언리얼 엔진과 유니티가 제공하는 셰이더·머티리얼 기능 중 루네크라 엔진에서 부족한 부분을 확인했습니다.

## 작업 결과

![3D 재질 기능 여섯 항목 비교](../assets/2026-12-29-surface-feature-comparison.png)

기본 3D 표면 셰이더 32종을 기반으로 실제 게임에서 재질을 편집하고 재사용할 때 생기는 차이를 비교했습니다. 유니티는 기능에 따라 URP, Shader Graph, HDRP를 구분했습니다. 두 엔진의 기능이 모든 렌더링 방식이나 기기에서 똑같이 작동한다는 의미는 아닙니다.

| 기능 | 루네크라 엔진에서 확인한 범위 | 보완했을 때의 용도 | 공식 근거 |
|---|---|---|---|
| 3D 메시 투명도 | GLB의 MASK와 원본 알파에 따른 픽셀 제거를 지원합니다. 일반 메시의 최종 알파는 1이고 그래프에서 불투명도와 마스크를 출력할 수 없습니다. | 반투명 유리, 유령, 보호막, 디졸브 | [언리얼](https://dev.epicgames.com/documentation/unreal-engine/material-blend-modes-in-unreal-engine?lang=en-US) · [유니티](https://docs.unity3d.com/kr/current/Manual/urp/prebuilt-shader-graphs-urp-lit.html) |
| 재질 파일 다단계 상속 | 빌트인 부모, 오버라이드 파일, 대상별 파라미터가 있습니다. 사용자 파일을 부모로 지정하는 계층과 부모 교체 기능은 확인되지 않았습니다. | 공통 갑옷 재질에서 세력별·등급별 변형 관리 | [언리얼](https://dev.epicgames.com/documentation/unreal-engine/unreal-engine-material-instance-editor-ui?application_version=5.9) · [유니티](https://docs.unity3d.com/6000.0/Documentation/Manual/materialvariant-concept.html) |
| 인스턴스별 텍스처 | 모델의 기본 맵과 렌더 텍스처를 사용할 수 있습니다. 공개 파라미터로 여러 이미지 슬롯을 이름별로 바꾸는 기능은 없습니다. | 공통 그래프를 유지하면서 문양·피부·무기 스킨 교체 | [언리얼](https://dev.epicgames.com/documentation/unreal-engine/instanced-materials-in-unreal-engine) · [유니티](https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Material.SetTexture.html) |
| 3D 재질 그래프 입력과 출력 | 프레넬과 월드 노멀 XY를 지원합니다. 이펙트의 Time은 3D 그래프에서 제외되며 월드 위치·씬 깊이 입력과 정점 위치 출력은 없습니다. wave, ripple, twist, pulse는 별도 정점 프로그램으로 지원합니다. | 흔들리는 풀, 흐르는 표면, 교차점에서 사라지는 보호막 | [언리얼](https://dev.epicgames.com/documentation/unreal-engine/material-inputs-in-unreal-engine?lang=en-US) · [유니티](https://docs.unity3d.com/Packages/com.unity.shadergraph@17.0/manual/Input-Nodes.html) · [언리얼 깊이 입력](https://dev.epicgames.com/documentation/en-us/unreal-engine/depth-material-expressions-in-unreal-engine) · [유니티 정점 출력](https://docs.unity3d.com/kr/current/Manual/urp/prebuilt-shader-graphs-urp-lit.html) |
| 투사형 데칼 | 주변 메시의 표면에 재질을 투사하는 전용 경로를 찾지 못했습니다. | 굴곡진 지형이나 벽의 탄흔, 발자국, 오염 | [언리얼](https://dev.epicgames.com/documentation/unreal-engine/decal-materials-in-unreal-engine?lang=en-US) · [유니티](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/renderer-feature-decal.html) |
| 특수 재질 | 클리어 코트와 피부·잎의 표면 아래 산란 전용 입력이 없습니다. 유니티의 산란 비교 기준은 HDRP입니다. | 자동차 도장, 피부, 반투명 잎 | [언리얼](https://dev.epicgames.com/documentation/en-us/unreal-engine/shading-models-in-unreal-engine) · [유니티](https://docs.unity3d.com/Packages/com.unity.render-pipelines.high-definition@17.0/manual/lit-material-inspector-reference.html) · [유니티 URP 코팅](https://docs.unity3d.com/kr/current/Manual/urp/prebuilt-shader-graphs-urp-lit.html) |

**권장 순서**는 일반 메시의 블렌딩·마스크와 깊이 처리, 재질 상속과 텍스처 교체, 시간·위치·깊이 및 정점 그래프, 데칼과 특수 재질 순입니다. 캐릭터 장비와 스킨을 대량으로 제작할 때는 상속과 텍스처 교체부터 시작하는 편이 유리합니다.

흑백은 이미 두 가지 방식이 있습니다. 특정 모델에는 `builtin:grayscale`을 쓰고, 카메라가 그리는 장면에는 후처리 채도를 0으로 설정할 수 있습니다. 후처리 이후 합성되는 UI는 별도입니다.

[기본 3D 셰이더 32종과 오버라이드 구현 보고서](2026-12-29-surface-library-32.md)

## 검증

- 엔진의 `src/shader/surface.rs`, `src/shader.rs`, `src/shader/material.rs`, `src/shader/parameters.rs`, `src/shader/vertex.rs`에서 부모 형식, 노드 허용 규칙, 7개 표면 출력 입력 핀과 정점 변형 경로를 대조했습니다.
- `src/model3d/glb.rs`, `mesh.wgsl`, `gpu.rs`, `materials.rs`에서 모델 로드, 일반 메시 최종 알파, 스프라이트 블렌딩, 재질 인스턴스의 값 형식을 확인했습니다. `src/model3d/world/post_groups.rs`와 `environment.rs`에서 후처리 채도 범위를 확인했습니다.
- 공식 문서와 현재 로컬 소스를 비교한 조사입니다. 기능 변경, 외부 편집기 조작, 실행 성능 비교, 엔진 및 rune-game 재테스트는 하지 않았습니다. 외부 플러그인과 직접 작성한 렌더러는 범위에서 제외했습니다.

## 첨부

- [3D 재질 기능 비교표](../assets/2026-12-29-surface-feature-comparison.png)

#루네크라엔진 #셰이더 #머티리얼 #상속 #투명도 #유니티 #언리얼
