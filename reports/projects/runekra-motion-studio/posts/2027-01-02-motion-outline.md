---
title: H3 동작의 윤곽 잔상과 순간적인 색 변화 검증
date: 2027-01-02T21:27:07+09:00
---

# H3 동작의 윤곽 잔상과 순간적인 색 변화 검증

## 사용자 요청 사항

빠른 동작에서 이전 프레임의 도트가 남는 현상과 순간적인 색 변화를 함께 줄이고, 초록 캐릭터와 주인공 검사의 10가지 동작을 다시 내보내 비교했습니다. 기본 설정으로 H3 점프를 두 번 새로 생성해 포트폴리오에 한 건을 적용했습니다.

## 작업 결과

![초록 캐릭터 점프 배포본 수정 후](../assets/2027-01-02-motion-outline-29-crisp.gif)

초록 캐릭터 점프 배포본 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 2384개, 빠른 구간 1576개, 움직임이 적은 구역 7개입니다. [시트](../assets/2027-01-02-motion-outline-29-crisp.png)

단독으로 처리한 프레임의 투명도를 유지합니다. 부위별 이동량은 색을 비교할 때 사용하고 프레임을 옮기지 않습니다. 외곽에서는 앞뒤 프레임의 같은 위치가 모두 불투명하고 색 차이가 작은 경우에만 색을 보정합니다. 한 자리에 반복해서 나타나는 두 가지 색을 감지할 때 움직임과 투명도 변화를 확인합니다.

[배포한 글](https://moondongjun.pages.dev/Portfolio/pixel-art/) · [윤곽 보정](https://github.com/MDJ0126/runekra-pixel-studio/commit/b5df5281a3892253b717facaa038f3c25b217a72) · [정지부 색상 보정](https://github.com/MDJ0126/runekra-pixel-studio/commit/50ae07e1a9e5b47693fa915da324778368860a98)

## 검증

![초록 캐릭터 점프 배포본 수정 전](../assets/2027-01-02-motion-outline-29-reference.gif)

초록 캐릭터 점프 배포본 수정 전의 잔상은 1736픽셀입니다. 색 반전은 전체 3408개, 빠른 구간 2500개, 움직임이 적은 구역 4개입니다. [시트](../assets/2027-01-02-motion-outline-29-reference.png)

기본 설정 107프레임, 24fps, 256×256인 배포본과 같은 H3 원본입니다. 도약 때 모자 윗부분이 한 프레임에 최대 34픽셀 움직입니다. 원본 이동 간격과 후처리에서 발생하는 잔상은 구분해야 합니다. 공개 파일의 SHA-256이 내보낸 GIF와 같고 모달이 원본 크기로 열립니다.

두 캐릭터의 기존 H3 작업 20건은 자세와 타이밍이 같도록 같은 입력으로 다시 내보냈습니다. 새 점프 두 건까지 총 2,354프레임에서 단독 처리와 연속 처리의 알파 채널이 일치합니다. 잔상은 직전 단독 프레임에 있고 현재 단독 프레임에서는 사라진 픽셀이 연속 처리에서 남은 횟수입니다. 색 반전은 같은 위치가 세 프레임 모두 불투명하고 가운데 프레임만 색이 다를 때 셌습니다. 빠른 구간은 수정 전 양옆 프레임과 달라진 픽셀이 많은 26개 시점입니다. 움직임이 적은 구역은 주변 9×9에서 바뀐 픽셀이 15% 미만인 곳입니다.

기존 20개 동작에서 잔상은 8,316개에서 0개로, 색 반전은 42,635개에서 35,451개로 줄었습니다. 빠른 구간은 24,532개에서 18,557개로 줄었고 초록 캐릭터의 회피와 검사의 대기에서는 늘었습니다. 움직임이 적은 구역은 228개에서 453개로 늘어 추가 확인이 필요합니다. GIF 색상 수 제한 때문에 검사 시트와 GIF의 일부 색이 다릅니다. 실제 움직임에 따른 색 변화와 생성 원본 자체의 흐림도 남습니다.

작업 브랜치에서 마지막 수정 후 테스트 78개가 통과했습니다. [배포 기록](https://github.com/MDJ0126/mdj0126.github.io/actions/runs/53296626888)

### 새 점프의 다른 후보

![초록 캐릭터 점프 후보 수정 전](../assets/2027-01-02-motion-outline-28-reference.gif)

초록 캐릭터 점프 후보 수정 전의 잔상은 1844픽셀입니다. 색 반전은 전체 3460개, 빠른 구간 2740개, 움직임이 적은 구역 4개입니다. [시트](../assets/2027-01-02-motion-outline-28-reference.png)

![초록 캐릭터 점프 후보 수정 후](../assets/2027-01-02-motion-outline-28-crisp.gif)

초록 캐릭터 점프 후보 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 2596개, 빠른 구간 1988개, 움직임이 적은 구역 8개입니다. [시트](../assets/2027-01-02-motion-outline-28-crisp.png)

도약 중 모자 윗부분이 한 프레임에 최대 58픽셀 이동했고 빠른 구간의 색 반전이 게시본보다 많았습니다.

### 점프

![초록 캐릭터 점프 수정 전](../assets/2027-01-02-motion-outline-25-final.gif)

초록 캐릭터 점프 수정 전의 잔상은 1172픽셀입니다. 색 반전은 전체 2856개, 빠른 구간 2440개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-25-final.png)

![초록 캐릭터 점프 수정 후](../assets/2027-01-02-motion-outline-25-crisp.gif)

초록 캐릭터 점프 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 2152개, 빠른 구간 1696개, 움직임이 적은 구역 4개입니다. [시트](../assets/2027-01-02-motion-outline-25-crisp.png)

![주인공 검사 점프 수정 전](../assets/2027-01-02-motion-outline-01-final.gif)

주인공 검사 점프 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 210개, 빠른 구간 65개, 움직임이 적은 구역 5개입니다. [시트](../assets/2027-01-02-motion-outline-01-final.png)

![주인공 검사 점프 수정 후](../assets/2027-01-02-motion-outline-01-crisp.gif)

주인공 검사 점프 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 200개, 빠른 구간 58개, 움직임이 적은 구역 7개입니다. [시트](../assets/2027-01-02-motion-outline-01-crisp.png)

점프 정점의 모자와 목도리, 착지 직전의 부츠를 비교해 보세요. 검사는 공중 자세를 길게 유지합니다.

### 달리기

![초록 캐릭터 달리기 수정 전](../assets/2027-01-02-motion-outline-02-final.gif)

초록 캐릭터 달리기 수정 전의 잔상은 372픽셀입니다. 색 반전은 전체 16172개, 빠른 구간 3816개, 움직임이 적은 구역 20개입니다. [시트](../assets/2027-01-02-motion-outline-02-final.png)

![초록 캐릭터 달리기 수정 후](../assets/2027-01-02-motion-outline-02-crisp.gif)

초록 캐릭터 달리기 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 13392개, 빠른 구간 3208개, 움직임이 적은 구역 5개입니다. [시트](../assets/2027-01-02-motion-outline-02-crisp.png)

![주인공 검사 달리기 수정 전](../assets/2027-01-02-motion-outline-03-final.gif)

주인공 검사 달리기 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 502개, 빠른 구간 146개, 움직임이 적은 구역 1개입니다. [시트](../assets/2027-01-02-motion-outline-03-final.png)

![주인공 검사 달리기 수정 후](../assets/2027-01-02-motion-outline-03-crisp.gif)

주인공 검사 달리기 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 443개, 빠른 구간 134개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-03-crisp.png)

초록 캐릭터의 모자와 팔, 검사의 갑옷과 방패 테두리를 살펴보세요.

### 제자리 공격

![초록 캐릭터 제자리 공격 수정 전](../assets/2027-01-02-motion-outline-04-final.gif)

초록 캐릭터 제자리 공격 수정 전의 잔상은 732픽셀입니다. 색 반전은 전체 4468개, 빠른 구간 3168개, 움직임이 적은 구역 13개입니다. [시트](../assets/2027-01-02-motion-outline-04-final.png)

![초록 캐릭터 제자리 공격 수정 후](../assets/2027-01-02-motion-outline-04-steady.gif)

초록 캐릭터 제자리 공격 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 3752개, 빠른 구간 2432개, 움직임이 적은 구역 14개입니다. [시트](../assets/2027-01-02-motion-outline-04-steady.png)

![주인공 검사 제자리 공격 수정 전](../assets/2027-01-02-motion-outline-05-final.gif)

주인공 검사 제자리 공격 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 364개, 빠른 구간 102개, 움직임이 적은 구역 8개입니다. [시트](../assets/2027-01-02-motion-outline-05-final.png)

![주인공 검사 제자리 공격 수정 후](../assets/2027-01-02-motion-outline-05-crisp.gif)

주인공 검사 제자리 공격 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 328개, 빠른 구간 83개, 움직임이 적은 구역 11개입니다. [시트](../assets/2027-01-02-motion-outline-05-crisp.png)

검과 섬광은 빠르게 지나갑니다. 일부 검 끝과 타격 효과가 화면 가장자리에 닿습니다.

### 회피

![초록 캐릭터 회피 수정 전](../assets/2027-01-02-motion-outline-06-final.gif)

초록 캐릭터 회피 수정 전의 잔상은 744픽셀입니다. 색 반전은 전체 32개, 빠른 구간 32개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-06-final.png)

![초록 캐릭터 회피 수정 후](../assets/2027-01-02-motion-outline-06-steady.gif)

초록 캐릭터 회피 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 84개, 빠른 구간 44개, 움직임이 적은 구역 27개입니다. [시트](../assets/2027-01-02-motion-outline-06-steady.png)

![주인공 검사 회피 수정 전](../assets/2027-01-02-motion-outline-07-final.gif)

주인공 검사 회피 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 152개, 빠른 구간 66개, 움직임이 적은 구역 32개입니다. [시트](../assets/2027-01-02-motion-outline-07-final.png)

![주인공 검사 회피 수정 후](../assets/2027-01-02-motion-outline-07-crisp.gif)

주인공 검사 회피 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 161개, 빠른 구간 60개, 움직임이 적은 구역 46개입니다. [시트](../assets/2027-01-02-motion-outline-07-crisp.png)

회피 중 몸통이 움직일 때 칼날과 방패가 어떻게 보이는지 비교합니다.

### 피격

![초록 캐릭터 피격 수정 전](../assets/2027-01-02-motion-outline-26-final.gif)

초록 캐릭터 피격 수정 전의 잔상은 568픽셀입니다. 색 반전은 전체 352개, 빠른 구간 264개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-26-final.png)

![초록 캐릭터 피격 수정 후](../assets/2027-01-02-motion-outline-26-steady.gif)

초록 캐릭터 피격 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 484개, 빠른 구간 244개, 움직임이 적은 구역 43개입니다. [시트](../assets/2027-01-02-motion-outline-26-steady.png)

![주인공 검사 피격 수정 전](../assets/2027-01-02-motion-outline-22-final.gif)

주인공 검사 피격 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 87개, 빠른 구간 56개, 움직임이 적은 구역 18개입니다. [시트](../assets/2027-01-02-motion-outline-22-final.png)

![주인공 검사 피격 수정 후](../assets/2027-01-02-motion-outline-22-crisp.gif)

주인공 검사 피격 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 88개, 빠른 구간 55개, 움직임이 적은 구역 19개입니다. [시트](../assets/2027-01-02-motion-outline-22-crisp.png)

초록 캐릭터는 머리에 물체가 떨어진 뒤 손에 소품이 남습니다. 검사는 방패를 들어 막는 자세에 가깝습니다. H3 원본에 있는 요소입니다.

### 방어

![초록 캐릭터 방어 수정 전](../assets/2027-01-02-motion-outline-10-final.gif)

초록 캐릭터 방어 수정 전의 잔상은 596픽셀입니다. 색 반전은 전체 1276개, 빠른 구간 1056개, 움직임이 적은 구역 4개입니다. [시트](../assets/2027-01-02-motion-outline-10-final.png)

![초록 캐릭터 방어 수정 후](../assets/2027-01-02-motion-outline-10-steady.gif)

초록 캐릭터 방어 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 1660개, 빠른 구간 992개, 움직임이 적은 구역 101개입니다. [시트](../assets/2027-01-02-motion-outline-10-steady.png)

![주인공 검사 방어 수정 전](../assets/2027-01-02-motion-outline-11-final.gif)

주인공 검사 방어 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 171개, 빠른 구간 106개, 움직임이 적은 구역 50개입니다. [시트](../assets/2027-01-02-motion-outline-11-final.png)

![주인공 검사 방어 수정 후](../assets/2027-01-02-motion-outline-11-crisp.gif)

주인공 검사 방어 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 187개, 빠른 구간 104개, 움직임이 적은 구역 66개입니다. [시트](../assets/2027-01-02-motion-outline-11-crisp.png)

초록 캐릭터는 검으로 쳐내고 검사는 방패로 막습니다. 검사의 방패가 옆으로 돌 때 폭이 좁아집니다.

### 걷기

![초록 캐릭터 걷기 수정 전](../assets/2027-01-02-motion-outline-12-final.gif)

초록 캐릭터 걷기 수정 전의 잔상은 1316픽셀입니다. 색 반전은 전체 1792개, 빠른 구간 1132개, 움직임이 적은 구역 14개입니다. [시트](../assets/2027-01-02-motion-outline-12-final.png)

![초록 캐릭터 걷기 수정 후](../assets/2027-01-02-motion-outline-12-crisp.gif)

초록 캐릭터 걷기 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 1228개, 빠른 구간 428개, 움직임이 적은 구역 11개입니다. [시트](../assets/2027-01-02-motion-outline-12-crisp.png)

![주인공 검사 걷기 수정 전](../assets/2027-01-02-motion-outline-13-final.gif)

주인공 검사 걷기 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 424개, 빠른 구간 121개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-13-final.png)

![주인공 검사 걷기 수정 후](../assets/2027-01-02-motion-outline-13-crisp.gif)

주인공 검사 걷기 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 396개, 빠른 구간 116개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-13-crisp.png)

발을 내딛을 때 다리 사이의 배경과 신발의 윤곽을 비교합니다.

### 대기

![초록 캐릭터 대기 수정 전](../assets/2027-01-02-motion-outline-14-final.gif)

초록 캐릭터 대기 수정 전의 잔상은 772픽셀입니다. 색 반전은 전체 272개, 빠른 구간 236개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-14-final.png)

![초록 캐릭터 대기 수정 후](../assets/2027-01-02-motion-outline-14-crisp.gif)

초록 캐릭터 대기 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 376개, 빠른 구간 204개, 움직임이 적은 구역 15개입니다. [시트](../assets/2027-01-02-motion-outline-14-crisp.png)

![주인공 검사 대기 수정 전](../assets/2027-01-02-motion-outline-15-final.gif)

주인공 검사 대기 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 57개, 빠른 구간 19개, 움직임이 적은 구역 31개입니다. [시트](../assets/2027-01-02-motion-outline-15-final.png)

![주인공 검사 대기 수정 후](../assets/2027-01-02-motion-outline-15-crisp.gif)

주인공 검사 대기 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 64개, 빠른 구간 27개, 움직임이 적은 구역 29개입니다. [시트](../assets/2027-01-02-motion-outline-15-crisp.png)

초록 캐릭터는 도끼를 들고 호흡합니다. 검사는 검과 방패를 든 채 대기합니다.

### 쓰러짐

![초록 캐릭터 쓰러짐 수정 전](../assets/2027-01-02-motion-outline-16-final.gif)

초록 캐릭터 쓰러짐 수정 전의 잔상은 1416픽셀입니다. 색 반전은 전체 1224개, 빠른 구간 1200개, 움직임이 적은 구역 0개입니다. [시트](../assets/2027-01-02-motion-outline-16-final.png)

![초록 캐릭터 쓰러짐 수정 후](../assets/2027-01-02-motion-outline-16-crisp.gif)

초록 캐릭터 쓰러짐 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 884개, 빠른 구간 720개, 움직임이 적은 구역 12개입니다. [시트](../assets/2027-01-02-motion-outline-16-crisp.png)

![주인공 검사 쓰러짐 수정 전](../assets/2027-01-02-motion-outline-24-final.gif)

주인공 검사 쓰러짐 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 150개, 빠른 구간 88개, 움직임이 적은 구역 11개입니다. [시트](../assets/2027-01-02-motion-outline-24-final.png)

![주인공 검사 쓰러짐 수정 후](../assets/2027-01-02-motion-outline-24-crisp.gif)

주인공 검사 쓰러짐 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 139개, 빠른 구간 77개, 움직임이 적은 구역 5개입니다. [시트](../assets/2027-01-02-motion-outline-24-crisp.png)

넘어질 때 몸통과 지면이 맞닿는 부분을 비교합니다.

### 돌진 연격

![초록 캐릭터 돌진 연격 수정 전](../assets/2027-01-02-motion-outline-18-final.gif)

초록 캐릭터 돌진 연격 수정 전의 잔상은 628픽셀입니다. 색 반전은 전체 11728개, 빠른 구간 10316개, 움직임이 적은 구역 20개입니다. [시트](../assets/2027-01-02-motion-outline-18-final.png)

![초록 캐릭터 돌진 연격 수정 후](../assets/2027-01-02-motion-outline-18-steady.gif)

초록 캐릭터 돌진 연격 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 9136개, 빠른 구간 7796개, 움직임이 적은 구역 30개입니다. [시트](../assets/2027-01-02-motion-outline-18-steady.png)

![주인공 검사 돌진 연격 수정 전](../assets/2027-01-02-motion-outline-19-final.gif)

주인공 검사 돌진 연격 수정 전의 잔상은 0픽셀입니다. 색 반전은 전체 346개, 빠른 구간 103개, 움직임이 적은 구역 1개입니다. [시트](../assets/2027-01-02-motion-outline-19-final.png)

![주인공 검사 돌진 연격 수정 후](../assets/2027-01-02-motion-outline-19-crisp.gif)

주인공 검사 돌진 연격 수정 후의 잔상은 0픽셀입니다. 색 반전은 전체 297개, 빠른 구간 79개, 움직임이 적은 구역 8개입니다. [시트](../assets/2027-01-02-motion-outline-19-crisp.png)

큰 섬광과 검의 궤적도 변화량에 포함됩니다. 무기 형태와 길이가 달라지는 구간이 있습니다.

## 정지 구역의 추가 보정 전 검수본

![초록 캐릭터 제자리 공격 중간 검수](../assets/2027-01-02-motion-outline-04-crisp.gif)

초록 캐릭터 제자리 공격 중간 검수에서 같은 두 색이 반복해서 바뀌는 도트를 추가로 확인했습니다. [시트](../assets/2027-01-02-motion-outline-04-crisp.png)

![초록 캐릭터 회피 중간 검수](../assets/2027-01-02-motion-outline-06-crisp.gif)

초록 캐릭터 회피 중간 검수에서 같은 두 색이 반복해서 바뀌는 도트를 추가로 확인했습니다. [시트](../assets/2027-01-02-motion-outline-06-crisp.png)

![초록 캐릭터 방어 중간 검수](../assets/2027-01-02-motion-outline-10-crisp.gif)

초록 캐릭터 방어 중간 검수에서 같은 두 색이 반복해서 바뀌는 도트를 추가로 확인했습니다. [시트](../assets/2027-01-02-motion-outline-10-crisp.png)

![초록 캐릭터 돌진 연격 중간 검수](../assets/2027-01-02-motion-outline-18-crisp.gif)

초록 캐릭터 돌진 연격 중간 검수에서 같은 두 색이 반복해서 바뀌는 도트를 추가로 확인했습니다. [시트](../assets/2027-01-02-motion-outline-18-crisp.png)

![초록 캐릭터 피격 중간 검수](../assets/2027-01-02-motion-outline-26-crisp.gif)

초록 캐릭터 피격 중간 검수에서 같은 두 색이 반복해서 바뀌는 도트를 추가로 확인했습니다. [시트](../assets/2027-01-02-motion-outline-26-crisp.png)

## 첨부

- [초록 캐릭터 점프 배포본 수정 후 GIF](../assets/2027-01-02-motion-outline-29-crisp.gif)
- [초록 캐릭터 점프 배포본 수정 후 시트](../assets/2027-01-02-motion-outline-29-crisp.png)
- [초록 캐릭터 점프 배포본 수정 전 GIF](../assets/2027-01-02-motion-outline-29-reference.gif)
- [초록 캐릭터 점프 배포본 수정 전 시트](../assets/2027-01-02-motion-outline-29-reference.png)
- [초록 캐릭터 점프 후보 수정 전 GIF](../assets/2027-01-02-motion-outline-28-reference.gif)
- [초록 캐릭터 점프 후보 수정 전 시트](../assets/2027-01-02-motion-outline-28-reference.png)
- [초록 캐릭터 점프 후보 수정 후 GIF](../assets/2027-01-02-motion-outline-28-crisp.gif)
- [초록 캐릭터 점프 후보 수정 후 시트](../assets/2027-01-02-motion-outline-28-crisp.png)
- [초록 캐릭터 점프 수정 전 GIF](../assets/2027-01-02-motion-outline-25-final.gif)
- [초록 캐릭터 점프 수정 전 시트](../assets/2027-01-02-motion-outline-25-final.png)
- [초록 캐릭터 점프 수정 후 GIF](../assets/2027-01-02-motion-outline-25-crisp.gif)
- [초록 캐릭터 점프 수정 후 시트](../assets/2027-01-02-motion-outline-25-crisp.png)
- [주인공 검사 점프 수정 전 GIF](../assets/2027-01-02-motion-outline-01-final.gif)
- [주인공 검사 점프 수정 전 시트](../assets/2027-01-02-motion-outline-01-final.png)
- [주인공 검사 점프 수정 후 GIF](../assets/2027-01-02-motion-outline-01-crisp.gif)
- [주인공 검사 점프 수정 후 시트](../assets/2027-01-02-motion-outline-01-crisp.png)
- [초록 캐릭터 달리기 수정 전 GIF](../assets/2027-01-02-motion-outline-02-final.gif)
- [초록 캐릭터 달리기 수정 전 시트](../assets/2027-01-02-motion-outline-02-final.png)
- [초록 캐릭터 달리기 수정 후 GIF](../assets/2027-01-02-motion-outline-02-crisp.gif)
- [초록 캐릭터 달리기 수정 후 시트](../assets/2027-01-02-motion-outline-02-crisp.png)
- [주인공 검사 달리기 수정 전 GIF](../assets/2027-01-02-motion-outline-03-final.gif)
- [주인공 검사 달리기 수정 전 시트](../assets/2027-01-02-motion-outline-03-final.png)
- [주인공 검사 달리기 수정 후 GIF](../assets/2027-01-02-motion-outline-03-crisp.gif)
- [주인공 검사 달리기 수정 후 시트](../assets/2027-01-02-motion-outline-03-crisp.png)
- [초록 캐릭터 제자리 공격 수정 전 GIF](../assets/2027-01-02-motion-outline-04-final.gif)
- [초록 캐릭터 제자리 공격 수정 전 시트](../assets/2027-01-02-motion-outline-04-final.png)
- [초록 캐릭터 제자리 공격 수정 후 GIF](../assets/2027-01-02-motion-outline-04-steady.gif)
- [초록 캐릭터 제자리 공격 수정 후 시트](../assets/2027-01-02-motion-outline-04-steady.png)
- [주인공 검사 제자리 공격 수정 전 GIF](../assets/2027-01-02-motion-outline-05-final.gif)
- [주인공 검사 제자리 공격 수정 전 시트](../assets/2027-01-02-motion-outline-05-final.png)
- [주인공 검사 제자리 공격 수정 후 GIF](../assets/2027-01-02-motion-outline-05-crisp.gif)
- [주인공 검사 제자리 공격 수정 후 시트](../assets/2027-01-02-motion-outline-05-crisp.png)
- [초록 캐릭터 회피 수정 전 GIF](../assets/2027-01-02-motion-outline-06-final.gif)
- [초록 캐릭터 회피 수정 전 시트](../assets/2027-01-02-motion-outline-06-final.png)
- [초록 캐릭터 회피 수정 후 GIF](../assets/2027-01-02-motion-outline-06-steady.gif)
- [초록 캐릭터 회피 수정 후 시트](../assets/2027-01-02-motion-outline-06-steady.png)
- [주인공 검사 회피 수정 전 GIF](../assets/2027-01-02-motion-outline-07-final.gif)
- [주인공 검사 회피 수정 전 시트](../assets/2027-01-02-motion-outline-07-final.png)
- [주인공 검사 회피 수정 후 GIF](../assets/2027-01-02-motion-outline-07-crisp.gif)
- [주인공 검사 회피 수정 후 시트](../assets/2027-01-02-motion-outline-07-crisp.png)
- [초록 캐릭터 피격 수정 전 GIF](../assets/2027-01-02-motion-outline-26-final.gif)
- [초록 캐릭터 피격 수정 전 시트](../assets/2027-01-02-motion-outline-26-final.png)
- [초록 캐릭터 피격 수정 후 GIF](../assets/2027-01-02-motion-outline-26-steady.gif)
- [초록 캐릭터 피격 수정 후 시트](../assets/2027-01-02-motion-outline-26-steady.png)
- [주인공 검사 피격 수정 전 GIF](../assets/2027-01-02-motion-outline-22-final.gif)
- [주인공 검사 피격 수정 전 시트](../assets/2027-01-02-motion-outline-22-final.png)
- [주인공 검사 피격 수정 후 GIF](../assets/2027-01-02-motion-outline-22-crisp.gif)
- [주인공 검사 피격 수정 후 시트](../assets/2027-01-02-motion-outline-22-crisp.png)
- [초록 캐릭터 방어 수정 전 GIF](../assets/2027-01-02-motion-outline-10-final.gif)
- [초록 캐릭터 방어 수정 전 시트](../assets/2027-01-02-motion-outline-10-final.png)
- [초록 캐릭터 방어 수정 후 GIF](../assets/2027-01-02-motion-outline-10-steady.gif)
- [초록 캐릭터 방어 수정 후 시트](../assets/2027-01-02-motion-outline-10-steady.png)
- [주인공 검사 방어 수정 전 GIF](../assets/2027-01-02-motion-outline-11-final.gif)
- [주인공 검사 방어 수정 전 시트](../assets/2027-01-02-motion-outline-11-final.png)
- [주인공 검사 방어 수정 후 GIF](../assets/2027-01-02-motion-outline-11-crisp.gif)
- [주인공 검사 방어 수정 후 시트](../assets/2027-01-02-motion-outline-11-crisp.png)
- [초록 캐릭터 걷기 수정 전 GIF](../assets/2027-01-02-motion-outline-12-final.gif)
- [초록 캐릭터 걷기 수정 전 시트](../assets/2027-01-02-motion-outline-12-final.png)
- [초록 캐릭터 걷기 수정 후 GIF](../assets/2027-01-02-motion-outline-12-crisp.gif)
- [초록 캐릭터 걷기 수정 후 시트](../assets/2027-01-02-motion-outline-12-crisp.png)
- [주인공 검사 걷기 수정 전 GIF](../assets/2027-01-02-motion-outline-13-final.gif)
- [주인공 검사 걷기 수정 전 시트](../assets/2027-01-02-motion-outline-13-final.png)
- [주인공 검사 걷기 수정 후 GIF](../assets/2027-01-02-motion-outline-13-crisp.gif)
- [주인공 검사 걷기 수정 후 시트](../assets/2027-01-02-motion-outline-13-crisp.png)
- [초록 캐릭터 대기 수정 전 GIF](../assets/2027-01-02-motion-outline-14-final.gif)
- [초록 캐릭터 대기 수정 전 시트](../assets/2027-01-02-motion-outline-14-final.png)
- [초록 캐릭터 대기 수정 후 GIF](../assets/2027-01-02-motion-outline-14-crisp.gif)
- [초록 캐릭터 대기 수정 후 시트](../assets/2027-01-02-motion-outline-14-crisp.png)
- [주인공 검사 대기 수정 전 GIF](../assets/2027-01-02-motion-outline-15-final.gif)
- [주인공 검사 대기 수정 전 시트](../assets/2027-01-02-motion-outline-15-final.png)
- [주인공 검사 대기 수정 후 GIF](../assets/2027-01-02-motion-outline-15-crisp.gif)
- [주인공 검사 대기 수정 후 시트](../assets/2027-01-02-motion-outline-15-crisp.png)
- [초록 캐릭터 쓰러짐 수정 전 GIF](../assets/2027-01-02-motion-outline-16-final.gif)
- [초록 캐릭터 쓰러짐 수정 전 시트](../assets/2027-01-02-motion-outline-16-final.png)
- [초록 캐릭터 쓰러짐 수정 후 GIF](../assets/2027-01-02-motion-outline-16-crisp.gif)
- [초록 캐릭터 쓰러짐 수정 후 시트](../assets/2027-01-02-motion-outline-16-crisp.png)
- [주인공 검사 쓰러짐 수정 전 GIF](../assets/2027-01-02-motion-outline-24-final.gif)
- [주인공 검사 쓰러짐 수정 전 시트](../assets/2027-01-02-motion-outline-24-final.png)
- [주인공 검사 쓰러짐 수정 후 GIF](../assets/2027-01-02-motion-outline-24-crisp.gif)
- [주인공 검사 쓰러짐 수정 후 시트](../assets/2027-01-02-motion-outline-24-crisp.png)
- [초록 캐릭터 돌진 연격 수정 전 GIF](../assets/2027-01-02-motion-outline-18-final.gif)
- [초록 캐릭터 돌진 연격 수정 전 시트](../assets/2027-01-02-motion-outline-18-final.png)
- [초록 캐릭터 돌진 연격 수정 후 GIF](../assets/2027-01-02-motion-outline-18-steady.gif)
- [초록 캐릭터 돌진 연격 수정 후 시트](../assets/2027-01-02-motion-outline-18-steady.png)
- [주인공 검사 돌진 연격 수정 전 GIF](../assets/2027-01-02-motion-outline-19-final.gif)
- [주인공 검사 돌진 연격 수정 전 시트](../assets/2027-01-02-motion-outline-19-final.png)
- [주인공 검사 돌진 연격 수정 후 GIF](../assets/2027-01-02-motion-outline-19-crisp.gif)
- [주인공 검사 돌진 연격 수정 후 시트](../assets/2027-01-02-motion-outline-19-crisp.png)
- [초록 캐릭터 제자리 공격 중간 검수 GIF](../assets/2027-01-02-motion-outline-04-crisp.gif)
- [초록 캐릭터 제자리 공격 중간 검수 시트](../assets/2027-01-02-motion-outline-04-crisp.png)
- [초록 캐릭터 회피 중간 검수 GIF](../assets/2027-01-02-motion-outline-06-crisp.gif)
- [초록 캐릭터 회피 중간 검수 시트](../assets/2027-01-02-motion-outline-06-crisp.png)
- [초록 캐릭터 방어 중간 검수 GIF](../assets/2027-01-02-motion-outline-10-crisp.gif)
- [초록 캐릭터 방어 중간 검수 시트](../assets/2027-01-02-motion-outline-10-crisp.png)
- [초록 캐릭터 돌진 연격 중간 검수 GIF](../assets/2027-01-02-motion-outline-18-crisp.gif)
- [초록 캐릭터 돌진 연격 중간 검수 시트](../assets/2027-01-02-motion-outline-18-crisp.png)
- [초록 캐릭터 피격 중간 검수 GIF](../assets/2027-01-02-motion-outline-26-crisp.gif)
- [초록 캐릭터 피격 중간 검수 시트](../assets/2027-01-02-motion-outline-26-crisp.png)

#픽셀아트 #후처리 #H3 #애니메이션

