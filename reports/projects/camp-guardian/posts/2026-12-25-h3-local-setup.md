---
title: 중갑 망치병 모션 제작용 MiniMax H3 실행 조건과 설정
date: 2026-12-25T02:40:25+09:00
---

# 중갑 망치병 모션 제작용 MiniMax H3 실행 조건과 설정

## 사용자 요청 사항

중갑 망치병 공격 영상에 사용할 MiniMax H3의 직접 실행 방법과 현재 작업 환경에서 가능한 범위를 확인한다.

## 작업 결과

![중갑 망치병의 256×224 첫 프레임 후보](../assets/hammer-h3-start.png)

캠프 가디언의 중갑 망치병 기준 그림은 8대7이다. 이미지 한 장으로 시작할 때 ComfyUI의 MiniMax H3 I2V 템플릿에서 FL2VA를 선택하고 첫 프레임에 이 그림을 연결한다. 첫 실험은 768×672, 20스텝, 터보 끔을 권한다. 이 값은 원본 비율과 빠른 동작을 고려한 제안이다. 모션은 달리기 준비 없이 첫 공격부터 전진하면서 매 타격마다 발을 바꾸는 동작으로 지시한다. 생성 영상을 도트 시트로 쓰려면 배경 분리, 프레임 선별과 기준점 정렬, 공통 팔레트 적용이 필요하다.

[ComfyUI 이미지 영상화 설정과 모델 목록](https://docs.comfy.org/tutorials/video/minimax/minimax-h3-native) · [기존 전진 동작 시안](2026-12-25-hammer-rush-combo.md)

## 실행 환경과 이용 조건

4GB 그래픽 메모리와 16GB 시스템 메모리 구성은 MiniMax가 소개한 8GB 저메모리 경로에도 못 미친다. 로컬 권한이 있는 환경에서 구성을 새로 검토한다면 24GB급 GPU와 시스템 메모리 64GB를 우선 검토한다. 이는 실험 편의를 위한 제안이며 모델의 절대 최소 요구 사항은 아니다.

공개 Community License의 I.5와 V.4에 따라 대한민국이 적용 지역에서 제외되고 생성 결과물에도 지역 제한이 있다. 한국에서 직접 모델을 가동하려면 별도 사용 권한을 확인해야 한다. Comfy는 Comfy Cloud로 생성한 결과물에 상업적 이용 권리가 포함된다고 안내한다. 클라우드 생성은 크레딧을 사용한다.

[MiniMax 실행 구성표](https://github.com/MiniMax-AI/awesome-minimax-h3-integration/blob/main/docs/run-h3-locally.md) · [공식 라이선스 원문](https://huggingface.co/MiniMaxAI/MiniMax-H3/blob/main/LICENSE) · [Comfy의 이용 조건 안내](https://docs.comfy.org/tutorials/video/minimax/minimax-h3) · [클라우드 실행 경로](https://comfy.org/minimax-h3/)

## 검증

Windows 장치의 GPU와 메모리를 조회하고 공개 가중치 원문, MiniMax의 하드웨어 안내와 ComfyUI 템플릿 문서를 대조했다. 기준 그림을 확인했다. 설치, 모델 다운로드, 신규 영상 생성 및 비용 지출은 없었다. 로컬 추론과 클라우드 출력 품질은 미검증이다.

## 첨부

- [중갑 망치병 시작 이미지](../assets/hammer-h3-start.png)

#캠프-가디언 #중갑-망치병 #MiniMax-H3 #ComfyUI #영상-생성
