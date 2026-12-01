# 보고서 작성 지침

작업 결과와 검증 근거를 나중에 다시 확인하고, 다른 사람이 남은 작업을 이어받을 수 있도록 보고서를 남깁니다.

사용자 요청으로 구현, 수정, 조사, 검증을 수행한 에이전트는 작업을 완료하거나 중단할 때 해당 프로젝트에 아래 양식으로 보고서를 반드시 작성합니다. 보고서 원본은 reports/projects/<project>/posts/에 저장합니다.

## 자동 발행

아래 양식으로 보고서를 작성한 뒤, 최종 답변 전에 Windows에서 PowerShell 7과 Node.js 20 이상으로 `Publish-Report.ps1`을 실행합니다. 보고서·첨부 경로는 저장소 기준 상대 경로로 전달하고, 첨부가 없으면 `-Attachment`를 생략합니다.

```powershell
& 'C:/Projects/agent-archive-reports/Publish-Report.ps1' `
  -Report 'reports/projects/<project>/posts/<report>.md' `
  -Attachment @('reports/projects/<project>/assets/<attachment>.png')
```

목록 갱신과 커밋·푸시는 스크립트가 처리합니다. 실행 결과가 `Published to origin/main` 또는 `Already published on origin/main`인지 확인합니다.

## 보고서 양식

보고서 상단에 `---`로 감싼 제목과 시간대가 포함된 ISO 8601 작성 시각을 넣습니다.
게시판은 보고서가 저장된 프로젝트 폴더를 기준으로 제목 위에 프로젝트 이름을 표시합니다. 보고서 양식에는 프로젝트 이름과 상태 항목을 생략합니다.

보고서 하단의 **첨부**에는 게시물에 포함한 모든 첨부 파일을 링크 목록으로 정리합니다. 작업 결과와 검증 본문에도 관련 설명 바로 아래에 같은 파일을 연결합니다. 정적 화면은 스크린샷, 움직임이나 조작은 GIF를 본문에 표시하고, 소리가 중요한 결과는 소리가 포함된 영상으로 연결합니다. 모든 첨부 파일의 경로를 발행 명령의 `-Attachment`에도 전달합니다.

```markdown
---
title: <작업 제목>
date: 2026-12-01T12:00:00+09:00
---

# <작업 제목>

## 사용자 요청 사항
<무엇을 요청했는지 간단하게 적습니다.>

## 작업 결과
<무엇을 했고 무엇이 달라졌는지 적습니다.>

![변경된 화면](../assets/<screenshot>.png)

## 검증
<실제로 확인한 방법과 결과를 적습니다. 확인하지 못한 항목은 미확인으로 표시합니다.>

![조작 검증](../assets/<interaction>.gif)

[소리를 포함한 검증 영상](../assets/<verification>.mp4)

## 첨부

- [변경된 화면](../assets/<screenshot>.png)
- [조작 검증](../assets/<interaction>.gif)
- [소리를 포함한 검증 영상](../assets/<verification>.mp4)
```
