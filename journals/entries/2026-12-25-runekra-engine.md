---
title: 공통 화면 좌표와 백그라운드 작업 관리를 통합하고 메시 변형 및 배포 도구를 정리했다
date: 2026-12-25T23:59:00+09:00
project: runekra-engine
---

## 금일 주요 작업

**가로 고정 해상도와 입력 변환을 공통화하고 프로젝트 로딩, SDK 설치, 컴파일 등의 진행률과 취소 처리를 한곳에 모았다. 변형 메시 충돌과 절단, 오프라인 API 도움말, 에셋 메타데이터 및 플랫폼별 데모 정책도 정리했다. 25일 작업 기록은 26일 아카이브에 소급 등록됐다.**

## 화면 너비 고정과 입력 변환을 공통화했다

![가로 기준 맞춤을 적용한 Game 뷰](../assets/2026-12-25-runekra-engine-capture-resolution-1786.png)

플레이어 설정, Game 뷰, 내보내기, MCP가 같은 논리 해상도와 원점을 사용한다. fixed_width는 안전 영역 너비에 맞춰 높이를 바꾸고 최소 논리 높이를 지정한다. 동일한 배율로 물리 좌표를 입력 논리 좌표로 변환한다. 1080×1920·2400 가상 화면의 좌우 여백과 중앙 입력을 확인하고 Android ARM64·Web 교차 컴파일을 검사했다. 루멜른의 360칸 캡처는 해당 공용 기능을 적용한 사례이며 실제 스마트폰 터치는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-resolution.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/lumern/posts/2026-12-25-fixed-width.md)

## 프로젝트 로딩과 SDK 설치를 공통 작업 목록에서 관리했다

![로딩 단계와 경과 시간 표시](../assets/2026-12-25-runekra-engine-capture-loading-1793.png)

변경 없는 실행은 Cargo를 생략하고 일반 이미지·음원 변경을 코드 빌드와 분리했다. 작업 진행률과 단계, 경과 시간 및 실패를 허브에서 확인할 수 있게 했다.

![편집 화면의 동시 작업 목록](../assets/2026-12-25-runekra-engine-capture-tasks-1887.png)

프로젝트 로딩, Rust 컴파일, SDK 설치와 다운로드, 에셋 이동, Git, 아틀라스 등을 공통 작업 관리자로 연결했다. 종료 가능한 작업과 상시 서비스를 구분하고 취소 지원 항목만 버튼을 표시한다. 2D·3D 내장 가상 화면과 엔진·MCP·내보내기 빌드를 확인했다. 별도 Clippy 검사는 미실행이다.

![설치 후 SDK 버전 재검사](../assets/2026-12-25-runekra-engine-view-25-sdk-progress-1809.png)

다운로드, 무결성 확인, 압축 해제 및 설치 후 버전 비교를 단계별로 표시했다. 임시 환경 설치에서 확인했으나 macOS·Linux 신규 설치와 실제 Windows 창 전환 전체는 미검증이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-loading.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-sdk-progress.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-tasks.md)

## 조명과 애니메이션 메시 판정면을 확장했다

![두 지역 광원에 따른 캐릭터와 지형 그림자](../assets/2026-12-25-runekra-engine-view-25-local-lights-1071.png)

점광원과 스포트라이트별 그림자 설정을 적용하고 스키닝 캐릭터도 계산에 포함했다. 동시 광원 8개, 그림자 맵 48면은 구현 상한이며 실기기 프레임 성능을 보장하지 않는다.

![애니메이션 프레임의 3D 자세와 충돌 형상](../assets/2026-12-25-runekra-engine-view-25-pose-mesh-1087.png)

2D 및 3D에서 실제 삼각형에 대한 판정을 사용하고 스키닝 결과에 맞춰 검사 정점을 갱신한다. 공간 분할로 후보를 좁히고 편집기와 MCP에서 재생 시점별 판정 위치를 확인한다.

![3D 구체 절단면과 분리된 표면](../assets/2026-12-25-runekra-engine-capture-deformation-1598.png)

네이티브 WGSL 정점 변형과 2D 투명 영역을 제외한 메시를 연결했다. 평면 절단 후 각 조각의 면적·체적 오차와 래그돌 관절 모터의 각도·속도·감쇠를 확인했다. 열린 3D 메시 체적, 곡선 균열과 모든 고속 관통은 보장되지 않으며 Web GPU 자원 의존 경로에는 제약이 있다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-local-lights.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-pose-mesh.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-deformation.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-tearing.md)

## 오프라인 API 도움말과 예제 결과를 연결했다

![내장 API 문서의 예제 코드와 결과 이미지](../assets/2026-12-25-runekra-engine-capture-api-1794.png)

메뉴와 명령 검색에서 API를 열고 목차, 기록, 예제 코드 복사, 이미지 확대와 결과 화면 필터를 제공한다. 778개 색인·코드 예제와 133개 전용 결과 화면을 기록했다. 2D와 3D 가상 도움말 및 시스템 정보를 확인했고 당시 엔진 316개와 예제 235개가 통과했다. 778개 예제 각각의 실제 실행이나 물리 데스크톱 표시를 검증한 것은 아니다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-api.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-api-results.md)

## 플랫폼별 데모와 정식 빌드의 서비스 설정을 분리했다

![Steam 테스트 App ID 교체 안내](../assets/2026-12-25-runekra-engine-capture-store-demo-1092.png)

Demo 콘텐츠 프로필과 Debug·Release 컴파일 설정을 분리하고 엔진이 관리하는 게임 서비스와 SDK의 데모 활성화를 제한했다. Steam ID·디포와 STOVE 업로드 폴더를 구분했다. Steam 데모 및 STOVE 데모·정식 Windows Debug 세 조합에서 콘텐츠와 SDK DLL 제외를 검사했다. Release는 사전 검사까지이며 실제 스토어 업로드·심사, 자체 SDK와 다른 기기는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-store-demo.md)

## RuneMeta로 에셋 이동과 음원 출처를 관리했다

![음원 목록과 라이선스 출처 관리](../assets/2026-12-25-runekra-engine-capture-metadata-1855.png)

Studio에서 에셋 옆 메타 정보를 생성하고 중복 ID나 손상 시 오류를 표시한다. 읽기 전용 MCP와 런타임에서는 생성하지 않는다. 이동과 복원 시 2D·3D 설정, WAV 출처를 보존했다. Freesound 계정과 FFmpeg 경로를 환경설정에서 관리한다. 당시 엔진 320개, 예제 240개, 사운드 화면 4개 검사가 통과했으나 실제 계정 인증·다운로드 및 Windows 외 인증 보호는 미확인이다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/runekra-engine/posts/2026-12-25-metadata.md)

#루네크라-엔진 #RuneKra #해상도 #입력 #SDK #작업관리자 #메시 #API #RuneMeta #데모
