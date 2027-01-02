---
title: H3 빠른 동작의 색 튐과 자동 배경 검수 · 두 캐릭터의 10개 동작
date: 2027-01-02T20:07:35+09:00
---

# H3 빠른 동작의 색 튐과 자동 배경 검수 · 두 캐릭터의 10개 동작

## 사용자 요청 사항

빠른 동작에서 도트 색이 한 프레임씩 튀는 현상을 줄이고 기본 설정으로 점프를 다시 만들었습니다. 주인공 검사와 초록 캐릭터의 각 동작도 같은 원본으로 수정 전후를 비교했습니다.

## 작업 결과

![초록 캐릭터 점프 수정 후](../assets/2027-01-02-motion-fast-25-final.gif)

초록 캐릭터 점프 수정 후의 색 반전은 전체 2,856개, 빠른 구간 1,536개입니다. 투명도 변화를 포함하면 각각 7,344개, 5,316개입니다. [시트](../assets/2027-01-02-motion-fast-25-final.png)

[포트폴리오 점프](https://moondongjun.pages.dev/Portfolio/pixel-art/)에 사용한 결과입니다. 도트 격자에서 작은 영역별로 양옆 프레임의 이동을 추적합니다. 투명도를 유지하고, 검처럼 길게 이어진 선과 밝은 섬광, 수동으로 수정한 프레임은 보정에서 보호합니다. 단색 배경이 바뀌면 가장자리 색을 다시 추정하고 원화의 의상색을 대조합니다. 회전 보기와 타일처럼 프레임마다 다른 방향이나 내용을 담는 작업에는 움직임 추적을 적용하지 않았습니다.

## 검증

기존 배포 점프의 동일 원본에서 투명도 포함 반전은 6,140개에서 4,688개로 줄었습니다. 빠른 구간은 5,044개에서 3,832개로 줄었고 9×9 영역 변화가 15% 미만인 곳은 44개에서 48개로 늘었습니다. 알파가 달라진 픽셀은 없었습니다.

대표 20건은 색 반전이 전체 88,824개에서 42,635개로, 빠른 구간 44,961개에서 23,365개로 줄었습니다. 투명도 포함 전체는 210,204개에서 214,952개로, 빠른 구간은 127,797개에서 128,360개로 늘었습니다. 게시 점프의 빠른 구간도 투명도를 포함하면 4,720개에서 5,316개로 늘었습니다. 수정 전에는 배경이 프레임을 채운 시점이 있어 배경 제거 뒤 수치에 윤곽 변화가 더 많이 반영됐습니다.

이하 두 캐릭터별로 같은 H3 결과를 수정 전후에 각각 내보냈습니다. 모든 동작은 기본 설정으로 생성했습니다. 24fps, 107프레임의 GIF에서 양옆 프레임의 같은 좌표가 같은 색이고 가운데만 달라진 불투명 픽셀을 셌습니다. 빠른 구간은 수정 전 양옆 프레임과 달라진 픽셀이 가장 많은 26개 시점입니다. 투명도를 포함한 수치에는 실제 이동과 배경 제거로 드러난 윤곽도 포함됩니다. 이 값만으로 화질을 판단할 수 없습니다. 색이 많은 검사는 GIF와 원본 시트의 색이 일부 다릅니다.

작업 폴더의 두 테스트 그룹에서 477개 통과, 로컬 참조 파일이 필요한 테스트 1개 건너뜀을 확인했습니다. 푸시한 브랜치에서 관련 테스트 73개가 통과했습니다. [스튜디오 변경 내역](https://github.com/MDJ0126/runekra-pixel-studio/commit/7675f336fda3544ecbc1d8e2703747bf95051db8)

### 점프

![초록 캐릭터 점프 수정 전](../assets/2027-01-02-motion-fast-25-before.gif)

초록 캐릭터 점프 수정 전의 색 반전은 전체 4,676개, 빠른 구간 2,828개입니다. 투명도 변화를 포함하면 각각 6,832개, 4,720개입니다. [시트](../assets/2027-01-02-motion-fast-25-before.png)

![주인공 검사 점프 수정 전](../assets/2027-01-02-motion-fast-01-before.gif)

주인공 검사 점프 수정 전의 색 반전은 전체 3,608개, 빠른 구간 1,833개입니다. 투명도 변화를 포함하면 각각 3,608개, 1,833개입니다. [시트](../assets/2027-01-02-motion-fast-01-before.png)

![주인공 검사 점프 수정 후](../assets/2027-01-02-motion-fast-01-final.gif)

주인공 검사 점프 수정 후의 색 반전은 전체 210개, 빠른 구간 70개입니다. 투명도 변화를 포함하면 각각 7,951개, 6,570개입니다. [시트](../assets/2027-01-02-motion-fast-01-final.png)

점프 정점의 모자와 목도리, 착지 직전의 부츠를 비교해 보세요. 검사는 공중 자세를 길게 유지합니다.

### 달리기

![초록 캐릭터 달리기 수정 전](../assets/2027-01-02-motion-fast-02-before.gif)

초록 캐릭터 달리기 수정 전의 색 반전은 전체 26,592개, 빠른 구간 6,484개입니다. 투명도 변화를 포함하면 각각 53,104개, 13,604개입니다. [시트](../assets/2027-01-02-motion-fast-02-before.png)

![초록 캐릭터 달리기 수정 후](../assets/2027-01-02-motion-fast-02-final.gif)

초록 캐릭터 달리기 수정 후의 색 반전은 전체 16,172개, 빠른 구간 3,820개입니다. 투명도 변화를 포함하면 각각 42,652개, 10,936개입니다. [시트](../assets/2027-01-02-motion-fast-02-final.png)

![주인공 검사 달리기 수정 전](../assets/2027-01-02-motion-fast-03-before.gif)

주인공 검사 달리기 수정 전의 색 반전은 전체 3,285개, 빠른 구간 682개입니다. 투명도 변화를 포함하면 각각 10,294개, 2,538개입니다. [시트](../assets/2027-01-02-motion-fast-03-before.png)

![주인공 검사 달리기 수정 후](../assets/2027-01-02-motion-fast-03-final.gif)

주인공 검사 달리기 수정 후의 색 반전은 전체 502개, 빠른 구간 143개입니다. 투명도 변화를 포함하면 각각 8,274개, 2,617개입니다. [시트](../assets/2027-01-02-motion-fast-03-final.png)

초록 캐릭터의 모자와 팔, 검사의 갑옷과 방패 테두리를 살펴보세요.

### 제자리 공격

![초록 캐릭터 제자리 공격 수정 전](../assets/2027-01-02-motion-fast-04-before.gif)

초록 캐릭터 제자리 공격 수정 전의 색 반전은 전체 7,916개, 빠른 구간 6,036개입니다. 투명도 변화를 포함하면 각각 21,012개, 15,356개입니다. [시트](../assets/2027-01-02-motion-fast-04-before.png)

![초록 캐릭터 제자리 공격 수정 후](../assets/2027-01-02-motion-fast-04-final.gif)

초록 캐릭터 제자리 공격 수정 후의 색 반전은 전체 4,468개, 빠른 구간 3,444개입니다. 투명도 변화를 포함하면 각각 17,556개, 12,756개입니다. [시트](../assets/2027-01-02-motion-fast-04-final.png)

![주인공 검사 제자리 공격 수정 전](../assets/2027-01-02-motion-fast-05-before.gif)

주인공 검사 제자리 공격 수정 전의 색 반전은 전체 4,640개, 빠른 구간 861개입니다. 투명도 변화를 포함하면 각각 4,643개, 861개입니다. [시트](../assets/2027-01-02-motion-fast-05-before.png)

![주인공 검사 제자리 공격 수정 후](../assets/2027-01-02-motion-fast-05-final.gif)

주인공 검사 제자리 공격 수정 후의 색 반전은 전체 364개, 빠른 구간 63개입니다. 투명도 변화를 포함하면 각각 16,444개, 3,572개입니다. [시트](../assets/2027-01-02-motion-fast-05-final.png)

검과 섬광은 빠르게 지나갑니다. 일부 검 끝과 타격 효과가 화면 가장자리에 닿습니다.

### 회피

![초록 캐릭터 회피 수정 전](../assets/2027-01-02-motion-fast-06-before.gif)

초록 캐릭터 회피 수정 전의 색 반전은 전체 60개, 빠른 구간 60개입니다. 투명도 변화를 포함하면 각각 288개, 240개입니다. [시트](../assets/2027-01-02-motion-fast-06-before.png)

![초록 캐릭터 회피 수정 후](../assets/2027-01-02-motion-fast-06-final.gif)

초록 캐릭터 회피 수정 후의 색 반전은 전체 32개, 빠른 구간 32개입니다. 투명도 변화를 포함하면 각각 260개, 212개입니다. [시트](../assets/2027-01-02-motion-fast-06-final.png)

![주인공 검사 회피 수정 전](../assets/2027-01-02-motion-fast-07-before.gif)

주인공 검사 회피 수정 전의 색 반전은 전체 662개, 빠른 구간 316개입니다. 투명도 변화를 포함하면 각각 728개, 316개입니다. [시트](../assets/2027-01-02-motion-fast-07-before.png)

![주인공 검사 회피 수정 후](../assets/2027-01-02-motion-fast-07-final.gif)

주인공 검사 회피 수정 후의 색 반전은 전체 152개, 빠른 구간 68개입니다. 투명도 변화를 포함하면 각각 1,053개, 435개입니다. [시트](../assets/2027-01-02-motion-fast-07-final.png)

회피 중 몸통이 움직일 때 칼날과 방패가 어떻게 보이는지 비교합니다.

### 피격

![초록 캐릭터 피격 수정 전](../assets/2027-01-02-motion-fast-26-before.gif)

초록 캐릭터 피격 수정 전의 색 반전은 전체 624개, 빠른 구간 484개입니다. 투명도 변화를 포함하면 각각 5,408개, 5,024개입니다. [시트](../assets/2027-01-02-motion-fast-26-before.png)

![초록 캐릭터 피격 수정 후](../assets/2027-01-02-motion-fast-26-final.gif)

초록 캐릭터 피격 수정 후의 색 반전은 전체 352개, 빠른 구간 264개입니다. 투명도 변화를 포함하면 각각 5,136개, 4,804개입니다. [시트](../assets/2027-01-02-motion-fast-26-final.png)

![주인공 검사 피격 수정 전](../assets/2027-01-02-motion-fast-22-before.gif)

주인공 검사 피격 수정 전의 색 반전은 전체 633개, 빠른 구간 503개입니다. 투명도 변화를 포함하면 각각 867개, 722개입니다. [시트](../assets/2027-01-02-motion-fast-22-before.png)

![주인공 검사 피격 수정 후](../assets/2027-01-02-motion-fast-22-final.gif)

주인공 검사 피격 수정 후의 색 반전은 전체 87개, 빠른 구간 56개입니다. 투명도 변화를 포함하면 각각 1,114개, 945개입니다. [시트](../assets/2027-01-02-motion-fast-22-final.png)

초록 캐릭터는 머리에 물체가 떨어진 뒤 손에 소품이 남습니다. 검사는 방패를 들어 막는 자세에 가깝습니다. H3 원본에 있는 요소입니다.

### 방어

![초록 캐릭터 방어 수정 전](../assets/2027-01-02-motion-fast-10-before.gif)

초록 캐릭터 방어 수정 전의 색 반전은 전체 2,108개, 빠른 구간 1,636개입니다. 투명도 변화를 포함하면 각각 7,776개, 5,872개입니다. [시트](../assets/2027-01-02-motion-fast-10-before.png)

![초록 캐릭터 방어 수정 후](../assets/2027-01-02-motion-fast-10-final.gif)

초록 캐릭터 방어 수정 후의 색 반전은 전체 1,276개, 빠른 구간 1,056개입니다. 투명도 변화를 포함하면 각각 6,940개, 5,288개입니다. [시트](../assets/2027-01-02-motion-fast-10-final.png)

![주인공 검사 방어 수정 전](../assets/2027-01-02-motion-fast-11-before.gif)

주인공 검사 방어 수정 전의 색 반전은 전체 1,539개, 빠른 구간 405개입니다. 투명도 변화를 포함하면 각각 1,549개, 408개입니다. [시트](../assets/2027-01-02-motion-fast-11-before.png)

![주인공 검사 방어 수정 후](../assets/2027-01-02-motion-fast-11-final.gif)

주인공 검사 방어 수정 후의 색 반전은 전체 171개, 빠른 구간 42개입니다. 투명도 변화를 포함하면 각각 3,761개, 1,414개입니다. [시트](../assets/2027-01-02-motion-fast-11-final.png)

초록 캐릭터는 검으로 쳐내고 검사는 방패로 막습니다. 검사의 방패가 옆으로 돌 때 폭이 좁아집니다.

### 걷기

![초록 캐릭터 걷기 수정 전](../assets/2027-01-02-motion-fast-12-before.gif)

초록 캐릭터 걷기 수정 전의 색 반전은 전체 2,420개, 빠른 구간 1,620개입니다. 투명도 변화를 포함하면 각각 3,360개, 1,956개입니다. [시트](../assets/2027-01-02-motion-fast-12-before.png)

![초록 캐릭터 걷기 수정 후](../assets/2027-01-02-motion-fast-12-final.gif)

초록 캐릭터 걷기 수정 후의 색 반전은 전체 1,792개, 빠른 구간 688개입니다. 투명도 변화를 포함하면 각각 3,680개, 1,312개입니다. [시트](../assets/2027-01-02-motion-fast-12-final.png)

![주인공 검사 걷기 수정 전](../assets/2027-01-02-motion-fast-13-before.gif)

주인공 검사 걷기 수정 전의 색 반전은 전체 3,115개, 빠른 구간 788개입니다. 투명도 변화를 포함하면 각각 8,015개, 2,082개입니다. [시트](../assets/2027-01-02-motion-fast-13-before.png)

![주인공 검사 걷기 수정 후](../assets/2027-01-02-motion-fast-13-final.gif)

주인공 검사 걷기 수정 후의 색 반전은 전체 424개, 빠른 구간 118개입니다. 투명도 변화를 포함하면 각각 6,755개, 1,730개입니다. [시트](../assets/2027-01-02-motion-fast-13-final.png)

발을 내딛을 때 다리 사이의 배경과 신발의 윤곽을 비교합니다.

### 대기

![초록 캐릭터 대기 수정 전](../assets/2027-01-02-motion-fast-14-before.gif)

초록 캐릭터 대기 수정 전의 색 반전은 전체 484개, 빠른 구간 420개입니다. 투명도 변화를 포함하면 각각 744개, 528개입니다. [시트](../assets/2027-01-02-motion-fast-14-before.png)

![초록 캐릭터 대기 수정 후](../assets/2027-01-02-motion-fast-14-final.gif)

초록 캐릭터 대기 수정 후의 색 반전은 전체 272개, 빠른 구간 244개입니다. 투명도 변화를 포함하면 각각 480개, 360개입니다. [시트](../assets/2027-01-02-motion-fast-14-final.png)

![주인공 검사 대기 수정 전](../assets/2027-01-02-motion-fast-15-before.gif)

주인공 검사 대기 수정 전의 색 반전은 전체 839개, 빠른 구간 263개입니다. 투명도 변화를 포함하면 각각 1,170개, 310개입니다. [시트](../assets/2027-01-02-motion-fast-15-before.png)

![주인공 검사 대기 수정 후](../assets/2027-01-02-motion-fast-15-final.gif)

주인공 검사 대기 수정 후의 색 반전은 전체 57개, 빠른 구간 17개입니다. 투명도 변화를 포함하면 각각 320개, 56개입니다. [시트](../assets/2027-01-02-motion-fast-15-final.png)

초록 캐릭터는 도끼를 들고 호흡합니다. 검사는 검과 방패를 든 채 대기합니다.

### 쓰러짐

![초록 캐릭터 쓰러짐 수정 전](../assets/2027-01-02-motion-fast-16-before.gif)

초록 캐릭터 쓰러짐 수정 전의 색 반전은 전체 2,732개, 빠른 구간 2,696개입니다. 투명도 변화를 포함하면 각각 4,076개, 3,940개입니다. [시트](../assets/2027-01-02-motion-fast-16-before.png)

![초록 캐릭터 쓰러짐 수정 후](../assets/2027-01-02-motion-fast-16-final.gif)

초록 캐릭터 쓰러짐 수정 후의 색 반전은 전체 1,224개, 빠른 구간 1,200개입니다. 투명도 변화를 포함하면 각각 2,568개, 2,444개입니다. [시트](../assets/2027-01-02-motion-fast-16-final.png)

![주인공 검사 쓰러짐 수정 전](../assets/2027-01-02-motion-fast-24-before.gif)

주인공 검사 쓰러짐 수정 전의 색 반전은 전체 1,559개, 빠른 구간 787개입니다. 투명도 변화를 포함하면 각각 1,589개, 787개입니다. [시트](../assets/2027-01-02-motion-fast-24-before.png)

![주인공 검사 쓰러짐 수정 후](../assets/2027-01-02-motion-fast-24-final.gif)

주인공 검사 쓰러짐 수정 후의 색 반전은 전체 150개, 빠른 구간 88개입니다. 투명도 변화를 포함하면 각각 2,543개, 1,692개입니다. [시트](../assets/2027-01-02-motion-fast-24-final.png)

넘어질 때 몸통과 지면이 맞닿는 부분을 비교합니다.

### 돌진 연격

![초록 캐릭터 돌진 연격 수정 전](../assets/2027-01-02-motion-fast-18-before.gif)

초록 캐릭터 돌진 연격 수정 전의 색 반전은 전체 17,568개, 빠른 구간 15,284개입니다. 투명도 변화를 포함하면 각각 71,376개, 65,724개입니다. [시트](../assets/2027-01-02-motion-fast-18-before.png)

![초록 캐릭터 돌진 연격 수정 후](../assets/2027-01-02-motion-fast-18-final.gif)

초록 캐릭터 돌진 연격 수정 후의 색 반전은 전체 11,728개, 빠른 구간 10,316개입니다. 투명도 변화를 포함하면 각각 65,512개, 60,732개입니다. [시트](../assets/2027-01-02-motion-fast-18-final.png)

![주인공 검사 돌진 연격 수정 전](../assets/2027-01-02-motion-fast-19-before.gif)

주인공 검사 돌진 연격 수정 전의 색 반전은 전체 3,764개, 빠른 구간 975개입니다. 투명도 변화를 포함하면 각각 3,765개, 976개입니다. [시트](../assets/2027-01-02-motion-fast-19-before.png)

![주인공 검사 돌진 연격 수정 후](../assets/2027-01-02-motion-fast-19-final.gif)

주인공 검사 돌진 연격 수정 후의 색 반전은 전체 346개, 빠른 구간 100개입니다. 투명도 변화를 포함하면 각각 14,609개, 5,169개입니다. [시트](../assets/2027-01-02-motion-fast-19-final.png)

큰 섬광과 검의 궤적도 변화량에 포함됩니다. 무기 형태와 길이가 달라지는 구간이 있습니다.

## 재생성한 후보와 제외 사유

### 초록 캐릭터 점프 후보 1

![초록 캐릭터 점프 후보 1 수정 전](../assets/2027-01-02-motion-fast-00-before.gif)

초록 캐릭터 점프 후보 1 수정 전의 색 반전은 전체 10,868개, 빠른 구간 7,164개입니다. 투명도 변화를 포함하면 각각 12,220개, 8,016개입니다. [시트](../assets/2027-01-02-motion-fast-00-before.png)

![초록 캐릭터 점프 후보 1 수정 후](../assets/2027-01-02-motion-fast-00-final.gif)

초록 캐릭터 점프 후보 1 수정 후의 색 반전은 전체 6,552개, 빠른 구간 4,424개입니다. 투명도 변화를 포함하면 각각 11,380개, 8,208개입니다. [시트](../assets/2027-01-02-motion-fast-00-final.png)

생성 중에 단색 배경이 여러 번 바뀌었습니다.

### 초록 캐릭터 피격 후보 9

![초록 캐릭터 피격 후보 9 수정 전](../assets/2027-01-02-motion-fast-08-before.gif)

초록 캐릭터 피격 후보 9 수정 전의 색 반전은 전체 6,580개, 빠른 구간 6,400개입니다. 투명도 변화를 포함하면 각각 19,872개, 19,280개입니다. [시트](../assets/2027-01-02-motion-fast-08-before.png)

![초록 캐릭터 피격 후보 9 수정 후](../assets/2027-01-02-motion-fast-08-final.gif)

초록 캐릭터 피격 후보 9 수정 후의 색 반전은 전체 4,032개, 빠른 구간 3,936개입니다. 투명도 변화를 포함하면 각각 17,312개, 16,804개입니다. [시트](../assets/2027-01-02-motion-fast-08-final.png)

화면 위쪽에 다른 캐릭터가 나타납니다.

### 주인공 검사 피격 후보 10

![주인공 검사 피격 후보 10 수정 전](../assets/2027-01-02-motion-fast-09-before.gif)

주인공 검사 피격 후보 10 수정 전의 색 반전은 전체 949개, 빠른 구간 744개입니다. 투명도 변화를 포함하면 각각 962개, 746개입니다. [시트](../assets/2027-01-02-motion-fast-09-before.png)

![주인공 검사 피격 후보 10 수정 후](../assets/2027-01-02-motion-fast-09-final.gif)

주인공 검사 피격 후보 10 수정 후의 색 반전은 전체 221개, 빠른 구간 182개입니다. 투명도 변화를 포함하면 각각 3,525개, 3,293개입니다. [시트](../assets/2027-01-02-motion-fast-09-final.png)

원형 배경 전환이 남습니다.

### 주인공 검사 쓰러짐 후보 18

![주인공 검사 쓰러짐 후보 18 수정 전](../assets/2027-01-02-motion-fast-17-before.gif)

주인공 검사 쓰러짐 후보 18 수정 전의 색 반전은 전체 1,658개, 빠른 구간 593개입니다. 투명도 변화를 포함하면 각각 1,691개, 598개입니다. [시트](../assets/2027-01-02-motion-fast-17-before.png)

![주인공 검사 쓰러짐 후보 18 수정 후](../assets/2027-01-02-motion-fast-17-final.gif)

주인공 검사 쓰러짐 후보 18 수정 후의 색 반전은 전체 179개, 빠른 구간 47개입니다. 투명도 변화를 포함하면 각각 2,431개, 1,760개입니다. [시트](../assets/2027-01-02-motion-fast-17-final.png)

모서리에 원형 전환의 잔상이 남습니다.

### 초록 캐릭터 점프 후보 21

![초록 캐릭터 점프 후보 21 수정 전](../assets/2027-01-02-motion-fast-20-before.gif)

초록 캐릭터 점프 후보 21 수정 전의 색 반전은 전체 6,892개, 빠른 구간 4,572개입니다. 투명도 변화를 포함하면 각각 11,332개, 8,564개입니다. [시트](../assets/2027-01-02-motion-fast-20-before.png)

![초록 캐릭터 점프 후보 21 수정 후](../assets/2027-01-02-motion-fast-20-final.gif)

초록 캐릭터 점프 후보 21 수정 후의 색 반전은 전체 3,620개, 빠른 구간 2,732개입니다. 투명도 변화를 포함하면 각각 8,064개, 6,728개입니다. [시트](../assets/2027-01-02-motion-fast-20-final.png)

빠른 구간의 색 반전과 윤곽, 동작을 비교해 다른 결과를 선택했습니다.

### 초록 캐릭터 피격 후보 22

![초록 캐릭터 피격 후보 22 수정 전](../assets/2027-01-02-motion-fast-21-before.gif)

초록 캐릭터 피격 후보 22 수정 전의 색 반전은 전체 4,560개, 빠른 구간 4,504개입니다. 투명도 변화를 포함하면 각각 15,336개, 14,328개입니다. [시트](../assets/2027-01-02-motion-fast-21-before.png)

![초록 캐릭터 피격 후보 22 수정 후](../assets/2027-01-02-motion-fast-21-final.gif)

초록 캐릭터 피격 후보 22 수정 후의 색 반전은 전체 3,468개, 빠른 구간 3,212개입니다. 투명도 변화를 포함하면 각각 27,336개, 23,748개입니다. [시트](../assets/2027-01-02-motion-fast-21-final.png)

원화에 없던 도끼가 생겼습니다.

### 초록 캐릭터 점프 후보 24

![초록 캐릭터 점프 후보 24 수정 전](../assets/2027-01-02-motion-fast-23-before.gif)

초록 캐릭터 점프 후보 24 수정 전의 색 반전은 전체 10,824개, 빠른 구간 6,684개입니다. 투명도 변화를 포함하면 각각 14,868개, 9,752개입니다. [시트](../assets/2027-01-02-motion-fast-23-before.png)

![초록 캐릭터 점프 후보 24 수정 후](../assets/2027-01-02-motion-fast-23-final.gif)

초록 캐릭터 점프 후보 24 수정 후의 색 반전은 전체 4,912개, 빠른 구간 3,708개입니다. 투명도 변화를 포함하면 각각 8,952개, 6,772개입니다. [시트](../assets/2027-01-02-motion-fast-23-final.png)

빠른 구간의 색 반전과 윤곽, 동작을 비교해 다른 결과를 선택했습니다.

### 초록 캐릭터 점프 후보 28

![초록 캐릭터 점프 후보 28 수정 전](../assets/2027-01-02-motion-fast-27-before.gif)

초록 캐릭터 점프 후보 28 수정 전의 색 반전은 전체 7,020개, 빠른 구간 6,168개입니다. 투명도 변화를 포함하면 각각 7,128개, 6,188개입니다. [시트](../assets/2027-01-02-motion-fast-27-before.png)

![초록 캐릭터 점프 후보 28 수정 후](../assets/2027-01-02-motion-fast-27-final.gif)

초록 캐릭터 점프 후보 28 수정 후의 색 반전은 전체 3,696개, 빠른 구간 3,224개입니다. 투명도 변화를 포함하면 각각 7,892개, 7,052개입니다. [시트](../assets/2027-01-02-motion-fast-27-final.png)

빠른 구간의 색 반전과 윤곽, 동작을 비교해 다른 결과를 선택했습니다.

## 첨부

- [초록 캐릭터 점프 수정 후 GIF](../assets/2027-01-02-motion-fast-25-final.gif)
- [초록 캐릭터 점프 수정 후 시트](../assets/2027-01-02-motion-fast-25-final.png)
- [초록 캐릭터 점프 수정 전 GIF](../assets/2027-01-02-motion-fast-25-before.gif)
- [초록 캐릭터 점프 수정 전 시트](../assets/2027-01-02-motion-fast-25-before.png)
- [주인공 검사 점프 수정 전 GIF](../assets/2027-01-02-motion-fast-01-before.gif)
- [주인공 검사 점프 수정 전 시트](../assets/2027-01-02-motion-fast-01-before.png)
- [주인공 검사 점프 수정 후 GIF](../assets/2027-01-02-motion-fast-01-final.gif)
- [주인공 검사 점프 수정 후 시트](../assets/2027-01-02-motion-fast-01-final.png)
- [초록 캐릭터 달리기 수정 전 GIF](../assets/2027-01-02-motion-fast-02-before.gif)
- [초록 캐릭터 달리기 수정 전 시트](../assets/2027-01-02-motion-fast-02-before.png)
- [초록 캐릭터 달리기 수정 후 GIF](../assets/2027-01-02-motion-fast-02-final.gif)
- [초록 캐릭터 달리기 수정 후 시트](../assets/2027-01-02-motion-fast-02-final.png)
- [주인공 검사 달리기 수정 전 GIF](../assets/2027-01-02-motion-fast-03-before.gif)
- [주인공 검사 달리기 수정 전 시트](../assets/2027-01-02-motion-fast-03-before.png)
- [주인공 검사 달리기 수정 후 GIF](../assets/2027-01-02-motion-fast-03-final.gif)
- [주인공 검사 달리기 수정 후 시트](../assets/2027-01-02-motion-fast-03-final.png)
- [초록 캐릭터 제자리 공격 수정 전 GIF](../assets/2027-01-02-motion-fast-04-before.gif)
- [초록 캐릭터 제자리 공격 수정 전 시트](../assets/2027-01-02-motion-fast-04-before.png)
- [초록 캐릭터 제자리 공격 수정 후 GIF](../assets/2027-01-02-motion-fast-04-final.gif)
- [초록 캐릭터 제자리 공격 수정 후 시트](../assets/2027-01-02-motion-fast-04-final.png)
- [주인공 검사 제자리 공격 수정 전 GIF](../assets/2027-01-02-motion-fast-05-before.gif)
- [주인공 검사 제자리 공격 수정 전 시트](../assets/2027-01-02-motion-fast-05-before.png)
- [주인공 검사 제자리 공격 수정 후 GIF](../assets/2027-01-02-motion-fast-05-final.gif)
- [주인공 검사 제자리 공격 수정 후 시트](../assets/2027-01-02-motion-fast-05-final.png)
- [초록 캐릭터 회피 수정 전 GIF](../assets/2027-01-02-motion-fast-06-before.gif)
- [초록 캐릭터 회피 수정 전 시트](../assets/2027-01-02-motion-fast-06-before.png)
- [초록 캐릭터 회피 수정 후 GIF](../assets/2027-01-02-motion-fast-06-final.gif)
- [초록 캐릭터 회피 수정 후 시트](../assets/2027-01-02-motion-fast-06-final.png)
- [주인공 검사 회피 수정 전 GIF](../assets/2027-01-02-motion-fast-07-before.gif)
- [주인공 검사 회피 수정 전 시트](../assets/2027-01-02-motion-fast-07-before.png)
- [주인공 검사 회피 수정 후 GIF](../assets/2027-01-02-motion-fast-07-final.gif)
- [주인공 검사 회피 수정 후 시트](../assets/2027-01-02-motion-fast-07-final.png)
- [초록 캐릭터 피격 수정 전 GIF](../assets/2027-01-02-motion-fast-26-before.gif)
- [초록 캐릭터 피격 수정 전 시트](../assets/2027-01-02-motion-fast-26-before.png)
- [초록 캐릭터 피격 수정 후 GIF](../assets/2027-01-02-motion-fast-26-final.gif)
- [초록 캐릭터 피격 수정 후 시트](../assets/2027-01-02-motion-fast-26-final.png)
- [주인공 검사 피격 수정 전 GIF](../assets/2027-01-02-motion-fast-22-before.gif)
- [주인공 검사 피격 수정 전 시트](../assets/2027-01-02-motion-fast-22-before.png)
- [주인공 검사 피격 수정 후 GIF](../assets/2027-01-02-motion-fast-22-final.gif)
- [주인공 검사 피격 수정 후 시트](../assets/2027-01-02-motion-fast-22-final.png)
- [초록 캐릭터 방어 수정 전 GIF](../assets/2027-01-02-motion-fast-10-before.gif)
- [초록 캐릭터 방어 수정 전 시트](../assets/2027-01-02-motion-fast-10-before.png)
- [초록 캐릭터 방어 수정 후 GIF](../assets/2027-01-02-motion-fast-10-final.gif)
- [초록 캐릭터 방어 수정 후 시트](../assets/2027-01-02-motion-fast-10-final.png)
- [주인공 검사 방어 수정 전 GIF](../assets/2027-01-02-motion-fast-11-before.gif)
- [주인공 검사 방어 수정 전 시트](../assets/2027-01-02-motion-fast-11-before.png)
- [주인공 검사 방어 수정 후 GIF](../assets/2027-01-02-motion-fast-11-final.gif)
- [주인공 검사 방어 수정 후 시트](../assets/2027-01-02-motion-fast-11-final.png)
- [초록 캐릭터 걷기 수정 전 GIF](../assets/2027-01-02-motion-fast-12-before.gif)
- [초록 캐릭터 걷기 수정 전 시트](../assets/2027-01-02-motion-fast-12-before.png)
- [초록 캐릭터 걷기 수정 후 GIF](../assets/2027-01-02-motion-fast-12-final.gif)
- [초록 캐릭터 걷기 수정 후 시트](../assets/2027-01-02-motion-fast-12-final.png)
- [주인공 검사 걷기 수정 전 GIF](../assets/2027-01-02-motion-fast-13-before.gif)
- [주인공 검사 걷기 수정 전 시트](../assets/2027-01-02-motion-fast-13-before.png)
- [주인공 검사 걷기 수정 후 GIF](../assets/2027-01-02-motion-fast-13-final.gif)
- [주인공 검사 걷기 수정 후 시트](../assets/2027-01-02-motion-fast-13-final.png)
- [초록 캐릭터 대기 수정 전 GIF](../assets/2027-01-02-motion-fast-14-before.gif)
- [초록 캐릭터 대기 수정 전 시트](../assets/2027-01-02-motion-fast-14-before.png)
- [초록 캐릭터 대기 수정 후 GIF](../assets/2027-01-02-motion-fast-14-final.gif)
- [초록 캐릭터 대기 수정 후 시트](../assets/2027-01-02-motion-fast-14-final.png)
- [주인공 검사 대기 수정 전 GIF](../assets/2027-01-02-motion-fast-15-before.gif)
- [주인공 검사 대기 수정 전 시트](../assets/2027-01-02-motion-fast-15-before.png)
- [주인공 검사 대기 수정 후 GIF](../assets/2027-01-02-motion-fast-15-final.gif)
- [주인공 검사 대기 수정 후 시트](../assets/2027-01-02-motion-fast-15-final.png)
- [초록 캐릭터 쓰러짐 수정 전 GIF](../assets/2027-01-02-motion-fast-16-before.gif)
- [초록 캐릭터 쓰러짐 수정 전 시트](../assets/2027-01-02-motion-fast-16-before.png)
- [초록 캐릭터 쓰러짐 수정 후 GIF](../assets/2027-01-02-motion-fast-16-final.gif)
- [초록 캐릭터 쓰러짐 수정 후 시트](../assets/2027-01-02-motion-fast-16-final.png)
- [주인공 검사 쓰러짐 수정 전 GIF](../assets/2027-01-02-motion-fast-24-before.gif)
- [주인공 검사 쓰러짐 수정 전 시트](../assets/2027-01-02-motion-fast-24-before.png)
- [주인공 검사 쓰러짐 수정 후 GIF](../assets/2027-01-02-motion-fast-24-final.gif)
- [주인공 검사 쓰러짐 수정 후 시트](../assets/2027-01-02-motion-fast-24-final.png)
- [초록 캐릭터 돌진 연격 수정 전 GIF](../assets/2027-01-02-motion-fast-18-before.gif)
- [초록 캐릭터 돌진 연격 수정 전 시트](../assets/2027-01-02-motion-fast-18-before.png)
- [초록 캐릭터 돌진 연격 수정 후 GIF](../assets/2027-01-02-motion-fast-18-final.gif)
- [초록 캐릭터 돌진 연격 수정 후 시트](../assets/2027-01-02-motion-fast-18-final.png)
- [주인공 검사 돌진 연격 수정 전 GIF](../assets/2027-01-02-motion-fast-19-before.gif)
- [주인공 검사 돌진 연격 수정 전 시트](../assets/2027-01-02-motion-fast-19-before.png)
- [주인공 검사 돌진 연격 수정 후 GIF](../assets/2027-01-02-motion-fast-19-final.gif)
- [주인공 검사 돌진 연격 수정 후 시트](../assets/2027-01-02-motion-fast-19-final.png)
- [초록 캐릭터 점프 후보 1 수정 전 GIF](../assets/2027-01-02-motion-fast-00-before.gif)
- [초록 캐릭터 점프 후보 1 수정 전 시트](../assets/2027-01-02-motion-fast-00-before.png)
- [초록 캐릭터 점프 후보 1 수정 후 GIF](../assets/2027-01-02-motion-fast-00-final.gif)
- [초록 캐릭터 점프 후보 1 수정 후 시트](../assets/2027-01-02-motion-fast-00-final.png)
- [초록 캐릭터 피격 후보 9 수정 전 GIF](../assets/2027-01-02-motion-fast-08-before.gif)
- [초록 캐릭터 피격 후보 9 수정 전 시트](../assets/2027-01-02-motion-fast-08-before.png)
- [초록 캐릭터 피격 후보 9 수정 후 GIF](../assets/2027-01-02-motion-fast-08-final.gif)
- [초록 캐릭터 피격 후보 9 수정 후 시트](../assets/2027-01-02-motion-fast-08-final.png)
- [주인공 검사 피격 후보 10 수정 전 GIF](../assets/2027-01-02-motion-fast-09-before.gif)
- [주인공 검사 피격 후보 10 수정 전 시트](../assets/2027-01-02-motion-fast-09-before.png)
- [주인공 검사 피격 후보 10 수정 후 GIF](../assets/2027-01-02-motion-fast-09-final.gif)
- [주인공 검사 피격 후보 10 수정 후 시트](../assets/2027-01-02-motion-fast-09-final.png)
- [주인공 검사 쓰러짐 후보 18 수정 전 GIF](../assets/2027-01-02-motion-fast-17-before.gif)
- [주인공 검사 쓰러짐 후보 18 수정 전 시트](../assets/2027-01-02-motion-fast-17-before.png)
- [주인공 검사 쓰러짐 후보 18 수정 후 GIF](../assets/2027-01-02-motion-fast-17-final.gif)
- [주인공 검사 쓰러짐 후보 18 수정 후 시트](../assets/2027-01-02-motion-fast-17-final.png)
- [초록 캐릭터 점프 후보 21 수정 전 GIF](../assets/2027-01-02-motion-fast-20-before.gif)
- [초록 캐릭터 점프 후보 21 수정 전 시트](../assets/2027-01-02-motion-fast-20-before.png)
- [초록 캐릭터 점프 후보 21 수정 후 GIF](../assets/2027-01-02-motion-fast-20-final.gif)
- [초록 캐릭터 점프 후보 21 수정 후 시트](../assets/2027-01-02-motion-fast-20-final.png)
- [초록 캐릭터 피격 후보 22 수정 전 GIF](../assets/2027-01-02-motion-fast-21-before.gif)
- [초록 캐릭터 피격 후보 22 수정 전 시트](../assets/2027-01-02-motion-fast-21-before.png)
- [초록 캐릭터 피격 후보 22 수정 후 GIF](../assets/2027-01-02-motion-fast-21-final.gif)
- [초록 캐릭터 피격 후보 22 수정 후 시트](../assets/2027-01-02-motion-fast-21-final.png)
- [초록 캐릭터 점프 후보 24 수정 전 GIF](../assets/2027-01-02-motion-fast-23-before.gif)
- [초록 캐릭터 점프 후보 24 수정 전 시트](../assets/2027-01-02-motion-fast-23-before.png)
- [초록 캐릭터 점프 후보 24 수정 후 GIF](../assets/2027-01-02-motion-fast-23-final.gif)
- [초록 캐릭터 점프 후보 24 수정 후 시트](../assets/2027-01-02-motion-fast-23-final.png)
- [초록 캐릭터 점프 후보 28 수정 전 GIF](../assets/2027-01-02-motion-fast-27-before.gif)
- [초록 캐릭터 점프 후보 28 수정 전 시트](../assets/2027-01-02-motion-fast-27-before.png)
- [초록 캐릭터 점프 후보 28 수정 후 GIF](../assets/2027-01-02-motion-fast-27-final.gif)
- [초록 캐릭터 점프 후보 28 수정 후 시트](../assets/2027-01-02-motion-fast-27-final.png)

#H3 #픽셀아트 #애니메이션 #후처리

