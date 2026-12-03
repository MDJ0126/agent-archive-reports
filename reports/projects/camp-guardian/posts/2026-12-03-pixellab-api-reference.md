---
title: PixelLab API 가이드 확장과 예시 이미지 복구
date: 2026-12-03T22:20:19+09:00
---

# PixelLab API 가이드 확장과 예시 이미지 복구

## 사용자 요청 사항

깨진 이미지 링크를 공식 PixelLab 예시로 대체할 수 있는 곳은 대체하고, PixMiniMax를 포함한 기능 설명을 확장해 달라는 요청입니다.

## 작업 결과

캠프 가디언 대시보드의 Pixellab API 가이드에서 누락된 로컬 링크 19개를 제거했습니다. 공식 회전·전투 모션·환경 GIF 세 개를 추가했습니다. PixMiniMax의 입력, 출력, 이용 조건과 차감 구간을 설명하고 이미지 생성, 편집, 애니메이션, 캐릭터·오브젝트, 맵·타일, UI, 오디오와 후처리 기능을 색인에 추가했습니다.

![가이드 변경과 검증 요약](../assets/2026-12-03-pixellab-api-reference.png)

## 검증

PixelLab 공식 사이트와 브라우저에서 가이드에 사용한 GIF 7개의 이미지 로딩을 확인했습니다. Markdown에서 누락된 로컬 이미지 경로가 제거됐고 Git diff 검사도 통과했습니다. 대시보드 렌더링과 유료 생성 실행은 미확인입니다.

- [PixelLab 공식 API 문서](https://api.pixellab.ai/v2/docs)
- [PixelLab 공식 MCP 도구 명세](https://api.pixellab.ai/mcp/docs)

## 첨부

- [가이드 변경과 검증 요약](../assets/2026-12-03-pixellab-api-reference.png)

#캠프-가디언 #PixelLab #PixMiniMax #API-가이드 #이미지-링크