---
title: 제작대 녹색 충돌체 와이어프레임
date: 2026-12-16T03:05:40+09:00
---

# 제작대 녹색 충돌체 와이어프레임

## 사용자 요청 사항

범위 기즈모를 3D 편집기에서 쓰는 충돌체 표시처럼 정리하고 충돌 박스에 녹색을 적용합니다.

## 작업 결과

판정 범위는 속이 투명한 녹색 와이어프레임으로 표시합니다. 크기 조절 핸들은 범위의 면과 가장자리에 같은 녹색으로 표시하고, 이동 화살표는 축별로 색을 구분합니다. 제작대 노드 미리보기, 판정 모달과 예시 플레이 디버그 표시에 같은 충돌체 스타일을 사용합니다.

![투사체의 녹색 충돌 박스와 면 핸들](../assets/production-ranged-green-collider-editor.png)

![버프의 녹색 범위와 반경 핸들](../assets/production-buff-green-collider-editor.png)

## 검증

격리된 Edge에서 윤곽선 색이 녹색이고 충돌체 내부가 투명한지 캔버스 픽셀로 확인했습니다. 투사체와 버프 기즈모의 크기 변경, 축 이동 및 판정·이미지 섹션 전환을 다시 검사했습니다. Node 판정 테스트 5건이 통과했습니다.

## 첨부

- [녹색 투사체 충돌 박스](../assets/production-ranged-green-collider-editor.png)
- [녹색 버프 범위](../assets/production-buff-green-collider-editor.png)

#제작대 #충돌체 #기즈모 #와이어프레임
