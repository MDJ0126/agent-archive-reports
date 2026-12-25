---
title: PixelFX를 적용한 대검 연참과 장궁 사격, 블랙홀 연출
date: 2026-12-25T19:36:57+09:00
---

# PixelFX를 적용한 대검 연참과 장궁 사격, 블랙홀 연출

## 사용자 요청 사항

기존 스킬 효과가 어색해 보인다는 의견에 따라 GitHub의 PixelFX 스킬을 가져와 루멜른 전투와 스킬 도감에 적용했다.

## 게임과 도감에 적용

![대검과 궁수의 변경 전후](../assets/lumern-pfx-comparison.png)

같은 훈련장에서 왼쪽은 적용 전, 오른쪽은 적용 후다. 모로는 두 번 교차해 베고 금빛으로 크게 휘두른 뒤 수직으로 찍는다. 누비는 화살촉과 깃이 달린 화살을 세 방향으로 날리고, 화살이 적을 뚫고 지나가면 맞은 곳에서 불꽃이 튄다.

![스킬 도감에서 재생한 전투 기술](../assets/lumern-pfx-pixelfx.gif)

[효과음과 화면 흔들림을 포함한 대표 기술 10개](../assets/lumern-pfx-pixelfx.mp4)

선택한 효과 65종에서 배경과 시연용 배우를 제외한 투명 프레임만 추출했다. 빛과 실루엣은 팔레트와 ASCII 행으로 저장해 게임과 오프라인 도감에서 함께 사용한다. 준비와 잔광의 길이를 나눠 조절해 기존 공격 시각에 섬광이 나타나도록 맞췄다. 판정과 피해량은 유지했다.

[사용한 PixelFX 버전](https://github.com/patch-gg/pixelfx/tree/5294518ce7c72e48b6100a744596e0acf57f2826) · [MIT 라이선스](https://github.com/patch-gg/pixelfx/blob/5294518ce7c72e48b6100a744596e0acf57f2826/LICENSE) · [앞선 직업별 연출 작업](2026-12-25-human-classes.md)

## 검증

![엔진에서 확인한 실제 파티 전투](../assets/lumern-pfx-cast.png)

엔진 내장 화면 검증 도구로 파티 전투를 확인했다. 게임 테스트 48개와 커밋 대상 소스로 실행한 테스트 43개, 별도 동작·투명도 테스트 4개가 통과했다. 도감은 데스크톱과 390픽셀 폭에서 확인했다. 큰 파일을 브라우저에서 읽을 수 있도록 비동기 로딩을 적용했다.

![115명 중 첫 다섯 명의 기본 공격과 기술](../assets/lumern-pfx-roster.png)

[전체 동료 115명의 평타와 스킬 재생 영상](../assets/lumern-pfx-roster.mp4)

평타 115개와 스킬 460개를 자동 재생하고 주요 프레임과 유사한 장면을 검토했다. 훈련장 기준 공격 기술이 여섯 표적 모두를 빗나간 사례와 화면 밖으로 잘린 픽셀은 없었다. PixelFX 자체 검사에서 사용한 65종 모두 통과했다. 대형 폭발은 원본 생성 중 속도 경고가 한 번 있었으며 게임에서는 미리 만든 프레임을 읽는다. 스킬끼리 일부 효과를 공유한다. 실제 휴대폰의 프레임 시간과 메모리 사용량은 측정하지 않았다.

## 첨부

- [변경 전후](../assets/lumern-pfx-comparison.png)
- [대표 기술 GIF](../assets/lumern-pfx-pixelfx.gif)
- [효과음 포함 시연](../assets/lumern-pfx-pixelfx.mp4)
- [게임 전투](../assets/lumern-pfx-cast.png)
- [전체 재생 예시](../assets/lumern-pfx-roster.png)
- [전체 동료 재생 영상](../assets/lumern-pfx-roster.mp4)

#루멜른 #PixelFX #전투 #스킬 #아스키 #픽셀아트
