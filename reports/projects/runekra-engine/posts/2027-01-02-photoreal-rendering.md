---
title: 실사풍 3D 렌더링에 필요한 조명과 반사, 화면 품질 개선 순서
date: 2027-01-02T19:25:30+09:00
---

# 실사풍 3D 렌더링에 필요한 조명과 반사, 화면 품질 개선 순서

## 사용자 요청 사항

언리얼 엔진 수준의 실사풍 3D 게임을 목표로 루네크라 엔진의 현재 기능과 부족한 기술을 조사했습니다.

## 작업 결과

![기본 화면과 HDR 중간 버퍼의 밝기 보존 차이](../assets/2027-01-02-photoreal-rendering.png)

금속 갑옷과 젖은 돌바닥이 있는 실내를 예로 들면, 창문이 갑옷에 비치는지, 창으로 들어온 빛이 바닥에서 튕겨 그늘진 벽을 밝히는지, 카메라가 움직여도 반짝임이 안정적인지가 중요합니다. 현재 기본 재질은 금속도, 거칠기, 노멀, 주변광 차폐(AO), 발광을 읽고 직접광을 계산합니다. 반면 주변광과 반사에는 주로 표면의 방향과 하늘·지면 색을 사용합니다. 실내 구조와 주변 물체의 색이 여기에 자동으로 반영되기 어렵습니다.

| 영역 | 현재 코드에서 확인한 동작 | 우선 검토할 변경 |
|---|---|---|
| 노출과 밝기 | 일반 화면은 메시 셰이더에서 톤 매핑 후 8비트로 저장합니다. 별도 선형 출력에는 FP16 경로가 있습니다. | 기본 3D 화면에서도 HDR로 합성하고 블룸과 노출을 처리한 뒤 마지막에 톤 매핑합니다. UI는 분리합니다. |
| 반사와 간접광 | 하늘을 단순화한 반사와 재질 AO가 있습니다. 기본 조명 계산에서 장면에 따라 달라지는 반사와 간접광은 확인하지 못했습니다. | HDR 환경맵 기반 조명(IBL), 방마다 배치하는 반사 프로브, 고정 배경의 라이트맵과 움직이는 물체용 조명 프로브를 도입합니다. |
| 접지감과 대기 | 방향광 그림자는 한 변 1,536픽셀로 근거리와 선택적 원거리 영역을 지원합니다. 안개는 거리에 따라 색을 섞습니다. | 접촉부 차폐(GTAO 등), 그림자 경계 개선, 조명과 그림자를 받는 볼류메트릭 안개를 시험합니다. |
| 움직임 | 기본 품질은 1회 또는 4배 MSAA이며 심도와 카메라 이동 블러가 있습니다. | 카메라와 캐릭터의 이전 프레임 위치를 기록해 움직임 벡터를 만들고 시간적 안티앨리어싱(TAA)을 검증합니다. 이후 업스케일링을 평가합니다. |
| 다수 광원 | 액터 경로는 카메라 주시점에서 가까운 순으로 지역광을 최대 8개 선택합니다. 점광원 하나의 그림자에는 6방향 투영이 필요합니다. | 조명이 많은 장면은 공간별로 광원을 분류하는 클러스터 조명과 그림자 갱신 예산을 함께 검토합니다. |
| 고밀도 배경 | 메시 거리별 전환 최대 4단계, 지형 패치별 상세도, 시야 밖 제외와 배칭이 있습니다. | 배경이 커지면 가려진 물체 제외, 모델과 텍스처 스트리밍 비용을 측정하고 가상화 지오메트리 도입을 판단합니다. |

이 순서는 소규모 실내에서 실사감을 먼저 검증한다는 가정에 따른 제안입니다. 고정된 건축물은 간접광을 미리 계산하고 주변 반사를 저장하는 방식으로 시작할 수 있습니다. 시간대나 벽 구조가 자주 바뀐다면 동적 글로벌 일루미네이션(GI)의 우선순위가 높아집니다. 대화 중심의 인물 클로즈업이라면 현재의 간단한 피부 산란 근사를 넘어 피부 두께와 빛의 확산, 눈과 머리카락 전용 표현을 먼저 검토해야 합니다.

언리얼 엔진의 동적 간접광과 반사는 [Lumen](https://dev.epicgames.com/documentation/en-us/unreal-engine/lumen-global-illumination-and-reflections-in-unreal-engine)이 담당합니다. 정적 조명의 비교 기준은 [Lightmass](https://dev.epicgames.com/documentation/en-us/unreal-engine/cpu-lightmass-global-illumination-in-unreal-engine)와 [반사 캡처](https://dev.epicgames.com/documentation/en-us/unreal-engine/reflections-captures-in-unreal-engine)입니다. 움직임과 고밀도 배경에는 [TSR](https://dev.epicgames.com/documentation/en-us/unreal-engine/temporal-super-resolution-in-unreal-engine), [Nanite](https://dev.epicgames.com/documentation/en-us/unreal-engine/nanite-virtualized-geometry-in-unreal-engine), [가상 그림자 맵](https://dev.epicgames.com/documentation/en-us/unreal-engine/virtual-shadow-maps-in-unreal-engine)을 참고했습니다. 실내외 장면의 비교 기준은 [자동 노출](https://dev.epicgames.com/documentation/en-us/unreal-engine/auto-exposure-in-unreal-engine)과 [볼류메트릭 안개](https://dev.epicgames.com/documentation/en-us/unreal-engine/volumetric-fog-in-unreal-engine)입니다.

## 검증

- 엔진 기준 커밋 `9db9185`에서 `src/model3d/mesh.wgsl`의 재질과 조명, `gpu.rs`의 출력 포맷, `blit.wgsl`의 블룸, `post_depth.wgsl`의 카메라 이동 계산을 추적했습니다. `scene.rs`, `visibility.rs`, `quality.rs`, `world.rs`, `src/actor_view.rs`의 상한과 선택 방식을 대조했습니다.
- 도표는 노출 배율 1에서 불투명한 단일 채널의 `display()` 수식을 따로 계산한 결과입니다. 기본 화면에서는 입력 1, 2, 4, 8, 16이 8비트 기준 231, 245, 252, 255, 255가 됩니다. HDR에서는 같은 입력이 그대로 남습니다. 밝은 두 픽셀의 차이가 기본 경로의 블룸 입력에서 사라지는 사례입니다. 표시 장치의 HDR 지원 여부와는 별개입니다.
- 내장 예제 `examples/rune-game/tests/material_maps.rs` 및 `dynamics.rs`의 재질 채널, 지역광 선택과 상세도 관련 테스트 코드를 확인했습니다. 조사만 진행했으며 엔진 소스 변경, 2D·3D 테스트 실행, 화면 캡처, GPU 시간 측정이나 언리얼과의 동일 장면 비교는 하지 않았습니다.
- 다음 검증에서는 내장 예제의 한 방에 밝은 창, 유색 벽, 젖은 돌, 금속 갑옷을 두고 동일한 노출과 카메라에서 기능을 하나씩 켜는 방식을 권합니다. 반사 위치, 벽의 색 번짐, 발밑 차폐, 이동 시 잔상과 반짝임, GPU 프레임 시간과 메모리를 함께 기록합니다. 실사 품질에는 모델의 실제 크기와 모서리 형상, 표면별 거칠기와 노멀 맵 품질도 영향을 줍니다.

## 첨부

- [밝기 보존 비교 도표](../assets/2027-01-02-photoreal-rendering.png)

#루네크라-엔진 #3D #실사-렌더링 #HDR #환경반사 #간접광 #PBR #언리얼-엔진 #TAA

