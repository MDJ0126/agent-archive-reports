---
title: 카엘의 96×96 문자 격자 작화를 비교하고 출시명 위험을 검토했다
date: 2026-12-24T23:59:00+09:00
project: camp-guardian
---

## 금일 주요 작업

**이미지젠 시안을 고정 문자 격자에 직접 그려 PNG로 변환하고 장도끼병 카엘의 96×96 기본 자세에서 기존 후처리와 비교했다. 출시명 후보 디바인 배틀체스의 유사 게임과 상표를 조사했으며 실제 이름이나 게임 캐릭터는 변경하지 않았다.**

## 도트 생산 방식과 고정 문자 격자를 비교했다

![PixelBanana 정지 이미지와 모션 생성 방식 및 제약](../assets/2026-12-24-camp-guardian-pixelbanana-skills-1224.png)

PixelBanana는 Gemini에서 격자 그림을 생성한 뒤 각 칸의 색을 판독해 PNG로 변환한다. 공개 문서상 Codex 설치 범위는 정지 이미지용 스킬과 공용 도구이며, 모션·영상 제작은 별도 방식이다. 실설치와 생성은 수행하지 않았다.

![문자 격자와 출력 PNG의 RGBA 비교 결과](../assets/2026-12-24-camp-guardian-ascii-grid-1224.png)

문자 하나를 팔레트 색에 대응시키면 출력 크기와 색을 직접 제어할 수 있다. 루멜른의 재화 16개와 동료 시트 115개를 별도로 검사해 16,493,320칸의 RGBA가 일치했다. 전체 검사기는 celestial.txt 누락으로 중단됐으며 프로젝트 소스·에셋을 변경하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/pixelbanana-skills-1224.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/ascii-grid-1224.md)

## 카엘의 96×96 기본 자세를 직접 작화했다

![카엘의 이미지젠 시안, 기존 후처리와 ASCII 직접 작화 비교](../assets/2026-12-24-camp-guardian-kael-ascii-96-1224.png)

동일한 새 시안에서 투구, 몸통, 팔다리와 양날 도끼를 96행의 문자로 그렸다. 기존 후처리와 비교하면 직접 작화는 투구 틈과 도끼 외곽이 선명하지만 갑옷의 곡선과 손가락 일부가 단순해졌다. 기존 결과는 2,677색, 직접 작화는 20색으로 확인됐다.

![투구의 문자 격자 28×24와 출력 픽셀 비교](../assets/2026-12-24-camp-guardian-kael-ascii-helmet-1224.png)

96×96의 9,216칸 RGBA가 팔레트와 일치했다. 두 방식 모두 불투명 영역의 세로 범위는 5~91이었다. 단일 기본 자세 비교이며 기존 캐릭터는 교체하지 않았다. 게임 화면이나 애니메이션 품질을 검증한 것은 아니다. Windows 엔진 테스트 291개 통과·3개 실패·24개 제외를 기록했고 게임 테스트와 바이너리 빌드는 Cargo.lock 갱신 요구로 중단됐다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/kael-ascii-96-1224.md)

## 디바인 배틀체스 후보명의 유사 작품과 상표를 조사했다

![스팀과 itch.io 유사 제목 검색 결과](../assets/2026-12-24-camp-guardian-divine-battle-chess-steam.png)

스팀 한국·미국 검색에서 완전 일치하는 이름은 확인하지 못했으나 Battle Chess와 Battle Chess: Game of Kings, itch.io의 Divine Battle Chess Arena가 확인됐다.

![미국 상표 등록과 관련 가처분 요약](../assets/2026-12-24-camp-guardian-divine-battle-chess-trademark.png)

보고서에서 미국 BATTLE CHESS 유효 상표와 게임 소프트웨어 상품 범위를 확인했다. Divine을 붙여도 출처 혼동 가능성을 배제하기 어려워 출시명 확정 전에 확인이 필요하다는 결론을 남겼다. 법적으로 침해가 확정된 것은 아니며 다른 국가의 권리관계도 확인하지 않았다. 프로젝트 이름은 변경하지 않았다.

[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-24-divine-battle-chess-steam.md)
[관련 보고서](https://github.com/MDJ0126/agent-archive-reports/blob/main/reports/projects/camp-guardian/posts/2026-12-24-divine-battle-chess-trademark.md)

#캠프가디언 #카엘 #ASCII #픽셀아트 #이미지젠 #PixelBanana #도트후처리 #게임명 #스팀 #상표
