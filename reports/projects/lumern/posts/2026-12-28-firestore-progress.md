---
title: 루멜른 설정에서 Google 계정 연동과 Firestore 진행 기록 선택
date: 2026-12-28T18:19:02+09:00
---

# 루멜른 설정에서 Google 계정 연동과 Firestore 진행 기록 선택

## 사용자 요청 사항

게스트가 Google 계정을 연동하면 진행 기록을 이어받고, 다른 기기에서 같은 계정으로 이어서 플레이할 수 있도록 요청하셨습니다. 기존 기록이 있으면 설정에서 두 기록을 비교하고 덮어쓸 대상을 확인할 수 있어야 합니다.

## 작업 결과

![설정 화면의 계정 연동 버튼](../assets/2026-12-28-cloud-settings.png)

Android 개발 빌드의 영지 메뉴에서 메뉴 설정을 열고 계정 연동을 선택합니다.

![게스트 프로필과 저장 및 불러오기 버튼](../assets/2026-12-28-cloud-guest.png)

처음 Google 계정을 연결하면 현재 게스트의 진행 기록을 이어갑니다. 기록이 바뀌면 자동 저장하고 지금 저장으로 바로 요청할 수도 있습니다. 기기를 옮기기 전에는 저장 시각을 확인합니다.

![두 기록의 국기와 ID, 레벨, 경험치와 골드 비교](../assets/2026-12-28-cloud-conflict.png)

이미 연결된 계정은 게스트 세션을 유지한 채 조회합니다. 다른 기기에서 같은 Google 계정으로 접속하면 기존 Google 기록을 선택해 이어갈 수 있습니다.

![기기 진행을 교체하는 최종 확인](../assets/2026-12-28-cloud-restore.png)

기존 Google 기록을 불러오면 기기 진행을 교체합니다. 언어와 소리, 진동 등 기기 설정은 유지합니다.

![클라우드 진행을 교체하는 최종 확인](../assets/2026-12-28-cloud-overwrite.png)

현재 게스트를 선택하면 기존 클라우드 진행을 덮어씁니다. 양쪽 모두 확정 전에 다시 선택할 수 있으며 Google 계정 자체는 삭제하지 않습니다.

## 검증

![취소 후 같은 게임 ID를 유지한 가상 게스트 화면](../assets/2026-12-28-cloud-cancel.png)

화면은 게임 엔진의 가상 계정으로 캡처했습니다. 선택 후 다시 선택과 취소를 거쳐 게스트 ID가 유지되는 것을 확인했습니다. 작업 브랜치에서 91개, 다른 작업을 포함한 통합본에서 127개 테스트가 통과했습니다. 모의 Android 콜백으로 신규 연결, 취소, 기존 계정 전환, 저장 버전 충돌, 재시작과 복원을 확인했습니다.

개발 프로젝트의 서울 리전에 기본 Firestore 데이터베이스를 만들고 소유자 전용 규칙을 게시했습니다. 로컬 에뮬레이터에서 다른 사용자 접근, 목록 조회, 삭제를 차단하고 같은 버전에서 시작한 동시 저장 두 건 중 하나만 반영되는 것을 확인했습니다.

ARM64 개발 APK의 서명과 SDK, 계정 및 저장 처리 코드 포함 여부를 확인했습니다. 연결된 Android 기기가 없어 실제 Google 계정 선택과 두 기기 간 복원은 미검증입니다. 개발용 저장 데이터의 재화와 플레이 결과는 운영용 서버 검증 대상입니다.

[Firestore 트랜잭션](https://firebase.google.com/docs/firestore/manage-data/transactions) · [Firestore 보안 규칙](https://firebase.google.com/docs/firestore/security/rules-conditions)

## 첨부

- [설정](../assets/2026-12-28-cloud-settings.png)
- [계정 연동](../assets/2026-12-28-cloud-guest.png)
- [기록 선택](../assets/2026-12-28-cloud-conflict.png)
- [기기 기록 교체 확인](../assets/2026-12-28-cloud-restore.png)
- [클라우드 기록 교체 확인](../assets/2026-12-28-cloud-overwrite.png)
- [취소 후 게스트](../assets/2026-12-28-cloud-cancel.png)

#루멜른 #Android #Firebase #Firestore #계정연동
