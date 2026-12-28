---
title: 여러 베이스 카메라의 화면 분할과 렌더 텍스처
date: 2026-12-28T15:31:53+09:00
---

# 여러 베이스 카메라의 화면 분할과 렌더 텍스처

## 사용자 요청 사항

동시에 여러 베이스 카메라를 사용하고 카메라 출력으로 렌더 텍스처를 만들 수 있도록 합니다.

## 베이스 카메라별 화면 설정

![두 베이스를 좌우에 배치한 모습](../assets/2026-12-28-multi-base-render-textures-split.png)

이전에는 활성 베이스 중 우선순위가 가장 높은 한 대만 선택했습니다. 이제 텍스처로 출력하는 카메라를 먼저 처리한 뒤 화면용 카메라를 우선순위가 낮은 순서부터 그립니다. 각 베이스는 자체 오버레이 목록과 컬링 마스크, 후처리를 사용합니다. 같은 화면 영역에서는 높은 우선순위의 출력이 위에 놓입니다.

카메라의 출력에서 뷰포트 영역을 왼쪽 절반과 오른쪽 절반으로 설정하면 두 화면이 나란히 보입니다. 위치와 크기를 직접 입력해 작은 보조 화면을 띄울 수도 있습니다. 좌표는 화면 왼쪽 아래를 원점으로 하며 0~1 범위입니다.

[Unity URP 카메라 렌더 순서](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/cameras-advanced.html) · [분할 화면 설정](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/rendering-to-the-same-render-target.html)

## 렌더 텍스처

![모니터 표면에서 세 번째 카메라 출력 확인](../assets/2026-12-28-multi-base-render-textures-live.png)

카메라의 출력 텍스처 목록에서 새 렌더 텍스처를 선택하고 해상도를 설정합니다. 3D 오브젝트의 렌더러에서 같은 텍스처를 선택하면 그 위에 실시간 출력이 나타납니다. 화면에 직접 표시하는 API도 추가했습니다. 중간 파일을 디스크에 저장하지 않고 GPU에서 합성합니다.

![원본 카메라와 연결한 표면](../assets/2026-12-28-multi-base-render-textures-preview.png)

카메라 미리보기에서 Feed를 선택하면 오른쪽 아래에 출력 영상이 나타납니다. 왼쪽 모니터에는 같은 장면이 표면의 재질과 조명을 거쳐 표시됩니다. 기본 큐브와 쿼드에서 위아래가 뒤집히지 않도록 화면용 UV를 적용했습니다. 큐브에 표시한 하늘의 위아래 픽셀을 검사했습니다.

[Unity URP 렌더 텍스처](https://docs.unity3d.com/6000.0/Documentation/Manual/urp/rendering-to-a-render-texture.html) · [이전 카메라 스택 작업](2026-12-28-camera-stack-mesh.md)

## 검증

![Feed의 컬링 마스크만 비운 상태](../assets/2026-12-28-multi-base-render-textures-mask.png)

[베이스 세 대의 화면 분할과 렌더 텍스처 검증 영상](../assets/2026-12-28-multi-base-render-textures.mp4)

내장 computer_use에서 조작하고 화면 중앙의 RGB 값을 검사했습니다. 영상은 가상 화면에서 단계별로 촬영한 장면을 한글 설명과 함께 순서대로 담았습니다.

- Windows 엔진 및 도구 빌드 성공
- 엔진 테스트 597개 통과, 실패 0개, 기본 제외 32개
- rune-game 테스트 412개 통과, 실패 0개, 기본 제외 303개
- 2D·3D 액터의 화면 카메라 선택, 텍스처 출력 순서, 베이스별 오버레이 분리, 좌표 및 크기 유효성 검사를 확인했습니다.
- 3D 테스트 씬에서 화면용 베이스 두 대와 텍스처용 베이스 한 대를 함께 사용했습니다. Feed의 컬링 마스크를 비웠을 때 왼쪽 모니터의 녹색 구만 사라졌고 오른쪽 화면의 파란색 중심 픽셀은 그대로였습니다.
- 내장 가상 화면에서 Patrol(2D)과 Cloudway(3D)의 편집·실행 취소·저장·다시 열기·플레이를 확인했습니다. 세 베이스의 실제 픽셀 비교는 3D에서 진행했습니다. 기존 오버레이 두 대를 포함하는 카메라 스택 회귀 테스트도 통과했습니다.

## 검증 범위와 차이점

- 렌더 텍스처는 카메라 설정에 이름과 해상도를 저장하는 방식입니다. Unity의 독립 에셋 파일을 가져오는 기능과 HDR 포맷 선택, XR은 포함하지 않습니다.
- 3D 가상 편집기는 원본 저장을 막습니다. 내장 도구로 읽은 편집 상태를 테스트 씬 파일로 기록한 후 다시 열어 화면이 복원되는지 비교했습니다.
- 다른 운영체제와 모바일 기기에서는 검증하지 않았습니다.

## 첨부

- [화면 분할](../assets/2026-12-28-multi-base-render-textures-split.png)
- [렌더 텍스처 연결](../assets/2026-12-28-multi-base-render-textures-live.png)
- [카메라 출력과 모니터 비교](../assets/2026-12-28-multi-base-render-textures-preview.png)
- [컬링 마스크 변경](../assets/2026-12-28-multi-base-render-textures-mask.png)
- [검증 영상](../assets/2026-12-28-multi-base-render-textures.mp4)

#루네크라엔진 #카메라 #다중카메라 #화면분할 #렌더텍스처 #URP #rune-game
