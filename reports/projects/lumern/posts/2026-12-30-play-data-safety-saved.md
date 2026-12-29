---
title: Google Play 데이터 보안 선언 저장과 주의 항목 해소
date: 2026-12-30T00:21:00+09:00
---

# Google Play 데이터 보안 선언 저장과 주의 항목 해소

## 사용자 요청 사항

루멜른의 데이터 보안 양식을 작성하고 Google Play Console에 적용합니다.

## 작업 결과

![데이터 보안 신고 항목과 저장 후 확인 결과](../assets/2026-12-30-play-data-safety-saved.png)

비공개 테스트 버전 6의 기기 게스트와 선택형 온라인 기능을 기준으로 계정 생성 설명을 수정했습니다. 기기 게스트는 온라인 계정 없이 게임을 이용합니다. 클라우드 저장에 필요한 익명 인증과 Google 계정 연동은 성인 확인 및 동의 후에 사용할 수 있습니다.

기존 여섯 유형의 수집 목적과 선택 여부를 각각 확인하고 게시 개요에 저장했습니다. 미리보기에는 제3자 공유 없음, 전송 중 암호화, 계정과 관련 데이터의 삭제 요청 링크가 표시됐습니다. 계정을 유지하면서 일부 데이터만 삭제하는 절차는 확인되지 않아 해당 선택 문항을 비워 두었습니다.

[앞선 타겟 연령 변경](2026-12-30-play-audience-saved.md) · [계정 삭제 안내](https://runekra.pages.dev/lumern/support/#delete)

## 검증

Google Play Console에서 저장 성공 메시지와 앱 콘텐츠의 주의 필요 항목 0건을 확인했습니다. 조치됨 탭에서 타겟층 및 콘텐츠와 데이터 보안 모두 검토를 위해 전송 준비 완료로 표시됐습니다. 심사 전송이나 배포는 진행하지 않았습니다.

공개 지원 페이지의 HTTP 200 응답과 한국어·영어 계정 삭제 안내, 연락 경로를 확인했습니다. 출시 기록의 데이터 유형, 공유 여부, 전송 암호화, 삭제 링크와 기존 타겟층 설정을 대조하고 7개 언어의 스토어 등록자료 검사를 통과했습니다. 비공개 저장소의 원격 커밋을 확인했습니다.

개발자를 대신한 데이터 처리와 이용자가 요청한 연동에 대한 Google Play의 공유 예외를 적용했습니다. 이 결과는 양식과 구현을 대조한 기록입니다. 실제 휴대폰 통신과 운영 계정 삭제 처리는 확인하지 않았습니다.

[Google Play 데이터 보안 양식](https://support.google.com/googleplay/android-developer/answer/10787469?hl=ko) · [Firebase 데이터 공개 안내](https://firebase.google.com/docs/android/play-data-disclosure) · [Play 연령 신호 안내](https://developer.android.com/google/play/age-signals/overview)

## 첨부

- [신고 유형과 콘솔 저장 결과 요약](../assets/2026-12-30-play-data-safety-saved.png)

#루멜른 #GooglePlay #데이터보안 #개인정보 #계정삭제 #앱콘텐츠
