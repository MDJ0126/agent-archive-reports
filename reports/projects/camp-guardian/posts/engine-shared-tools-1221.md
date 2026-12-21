---
title: 공통 빌드 및 MCP 도구를 RuneKra Engine으로 이관
date: 2026-12-21T16:15:34+09:00
---

# 공통 빌드 및 MCP 도구를 RuneKra Engine으로 이관

## 사용자 요청 사항

게임 프로젝트 루트를 정리하고 공통 개발 도구를 엔진에서 관리합니다.

## 작업 결과

![이관 및 검증 요약](../assets/engine-shared-tools-1221.png)

공통 내보내기 패널과 실행기, 프로젝트 모듈을 불러오는 MCP 실행기, PixelOE 및 Pixel Snapper 설치본을 엔진으로 옮겼습니다. 게임은 runekra.project.json에 실행 대상을 지정하고 src/pack.rs에서 배포 리소스를 선택합니다. 기존 두 출력 폴더를 Builds로 합치고 메타데이터는 assets로 옮겼습니다. 별도 Studio 실행 대상을 제거하고 Rust 개발 안내는 README에 통합했습니다.

## 검증

게임 24개, 엔진 21개, 노드 183개 테스트가 통과했습니다. 엔진 도구로 Windows와 웹 디버그 패키지를 생성했습니다. MCP 도구 8개를 조회하고 전투 호출 결과를 받았습니다. UI 검사에서 화면 15개와 노드 252개를 확인했습니다. 메타데이터는 702개 검사 중 140개가 변경 후보였고 적용하지 않았습니다. macOS와 Linux 빌드 및 실제 게임 플레이는 확인하지 않았습니다.

## 첨부

- [이관 및 검증 요약](../assets/engine-shared-tools-1221.png)

#캠프가디언 #RuneKra #Rust #개발도구
