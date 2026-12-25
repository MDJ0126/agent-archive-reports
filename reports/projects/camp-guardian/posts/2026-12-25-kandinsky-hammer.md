---
title: 중갑 망치병 원화로 시험한 Kandinsky 6.0 Lite 전진 공격
date: 2026-12-25T14:56:21+09:00
---

# 중갑 망치병 원화로 시험한 Kandinsky 6.0 Lite 전진 공격

## 사용자 요청 사항

그래픽카드 구매 전에 프로젝트의 중갑 망치병 원화 한 장으로 무료 생성 품질을 확인했습니다. 오른쪽을 보며 첫 타부터 전진하는 연속 공격, 일정한 카메라 배율, 망토와 깃의 움직임이 기준입니다.

## 작업 결과

![원화 입력으로 생성된 5초 영상의 12fps 미리보기](../assets/2026-12-25-kandinsky-hammer.gif)

[640×640 무음 영상 · 24fps · 121프레임](../assets/2026-12-25-kandinsky-hammer.mp4)

금테 판금 갑옷과 청록색 망토의 특징은 알아볼 수 있고, 몸이 틀어지며 망토와 깃이 뒤따릅니다. 첫 공격은 발을 벌려 제자리에서 망치를 휘두르는 동작에 가깝습니다. 투구가 정면으로 돌아가며 타격 방향이 바뀌고, 망치 머리가 자주 화면을 벗어납니다. 측면 전진 3연타용 시트로 채택하기에는 동작과 무기의 연속성이 부족합니다. 게임 원본과 동작 시트는 수정하지 않았습니다.

[기존 PixelLab 망치병 40장과 선별본](2026-12-25-hammer-pixminimax-40.md)

## 검증

![원본 프레임 번호와 시간을 표시한 40장 균등 추출표](../assets/2026-12-25-kandinsky-hammer-frames.png)

0부터 시작하는 프레임 번호로 15번에서 망치 머리가 상단을 벗어나고, 43~46번에는 자루와 망치가 왼쪽으로 사라집니다. 74~80번에는 두 손이 자루를 함께 잡지 못합니다. 92번에도 망치 머리가 오른쪽으로 나갑니다. 검은 바탕의 정사각형 영상이며 투명 배경이 없습니다. 비교표는 원본에서 균등하게 40장을 골랐습니다. 무음 MP4는 출력에서 영상 스트림만 복사한 뒤 디코딩된 121장이 전부 일치하는지 검사했습니다.

[공식 체험판](https://huggingface.co/spaces/kandinskylab/kandinsky-6-lite-distill-5s)에서 mercenary의 대표-원본.png 한 장을 그대로 첫 프레임에 넣었습니다. 시드 42, 자동 프롬프트 확장 끔, PiFlow 10단계, CFG 1.0으로 생성했습니다. 서버 표시 시간은 NVIDIA RTX PRO 6000 Blackwell Server Edition MIG 2g.48gb에서 71초였고, 요청 후 결과 표시까지 약 89초였습니다. RTX 5060 Ti의 로컬 성능은 측정하지 않았습니다. 두 번째 요청은 무료 한도 109초가 남은 상태에서 135초가 필요해 거절됐습니다. 유료 실행은 없었습니다.

첫 실행에 입력한 프롬프트입니다.

> A single continuous 2.5D side-scrolling game attack animation. The same stocky armored knight faces screen right throughout. From frame one he coils low, pulls the heavy hammer back with both hands and lunges to the right with a powerful horizontal swing, stepping into the first blow. He instantly reverses into a low rising sweep, then lifts the hammer high and slams it down to the right with his full body weight. Three distinct strikes, sharp acceleration and a brief impact pause on each hit. His knees and torso compress deeply then spring forward, his arms extend, his teal cape and helmet plume whip behind and settle late. He recovers into his ready stance. Both hands grip one rigid long-handled double-faced hammer. Preserve the exact closed helmet, polished dark steel armor, gold trim, teal fabric and stylized proportions. Locked side view, constant scale, full body and hammer in frame on a plain solid background. No running start, camera movement, zoom, opponents, text, effects or scenery. Silent, no music or speech.

다음 실험에서는 원화의 크기를 화면 높이의 약 60%로 두고 오른쪽과 위쪽 공간을 확보한 가로 구도를 먼저 시험할 만합니다. 이 제안의 효과는 아직 확인하지 않았습니다.

## 첨부

- [동작 미리보기](../assets/2026-12-25-kandinsky-hammer.gif)
- [무음 영상](../assets/2026-12-25-kandinsky-hammer.mp4)
- [40장 비교표](../assets/2026-12-25-kandinsky-hammer-frames.png)

#중갑망치병 #Kandinsky6 #원화 #공격모션 #영상생성 #ZeroGPU

