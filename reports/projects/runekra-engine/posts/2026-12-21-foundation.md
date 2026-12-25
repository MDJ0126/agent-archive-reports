---
title: 엔진 독립과 개발 환경별 빌드·정리 절차
date: 2026-12-21T23:50:12+09:00
published_at: 2026-12-26T07:13:46+09:00
---

# 엔진 독립과 개발 환경별 빌드·정리 절차

## 사용자 요청 사항

여러 게임에서 공통 도구를 재사용하고, 동시 작업 중에도 빌드 부산물이 남지 않게 해 달라는 요청이었습니다.

## 작업 결과

![엔진 도구를 옮기던 당시 Studio의 웹 탭과 계층 패널입니다.](../assets/capture-foundation-2000.png)

엔진 도구를 옮기던 당시 Studio의 웹 탭과 계층 패널입니다.

![엔진 독립과 개발 환경별 빌드·정리 절차 요약](../assets/2026-12-21-foundation.png)

**작업 기록 · 2026년 12월 21~22일**  
Rust 편집기와 브랜드 리소스를 독립 저장소로 분리했습니다. 리소스 메타데이터 검사는 각 프로젝트의 assets를 출발점으로 사용합니다. FFmpeg 설정은 사용자 환경에, 원본 보호와 게임 데이터 검증은 프로젝트에 두었습니다. Studio에서 웹 자료를 열 수 있게 하고 구형 웹 노드 편집기의 역할을 엔진으로 옮겼습니다.

**작업 폴더 관리**  
빌드와 테스트마다 임시 디렉터리를 할당합니다. 작업이 끝나면 복사본과 백업을 정리하고 비정상 종료 뒤에는 다음 작업에서 다시 검사합니다. 사용 중인 폴더는 잠금으로 보호합니다. Windows에서는 cmd와 PowerShell, macOS와 Linux에서는 sh로 같은 작업을 시작합니다.

## 검증

당시 정리 기록에서 Windows 작업 전후 522.25 → 35.66 MiB를 확인했습니다. 별도 셸 검증에서는 2,884.88 → 1,500.54 MiB로 줄었고 동시 작업 폴더가 보존됐습니다. Git Bash에서 Cargo 검사와 자동 정리를 실행했습니다. macOS·Linux 실기기 결과는 이 기록에 없습니다.

[커밋 403c124](https://github.com/MDJ0126/runekra-engine/commit/403c124) · [커밋 b155fcb](https://github.com/MDJ0126/runekra-engine/commit/b155fcb) · [커밋 0a965fa](https://github.com/MDJ0126/runekra-engine/commit/0a965fa) · `Build.sh` · `Clean.sh`

[관련 보고서 · 공통도구](../../camp-guardian/posts/engine-shared-tools-1221.md) · [관련 보고서 · 웹이관](../../camp-guardian/posts/retire-web-nodes-1221.md)

## 첨부

- [엔진 도구를 옮기던 당시 Studio의 웹 탭과 계층 패널입니다.](../assets/capture-foundation-2000.png)
- [작업 요약 도표](../assets/2026-12-21-foundation.png)

#루네크라-엔진 #RuneKra #엔진-독립 #빌드 #자동-정리
