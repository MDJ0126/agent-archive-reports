---
title: GIF 복사의 일반 이미지 붙여넣기 호환
date: 2026-12-12T15:44:05+09:00
---

# GIF 복사의 일반 이미지 붙여넣기 호환

## 사용자 요청 사항

보고서의 GIF 복사 버튼으로 복사하면 채팅 입력란에 붙여넣기가 되지 않으므로 Chrome 우클릭 이미지 복사처럼 동작하게 수정해 달라고 요청했다.

## 작업 결과

기존 버튼은 지원 브라우저에서 웹 전용 GIF 형식만 제공했다. 수정한 버튼은 현재 프레임의 표준 PNG와 원본 URL을 가리키는 HTML 이미지 태그를 함께 기록한다. 브라우저가 원본 GIF 클립보드 형식을 지원하면 원본 바이트도 같은 항목에 추가한다. PNG를 사용하는 앱에서는 붙여넣기 결과가 정지 이미지다. 커밋 87a9018을 main에 푸시했다.

![Edge의 실제 붙여넣기 이벤트에서 PNG 파일을 수신한 로컬 검증 화면](../assets/2026-12-12-report-gif-clipboard-paste.png)

## 검증

Edge에서 실제 버튼 클릭과 Ctrl+V 입력으로 붙여넣기 이벤트가 PNG 파일과 HTML을 수신하는 것을 확인했다. 브라우저 클립보드에서 읽은 GIF 데이터의 SHA-256이 원본과 일치했다. GitHub Pages 배포에 성공했고, 공개 예시 보고서에서 GIF 복사 버튼을 누른 뒤 Ctrl+V로 PNG 파일이 전달되는 것을 다시 확인했다. [배포 로그](https://github.com/MDJ0126/agent-archive/actions/runs/48943089682) 사용자 채팅 입력란 자체에는 붙여넣지 않았다. [Chromium 이미지 클립보드 구현](https://chromium.googlesource.com/chromium/src.git/%2B/refs/heads/main/third_party/blink/renderer/core/clipboard/system_clipboard.cc)

## 첨부

- [로컬 Edge 붙여넣기 검증](../assets/2026-12-12-report-gif-clipboard-paste.png)

#에이전트아카이브 #보고서 #GIF #클립보드
