---
title: Unity 6와 대조한 렌더 텍스처 인스펙터와 전용 아이콘
date: 2026-12-28T19:16:52+09:00
---

# Unity 6와 대조한 렌더 텍스처 인스펙터와 전용 아이콘

## 사용자 요청 사항

실행 중인 Unity의 렌더 텍스처 인스펙터를 직접 확인하고, 빠진 설정과 조건별 표시, 전용 아이콘과 미리보기를 루네크라 엔진에 적용합니다.

## Unity 6에서 확인한 배치와 아이콘

![렌더 텍스처 전용 아이콘과 HDR 인스펙터](../assets/2026-12-28-render-texture-inspector-unity6-3d.png)

[설정 전환과 2D·3D 출력 확인 영상](../assets/2026-12-28-render-texture-inspector-unity6.mp4)

Windows에서 Unity 6.0.83f1의 프로젝트 창을 열고 일반 2D, 깊이 전용, 밉맵과 축별 랩, 2D 배열의 네 가지 임시 에셋을 직접 선택했습니다. 확인 후 비교용 사본과 메타데이터를 정리했습니다. 첨부 화면은 루네크라 엔진의 내장 computer_use로 캡처했습니다.

Unity에서 확인한 약 430픽셀 폭의 인스펙터를 기준으로 54픽셀 높이의 제목 영역, 약 20픽셀 간격의 설정 줄, 작은 체크박스와 우측 삼각형, 하단의 접을 수 있는 미리보기를 배치했습니다. 카메라 모양을 체크무늬와 눈 모양의 전용 벡터 아이콘으로 교체했습니다. 프로젝트 목록과 생성 메뉴, 인스펙터, 카메라와 머티리얼의 에셋 선택 목록이 같은 아이콘을 사용합니다.

[Unity 6 렌더 텍스처 문서](https://docs.unity3d.com/6000.0/Documentation/Manual/class-RenderTexture.html) · [앞선 HDR·MSAA 작업](2026-12-28-render-texture-hdr-msaa.md)

## 조건에 따라 달라지는 설정

![자동 밉맵과 축별 랩 모드](../assets/2026-12-28-render-texture-inspector-unity6-axes.png)

밉맵을 켜면 자동 생성이 나타납니다. 축별 랩 모드는 U와 V를 개별 설정하며 3D에서는 W가 추가됩니다. 깊이 버퍼를 저장할 때 이방성 레벨을 0으로 고정하고, 깊이 포맷을 없음으로 바꾸면 0~16 슬라이더가 나타납니다.

![2D 배열과 필터 모드](../assets/2026-12-28-render-texture-inspector-unity6-array.png)

차원은 2D, 2D 배열, 큐브, 3D입니다. 배열과 볼륨은 세 번째 크기 값으로 레이어 수 또는 깊이를 지정합니다. 3D 씬에서 큐브는 여섯 방향을 렌더링합니다. 일반 카메라는 배열이나 볼륨의 첫 번째 슬라이스를 기본으로 사용하며 코드에서 대상 슬라이스를 선택할 수 있습니다. 필터 모드는 Point, Bilinear, Trilinear를 지원합니다.

![깊이 전용 출력](../assets/2026-12-28-render-texture-inspector-unity6-depth.png)

색상 포맷을 없음으로 설정하면 밉맵 제한을 안내합니다. 그림자 샘플링 모드는 None, CompareDepths, RawDepth입니다. 호환 포맷 사용 여부와 GPU 기능에 따라 대체 포맷 또는 지원 제한을 표시합니다. 깊이 저장을 꺼도 3D 물체의 가림을 계산하는 임시 깊이 버퍼는 유지합니다.

## 실시간 미리보기와 저장

![2D 카메라 출력](../assets/2026-12-28-render-texture-inspector-unity6-2d.png)

2D와 3D 모두 기존 `.runerendertexture` 하나에 설정을 저장합니다. 미리보기용 에셋은 생성하지 않습니다. 네이티브 에디터에서는 변경을 확정하면 기존 저장 및 변경 알림 경로를 사용합니다.

![빨강 채널 미리보기](../assets/2026-12-28-render-texture-inspector-unity6-red.png)

하단에서 RGB와 R, G, B, A를 선택할 수 있습니다. 열기를 누르면 같은 출력을 별도 창에서 확대해 볼 수 있습니다. 동적 해상도를 켜고 75% 설정을 적용하면 640×360 출력이 480×270으로 변경됩니다.

## 검증

- Windows에서 `.\Build.cmd`가 성공했고 엔진 실행 파일과 MCP, 내보내기 도구를 갱신했습니다. 허브에서 프로젝트를 다시 열면 엔진 변경을 반영해 편집기 모듈을 준비합니다.
- 엔진 전체 611건 통과, 0건 실패, 34건 기본 제외. 예제 rune-game 전체 417건 통과, 0건 실패, 305건 기본 제외. 관리 작업 폴더 안에서 Cargo 테스트를 실행했습니다. 별도로 실행한 검사는 기본 통과 수에 합산하지 않았습니다.
- 내장 computer_use 검사 `render_target_hdr`에서 2D와 3D의 연속 프레임을 비교하고 75% 동적 해상도, 채널 전환과 확대 창을 확인했습니다. `render_target_drag`에서는 카메라와 머티리얼에 에셋을 드래그해 연결했습니다.
- 예제의 `project_texture_resolution_and_material_survive_reopening`에서 2D 및 3D 액터 카메라에 HDR, 4× MSAA, 3개 레이어와 10개 밉 레벨이 전달됐습니다. 잘못된 설정을 다시 불러와도 이전 정상 출력이 유지됐습니다.
- 위 예제 전체 검사를 통과한 빌드의 실행 파일로 `runeprint_object_editor_2d_and_3d`와 `multi_base_render_texture`가 각각 통과했습니다. Patrol 2D와 Cloudway 3D의 컴포넌트 편집·저장·다시 열기·플레이, 여러 Base 카메라의 출력 분리 및 텍스처 연결을 확인했습니다. 이후 동시에 변경 중인 효과 API의 `play_haptics`, `visual_stretch`, `simulation_seconds` 메서드를 찾지 못해 별도 studio 재컴파일이 한 번 실패했습니다. 추가 capture 재컴파일에서는 예제의 feel_lab.rs에서 호출한 egui의 current_pass_index를 찾지 못했습니다. 전체 통과 수와 두 화면 검사의 성공은 앞서 확보한 동일 빌드의 결과이며 뒤이어 변경된 예제 소스 전체의 컴파일 성공을 뜻하지 않습니다.
- 최초 검사에서 발견한 생성 메뉴 검색과 API 문서 누락, 확대 창의 채널 선택 충돌, 깊이 저장을 끈 장면의 가림 오류를 수정했습니다. 빌드 중 변경된 셰이더 서브그래프 코드에서 현재 egui 버전의 메뉴 닫기 함수와 부모 모듈의 검증 함수 접근 범위도 맞췄습니다.
- 첨부 영상은 가상 화면에서 얻은 캡처 45장을 32.72초로 구성했습니다. 전체 디코딩과 화면 및 자막을 확인했습니다. `$clean-metadata`로 영상 1건을 정리했고 스크린샷 6건은 이미 깨끗했습니다. 재검사 7건 통과, 미처리와 실패 0건입니다.

## 지원 범위와 미확인 항목

- 가상 화면에서 HDR과 4× MSAA를 직접 선택했습니다. 가상 화면에서 디스크 쓰기가 제한되어 테스트 코드가 편집 결과를 임시 에셋에 기록한 뒤 2D·3D에서 다시 열었습니다. 네이티브 편집기의 자동 저장 클릭 흐름은 확인하지 않았습니다. GPU 콜백으로 포맷, 레이어 수, 밉 개수, 임의 쓰기 플래그, 수동 밉 생성 및 그림자 샘플러를 확인했습니다.
- 없음 포함 색상 11개와 깊이 스텐실 6개를 지원합니다. Unity의 플랫폼별 모든 그래픽 포맷을 제공하지는 않습니다. 배열·볼륨과 큐브의 2D 미리보기는 한 면을 표시합니다. 큐브를 돌리거나 볼륨 내부를 탐색하는 전용 미리보기 조작은 구현하지 않았습니다. 물리 모니터의 HDR 출력 및 다른 운영체제는 미확인입니다.

## 첨부

- [렌더 텍스처 전용 아이콘과 HDR 인스펙터](../assets/2026-12-28-render-texture-inspector-unity6-3d.png)
- [2D 카메라 출력](../assets/2026-12-28-render-texture-inspector-unity6-2d.png)
- [자동 밉맵과 축별 랩 모드](../assets/2026-12-28-render-texture-inspector-unity6-axes.png)
- [2D 배열과 필터 모드](../assets/2026-12-28-render-texture-inspector-unity6-array.png)
- [빨강 채널 미리보기](../assets/2026-12-28-render-texture-inspector-unity6-red.png)
- [깊이 전용 출력](../assets/2026-12-28-render-texture-inspector-unity6-depth.png)
- [설정 전환과 2D·3D 출력 확인 영상](../assets/2026-12-28-render-texture-inspector-unity6.mp4)

#루네크라엔진 #렌더텍스처 #인스펙터 #밉맵 #MSAA #동적해상도 #Unity6
