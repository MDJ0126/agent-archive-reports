# 보고서 작성 지침

작업 결과와 검증 근거를 나중에 다시 확인하고, 다른 사람이 남은 작업을 이어받을 수 있도록 보고서를 남깁니다.

사용자 요청으로 구현, 수정, 조사, 검증을 수행한 에이전트는 작업을 완료하거나 중단할 때 해당 프로젝트에 아래 양식으로 보고서를 반드시 작성합니다. 보고서 원본은 reports/projects/<project>/posts/에 저장합니다.

## 자동 발행

1. reports/tracker-data.json에 모든 게시물을 누적합니다. 각 항목에는 보고서 원본 경로, 제목, 날짜만 기록합니다.
2. reports/tracker-summary.json은 전체 목록을 기준으로 프로젝트별 최신 20건으로 갱신합니다. 요약에서 빠진 게시물도 전체 목록에 보존합니다.
3. reports/tracker-activity.json은 전체 목록을 기준으로 한국 시간(KST) 날짜별·프로젝트별 게시물 수를 집계해 갱신합니다.
4. 최종 답변 전에 Windows에서 PowerShell 7과 Node.js 20 이상으로 저장소의 `Publish-Report.ps1`을 실행합니다. 보고서 Markdown 상단에 YAML 구분선(`---`)으로 감싼 `title`과 시간대가 포함된 ISO 8601 `date`를 기입합니다. 보고서와 첨부 경로는 저장소 기준 상대 경로로 전달합니다. 첨부가 없으면 `-Attachment`를 생략합니다.
5. 스크립트는 이름 있는 뮤텍스로 같은 PC의 실행을 직렬화합니다. 격리된 임시 저장소에서 최신 `origin/main`을 기준으로 보고서 원본, 지정한 첨부, 세 JSON 파일을 한 커밋에 포함해 푸시합니다. 다른 발행이 먼저 올라가면 최신 `main`부터 목록을 다시 갱신해 재시도합니다. `Published to origin/main` 또는 `Already published on origin/main`과 종료 코드 0을 확인합니다.
6. 발행 후 로컬 작업 폴더의 브랜치와 스테이징은 그대로입니다. 발행 확인은 스크립트 출력에 표시된 원격 커밋을 기준으로 합니다.

```powershell
& 'C:/Projects/agent-archive-reports/Publish-Report.ps1' `
  -Report 'reports/projects/<project>/posts/<report>.md' `
  -Attachment @('reports/projects/<project>/assets/<attachment>.png')
```

## 보고서 양식

```markdown
# <작업 제목>

- 프로젝트: <프로젝트명>
- 상태: <완료 / 진행 중 / 중단>

## 사용자 요청 사항
<무엇을 요청했는지 간단하게 적습니다.>

## 작업 결과
<무엇을 했고 무엇이 달라졌는지 적습니다.>

## 검증
<실제로 확인한 방법과 결과를 적습니다. 확인하지 못한 항목은 미확인으로 표시합니다.>

## 첨부
<결과를 확인하는 데 미디어가 필요하면 반드시 첨부합니다. 정적 화면은 스크린샷, 움직임이나 조작은 GIF, 소리가 중요한 결과는 소리가 포함된 영상을 사용합니다. 첨부 파일은 보고서에서 링크합니다.>
