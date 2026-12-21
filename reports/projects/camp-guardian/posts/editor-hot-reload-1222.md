---
title: 캠프 가디언 편집기 코드 자동 갱신과 플레이 중 컴파일 보류
date: 2026-12-22T00:12:40+09:00
---

# 캠프 가디언 편집기 코드 자동 갱신과 플레이 중 컴파일 보류

## 사용자 요청 사항

실제 캠프 가디언 편집기에서 커스텀 창과 인스펙터 코드를 저장한 뒤 자동으로 갱신되는지, 플레이 중 컴파일이 언제 시작되는지 확인합니다.

## 편집 중 코드 저장

![수정 전 제작대와 부적 인스펙터](../assets/editor-hot-reload-1222-before.png)

사용자 설정과 세이브를 분리한 프로젝트 복사본에서 캐릭터 제작대와 부적 1.runeprint를 함께 열었습니다. 검증용 엔진 복사본에 화면 캡처와 조작, 컴파일 시작 횟수 기록을 추가했습니다.

![제작대 코드만 저장한 화면](../assets/editor-hot-reload-1222-window.png)

production.rs에서 창 제목을 바꾸고 저장하자 제작대에만 V2가 붙었습니다.

![인스펙터 코드까지 저장한 화면](../assets/editor-hot-reload-1222-inspector.png)

talisman_inspector.rs에서 제목을 바꾸고 저장하자 오른쪽에 Talisman stats V2가 표시됐습니다. 부적 선택과 창 배치가 유지됐습니다.

## 플레이 중 컴파일 보류

![플레이 중 제작대 수정 보류](../assets/editor-hot-reload-1222-playing.png)

게임 타이틀 화면에서 플레이 중 제작대 제목을 V3로 변경하고 저장했습니다. 누적 빌드는 2회로 유지됐습니다.

![일시정지 중 인스펙터 수정 보류](../assets/editor-hot-reload-1222-paused.png)

일시정지 후 인스펙터 제목도 V3로 바꿨습니다. 누적 빌드는 여전히 2회였고 두 제목 모두 V2였습니다.

![정지 후 두 변경 일괄 적용](../assets/editor-hot-reload-1222-stopped.png)

정지 후 빌드가 한 번 실행되어 두 제목 모두 V3로 바뀌었습니다. 플레이 전에 이미 시작한 빌드는 끝나더라도 정지 전에는 적용하지 않도록 처리했습니다.

## 검증 범위

편집기 시작 화면이 끝난 뒤 세 차례 갱신 동안 프로세스 ID 23948과 창 핸들 11799324가 유지됐습니다. 자동 조작은 플레이 및 일시정지 버튼의 처리 경로를 사용했습니다. V2와 V3 표시는 검증용 복사본에만 적용했습니다. 전투 도중 메모리 상태를 새 코드로 이전하는 기능은 검증 범위에 포함하지 않았습니다. 캡처 후 상태 알림의 줄바꿈을 줄이기 위해 표시 폭을 조정했습니다.

## 첨부

- [수정 전 제작대와 부적 인스펙터](../assets/editor-hot-reload-1222-before.png)
- [제작대 코드만 저장한 화면](../assets/editor-hot-reload-1222-window.png)
- [인스펙터 코드까지 저장한 화면](../assets/editor-hot-reload-1222-inspector.png)
- [플레이 중 제작대 수정 보류](../assets/editor-hot-reload-1222-playing.png)
- [일시정지 중 인스펙터 수정 보류](../assets/editor-hot-reload-1222-paused.png)
- [정지 후 두 변경 일괄 적용](../assets/editor-hot-reload-1222-stopped.png)

#캠프가디언 #에디터 #핫리로드 #인스펙터
