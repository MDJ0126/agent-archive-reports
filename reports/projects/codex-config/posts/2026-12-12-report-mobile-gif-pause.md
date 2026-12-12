---
title: 모바일 GIF 일시정지와 프레임 이동 지원
date: 2026-12-12T16:36:22+09:00
---

# 모바일 GIF 일시정지와 프레임 이동 지원

## 사용자 요청 사항

모바일에서 보고서 GIF의 일시정지가 되지 않는 문제를 확인했다.

## 작업 결과

브라우저가 GIF용 ImageDecoder를 제공하지 않으면 MIT 라이선스 omggif 1.0.10으로 프레임을 디코딩하고 같은 재생기를 사용한다. 터치 화면에서는 복사·다운로드·확대 버튼을 이미지 아래로 배치하여 오른쪽 프레임 이동 영역을 가리지 않게 했다. GIF 재생 중 이미지를 탭하면 일시정지하고, 다시 재생하거나 좌우 프레임을 선택할 수 있다. 커밋 14ee429를 main에 푸시했다. [ImageDecoder 지원 범위](https://developer.mozilla.org/en-US/docs/Web/API/ImageDecoder) [omggif 패키지](https://www.npmjs.com/package/omggif)

![모바일 크기에서 일시정지된 GIF와 이미지 아래로 이동한 작업 버튼](../assets/2026-12-12-report-mobile-gif-pause.png)

## 검증

Edge에서 390px 터치 화면을 에뮬레이션했다. 기본 디코더와 대체 디코더에서 일시정지와 앞뒤 프레임 이동을 확인했고, 대체 경로에서 재생 재개를 확인했다. 예시 GIF의 8개 프레임 픽셀이 두 디코더에서 일치했다. GitHub Pages 배포가 성공했다. 공개 예시 보고서에서도 ImageDecoder를 비활성화한 390px 터치 화면에서 일시정지, 다음 프레임 이동과 작업 버튼의 이미지 아래 배치를 확인했다. [배포 로그](https://github.com/MDJ0126/agent-archive/actions/runs/48947766808) 실제 iPhone은 사용하지 않았다.

## 첨부

- [모바일 터치 검증 미리보기](../assets/2026-12-12-report-mobile-gif-pause.png)

#에이전트아카이브 #보고서 #GIF #모바일
