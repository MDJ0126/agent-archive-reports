---
title: 데스 아이 조준과 발사 효과음 적용
date: 2026-12-14T23:02:33.3282616+09:00
---
# 데스 아이 조준과 발사 효과음 적용
## 사용자 요청 사항
이전 후보 ① ③ ④를 적용하고 남은 명중음 후보를 다시 찾습니다.
## 작업 결과
승인된 미리듣기 WAV 구간 그대로 ① 조준 시작, ④ 첫 네 발, ③ 마지막 한 발로 배치했습니다. SFX 버스에서 각각 -10, -9, -8 dB로 시작합니다. 조준음은 취소하거나 발사하면 멈춥니다.
![조준 진입](../assets/2026-12-14-death-eye-audio-aim.png)
![발사](../assets/2026-12-14-death-eye-audio-shot.png)
## 검증
C# 빌드와 Godot 특수 카드 테스트를 통과했습니다. 전투 일시정지 중 조준 및 다섯 번의 발사 재생 상태를 검사했습니다. 실제 청감과 음량 조합은 미확인입니다. 새 명중음은 별도로 승인받기 전까지 적용하지 않습니다.
## 첨부
[기존 후보와 구간](2026-12-14-death-eye-art-sound.md)

새 명중음은 각 파일 전체를 미리듣기로 제시합니다. 적용 시 명중에만 재생하며 D는 앞 0.13초를 제거할 예정입니다.

- A GDC 2017 3/9 Double Trouble Audio Plate_Impact_Hard_02.wav
- B GDC 2020 9/14 Shapeforms IMPACT_LOW_THUD_10.wav
- C GDC 2020 3/14 David Dumais Audio Magic_Spells_Impact_Ice13.wav
- D GDC 2020 5/14 PMSFX PM_BBI_Bullet_Impact_Hit_Body_Flesh_25.wav

#데스아이 #GDC #사운드
