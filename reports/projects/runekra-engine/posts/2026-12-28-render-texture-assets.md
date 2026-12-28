---
title: 프로젝트 렌더 텍스처 생성과 카메라·머티리얼 연결
date: 2026-12-28T16:20:53+09:00
---

# 프로젝트 렌더 텍스처 생성과 카메라·머티리얼 연결

## 사용자 요청 사항

렌더 텍스처를 프로젝트에서 독립 에셋으로 만들고 카메라와 머티리얼에 드래그해 연결할 수 있도록 합니다.

## 프로젝트에서 만들기

![프로젝트의 렌더링 하위 메뉴](../assets/2026-12-28-render-texture-assets-menu.png)

프로젝트 뷰에서 우클릭한 뒤 **추가 → 렌더링 → 렌더 텍스처**를 선택합니다. 폴더를 우클릭하면 그 폴더에, 파일을 우클릭하면 파일과 같은 위치에 만듭니다. 상단 더하기 메뉴에서도 사용할 수 있습니다.

![Monitor 에셋의 너비와 높이](../assets/2026-12-28-render-texture-assets-asset.png)

새 파일의 확장자는 `.runerendertexture`입니다. 기본 해상도는 512 × 512이며 가로와 세로를 각각 1~4096 범위에서 설정합니다. 카메라가 바뀌어도 크기는 파일에 남습니다. 출력 영상은 GPU에서 갱신하며 에셋에는 설정만 저장합니다. 기존 씬에서 쓰던 이름 기반 연결도 읽을 수 있습니다.

[Unity 6 렌더 텍스처 인스펙터](https://docs.unity3d.com/6000.0/Documentation/Manual/class-RenderTexture.html)

## 같은 에셋을 두 곳에 연결

![프로젝트 인스펙터 베이스 맵에 할당한 렌더 텍스처](../assets/2026-12-28-render-texture-assets-assigned.png)

프로젝트에서 Display 머티리얼을 선택하고 Monitor를 베이스 맵 칸에 놓은 뒤 **적용**을 누르면 됩니다.

![Display 머티리얼 베이스 맵으로 지정한 Monitor](../assets/2026-12-28-render-texture-assets-material.png)

프로젝트의 머티리얼 인스펙터와 셰이더 편집기에서 같은 필드를 사용합니다. 그래프의 기본색에 노드를 연결한 경우에는 해당 연결을 유지합니다. 직접 샘플링할 때는 텍스처 노드로 베이스 맵을 읽습니다.

![카메라 영상과 모니터 표면](../assets/2026-12-28-render-texture-assets-live.png)

[단계별 조작과 다시 열기 영상](../assets/2026-12-28-render-texture-assets.mp4)

Feed 베이스 카메라의 **출력 → 출력 텍스처**에도 Monitor를 드래그했습니다. Feed가 UI 레이어의 녹색 구를 그립니다. Main은 기본 레이어의 모니터만 렌더링하므로 중앙에 보이는 구는 모니터 머티리얼을 통해 표시된 결과입니다. 오른쪽 아래는 Feed 원본 미리보기입니다.

[Unity URP의 렌더 텍스처 연결 절차](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/rendering-to-a-render-texture.html) · [이전 다중 베이스 카메라 작업](2026-12-28-multi-base-render-textures.md)

## 검증

- Windows 엔진과 도구 빌드 통과
- 엔진 테스트 600개 통과, 33개 제외
- rune-game 테스트 414개 통과, 304개 제외
- 2D와 3D 액터 카메라가 에셋 크기를 읽고, 월드 카메라는 크기 변경과 잘못된 설정에 대한 복구를 처리하는지 확인했습니다.
- 별도 3D 화면 검증에서 화면용 베이스 2대와 텍스처용 베이스 1대를 함께 사용했습니다. 텍스처 카메라의 마스크를 변경해도 두 번째 화면은 유지됐습니다.
- 내장 예제 2D Patrol과 3D Cloudway에서 편집, 실행 취소, 저장, 다시 열기와 플레이 회귀 검증이 통과했습니다.
- 루네크라 엔진 내장 computer_use에서 프로젝트 항목을 직접 드래그했습니다. 가상 편집기의 저장은 비활성화돼 있어 변경된 문서를 테스트 폴더에 직렬화하고 다시 열었습니다. 모니터 중앙의 픽셀을 다시 열기 전후에 각각 확인했습니다. 에셋 이동과 실행 취소 후 카메라와 머티리얼의 참조 경로를 검사했습니다.
- 영상은 가상 화면에서 얻은 실제 단계별 캡처를 순서대로 편집한 자료입니다. 물리 데스크톱의 창 사이 드래그, 모바일 및 웹 빌드는 확인하지 않았습니다. 독립 머티리얼 편집기에는 씬 카메라가 없으므로 라이브 출력은 씬에서 확인합니다. 독립 에셋의 설정 범위는 2D 텍스처 너비와 높이입니다.

## 첨부

- [우클릭 메뉴](../assets/2026-12-28-render-texture-assets-menu.png)
- [렌더 텍스처 설정](../assets/2026-12-28-render-texture-assets-asset.png)
- [프로젝트 인스펙터에서 드래그한 결과](../assets/2026-12-28-render-texture-assets-assigned.png)
- [머티리얼의 베이스 맵](../assets/2026-12-28-render-texture-assets-material.png)
- [카메라 출력과 모니터](../assets/2026-12-28-render-texture-assets-live.png)
- [테스트 영상](../assets/2026-12-28-render-texture-assets.mp4)

#루네크라엔진 #렌더텍스처 #카메라 #머티리얼 #프로젝트뷰 #드래그앤드롭
