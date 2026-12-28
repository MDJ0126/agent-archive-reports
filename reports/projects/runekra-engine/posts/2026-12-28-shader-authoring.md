---
title: 셰이더 그래프와 직접 작성한 WGSL의 사용 범위
date: 2026-12-28T17:11:37+09:00
---

# 셰이더 그래프와 직접 작성한 WGSL의 사용 범위

## 사용자 요청 사항

루네크라 엔진에서 셰이더를 노드로 제작하는지, 코드를 직접 작성하는 경우도 있는지 확인했습니다.

## 작업 결과

![Jade 머티리얼의 표면 무늬와 가장자리 발광 연결](../assets/2026-12-28-shader-authoring.png)

**머티리얼 및 셰이더 그래프** 창에서 3D 머티리얼과 화면 이펙트를 노드로 구성하고 `.runeshader`로 저장합니다. 예제의 Jade 머티리얼은 노이즈로 두 색을 섞어 기본색을 정하고 프레넬 값으로 가장자리 발광을 조절합니다.

엔진은 그래프에서 WGSL 코드를 생성합니다. WGSL 탭에서는 코드를 검색하고 복사할 수 있습니다. 탭은 읽기 전용이므로 효과를 바꾸려면 그래프를 수정합니다. 정점 변형은 별도로 프로젝트 안의 외부 WGSL 파일을 연결할 수 있으며, 엔진에서 지원하는 메시 공간 위치 함수 규칙을 따라야 합니다.

## 검증

- `src/shader/material.rs`와 `src/shader/compiler.rs`에서 머티리얼과 이펙트 그래프의 WGSL 생성 경로를 확인했습니다.
- `src/shader/editor/source.rs`와 `docs/editor-workflows.md`에서 읽기 전용 표시, 검색, 전체 복사 동작을 확인했습니다.
- `examples/rune-game/assets/shaders/Jade.runeshader`의 입력 연결을 도표와 대조했습니다. `docs/deformation.md`와 `src/shader/external.rs`에서 외부 정점 함수의 범위를 확인했습니다.
- 소스와 예제 파일을 읽어 확인한 조사입니다. 엔진 변경, 실행 테스트, 화면 및 GPU 출력 검증은 수행하지 않았습니다.

## 첨부

- [Jade 머티리얼의 노드 연결 도표](../assets/2026-12-28-shader-authoring.png)

#루네크라-엔진 #셰이더-그래프 #머티리얼 #WGSL #정점-변형
