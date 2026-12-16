---
title: 스킬 인스펙터 내부 창 제거와 스크롤 정리
date: 2026-12-16T18:41:03+09:00
---

# 스킬 인스펙터 내부 창 제거와 스크롤 정리

## 사용자 요청 사항
노드 편집 중 중복 닫기 버튼과 스크롤 간섭을 제거합니다.

## 작업 결과
프레임 속도, 사출 위치, 판정 편집을 인스펙터 본문에 배치했습니다. 프레임 선택 목록은 폭에 맞춰 줄바꿈하고 기즈모는 전용 핸들을 표시합니다.

![프레임 설정 하단](../assets/inspector-inline-time.png)

## 검증
격리된 스튜디오에서 철갑 궁수의 세 편집 화면에 휠을 보내 마지막 버튼까지 확인했습니다. 모션 복제 응답은 테스트 데이터로 대체했고 실제 저장은 수행하지 않았습니다. 다른 노드의 모든 조합은 미확인입니다.

![사출 위치](../assets/inspector-inline-launch.png)
![판정 범위](../assets/inspector-inline-region.png)

## 첨부
- [프레임](../assets/inspector-inline-time.png)
- [사출](../assets/inspector-inline-launch.png)
- [판정](../assets/inspector-inline-region.png)

#캠프가디언 #스튜디오 #인스펙터
