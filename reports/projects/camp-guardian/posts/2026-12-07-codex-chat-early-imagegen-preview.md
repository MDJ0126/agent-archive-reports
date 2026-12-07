---
title: Codex 채팅 ImageGen 미리보기 표시 시점
date: 2026-12-07T16:46:42+09:00
---

# Codex 채팅 ImageGen 미리보기 표시 시점

## 사용자 요청 사항

ImageGen 작업이 진행되는 동안 파일이 먼저 준비되면 채팅에 미리 표시합니다.

## 작업 결과

ImageGen 실행 중 해당 대화에 새로 저장된 결과 PNG를 확인합니다. 파일 크기와 수정 시각이 연속 확인에서 같으면 미리보기를 보내고, 뒤이어 같은 파일이 완료 이벤트로 오면 중복을 막습니다. App Server에서 중간 이미지 프레임을 제공하지 않는 동안에는 생성 상태를 계속 표시합니다.

## 검증

Edge와 모의 App Server에서 실제 저장된 PNG가 생성 완료 이벤트 전에 표시되는 것을 확인했습니다. 이전 생성 파일이 제외됐고 같은 경로의 완료 이벤트에서 이미지가 중복되지 않았습니다. 캡처에는 예시 이미지를 사용했습니다.

![ImageGen 진행 중 이미지 미리보기](../assets/2026-12-07-codex-chat-early-imagegen-preview.png)

## 첨부

- [ImageGen 진행 중 미리보기](../assets/2026-12-07-codex-chat-early-imagegen-preview.png)

#캠프-가디언 #대시보드 #Codex #ImageGen #미리보기
