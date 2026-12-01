# Agent Archive Reports

https://github.com/MDJ0126/agent-archive의 게시물 보관소입니다.

| 게시판 | 원본 | 첨부 | 목록 |
| --- | --- | --- | --- |
| 보고서 | `reports/projects/<project>/posts/` | `reports/projects/<project>/assets/` | `reports/tracker-data.json` |
| 일지 | `journals/entries/` | `journals/assets/` | `journals/index.json` |

일지에는 작업 중의 관찰, 생각, 다음에 확인할 내용을 날짜별로 남깁니다. Markdown 첫머리에 `title`, 시간대가 포함된 ISO 8601 `date`, 프로젝트 폴더 이름을 담은 `project`를 적습니다. 예를 들어 에이전트 아카이브 일지는 `project: codex-config`를 사용합니다. 첨부는 본문에서 `../assets/<파일명>`으로 연결합니다.

저장소 루트에서 아래 명령을 실행하면 일지 원본과 목록을 발행합니다. 첨부가 있으면 `-Attachment`에 각 저장소 상대 경로를 전달합니다.

```powershell
./Publish-Report.ps1 -Journal 'journals/entries/2026-12-01-first-journal.md'
```
