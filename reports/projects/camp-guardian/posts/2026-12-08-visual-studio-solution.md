---
title: Godot에서 Visual Studio로 C# 문서 열기 복구
date: 2026-12-08T15:54:57+09:00
---

# Godot에서 Visual Studio로 C# 문서 열기 복구

## 사용자 요청 사항

Godot에서 Actor.cs를 더블클릭하면 Visual Studio만 실행되고 파일이 열리지 않는 문제를 확인합니다.

## 작업 결과

Godot 연동 도구가 참조하는 CampGuardian.sln을 추가하고 기존 CampGuardian.csproj를 연결했습니다. 이 솔루션을 Git 추적 대상으로 지정했습니다.

## 검증

솔루션 빌드가 경고와 오류 없이 통과했습니다. Godot의 Visual Studio 연동 도구에 솔루션과 Actor.cs 경로를 넘겨 실제 Visual Studio 창 제목에 CAMPGUARDIAN과 Actor.cs가 함께 표시되는 것을 확인했습니다.

![빌드 결과와 Visual Studio 창 제목](../assets/2026-12-08-visual-studio-solution.png)

## 첨부

- [검증 결과](../assets/2026-12-08-visual-studio-solution.png)

#캠프-가디언 #Godot #CSharp #VisualStudio
