---
title: Studio 웹 탭과 배포 폴더 분리
date: 2026-12-21T15:53:59+09:00
---

# Studio 웹 탭과 배포 폴더 분리

## 사용자 요청 사항

프로젝트별 웹 화면을 씬뷰 옆에 표시하고 배포 결과를 build 폴더에 모읍니다.

## 작업 결과

![Studio 웹 탭에 표시된 출시 로드맵](../assets/studio-web-1221.png)

캠프가디언의 출시 대시보드를 web/index.html로 옮겼습니다. Windows Studio에서 WebView2로 열며 다른 데스크톱 환경에서는 외부 브라우저 버튼을 사용합니다. 게임의 웹 시작 파일은 src/wasm-index.html에 보관합니다.

## 검증

별도 Studio 인스턴스에서 출시 계획과 달력 표시를 확인했습니다. Windows와 웹 디버그 내보내기가 각각 build 아래에 성공했고 웹 시작 파일의 해시가 원본과 일치했습니다. 노드 검사 183개가 통과했습니다. 다른 OS와 릴리스 빌드, 탭 전환 조작은 미확인입니다.

## 첨부

- [Studio 웹 탭](../assets/studio-web-1221.png)

#캠프가디언 #Studio #웹뷰 #배포
